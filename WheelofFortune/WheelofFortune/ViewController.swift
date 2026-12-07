//
//  ViewController.swift
//  WheelofFortune
//
//  Created by Will Chamberlain on 16/11/2026.
//


//AI DISCLAIMER: AI Generation was used for one aesthetic feature, specifcally only the accents for when letters are correct or incorrect (red/green). As I couldn't find any mention on how to do it in the materials in Canvas and normal Googling
// (It is at the start of letterTap)

import UIKit

class ViewController: UIViewController {
    
    var secretPhrase = ""
    var category = ""
    var guessedLetters = [String]()
    //MARK: - Outlets and variables
    
    @IBOutlet var boardTiles: [UIImageView]!
    @IBOutlet weak var categoryLabel: UILabel!


    @IBOutlet weak var solveTextField: UITextField!
    
    @IBOutlet weak var solveButton: UIButton!
    
    var noMatches = 0
    var score = 0
    var currentReward = 0

    
    
    @IBOutlet var heartImages: [UIImageView]!
    
    @IBOutlet weak var scoreLabel: UILabel!
    
    @IBOutlet weak var rewardLabel: UILabel!
    
    @IBOutlet var letterButtons: [UIButton]!
    
    // MARK: - Setup and rounds
    
    // resets all the  stats back to zero and updates them on the screen
    override func viewDidLoad() {
        noMatches = 0
        score = 0
        scoreLabel.text = "Score: 0"
        updateHearts()
        super.viewDidLoad()
        nextRound()
    }

    // Gets board ready for next round with new phrase
    func nextRound() {
        
        guessedLetters = []
        //turns back on all the letter buttons and gets rid of their colours
        for button in letterButtons {
            button.isEnabled = true
            button.configuration?.baseForegroundColor = nil
        }
        spinReward()
        let theJSONdata = getJSONDataIntoArray()
        category = theJSONdata.1
        categoryLabel.text = category
        //picking random element from the JSON
        secretPhrase = theJSONdata.0.randomElement() ?? ""
        print("Category: \(category)")
        print("Secret phrase: \(secretPhrase)")
        solveTextField.text = ""
        solveTextField.isEnabled = false
        solveButton.isEnabled = false
        // Do any additional setup after loading the view.
        outputLetters(phrase: secretPhrase)
    }
    
    // MARK: - Board display
    
    //for checking if a word is going to fit on a singualr line
    func wordtoNextLine(phrase: String, wordIndex: Int, num: Int) -> Int {
        var currentNum = num
        // splitting up by words
        let words = phrase.split(separator: " ")
        
        if wordIndex < words.count {
                let word = String(words[wordIndex])
                let size = word.count
                // how many tiles are left on current row
                let remainingSize = 12 - (currentNum % 12)
                //  if it won't fit AND it isn't the start at the line
                if size > remainingSize && remainingSize < 12 {
                    currentNum += remainingSize
                }
            }
            return currentNum
    }
    
    
    //updating all the tiles to show revealed blank and blue
    func outputLetters(phrase: String){
        var count = 0
        var wordIndex = 0
        //looping through all the characters in phrase
        for character in phrase{
            if character == " " {
                boardTiles[count].image = UIImage(named: "blue block")
                count += 1
                wordIndex += 1
                let newCount = wordtoNextLine(phrase: phrase, wordIndex: wordIndex, num: count)
                // any leftover tiles at the end of the row
                while count < newCount {
                    boardTiles[count].image = UIImage(named: "blue block")
                    count += 1
                }
                
            } else {
                let letter = character.uppercased()
                            
                if guessedLetters.contains(letter) {
                    // pushing appropriate letter
                    boardTiles[count].image = UIImage(named: letter)
                } else {
                    boardTiles[count].image = UIImage(named: "white block")
                }
                            
                count += 1
            }
            
        }
        //filling the rest til the end with blue
        while count < 60 {
            boardTiles[count].image = UIImage(named: "blue block")
            count += 1
        }
        
    }
    
    // MARK: - Score and game helpers
    
    func saveScore() {
        if score > 0 {
            // retrieving the list of integers for the scores
            var highScores = UserDefaults.standard.array(forKey: "highScores") as? [Int] ?? []
            highScores.append(score)
            highScores.sort(by: >)
            // not letting leadbaord getting more than 10
            while highScores.count > 10 {
                highScores.removeLast()
            }
            UserDefaults.standard.set(highScores, forKey: "highScores")
        }
    }
    
    @IBAction func restartGame(_ sender: UIButton) {
        if noMatches < 10 {
                saveScore()
            }
        noMatches = 0
        score = 0
        scoreLabel.text = "Score: 0"
        updateHearts()
        nextRound()
    }
    
    // reealing all the letters for when game is over or guessed
    func revealHelper() {
        //looping through all the letters and adding them all to guessed
        for char in "ABCDEFGHIJKLMNOPQRSTUVWXYZ" {
            guessedLetters.append(String(char))
        }
        outputLetters(phrase: secretPhrase)
    }
    
    //picking random point value
    func spinReward() {
        let possibleRewards = [1, 2, 5, 10, 20]
        currentReward = possibleRewards.randomElement() ?? 1
        rewardLabel.text = "Reward: \(currentReward)"
        
    }
    
    // MARK: - Button actions
    
    //showing how many hearts is left
    func updateHearts() {
        let livesLeft = 10 - noMatches
        for index in 0..<heartImages.count {
            // hiding the lost lives
            heartImages[index].isHidden = (index >= livesLeft)
        }
    }

        
    

