/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Theorems.CountableChainSpaces
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# Real cuts in Alexandrov chains

An embedded rational chain yields a continuum of open upper sets.
A homogeneous chain contains such a copy if its topology is not Scott.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Order TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A rational suborder contributes continuum many cuts to an upper-set topology. -/
theorem continuum_le_openSetCount_of_rat [LinearOrder X]
    (hX : ∀ U : Set X, IsOpen U ↔ IsUpperSet U) (f : ℚ ↪o X) :
    𝔠 ≤ openSetCount X := by
  let cut (r : ℝ) : Opens X := ⟨{x | ∃ q : ℚ, r < q ∧ f q ≤ x},
    (hX _).mpr fun _ _ hxy ⟨q, hr, hx⟩ ↦ ⟨q, hr, hx.trans hxy⟩⟩
  have hcut : StrictAnti cut := by
    intro r s hrs
    refine lt_of_le_not_ge (fun _ ⟨q, hs, hq⟩ ↦ ⟨q, hrs.trans hs, hq⟩) ?_
    intro h
    obtain ⟨q, hr, hs⟩ := exists_rat_btwn hrs
    obtain ⟨p, hp, hpq⟩ := h (show f q ∈ cut r from ⟨q, hr, le_rfl⟩)
    exact hs.not_gt (hp.trans_le (Rat.cast_le.mpr (f.le_iff_le.mp hpq)))
  suffices 𝔠 ≤ #(Opens X) from this.trans (le_max_right _ _)
  simpa [mk_real] using lift_mk_le_lift_mk_of_injective hcut.injective

variable [HereditarilyConnectedSpace X] [T0Space X] [AlexandrovDiscrete X] [HomogeneousSpace X]

/-- Homogeneity transports an immediate predecessor to any given point. If there is a
nonleast point without one, the order is dense. -/
theorem continuum_le_openSetCount_of_not_scott (hn : ¬ ScottTopologySpace X) :
    𝔠 ≤ openSetCount X := by
  obtain ⟨_, hX, -⟩ := ChainSpace.exists_linearOrder X
  rw [ChainSpace.scottTopologySpace_iff hX] at hn
  push Not at hn
  obtain ⟨x, hx, h⟩ := hn
  obtain ⟨y, hy⟩ := not_isMin_iff.mp hx
  have : Nontrivial X := ⟨y, x, hy.ne⟩
  have : DenselyOrdered X := by
    constructor
    intro a b hab
    apply (not_covBy_iff hab).mp
    intro he
    obtain ⟨k, hk⟩ := HomogeneousSpace.out b x
    obtain ⟨g, hg⟩ := ChainSpace.exists_iso hX k
    exact h (g a) (by rw [← hk, ← hg]; exact (apply_covBy_apply_iff g).mpr he)
  obtain ⟨f⟩ := embedding_from_countable_to_dense ℚ X
  exact continuum_le_openSetCount_of_rat hX f

/-- A homogeneous Alexandrov chain with countably many opens has the Scott topology. -/
theorem scott_of_countablyManyOpenSets [h : CountablyManyOpenSets X] : ScottTopologySpace X := by
  by_contra hn
  exact aleph0_lt_continuum.not_ge ((continuum_le_openSetCount_of_not_scott hn).trans_eq
    (openSetCount_eq_aleph0_iff.mpr h))

end TopologyByExample.Cardinals
