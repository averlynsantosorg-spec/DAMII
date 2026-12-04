//
//  Match.swift
//  T2_Averlyn_Waldir_Chulluncuy_Santos
//
//  Created by Averlyn Waldir Chulluncuy Santos on 02/12/26.
//

import Foundation

struct Match {
    let location: String
    let homeTeamLine1: String
    let homeTeamLine2: String
    let homeLogoName: String
    let homeScore: Int
    let awayTeamLine1: String
    let awayTeamLine2: String
    let awayLogoName: String
    let awayScore: Int

    var homeTeamDisplayName: String {
        return "\(homeTeamLine1)\n\(homeTeamLine2)"
    }

    var awayTeamDisplayName: String {
        return "\(awayTeamLine1)\n\(awayTeamLine2)"
    }
}
