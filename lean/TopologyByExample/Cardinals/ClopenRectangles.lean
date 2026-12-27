/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiscreteQuotients
public import TopologyByExample.Cardinals.KNetworkWeight
import Mathlib.Tactic.TypeStar

/-!
# Clopen rectangles in products

When the second factor is compact, a clopen set defines a locally
constant map into its clopen algebra. This yields an exact product
formula when locally constant maps on the first factor have finite range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set TopologicalSpace Function

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compactness makes the sections of a clopen set locally constant. -/
theorem locallyConstant_sections [CompactSpace Y] {W : Set (X × Y)} (hw : IsClopen W) :
    IsLocallyConstant (fun x : X ↦ (Prod.mk x) ⁻¹' W) := by
  refine (IsLocallyConstant.iff_exists_open _).mpr fun x ↦ ?_
  let f (p : X × Y) := (x, p.2)
  have hc : Continuous f := continuous_const.prodMk continuous_snd
  let O := (W ∩ f ⁻¹' W) ∪ (Wᶜ ∩ f ⁻¹' Wᶜ)
  have ho : IsOpen O := (hw.isOpen.inter (hw.isOpen.preimage hc)).union
    (hw.compl.isOpen.inter (hw.compl.isOpen.preimage hc))
  have he : {x} ×ˢ (univ : Set Y) ⊆ O := by
    rintro ⟨a, y⟩ ⟨(rfl : a = x), _⟩
    by_cases hm : (a, y) ∈ W
    · exact Or.inl ⟨hm, hm⟩
    · exact Or.inr ⟨hm, hm⟩
  obtain ⟨U, V, hu, _, hx, hv, hs⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ ho he
  refine ⟨U, hu, hx (mem_singleton _), fun z hz ↦ ?_⟩
  ext y
  rcases hs (show (z, y) ∈ U ×ˢ V from ⟨hz, hv trivial⟩) with h | h
  · exact iff_of_true h.1 h.2
  · exact iff_of_false h.1 h.2

/-- The family of rectangles with both sides clopen. -/
def clopenRectangles (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    Set (Set (X × Y)) :=
  Set.range (fun p : {U : Set X | IsClopen U} × {V : Set Y | IsClopen V} ↦ p.1.val ×ˢ p.2.val)

/-- A compact second factor and finite-valued locally constant maps on the
first suffice for every clopen set to be a finite union of clopen rectangles. -/
theorem clopen_subset_finiteUnions [CompactSpace Y]
    (h : ∀ f : X → Set Y, IsLocallyConstant f → (range f).Finite) :
    {W : Set (X × Y) | IsClopen W} ⊆ finiteUnions (clopenRectangles X Y) := by
  intro W hw
  change IsClopen W at hw
  let f (x : X) := (Prod.mk x) ⁻¹' W
  have hf : IsLocallyConstant f := locallyConstant_sections hw
  let R (V : Set Y) := {x | f x = V} ×ˢ V
  refine ⟨R '' range f, ?_, (h f hf).image R, ?_⟩
  · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact ⟨(⟨_, hf.isClopen_fiber (f x)⟩,
      ⟨_, hw.preimage (continuous_const.prodMk continuous_id)⟩), rfl⟩
  ext ⟨x, y⟩
  constructor
  · intro hm
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem R (mem_range_self x), rfl, hm⟩
  · intro hm
    obtain ⟨_, ⟨V, _, rfl⟩, hx, hy⟩ := mem_sUnion.mp hm
    rw [← show f x = V from hx] at hy
    exact hy

/-- Counting finite unions of clopen rectangles gives the maximum estimate. -/
theorem clopenCount_prod_le_of_sections [CompactSpace Y]
    (h : ∀ f : X → Set Y, IsLocallyConstant f → (range f).Finite) :
    clopenCount (X × Y) ≤ max (clopenCount X) (clopenCount Y) := by
  have hk := (aleph0_le_clopenCount X).trans (le_max_left _ (clopenCount Y))
  refine max_le hk ((mk_le_mk_of_subset (clopen_subset_finiteUnions h)).trans
    (mk_finiteUnions_le hk (mk_range_le.trans ?_)))
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ((le_max_right _ _).trans (le_max_left _ _))
    ((le_max_right _ _).trans (le_max_right _ _))).trans_eq (Cardinal.mul_eq_self hk)

/-- A product of nonempty compact spaces has clopen count the maximum of the two counts. -/
theorem clopenCount_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y] :
    clopenCount (X × Y) = max (clopenCount X) (clopenCount Y) := by
  refine le_antisymm (clopenCount_prod_le_of_sections fun _ h ↦ h.range_finite) (max_le ?_ ?_)
  · exact clopenCount_le_of_surjective continuous_fst
      fun x ↦ ⟨(x, Classical.arbitrary Y), rfl⟩
  · exact clopenCount_le_of_surjective continuous_snd
      fun y ↦ ⟨(Classical.arbitrary X, y), rfl⟩

/-- A compact factor preserves countability of the clopen algebra when
both factors have countably many clopen sets. -/
theorem countable_clopens_prod [CompactSpace Y] [hx : CountablyManyClopenSets X]
    [hy : CountablyManyClopenSets Y] : CountablyManyClopenSets (X × Y) := by
  apply clopenCount_eq_aleph0_iff.mp
  apply le_antisymm _ (aleph0_le_clopenCount _)
  exact (clopenCount_prod_le_of_sections fun _ hf ↦ CountablyManyClopenSets.finite_range hf).trans
    (max_le (clopenCount_eq_aleph0_iff.mpr hx).le (clopenCount_eq_aleph0_iff.mpr hy).le)

end TopologyByExample.Cardinals
