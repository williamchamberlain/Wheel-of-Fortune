//
//  HomeScreen.swift
//  WheelofFortune
//
//  Created by Will Chamberlain on 24/11/2026.
//

import UIKit

class HomeScreen: UIViewController, UITableViewDataSource, UITableViewDelegate {

    // MARK: - Outlets and variables
    
    @IBOutlet weak var leaderboardTable: UITableView!
    
    var highScores = [Int]()

    // MARK: - Loading high scores
    override func viewDidLoad() {
        super.viewDidLoad()
        loadScores()
    }

    // loads saved scored and displays on the table
    func loadScores() {
        //fetches array and casts overwise is empty
        highScores = UserDefaults.standard.array(forKey: "highScores") as? [Int] ?? []
        leaderboardTable.reloadData()
    }
    // MARK: - Leaderboard table
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return highScores.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "myCell", for: indexPath)
        var content = UIListContentConfiguration.cell()
        content.text = "\(highScores[indexPath.row])"
        cell.contentConfiguration = content
        return cell
    }
    // MARK: - Navigation
    @IBAction func unwindToHome(_ unwindSegue: UIStoryboardSegue) {
        // saving the score once the user has pressed the home button
        let gameVC = unwindSegue.source as! ViewController
            if gameVC.noMatches < 10 {
                gameVC.saveScore()
            }
            loadScores()
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}


