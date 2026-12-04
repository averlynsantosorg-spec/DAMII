//
//  MatchListViewController.swift
//  T2_Averlyn_Waldir_Chulluncuy_Santos
//
//  Created by Averlyn Waldir Chulluncuy Santos on 02/12/26.
//

import UIKit

class MatchListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var headerTitleLabel: UILabel!
    @IBOutlet weak var matchesTableView: UITableView!

    private let matches: [Match] = [
        Match(
            location: "Neutral location - Etihad Arena.",
            homeTeamLine1: "Toronto",
            homeTeamLine2: "Raptors",
            homeLogoName: "toronto_raptors",
            homeScore: 150,
            awayTeamLine1: "Chicago",
            awayTeamLine2: "Bulls",
            awayLogoName: "chicago_bulls",
            awayScore: 123
        ),
        Match(
            location: "Golden State Warriors",
            homeTeamLine1: "Atlanta",
            homeTeamLine2: "Hawks",
            homeLogoName: "atlanta_hawks",
            homeScore: 150,
            awayTeamLine1: "Milwaukee",
            awayTeamLine2: "Bucks",
            awayLogoName: "milwaukee_bucks",
            awayScore: 123
        ),
        Match(
            location: "Golden State Warriors",
            homeTeamLine1: "Orlando",
            homeTeamLine2: "Magic",
            homeLogoName: "orlando_magic",
            homeScore: 150,
            awayTeamLine1: "Dallas",
            awayTeamLine2: "Mavericks",
            awayLogoName: "dallas_mavericks",
            awayScore: 123
        ),
        Match(
            location: "Chase Center - San Francisco.",
            homeTeamLine1: "Golden State",
            homeTeamLine2: "Warriors",
            homeLogoName: "golden_state_warriors",
            homeScore: 118,
            awayTeamLine1: "Los Angeles",
            awayTeamLine2: "Lakers",
            awayLogoName: "los_angeles_lakers",
            awayScore: 112
        ),
        Match(
            location: "TD Garden - Boston.",
            homeTeamLine1: "Boston",
            homeTeamLine2: "Celtics",
            homeLogoName: "boston_celtics",
            homeScore: 126,
            awayTeamLine1: "Miami",
            awayTeamLine2: "Heat",
            awayLogoName: "miami_heat",
            awayScore: 109
        ),
        Match(
            location: "Ball Arena - Denver.",
            homeTeamLine1: "Denver",
            homeTeamLine2: "Nuggets",
            homeLogoName: "denver_nuggets",
            homeScore: 131,
            awayTeamLine1: "Phoenix",
            awayTeamLine2: "Suns",
            awayLogoName: "phoenix_suns",
            awayScore: 121
        )
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }

    private func setupTableView() {
        headerTitleLabel?.text = "USA NBA - Pre Season"
        matchesTableView.dataSource = self
        matchesTableView.delegate = self
        matchesTableView.separatorStyle = .singleLine
        matchesTableView.separatorColor = UIColor.systemGray5
        matchesTableView.separatorInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        matchesTableView.rowHeight = UITableView.automaticDimension
        matchesTableView.estimatedRowHeight = 225
        matchesTableView.showsVerticalScrollIndicator = true
    }

    // MARK: - UITableViewDataSource

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matches.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "MatchCell", for: indexPath) as? MatchTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: matches[indexPath.row])
        return cell
    }
}
