/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.AnticompactCoherent
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# Sequentially discrete spaces whose compact subsets are finite

A sequentially discrete space is `T₁`. If it is moreover countable, hereditarily Lindelöf,
scattered, radial, linearly ordered, perfectly normal or submetrizable, all its compact subsets
are finite, that is, the space is anticompact. An anticompact space is coherent and
well-filtered, and an anticompact `T₁` space is KC and has KC square. This answers the following
questions of the catalogue negatively, with no set-theoretic hypothesis.

* Countable spaces: TBE-OP-7450 (not anticompact), 7091 (not KC), 7306 (not KC square),
  7060 (not coherent), 7335 (not well-filtered).
* Hereditarily Lindelöf spaces: TBE-OP-8207 (not anticompact), 8467 (not KC), 8442 (not KC
  square), 8191 (not coherent), 8166 (not well-filtered).
* Scattered spaces: TBE-OP-8490 (not anticompact), 8270 (not KC), 8484 (not KC square),
  7875 (not coherent).
* Radial spaces: TBE-OP-8459 (not anticompact), 8454 (not KC), 8662 (not KC square),
  8365 (not coherent), 8333 (not well-filtered).
* Linearly ordered spaces: TBE-OP-8815 (not anticompact).
* Perfectly normal spaces: TBE-OP-9430 (not anticompact).
* Submetrizable spaces: TBE-OP-10116 (not anticompact).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact

open FrontierMined

/-! ### Countable spaces -/

/-- TBE-OP-7450. A countable sequentially discrete space is anticompact. -/
theorem disproved7450 : ¬ Curated100Frontier7450 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_countable

/-- TBE-OP-7091. A countable sequentially discrete space is KC. -/
theorem disproved7091 : ¬ Curated100Frontier7091 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-7306. A countable sequentially discrete space has KC square. -/
theorem disproved7306 : ¬ Curated100Frontier7306 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-7060. A countable sequentially discrete space is coherent. -/
theorem disproved7060 : ¬ Curated100Frontier7060 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-7335. A countable sequentially discrete space is well-filtered. -/
theorem disproved7335 : ¬ Curated100Frontier7335 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Hereditarily Lindelöf spaces -/

/-- TBE-OP-8207. A hereditarily Lindelöf sequentially discrete space is anticompact. -/
theorem disproved8207 : ¬ Curated100Frontier8207 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace

/-- TBE-OP-8467. A hereditarily Lindelöf sequentially discrete space is KC. -/
theorem disproved8467 : ¬ Curated100Frontier8467 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8442. A hereditarily Lindelöf sequentially discrete space has KC square. -/
theorem disproved8442 : ¬ Curated100Frontier8442 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-8191. A hereditarily Lindelöf sequentially discrete space is coherent. -/
theorem disproved8191 : ¬ Curated100Frontier8191 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-8166. A hereditarily Lindelöf sequentially discrete space is well-filtered. -/
theorem disproved8166 : ¬ Curated100Frontier8166 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Scattered spaces -/

/-- TBE-OP-8490. A scattered sequentially discrete space is anticompact. -/
theorem disproved8490 : ¬ Curated100Frontier8490 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace

/-- TBE-OP-8270. A scattered sequentially discrete space is KC. -/
theorem disproved8270 : ¬ Curated100Frontier8270 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8484. A scattered sequentially discrete space has KC square. -/
theorem disproved8484 : ¬ Curated100Frontier8484 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-7875. A scattered sequentially discrete space is coherent. -/
theorem disproved7875 : ¬ Curated100Frontier7875 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-! ### Radial spaces -/

/-- TBE-OP-8459. A radial sequentially discrete space is anticompact. -/
theorem disproved8459 : ¬ Curated100Frontier8459 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace

/-- TBE-OP-8454. A radial sequentially discrete space is KC. -/
theorem disproved8454 : ¬ Curated100Frontier8454 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8662. A radial sequentially discrete space has KC square. -/
theorem disproved8662 : ¬ Curated100Frontier8662 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-8365. A radial sequentially discrete space is coherent. -/
theorem disproved8365 : ¬ Curated100Frontier8365 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-8333. A radial sequentially discrete space is well-filtered. -/
theorem disproved8333 : ¬ Curated100Frontier8333 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Linearly ordered, perfectly normal and submetrizable spaces -/

/-- TBE-OP-8815. A sequentially discrete linearly ordered space is anticompact. -/
theorem disproved8815 : ¬ Curated100Frontier8815 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_orderTopology

/-- TBE-OP-9430. A perfectly normal sequentially discrete space is anticompact. -/
theorem disproved9430 : ¬ Curated100Frontier9430 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_perfectlyNormalSpace

/-- TBE-OP-10116. A submetrizable sequentially discrete space is anticompact. -/
theorem disproved10116 : ¬ Curated100Frontier10116 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
