/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DenseProjection.DenseFactor

/-!
# A normal separable ℝ-factorizable group of countable extent under CH

Use the Hajnal–Juhász construction with one generator per countable ordinal.
The subgroup is countably compact and noncompact. Its full initial projections
give ℝ-factorizability.

The construction of the subgroup is adapted from Webster's `StrongGroup` and `PerfectGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. The adapted code was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.DenseProjection

open TopologicalSpace

open FinallyDense GenericCube ArhangelskiiTkachenkoGroups2

theorem subgroup (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ G : AddSubgroup Cube, HFD (G : Set Cube) ∧ Full G := by
  have ha : Ample (univ : Set (Unit → ZMod 2)) := by
    refine ⟨univ_nonempty, ?_⟩
    simp only [mem_univ, true_and]
    decide
  obtain ⟨y, hy⟩ := exists_book hCH
  obtain ⟨x, hi, _, ht⟩ := exists_generic hCH ha.splits (fun ξ ν _ ↦ y ξ ν)
  refine ⟨(totalHom x).range, hfd_range fun w hw ↦ ht 1 w ⟨rfl, hw⟩, ?_⟩
  intro β u
  obtain ⟨ξ, hξ, he⟩ := hy β u
  refine ⟨_, ⟨Finsupp.single ξ (Pi.single () 1), rfl⟩, fun ν hν ↦ ?_⟩
  change total x (Finsupp.single ξ (Pi.single () 1)) ν = u ν
  rw [total_single, hi ξ ν (hν.le.trans hξ), he ν hν]

theorem extent {X : Type} [TopologicalSpace X] [h : HereditarilySeparableSpace X] :
    topExtent X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro _ ⟨D, _, hd, rfl⟩
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have : Countable D := separableSpace_iff_countable.mp (h.out D)
  exact mk_le_aleph0

/-- The CH half of the separable normal version of the countable extent question. -/
theorem op4957 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    NormalSeparableRFactorizableCountableExtentNonLindelofZFC := by
  obtain ⟨G, hG, hp⟩ := subgroup hCH
  have : HereditarilySeparableSpace G := hG.hereditarilySeparable
  have : CompletelyNormalSpace G := hG.completelyNormal
  have : CountablyCompactSpace G := hG.countablyCompact hp
  have : SeparableSpace G := CompactHausdorff.hereditarilySeparable_separable
  refine ⟨Multiplicative G, inferInstance, inferInstance, inferInstance, inferInstance,
    (inferInstance : NormalSpace G), (inferInstance : SeparableSpace G), factor hp,
    extent (X := G), fun hl ↦ ?_⟩
  have : LindelofSpace G := hl
  exact hG.not_compact hp LindelofSpace.compactSpace

end TopologyByExample.OpenProblems.Resolved.DenseProjection
