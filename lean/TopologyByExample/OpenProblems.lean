/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Solutions.CompactCondensationGroup
public import TopologyByExample.OpenProblems.Solutions.FortissimoRestrictionNotNormal
public import TopologyByExample.OpenProblems.Solutions.FubiniIdealPPoints
public import TopologyByExample.OpenProblems.Solutions.MysiorCantorBendixson

/-!
# Open Problems in Topology

Root import module for the formalized catalogue of 4,830 open problems in pure topology and
project-frontier conjectures, paired with the ranked bibliographic metadata and source coverage
ledger under `notes/open-problems-survey/`.

The shared predicates, cardinal invariants, selection principles, function spaces, topological
group properties, continuum predicates, and dimension predicates live in
`TopologyByExample.OpenProblems.Definitions` and `TopologyByExample.OpenProblems.DefinitionsExt`.
The 33 problem modules cover both the ten core thematic modules and the exhaustive four-wave
sweep of the project's reference collection:

* **Core thematic modules (10):** `FrontierMined`, `SetTheoreticFlagship`,
  `BetaNatAndUltrafilters`, `SelectionAndReals`, `CompactaAndHomogeneity`, `GeneralAndOrdered`,
  `CpTheoryAndFunctionSpaces`, `TopologicalGroups`, `ContinuaAndDimension`, and
  `CardinalInvariantsAndPartitions`.
* **Wave 1 — *Open Problems in Topology* I & II (7):** `Opit1SetTheoretic`,
  `Opit1GeneralContinuaAlgCp`, `Opit1MobiOrderedCpMauldin`, `Opit2Ch01To17`, `Opit2Ch18To37`,
  `Opit2Ch38To55`, and `Opit2Ch57To70`.
* **Wave 2 — Pearl (2003), QAGT Part Q, SPM Bulletins & ArXiv Surveys (6):**
  `PearlTopologyProceedings1`, `PearlTopologyProceedings2`, `QagtPartQ1`, `QagtPartQ2`,
  `QagtPartQ3`, and `SpmAndArxivSurveys`.
* **Wave 3 — Continua, $C_p$-Theory, Topological Groups & Set-Theoretic Monographs (6):**
  `HoustonAndNadlerContinua`, `TkachukCpOpenProblems`, `TkachukCpVol4`,
  `ArhangelskiiTkachenkoGroups1`, `ArhangelskiiTkachenkoGroups2`, and
  `PorterWoodsMonkSetTheory`.
* **Wave 4 — *Recent Progress* II & III, *Encyclopedia*, *Handbook* & Descriptive Topology (4):**
  `RecentProgress2`, `RecentProgress3Part1`, `RecentProgress3Part2`, and
  `EncyclopediaAndHandbook`.

Some proofs settling catalogue entries are in `TopologyByExample.OpenProblems.Solutions.*`
(others are in the files of the spaces concerned); every settled entry is recorded in
`data/open-problems/solutions.yaml`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
