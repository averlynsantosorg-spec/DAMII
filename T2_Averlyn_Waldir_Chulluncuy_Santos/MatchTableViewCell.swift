//
//  MatchTableViewCell.swift
//  T2_Averlyn_Waldir_Chulluncuy_Santos
//
//  Created by Averlyn Waldir Chulluncuy Santos on 02/12/26.
//

import UIKit

class MatchTableViewCell: UITableViewCell {

    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var homeLogoImageView: UIImageView!
    @IBOutlet weak var homeNameLabel: UILabel!
    @IBOutlet weak var homeScoreLabel: UILabel!
    @IBOutlet weak var vsLabel: UILabel!
    @IBOutlet weak var awayLogoImageView: UIImageView!
    @IBOutlet weak var awayNameLabel: UILabel!
    @IBOutlet weak var awayScoreLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        homeLogoImageView?.contentMode = .scaleAspectFit
        awayLogoImageView?.contentMode = .scaleAspectFit
    }

    func configure(with match: Match) {
        locationLabel.text = match.location
        homeLogoImageView.image = UIImage(named: match.homeLogoName)
        homeNameLabel.text = match.homeTeamDisplayName
        homeScoreLabel.text = "\(match.homeScore)"
        vsLabel.text = "VS"
        awayLogoImageView.image = UIImage(named: match.awayLogoName)
        awayNameLabel.text = match.awayTeamDisplayName
        awayScoreLabel.text = "\(match.awayScore)"
    }
}
