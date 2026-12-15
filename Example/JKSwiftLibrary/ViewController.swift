//
//  ViewController.swift
//  JKSwiftLibrary
//
//  Created by albert on 12/07/2021.
//  Copyright (c) 2021 albert. All rights reserved.
//

import UIKit
import JKSwiftLibrary

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        JKDeviceUtility.printDeviceIdentifier(fileName: "Devices")
        print("-----\n\n\n-----")
        JKDeviceUtility.printDeviceIdentifier(fileName: "Devices2")
        print("-----\n\n\n-----")
        JKDeviceUtility.printDeviceIdentifier(fileName: "Devices3")
        print("-----\n\n\n-----")
        
        if let image = JKGeneralUtility.resourceImageNamed("jk_blank") {
            
            print("image: \(image)")
            
            if let data = image.jpegData(compressionQuality: 1.0) {
                
                print("image 大小: \(data.count) bytes")
            }
        }
        
        let window = JKKeyWindow
        
        print("JKKeyWindow: \(window)")
        
//        if let buildInfo = BuildInfo.load() {
//            print("🌿 分支: \(buildInfo.branch)")
//            print("💬 信息: \(buildInfo.commitMessage)")
//            print("📝 哈希: \(buildInfo.commitShortHash)")
//            print("✍️ 作者: \(buildInfo.author) <\(buildInfo.authorEmail)>")
//            print("👤 提交者: \(buildInfo.committer) <\(buildInfo.committerEmail)>")
//            print("⏰ 提交时间: \(buildInfo.commitDateFormatted) (\(buildInfo.timeSinceCommit()))")
//            print("📦 编译环境: \(buildInfo.configuration)")
//            print("⏱️ 编译开始: \(buildInfo.buildStartDateFormatted)")
//            print("🔨 编译完成: \(buildInfo.buildCompletedDateFormatted)")
//            print("⏳ 编译耗时: \(buildInfo.buildDurationFormatted)")
//        }
        
        // ===== 使用示例 =====
//        if let buildInfo = BuildInfo.load() {
//            print(String(repeating: "=", count: 25) + " BuildInfo Start " + String(repeating: "=", count: 25))
//            print("🌿 Git 分支: \(buildInfo.branch)")
//            print("💬 提交信息: \(buildInfo.commitMessage)")
//            print("📝 提交 Hash: \(buildInfo.commitShortHash)")
//            print()
//            // 作者信息
//            print("✍️ 代码作者: \(buildInfo.author) <\(buildInfo.authorEmail)>")
//            print("📅 作者时间: \(buildInfo.authorDateFormatted) (\(buildInfo.timeSinceAuthorCommit()))")
//            print()
//            // 只有在作者和提交者不同时才显示提交者
//            if !buildInfo.authorIsCommitter &&
//                !buildInfo.authorTimeEqualsCommitterTime {
//                print("👤 代码提交者: \(buildInfo.committer) <\(buildInfo.committerEmail)>")
//                print("⏰ 提交者时间: \(buildInfo.committerDateFormatted) (\(buildInfo.timeSinceCommit()))")
//                print()
//            }
//            print("📦 构建配置: \(buildInfo.configuration)")
//            print("⏱️ 编译开始: \(buildInfo.buildStartDateFormatted)")
//            print("🔨 编译完成: \(buildInfo.buildCompletedDateFormatted)")
//            print("⏳ 编译耗时: \(buildInfo.buildDurationFormatted)")
//            print(String(repeating: "=", count: 25) + " BuildInfo End " + String(repeating: "=", count: 25))
//        }
        
        // 使用方式
        if let buildInfo = BuildInfo.load() {
            let buildInfoString = buildInfo.formattedString()
            
            print(String(repeating: "=", count: 25) + " BuildInfo Start " + String(repeating: "=", count: 25))
            print(buildInfoString)
            print(String(repeating: "=", count: 25) + " BuildInfo End " + String(repeating: "=", count: 25))
        }
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}

