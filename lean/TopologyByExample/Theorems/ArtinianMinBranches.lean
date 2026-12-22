/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinDimension
public import TopologyByExample.Theorems.ArtinianBranchProduct
import TopologyByExample.Theorems.ArtinianMarkedCaps
import Mathlib.Tactic.TypeStar

/-!
# Unbounded branches at several marks on each closed vertical line

Every nonempty closed set in the second factor contains a specialisation
of each minimum, by ultraconnectedness. This suffices for the obstruction
to pseudonormality. The branch action preserves control at every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MultiMarks

open Branches
open MarkedFibres.InfiniteBase (Controlled IsolatedCuts)

variable {F Y T : Type*} [TopologicalSpace F] [TopologicalSpace Y] [TopologicalSpace T]

private theorem no_small (hy : ∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable)
    (ht : ∀ K : Set T, IsClosed K → K.Nonempty → ¬K.Countable)
    {D : Set (Branches (point (F := F) (Y := Y)) T)} (hc : D.Countable) (hd : IsClosed D) :
    D = ∅ := by
  have h (x : F × Y) (hx : old x ∈ D) : False := by
    let f : Y → Branches (point (F := F)) T := fun y ↦ old (x.1, y)
    have hi : Function.Injective f := fun _ _ he ↦ congrArg Prod.snd (old.inj he)
    exact hy (f ⁻¹' D)
      (hd.preimage (old_closed.continuous.comp (continuous_const.prodMk continuous_id)))
      ⟨x.2, hx⟩ (hc.preimage hi)
  by_contra hn
  obtain ⟨x | i | ⟨i, t⟩, hx⟩ := ne_empty_iff_nonempty.mp hn
  · exact h _ hx
  · exact h _ ((to_mark i).mem_closed hd hx)
  exact ht (tip i ⁻¹' D) (hd.preimage (tip_closed i).continuous)
    ⟨t, hx⟩ (hc.preimage (tip_closed i).injective)

/-- A branch at a mark on an ultraconnected vertical line obstructs
pseudonormality if either the branch or that line has a nonempty countable
closed subset. -/
theorem pseudo_iff [Nonempty (Indices F Y)] [Nonempty T] [UltraconnectedSpace Y] :
    PseudonormalSpace (Branches (point (F := F) (Y := Y)) T) ↔
      (∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable) ∧
      (∀ K : Set T, IsClosed K → K.Nonempty → ¬K.Countable) := by
  constructor
  · intro h
    obtain ⟨i⟩ := ‹Nonempty (Indices F Y)›
    have he : Disjoint (range (old : F × Y → Branches point T)) (range (tip i)) := by
      rw [disjoint_left]
      rintro _ ⟨x, rfl⟩ ⟨t, he⟩
      cases he
    constructor
    · rintro K hk ⟨y, hy⟩ hc
      let D := ({i.1.val} : Set F) ×ˢ K
      have hd : IsClosed D := IsClosed.prod i.1.property hk
      have hf : D.Countable := (countable_singleton i.1.val).prod hc
      obtain ⟨U, V, hu, hv, hf, hg, hdis⟩ := h.out (hf.image old)
        (old_closed.isClosedMap _ hd) (tip_closed i).isClosed_range
        (he.mono_left (image_subset_range _ _))
      obtain ⟨z, hz, ht⟩ := ultraconnectedSpace_iff_exists_specializes.mp
        (inferInstance : UltraconnectedSpace Y) i.2.val y
      have hs : point i ⤳ (i.1.val, z) := specializes_prod.mpr ⟨specializes_rfl, hz⟩
      have hm : (i.1.val, z) ∈ D := ⟨mem_singleton _, ht.mem_closed hk hy⟩
      exact disjoint_left.mp hdis
        (((to_mark i).trans (hs.map old_closed.continuous)).mem_open hu
          (hf (mem_image_of_mem _ hm)))
        ((to_tip i (Classical.arbitrary T)).mem_open hv (hg (mem_range_self _)))
    rintro K hk ⟨t, ht⟩ hc
    obtain ⟨U, V, hu, hv, hf, hg, hdis⟩ := h.out (hc.image (tip i))
      ((tip_closed i).isClosedMap _ hk) old_closed.isClosed_range
      (he.symm.mono_left (image_subset_range _ _))
    exact disjoint_left.mp hdis
      ((to_tip i t).mem_open hu (hf (mem_image_of_mem _ ht)))
      ((to_mark i).mem_open hv (hg (mem_range_self _)))
  rintro ⟨hy, ht⟩
  constructor
  intro D E hc hd _ _
  rw [no_small hy ht hc hd]
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩

variable {X ι : Type*} [TopologicalSpace X] {a : ι → X}

/-- Control is inherited by a branch whenever its stabiliser is determined
by its mark. -/
theorem controlled_branches [Finite ι] [ArtinianSpace X] [T0Space X]
    [ArtinianSpace T] [T0Space T] [HereditarilyConnectedSpace T] (h : PreservesOld a T)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (hx : Controlled (univ : Set X)) : Controlled (univ : Set (Branches a T)) := by
  obtain ⟨G, hf⟩ := actions h ha hp
  intro z _
  obtain ⟨x, hm, he⟩ := hx (project z) (mem_univ _)
  have hi : old ⁻¹' ({old x} : Set (Branches a T)) = {x} := by ext; simp
  refine ⟨old x, ⟨fun h' ↦ hm.1 (hi ▸ h'.preimage old_closed.continuous),
    fun h' ↦ hm.2 (hi ▸ h'.preimage old_closed.continuous)⟩, fun e h' ↦ ?_⟩
  obtain ⟨f, rfl⟩ := G.surjective e
  exact (hf f z).mpr (he f ((hf f (old x)).mp h'))

end TopologyByExample.MultiMarks