    // disables key after is tapped, reveals if correct and checks for the end of the game
    @IBAction func letterTap(_ sender: UIButton) {
        // AI-generated assistance - guard check reads the letter and ignores repeat taps without greying out the button
            guard let letter = sender.titleLabel?.text, !guessedLetters.contains(letter) else { return }
            
            guessedLetters.append(letter)
            outputLetters(phrase: secretPhrase)
            
            // count how many times the letter appears in the phrase
            var matchCount = 0
            for character in secretPhrase.uppercased() {
                if String(character) == letter {
                    matchCount += 1
                }
            }
            
            // AI-generated assistance - permanently colour button green if correct or red if wrong
            sender.configuration?.baseForegroundColor = matchCount > 0 ? .systemGreen : .systemRed
        
            //END OF AI
            
            // if they've got one right
            if matchCount > 0 {
                score += matchCount * currentReward
                scoreLabel.text = "Score: \(score)"
                solveTextField.isEnabled = true
                solveButton.isEnabled = true
                spinReward()
                
                // check if every letter in the phrase has been guessed
                var allFound = true
                for character in secretPhrase.uppercased() {
                    if character != " " && !guessedLetters.contains(String(character)) {
                        allFound = false
                    }
                }
                if allFound {
                    categoryLabel.text = "You Win!"
                    solveTextField.isEnabled = false
                    solveButton.isEnabled = false
                    // delay for two seconds until the next round
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        self.nextRound()
                    }
                }
            } else {
                // wrong guess, lose a life and lock the solve box
                noMatches += 1
                updateHearts()
                solveTextField.isEnabled = false
                solveButton.isEnabled = false
                
                // if they've got 10 wrong in a row
                if noMatches >= 10 {
                    categoryLabel.text = "Game Over!"
                    for button in letterButtons {
                        button.isEnabled = false
                    }
                    revealHelper()
                    saveScore()
                } else {
                    spinReward()
                }
            }
        
    }
    
    // checks if the text typed in matches the phrase
    @IBAction func solveButtonTapped(_ sender: UIButton) {
        let guess = solveTextField.text ?? ""
            // Hides on-screen keyboard
            solveTextField.resignFirstResponder()
            
            // santiising the uppercase
            if guess.uppercased() == secretPhrase.uppercased() {
                // counting any letters they haven't guessed yet for the score
                var unguessedCount = 0
                for character in secretPhrase.uppercased() {
                    if character != " " && !guessedLetters.contains(String(character)) {
                        unguessedCount += 1
                    }
                }
                // adding the remaining points to the score
                score += unguessedCount * currentReward
                scoreLabel.text = "Score: \(score)"
                
                revealHelper()
                outputLetters(phrase: secretPhrase)
                categoryLabel.text = "You Win!"
                solveTextField.isEnabled = false
                solveButton.isEnabled = false
                
                //same again, delay til the next round
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    self.nextRound()
                }
            } else {
                // wrong guess, clear and lock the solve box
                solveTextField.text = ""
                solveTextField.isEnabled = false
                solveButton.isEnabled = false
            }
        
    }
    
    // MARK: - JSON loading
    
    func getFilesInBundleFolder(named fileOrFolderName:String, withExt: String) -> [URL] {
          var fileURLs = [URL]() //the retrieved file-based URLs will be placed here
        if let path = Bundle.main.url(forResource: fileOrFolderName, withExtension: withExt) {
            //get the URL of the item from the Bundle (in this case a folder
            //whose name was passed as an argument to this function)
            do {// Get the directory contents urls (including subfolders urls)
                fileURLs = try FileManager.default.contentsOfDirectory(at: path, includingPropertiesForKeys: nil, options: [])
            } catch {
                print(error.localizedDescription)
            }
        } else {
            print("Couldn't access folder \"\(fileOrFolderName)\"")
        }
          return fileURLs
      }
      
      func getJSONDataIntoArray() -> ([String],String) {
          var theGamePhrases = [String]() //empty array which will evenutally hold our phrases
          //and which we will use to return as part of the result of this function.
          var theGameGenre = ""
          //get the URL of one of the JSON files from the JSONdatafiles folder, at random
        let aDataFile = getFilesInBundleFolder(named: "JSONdatafiles",withExt: "").randomElement()
          do {
              let theData = try Data(contentsOf: aDataFile!) //get the contents of that file as data
              do {
                  let jsonResult = try JSONSerialization.jsonObject(with: theData,options: JSONSerialization.ReadingOptions.mutableContainers) as AnyObject
                  let theTopicData = (jsonResult as? NSDictionary)
                  let gameGenre = theTopicData!["genre"] as! String
                  theGameGenre = gameGenre //copied so we can see the var outside of this block
                  let tempArray = theTopicData!["list"]
                  let gamePhrases = tempArray as! [String]
                  //compiler complains if we just try to assign this String array to a standard Swift one
                  //so instead, we extract individual strings and add them to our larger scope var
                  for aPhrase in gamePhrases { //done so we can see the var outside of this block
                      theGamePhrases.append(aPhrase)
                  }
              } catch {
                  print("couldn't decode JSON data")
              }
          } catch {
              print("couldn't retrieve data from JSON file")
          }
          return (theGamePhrases,theGameGenre) //tuple composed of Array of phrase Strings and genre
      }
    

    


}

