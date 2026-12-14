/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.Submetrizable

/-!
# Compact groups and extremally disconnected submetrizable spaces

A compact space admitting a compatible topological group structure carries a Haar measure, which
is positive on nonempty open sets, so it satisfies the countable chain condition. A Corson compact
space is compact, Hausdorff and Fréchet–Urysohn, hence countably tight; a compact Hausdorff
countably tight space with the countable chain condition has weight at most `𝔠`, and a Corson
compact space of weight at most `𝔠` has at most `𝔠` points. This answers TBE-OP-8585, 7227,
7224 and 7460 negatively.

An extremally disconnected Hausdorff space is sequentially discrete, and a sequentially discrete
submetrizable space is anticompact. This answers TBE-OP-10448 negatively.

None of these uses a set-theoretic hypothesis beyond ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.Misc

open FrontierMined CompactHausdorff

/-! ### Compact groups -/

/-- TBE-OP-8585. A compact space admitting a topological group structure satisfies the countable
chain condition. -/
theorem disproved8585 : ¬ Curated100Frontier8585 := by
  rintro ⟨X, _, _, _, h⟩
  exact h compact_admitsGroup_implies_ccc

/-- TBE-OP-7227. A Corson compact space admitting a topological group structure satisfies the
countable chain condition. -/
theorem disproved7227 : ¬ Curated100Frontier7227 := by
  rintro ⟨X, _, _, _, h⟩
  have := corsonCompact_compact (X := X)
  exact h compact_admitsGroup_implies_ccc

/-- A Corson compact space admitting a topological group structure has weight at most `𝔠`. -/
private theorem weightAtMostContinuum {X : Type} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [CorsonCompactSpace X] : WeightAtMostContinuum X := by
  have := corsonCompact_compact (X := X)
  have := corsonCompact_t2 (X := X)
  have := corsonCompact_frechetUrysohn (X := X)
  have := sequential_countablyTight (X := X)
  exact compact_t2_countablyTight_ccc_weightAtMostContinuum compact_admitsGroup_implies_ccc

/-- TBE-OP-7224. A Corson compact space admitting a topological group structure has weight at
most `𝔠`. -/
theorem disproved7224 : ¬ Curated100Frontier7224 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum

/-- TBE-OP-7460. A Corson compact space admitting a topological group structure has at most
`2 ^ 𝔠` points. -/
theorem disproved7460 : ¬ Curated100Frontier7460 := by
  rintro ⟨X, _, _, _, h⟩
  have := weightAtMostContinuum (X := X)
  exact h (cardinalityAtMostContinuum_le_two_to_c
    corsonCompact_weightAtMostContinuum_cardAtMostContinuum)

/-! ### Extremally disconnected submetrizable spaces -/

/-- TBE-OP-10448. An extremally disconnected submetrizable space is anticompact. -/
theorem disproved10448 : ¬ Curated100Frontier10448 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.Misc
