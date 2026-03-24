//
//  PlaybackManager.swift
//  CarPlayMusicPlayer
//
//  Created by Angelos Staboulis on 24/3/26.
//

import Foundation
import AVFoundation
import MediaPlayer
import CarPlay

class PlaybackManager {
    static let shared = PlaybackManager()
    
    private var player: AVPlayer?
    private(set) var isPlaying = false
    
    func play() {
        guard let url = Bundle.main.url(forResource: "test", withExtension: "mp3") else {
            return
        }
        
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default)
        try? session.setActive(true)
        
        player = AVPlayer(url: url)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.player?.play()
            self.isPlaying = true
            self.updateNowPlaying(title: "test.mp3")
        }
    }
    
    func enableRemoteCommands() {
        setupRemoteCommands()
    }
    private func setupRemoteCommands() {
        let commandCenter = MPRemoteCommandCenter.shared()
        
        commandCenter.playCommand.isEnabled = true
        commandCenter.pauseCommand.isEnabled = true
        
        commandCenter.playCommand.addTarget { _ in
            self.play()
            return .success
        }
        
        commandCenter.pauseCommand.addTarget { _ in
            self.pause()
            return .success
        }
    }
    
    func pause() {
        player?.pause()
        isPlaying = false
        updateNowPlaying()
    }
    
    private func updateNowPlaying(title: String? = nil) {
        guard let player = player,
              let item = player.currentItem else { return }
        
        var info: [String: Any] = [:]
        
        if let title = title {
            info[MPMediaItemPropertyTitle] = title
        }
        
        let duration = item.asset.duration.seconds
        let current = player.currentTime().seconds
        
        info[MPMediaItemPropertyPlaybackDuration] = duration
        info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = current
        info[MPNowPlayingInfoPropertyPlaybackRate] = isPlaying ? 1.0 : 0.0
        
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }
}
