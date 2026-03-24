//
//  CarPlaySceneDelegate.swift
//  CarPlayMusicPlayer
//
//  Created by Angelos Staboulis on 24/3/26.
//

import Foundation
import CarPlay
import MediaPlayer


class CarPlaySceneDelegate: UIResponder, CPTemplateApplicationSceneDelegate {
    
    var interfaceController: CPInterfaceController?
    
    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didConnect interfaceController: CPInterfaceController) {
        
        PlaybackManager.shared.enableRemoteCommands()
        interfaceController.setRootTemplate(CPNowPlayingTemplate.shared, animated: false)
    }
  

}
