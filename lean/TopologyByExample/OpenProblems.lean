/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Conditional.MeasurableCardinal
public import TopologyByExample.OpenProblems.Conditional.Splits
public import TopologyByExample.OpenProblems.Conditional.UnderDiamond
public import TopologyByExample.OpenProblems.Conditional.UnderMartinsAxiom
public import TopologyByExample.OpenProblems.Links
public import TopologyByExample.OpenProblems.Solutions
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.FrontierMined.Admissions
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.PolishProfiles
public import TopologyByExample.OpenProblems.DomainProfiles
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

/-!
# Open Problems in Topology

Root import module for the formalized catalogue of open problems in pure topology and
project-frontier conjectures, paired with the ranked bibliographic metadata and source coverage
ledger under `notes/open-problems-survey/`.

The shared predicates, cardinal invariants, selection principles, function spaces, topological
group properties, continuum predicates, and dimension predicates live in
`TopologyByExample.OpenProblems.Definitions` and `TopologyByExample.OpenProblems.DefinitionsExt`.
The problem modules cover the core modules and the four-wave
sweep of the project's reference collection:

* **Core modules:** the study profiles, the `FrontierMined` subject modules, `SetTheoreticFlagship`,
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

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
