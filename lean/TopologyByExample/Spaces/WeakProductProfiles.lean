/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductLines
public import TopologyByExample.Theorems.WeakProductDensity
public import TopologyByExample.Theorems.WeakProductMeagre
public import TopologyByExample.Theorems.WeakProductBoolean
public import TopologyByExample.Theorems.WeakProductSize

/-!
# Size and category of mixed weak powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G]

theorem chain [SeparableSpace G] : ∀ S : Set (Set (Mixed G L)),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable := ccc

omit [TopologicalSpace G] in
theorem nontrivial [Nonempty I] [Nontrivial G] : Nontrivial (Mixed G L) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact (line_injective i).nontrivial

section

variable [Infinite I]

theorem crowded : ¬ HasIsolatedPoint (Mixed G L) := no_isolated

theorem nowhere [T2Space G] : NowhereLocallyCompactSpace (Mixed G L) := nowhere_locally_compact

theorem first_category [T1Space G] : ¬ ¬ IsMeagre (univ : Set (Mixed G L)) :=
  not_not.mpr meagre

end

section

variable [Uncountable I]

theorem no_gdelta_points : ¬ ∀ x : Mixed G L, IsGδ ({x} : Set (Mixed G L)) :=
  fun h ↦ no_gdelta _ (h (centre G L))

theorem nonseparable [T1Space G] : ¬ SeparableSpace (Mixed G L) := not_separable

theorem not_hereditarily_normal [T1Space G] :
    ¬ CompletelyNormalSpace (Mixed G L) := not_completely_normal

end

end Switch

end TopologyByExample.WeakProduct
