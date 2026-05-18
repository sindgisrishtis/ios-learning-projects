//
//  ViewController.swift
//  avFoundations
//
//  Created by Srishti s Sindgi on 03/02/26.
//

import UIKit
import AVKit
import AVFoundation

/*playSound() { var url = Bundle.main.url(forResource: "filename", withExtention = "np3") AVAudioPlayer(contentsOf:url) */


class ViewController: UIViewController {
    var player : AVAudioPlayer!
    var player1 : AVPlayer!
    
    @IBAction func playButton(_ sender: UIButton) {
        let url = Bundle.main.url(forResource: "audio", withExtension: "mp3")
        player = try!
        AVAudioPlayer(contentsOf: url!)
        player.play()
    }
    
    
    @IBAction func pauseButton(_ sender: UIButton)
    {
        player.pause()
    }
    
    
    @IBAction func stopButton(_ sender: UIButton)
    {
        player.stop()
        player.currentTime = 0
    }
    
    
    
    @IBAction func videoPlay(_ sender: UIButton)
    {
        let url = Bundle.main.url(forResource: "video", withExtension: "mp4")
        player1 = try!
        AVPlayer(url: url!)
        player1.play()
    }
    
    
    
    @IBAction func videoPause(_ sender: UIButton)
    {
        player1.pause( )
    }
    
    
    @IBAction func videoStop(_ sender: UIButton)
    {
        player1.stop()
        player1.currentTime = 0
    }
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

