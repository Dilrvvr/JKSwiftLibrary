//
//  BuildInfo.swift
//  JKSwiftLibrary_Example
//
//  Created by Albert on 2025-11-29.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit

struct BuildInfo {
    // Git 基本信息
    let commitHash: String
    let commitShortHash: String
    let branch: String
    let commitMessage: String
    
    // 作者信息（Author - 谁写的代码）
    let author: String
    let authorEmail: String
    let authorDate: String
    let authorTimestamp: String
    
    // 提交者信息（Committer - 谁提交的代码）
    let committer: String
    let committerEmail: String
    let committerDate: String
    let committerTimestamp: String
    
    // 构建信息
    let buildStartDate: String
    let buildStartTimestamp: String
    let buildCompletedDate: String
    let buildCompletedTimestamp: String
    let buildDuration: String
    let configuration: String
    
    static func load() -> BuildInfo? {
        guard let url = Bundle.main.url(forResource: "BuildInfo", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: String] else {
            return nil
        }
        
        return BuildInfo(
            commitHash: plist["commitHash"] ?? "Unknown",
            commitShortHash: plist["commitShortHash"] ?? "Unknown",
            branch: plist["branch"] ?? "Unknown",
            commitMessage: plist["commitMessage"] ?? "Unknown",
            author: plist["author"] ?? "Unknown",
            authorEmail: plist["authorEmail"] ?? "Unknown",
            authorDate: plist["authorDate"] ?? "Unknown",
            authorTimestamp: plist["authorTimestamp"] ?? "0",
            committer: plist["committer"] ?? "Unknown",
            committerEmail: plist["committerEmail"] ?? "Unknown",
            committerDate: plist["committerDate"] ?? "Unknown",
            committerTimestamp: plist["committerTimestamp"] ?? "0",
            buildStartDate: plist["buildStartDate"] ?? "Unknown",
            buildStartTimestamp: plist["buildStartTimestamp"] ?? "0",
            buildCompletedDate: plist["buildCompletedDate"] ?? "Unknown",
            buildCompletedTimestamp: plist["buildCompletedTimestamp"] ?? "0",
            buildDuration: plist["buildDuration"] ?? "0",
            configuration: plist["configuration"] ?? "Unknown"
        )
    }
    
    // 作者和提交者是否相同
    var authorIsCommitter: Bool {
        return author == committer && authorEmail == committerEmail
    }
    
    // 作者时间和提交者时间是否相同
    var authorTimeEqualsCommitterTime: Bool {
        return authorTimestamp == committerTimestamp
    }
    
    // 格式化的编译耗时
    var buildDurationFormatted: String {
        guard let seconds = Int(buildDuration), seconds > 0 else {
            return "未知"
        }
        
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        
        if minutes > 0 {
            return "\(minutes) 分 \(remainingSeconds) 秒"
        } else {
            return "\(seconds) 秒"
        }
    }
    
    // 格式化日期的辅助方法
    private func formatDate(from timestamp: String, fallback: String) -> String {
        guard let ts = TimeInterval(timestamp), ts > 0 else {
            return fallback
        }
        let date = Date(timeIntervalSince1970: ts)
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        formatter.locale = Locale(identifier: "zh_CN")
        return formatter.string(from: date)
    }
    
    // 格式化的作者时间
    var authorDateFormatted: String {
        formatDate(from: authorTimestamp, fallback: authorDate)
    }
    
    // 格式化的提交者时间
    var committerDateFormatted: String {
        formatDate(from: committerTimestamp, fallback: committerDate)
    }
    
    // 格式化的构建开始时间
    var buildStartDateFormatted: String {
        formatDate(from: buildStartTimestamp, fallback: buildStartDate)
    }
    
    // 格式化的构建完成时间
    var buildCompletedDateFormatted: String {
        formatDate(from: buildCompletedTimestamp, fallback: buildCompletedDate)
    }
    
    // 计算作者提交距今时间
    func timeSinceAuthorCommit() -> String {
        guard let timestamp = TimeInterval(authorTimestamp), timestamp > 0 else {
            return "未知"
        }
        
        return timeAgo(from: Date(timeIntervalSince1970: timestamp))
    }
    
    // 计算提交者提交距今时间
    func timeSinceCommit() -> String {
        guard let timestamp = TimeInterval(committerTimestamp), timestamp > 0 else {
            return "未知"
        }
        
        return timeAgo(from: Date(timeIntervalSince1970: timestamp))
    }
    
    // 通用的"多久之前"计算
    private func timeAgo(from date: Date) -> String {
        let now = Date()
        let elapsed = now.timeIntervalSince(date)
        
        let days = Int(elapsed / 86400)
        if days > 0 {
            return "\(days) 天前"
        }
        
        let hours = Int(elapsed / 3600)
        if hours > 0 {
            return "\(hours) 小时前"
        }
        
        let minutes = Int(elapsed / 60)
        return "\(minutes) 分钟前"
    }
}

extension BuildInfo {
    /// 生成格式化的构建信息字符串
    func formattedString() -> String {
        var result = """
            🌿 Git 分支: \(branch)
            💬 提交信息: \(commitMessage)
            📝 提交 Hash: \(commitShortHash)
            
            ✍️ 代码作者: \(author) <\(authorEmail)>
            📅 作者时间: \(authorDateFormatted) (\(timeSinceAuthorCommit()))\n\n
            """
        
        // 只有在作者和提交者不同时才添加提交者信息
        if !authorIsCommitter && !authorTimeEqualsCommitterTime {
            result += """
            👤 代码提交者: \(committer) <\(committerEmail)>
            ⏰ 提交者时间: \(committerDateFormatted) (\(timeSinceCommit()))\n\n
            """
        }
        
        result += """
            📦 构建配置: \(configuration)
            ⏱️ 编译开始: \(buildStartDateFormatted)
            🔨 编译完成: \(buildCompletedDateFormatted)
            ⏳ 编译耗时: \(buildDurationFormatted)
            """
        
        return result
    }
}

/* ===== 使用示例 =====
if let buildInfo = BuildInfo.load() {
    print("=" * 50)
    print("📦 构建配置: \(buildInfo.configuration)")
    print("🌿 Git 分支: \(buildInfo.branch)")
    print("📝 提交 Hash: \(buildInfo.commitShortHash)")
    print()
    
    // 作者信息
    print("✍️  代码作者: \(buildInfo.author) <\(buildInfo.authorEmail)>")
    print("   作者时间: \(buildInfo.authorDateFormatted) (\(buildInfo.timeSinceAuthorCommit()))")
    
    // 只有在作者和提交者不同时才显示提交者
    if !buildInfo.authorIsCommitter {
        print()
        print("👤 代码提交者: \(buildInfo.committer) <\(buildInfo.committerEmail)>")
        print("   提交时间: \(buildInfo.committerDateFormatted) (\(buildInfo.timeSinceCommit()))")
    }
    
    print()
    print("💬 提交信息:")
    print("   \(buildInfo.commitMessage)")
    print()
    print("⏱️  编译开始: \(buildInfo.buildStartDateFormatted)")
    print("🔨 编译完成: \(buildInfo.buildCompletedDateFormatted)")
    print("⏳ 编译耗时: \(buildInfo.buildDurationFormatted)")
    print("=" * 50)
}
// */
