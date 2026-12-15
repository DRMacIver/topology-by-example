/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems

/-!
# Corson compact groups have weight and cardinality at most the continuum

A Corson compact space admitting a compatible topological group structure satisfies the countable
chain condition, since it carries a Haar measure. It is also Fréchet–Urysohn, hence countably
tight, and a compact Hausdorff countably tight space with the countable chain condition has
weight at most `𝔠`. A Corson compact space of weight at most `𝔠` has at most `𝔠` points.

## Main results

* `TopologyByExample.CorsonCompactGroups.weightAtMostContinuum`: a Corson compact space admitting
  a topological group structure has weight at most `𝔠`.
* `TopologyByExample.CorsonCompactGroups.mk_le_continuum`: such a space has at most `𝔠` points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CorsonCompactGroups

open CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X]
  [CorsonCompactSpace X]

/-- A Corson compact space admitting a topological group structure has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum X := by
  have := corsonCompact_compact (X := X)
  have := corsonCompact_t2 (X := X)
  have := corsonCompact_frechetUrysohn (X := X)
  have := sequential_countablyTight (X := X)
  exact compact_t2_countablyTight_ccc_weightAtMostContinuum compact_admitsGroup_implies_ccc

/-- A Corson compact space admitting a topological group structure has at most `𝔠` points. -/
theorem mk_le_continuum : Cardinal.mk X ≤ Cardinal.continuum := by
  have := weightAtMostContinuum (X := X)
  exact corsonCompact_weightAtMostContinuum_cardAtMostContinuum

end TopologyByExample.CorsonCompactGroups
