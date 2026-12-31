/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FenceApex
public import TopologyByExample.Theorems.RimSeparation
import Mathlib.Tactic.TypeStar

/-!
# Separation on a product with a fence

Joining the initial edges at an isolated point makes every real function
constant. The countable closed sets lie on the opposite side, where they
can be separated by refining clopen sets in the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.FenceApex

open Point

variable (X : Type*) [TopologicalSpace X] {V : Type*} [TopologicalSpace V]

/-- A fence over each point of the base, with a shared isolated point. -/
abbrev Over (b : V) := Point (X × V) (univ ×ˢ {b})

variable {X} {base tip : V}

theorem isClosedEmbedding_rim (htip : IsClosed ({tip} : Set V)) :
    IsClosedEmbedding (fun x : X ↦ (old (x, tip) : Over X base)) := by
  have ht : IsClosedEmbedding (fun x : X ↦ (x, tip)) := by
    refine ⟨isEmbedding_prodMkLeft tip, ?_⟩
    have he : range (fun x : X ↦ (x, tip)) = Prod.snd ⁻¹' {tip} := by
      ext ⟨x, y⟩
      simp [eq_comm]
    rw [he]
    exact htip.preimage continuous_snd
  exact isClosedEmbedding_old.comp ht

theorem specializes_apex (x : X) : (apex : Over X base) ⤳ old (x, base) :=
  specializes_iff_forall_open.mpr fun _ ho ↦ ho.2 _ ⟨mem_univ _, rfl⟩

instance [StronglyConnectedSpace V] : StronglyConnectedSpace (Over X base) where
  apply_eq_apply f a b := by
    have h (z : Over X base) : f z = f apex := by
      rcases z with _ | ⟨x, y⟩
      · rfl
      let g : C(V, ℝ) :=
        ⟨fun u ↦ f (old (x, u)), f.continuous.comp
          (continuous_old.comp (continuous_const.prodMk continuous_id))⟩
      exact (StronglyConnectedSpace.apply_eq_apply g y base).trans
        (((specializes_apex x).map f.continuous).eq.symm)
    exact (h a).trans (h b).symm

/-- A closed countable set cannot extend along a fence, or contain the
apex since the apex specializes to the initial edge of every fence. -/
theorem countable_closed [Nonempty X] (hne : tip ≠ base)
    (honly : ∀ {S : Set V}, S.Countable → IsClosed S → S ⊆ {tip})
    {C : Set (Over X base)} (hc : C.Countable) (hd : IsClosed C) :
    C = (fun x : X ↦ old (x, tip)) '' ((fun x : X ↦ old (x, tip)) ⁻¹' C) := by
  have h (x : X) (y : V) (hy : old (x, y) ∈ C) : y = tip := by
    let g (u : V) : Over X base := old (x, u)
    have hi : Injective g := fun _ _ he ↦ congrArg Prod.snd (old.inj he)
    have hg : Continuous g := continuous_old.comp (continuous_const.prodMk continuous_id)
    exact honly (hc.preimage hi) (hd.preimage hg) hy
  refine Subset.antisymm ?_ (image_preimage_subset _ _)
  rintro (_ | ⟨x, y⟩) hy
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact (hne (h x base ((specializes_apex x).mem_closed hd hy)).symm).elim
  · obtain rfl := h x y hy
    exact ⟨x, hy, rfl⟩

/-- Separate a countable closed set on the rim from an arbitrary disjoint
closed set. The apex can always be assigned to the second open set. -/
theorem pseudonormal_over [Nonempty X] [ZeroDimensionalSpace X] [PseudonormalSpace X]
    (htip : IsClosed ({tip} : Set V))
    (honly : ∀ {S : Set V}, S.Countable → IsClosed S → S ⊆ {tip})
    (hshrink : ∀ U : Set V, IsOpen U → tip ∈ U →
      ∃ W : Set V, IsOpen W ∧ tip ∈ W ∧ closure W ⊆ U)
    {O : Set V} (hO : IsOpen O) (ht : tip ∈ O) (hb : base ∉ O) :
    PseudonormalSpace (Over X base) where
  out := by
    intro C D hC hc hd hcd
    let i (x : X) : Over X base := old (x, tip)
    have he : C = i '' (i ⁻¹' C) :=
      countable_closed (ne_of_mem_of_not_mem ht hb) honly hC hc
    let U := (old ⁻¹' Dᶜ) ∩ (univ ×ˢ O)
    have hu : IsOpen U :=
      (hd.isOpen_compl.preimage continuous_old).inter (isOpen_univ.prod hO)
    have h : (i ⁻¹' C) ×ˢ {tip} ⊆ U := by
      rintro ⟨x, y⟩ ⟨hx, hy⟩
      obtain rfl : y = tip := hy
      exact ⟨disjoint_left.mp hcd hx, mem_univ _, ht⟩
    have hi : IsClosedEmbedding i := isClosedEmbedding_rim htip
    obtain ⟨G, H, hg, hh, hs, ht, hdis⟩ := PseudonormalSpace.separatedNhds_slice
      hshrink (hC.preimage hi.injective) (hc.preimage hi.continuous) hu h
    have hgu : G ⊆ U := by
      intro z hz
      exact by_contra fun hn ↦ disjoint_left.mp hdis hz (ht hn)
    let A : Set (Over X base) := old '' G
    let B : Set (Over X base) := insert apex (old '' H)
    have hA : IsOpen A := by
      refine ⟨?_, ?_⟩
      · simpa only [A, preimage_image_eq _ isClosedEmbedding_old.injective] using hg
      · rintro ⟨x, y⟩ ⟨-, hy⟩ ⟨z, hz, hz'⟩
        obtain rfl : y = base := hy
        obtain rfl := Point.old.inj hz'
        exact (hb (hgu hz).2.2).elim
    have hB : IsOpen B := by
      refine ⟨?_, fun _ _ _ ↦ mem_insert _ _⟩
      have hpre : old ⁻¹' B = H := by ext; simp [B]
      rwa [hpre]
    refine ⟨A, B, hA, hB, he ▸ ?_, ?_, disjoint_left.mpr ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨(x, tip), hs ⟨hx, rfl⟩, rfl⟩
    · rintro (_ | z) hz
      · exact mem_insert _ _
      exact mem_insert_of_mem _ (mem_image_of_mem _ (ht fun hu' ↦ hu'.1 hz))
    · rintro _ ⟨z, hz, rfl⟩ h'
      have hz' : z ∈ H := by simpa [B] using h'
      exact disjoint_left.mp hdis hz hz'

end TopologyByExample.FenceApex
