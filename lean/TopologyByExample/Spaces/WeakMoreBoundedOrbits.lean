/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreBoundedSquare
public import TopologyByExample.Spaces.WeakMoreOrbitTypes
public import TopologyByExample.Spaces.WeakMoreMixedWeakDimension

/-!
# Orbit count and dimension for the bounded sequence group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Cardinal

variable {I : Type} [Infinite I] {L : Set I}

theorem two_orbits (hl : L.Finite) :
    #(Quotient (homeoOrbitSetoid (Mixed Sequences L))) = 2 := by
  obtain ⟨x, hx⟩ := all_live_sizes (G := Sequences) hl 0
  obtain ⟨y, hy⟩ := all_live_sizes (G := Sequences) hl 1
  refine mk_eq_two_iff.mpr ⟨Quotient.mk _ x, Quotient.mk _ y, fun he ↦ ?_,
    eq_univ_of_forall fun q ↦ ?_⟩
  · have h := (orbit_iff hl x y).mp (Quotient.exact he)
    rw [hx, hy] at h
    obtain ⟨e⟩ := h
    obtain ⟨u, v, huv⟩ := exists_pair_ne (Fin 1 → Sequences)
    exact huv (e.symm.injective (Subsingleton.elim _ _))
  obtain ⟨z, rfl⟩ := Quotient.exists_rep q
  cases hz : (live z).ncard with
  | zero =>
    refine Or.inl (Quotient.sound ((orbit_iff hl z x).mpr ?_))
    rw [hx, hz]
    exact ⟨Homeomorph.refl _⟩
  | succ k =>
    refine Or.inr (Quotient.sound ((orbit_iff hl z y).mpr ?_))
    rw [hy, hz]
    exact ⟨(positivePower k).trans (positivePower 0).symm⟩

theorem sequences_not_weak : ¬ WeaklyInfiniteDimensionalSpace Sequences := by
  let g : (ℕ → unitInterval) → bounded := fun z ↦ ⟨fun i ↦ (z i : ℝ), 1, fun i ↦
    (abs_of_nonneg (z i).property.1).le.trans (z i).property.2⟩
  have hc : Continuous g := (continuous_pi fun i ↦
    continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _
  have hi : Function.Injective g := by
    intro x y h
    exact funext fun i ↦ Subtype.ext (congrArg (fun p : bounded ↦ p.val i) h)
  change ¬ WeaklyInfiniteDimensionalSpace bounded
  intro h
  exact PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (hc.isClosedEmbedding hi))

theorem sequences_dimensions :
    ¬ CountableDimensionalSpace (Mixed Sequences L) ∧
      ¬ WeaklyInfiniteDimensionalSpace (Mixed Sequences L) := by
  have hw : ¬ WeaklyInfiniteDimensionalSpace (Mixed Sequences L) := by
    intro h
    have := mixed_weak_dimension_iff.mp h 1
    exact sequences_not_weak (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (positivePower 0).symm.isClosedEmbedding)
  refine ⟨fun h ↦ ?_, hw⟩
  have := mixed_countable_dimensional_iff.mp h
  exact hw weak_of_countable_dimension

end TopologyByExample.WeakProduct.Switch
