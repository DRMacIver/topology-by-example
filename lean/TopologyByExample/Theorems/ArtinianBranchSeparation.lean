/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranches
public import TopologyByExample.Theorems.ArtinianAttachmentMarks
import TopologyByExample.Theorems.LeafBundle025
import Mathlib.Tactic.TypeStar

/-!
# Separation in spaces with branches

Any nonempty closed subset of a branch shares a generalisation with
the corresponding mark. For products marked at the generic level of a
closed vertical line, a nonempty closed subset of this line likewise
shares the joining point with the whole attached branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Branches

variable {X ι T : Type*} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

/-- With no closed points, collectionwise Hausdorffness is automatic. -/
theorem collectionwise (hx : ¬HasClosedPoint X) (ht : ¬HasClosedPoint T) :
    CollectionwiseHausdorffSpace (Branches a T) :=
  collectionwiseHausdorff_of_no_closed_point (no_closed hx ht)

omit [TopologicalSpace X] [TopologicalSpace T] in
private theorem disjoint (i : ι) : Disjoint (range (old : X → Branches a T)) (range (tip i)) := by
  rw [disjoint_left]
  rintro _ ⟨x, rfl⟩ ⟨t, he⟩
  cases he

/-- The original space and any nonempty branch cannot be separated. -/
theorem not_normal [Nonempty ι] [Nonempty T] : ¬NormalSpace (Branches a T) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨U, V, hu, hv, hf, hg, he⟩ := normal_separation
    (old_closed (a := a) (T := T)).isClosed_range (tip_closed i).isClosed_range (disjoint i)
  exact disjoint_left.mp he ((to_mark i).mem_open hu (hf (mem_range_self _)))
    ((to_tip i (Classical.arbitrary T)).mem_open hv (hg (mem_range_self _)))

/-- In an extremally disconnected extension each mark has open singleton. -/
theorem isolated_mark [AlexandrovDiscrete X] [T0Space X]
    [ExtremallyDisconnected (Branches a T)] (i : ι) : IsOpen ({a i} : Set X) := by
  have hl := ExtremallyDisconnected.open_closure _ (open_joint (a := a) (T := T) i)
  apply isOpen_iff_forall_specializes.mpr
  rintro x _ hx rfl
  have hs : (joint i : Branches a T) ⤳ old x :=
    specializes_iff_mem_closure.mpr ((hx.map old_closed.continuous).mem_open hl
      (specializes_iff_mem_closure.mp (to_mark i)))
  exact (hx.antisymm (hs.map continuous_project)).eq

variable {F Y : Type*} [TopologicalSpace F] [TopologicalSpace Y]
open ChainAttachment (mark)

/-- A mark above a closed point in a nontrivial preconnected factor precludes
extremal disconnectedness. -/
theorem not_extremal [Nonempty (closedPoints F)] [Nontrivial F] [PreconnectedSpace F]
    [AlexandrovDiscrete F] [T0Space F] [AlexandrovDiscrete Y] [T0Space Y] (b : Y) :
    ¬ExtremallyDisconnected (Branches (mark (F := F) b) T) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty (closedPoints F)›
  have ho := isolated_mark (a := mark b) (T := T) i
  have hi : IsOpen ({i.val} : Set F) := by
    rw [show ({i.val} : Set F) = (fun x ↦ (x, b)) ⁻¹' {mark b i} by ext; simp [mark]]
    exact ho.preimage (continuous_id.prodMk continuous_const)
  have hc : IsClosed ({i.val} : Set F) := i.property
  obtain ⟨x, hx⟩ := exists_ne i.val
  obtain ⟨z, _, hz, hn⟩ := isPreconnected_univ _ _ hi hc.isOpen_compl
    (by rw [union_compl_self]) ⟨_, mem_univ _, mem_singleton _⟩ ⟨x, mem_univ _, hx⟩
  exact hn hz

private theorem no_small {b : Y}
    (hy : ∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable)
    (ht : ∀ K : Set T, IsClosed K → K.Nonempty → ¬K.Countable)
    {D : Set (Branches (mark (F := F) b) T)} (hc : D.Countable) (hd : IsClosed D) :
    D = ∅ := by
  have h (x : F × Y) (hx : old x ∈ D) : False := by
    let f : Y → Branches (mark (F := F) b) T := fun y ↦ old (x.1, y)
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

/-- Pseudonormality is equivalent to absence of nonempty countable closed
sets on both the marked lines and the branches. -/
theorem pseudo_iff [Nonempty (closedPoints F)] [Nonempty T] {b : Y} (hb : ∀ y, b ⤳ y) :
    PseudonormalSpace (Branches (mark (F := F) b) T) ↔
      (∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable) ∧
      (∀ K : Set T, IsClosed K → K.Nonempty → ¬K.Countable) := by
  constructor
  · intro h
    obtain ⟨i⟩ := ‹Nonempty (closedPoints F)›
    have he := disjoint (a := mark b) (T := T) i
    constructor
    · rintro K hk ⟨y, hy⟩ hc
      let D := ({i.val} : Set F) ×ˢ K
      have hd : IsClosed D := IsClosed.prod i.property hk
      have hf : D.Countable := (countable_singleton i.val).prod hc
      obtain ⟨U, V, hu, hv, hf, hg, hdis⟩ := h.out (hf.image old)
        (old_closed.isClosedMap _ hd) (tip_closed i).isClosed_range
        (he.mono_left (image_subset_range _ _))
      have hs : mark b i ⤳ (i.val, y) := specializes_prod.mpr ⟨specializes_rfl, hb _⟩
      have hm : (i.val, y) ∈ D := ⟨mem_singleton _, hy⟩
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

end TopologyByExample.Branches
