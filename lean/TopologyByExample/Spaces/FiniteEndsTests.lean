/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteEnds
public import TopologyByExample.Theorems.FanTightClosures
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.FanTightClosures

/-!
# Convergence in spaces with finitely many added points

The traces converging to each added point form the orthogonal of its
ideal. Containment of this orthogonal in the other ideals suffices for
closedness of all convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteEnds

variable {ι : Type} (I : ι → IdealPoint.System ℕ)

open Alpha

/-- Polar traces are exactly the sets of isolated points converging to the tip. -/
theorem image_converges {i : ι} {A : Set ℕ} (ha : polar (I i) A) :
    Converges (tip I i) (point I '' A) := by
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  refine ((ha _ ((isOpen_iff I _).mp ho i hx)).image (point I)).subset ?_
  rintro _ ⟨⟨n, hn, rfl⟩, hm⟩
  exact ⟨n, ⟨hn, fun hv' ↦ hm (hv hv')⟩, rfl⟩

/-- Conversely take the trace on the isolated points. -/
theorem polar_of_converges {i : ι} {A : Set (Space I)} (ha : Converges (tip I i) A) :
    polar (I i) (point I ⁻¹' A) := by
  intro B hb
  refine ((ha _ ((basic I i hb).mem_nhds (mem_insert _ _))).preimage
    (point_injective I).injOn).subset ?_
  intro n hn
  refine ⟨hn.1, ?_⟩
  rintro (he | ⟨m, hm, he⟩)
  · exact point_ne_tip I n i he
  exact hm ((point_injective I he).symm ▸ hn.2)

/-- It suffices to find infinite polar subsets of the positive sets. -/
theorem frechet (h : ∀ i A, ¬(I i).Small A → ∃ B ⊆ A, B.Infinite ∧ polar (I i) B) :
    FrechetUrysohnSpace (Space I) := by
  constructor
  intro A x hx
  by_cases hm : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hm, tendsto_const_nhds⟩
  cases x with
  | inl n =>
    obtain ⟨_, rfl, hy⟩ := mem_closure_iff.mp hx _ (isOpen_point I n) (mem_singleton _)
    exact (hm hy).elim
  | inr i =>
    obtain ⟨B, hb, hi, hp⟩ := h i _ ((adheres I hm).mp hx)
    obtain ⟨u, -, hu, ht⟩ := Alpha.tendsto_of_infinite (image_converges I hp)
      (hi.image (point_injective I).injOn)
    exact ⟨u, fun n ↦ image_subset_iff.mpr hb (hu n), ht⟩

/-- A polar trace at one point is negligible at every other point. -/
theorem closed_sequences
    (h : ∀ i j, i ≠ j → ∀ A, polar (I i) A → (I j).Small A) :
    FanTightness.ClosedSequences (Space I) := by
  intro u x ht
  have hc : Converges x (range u) := by
    intro U hu
    obtain ⟨N, hn⟩ := eventually_atTop.mp (ht hu)
    refine ((finite_Iio N).image u).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hh⟩
    exact ⟨n, lt_of_not_ge fun he ↦ hh (hn n he), rfl⟩
  cases x with
  | inl n =>
    have hfin := hc _ ((isOpen_point I n).mem_nhds (mem_singleton _))
    refine ((hfin.insert (point I n)).subset ?_).isClosed
    intro z hz
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hz.resolve_left hn, hn⟩
  | inr i =>
    rw [← isOpen_compl_iff, isOpen_iff]
    intro j hj
    have hne : i ≠ j := fun he ↦ hj (.inl (congrArg (tip I) he.symm))
    apply (I j).mono _ (h i j hne _ (polar_of_converges I hc))
    intro n hn
    exact (not_not.mp hn).resolve_left (point_ne_tip I n i)

/-- The same test gives unique sequential limits. -/
theorem unique (h : ∀ i j, i ≠ j → ∀ A, polar (I i) A → (I j).Small A) :
    UniqueSequentialLimitsSpace (Space I) :=
  ⟨fun hu hv ↦ FanTightness.ClosedSequences.eq_cluster
    (closed_sequences I h) hv hu.mapClusterPt⟩

end TopologyByExample.FiniteEnds
