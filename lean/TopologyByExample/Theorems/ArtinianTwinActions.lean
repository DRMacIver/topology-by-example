/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranchActions
import all TopologyByExample.Theorems.ArtinianBranchActions
import TopologyByExample.Theorems.ArtinianUnitFixed

/-!
# Symmetries of repeated rigid branches

All the rigid branches meet a single invariant point. The old compact part is
intrinsic since every specialisation there has a closed specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

variable {X ι T : Type u} [TopologicalSpace X] [TopologicalSpace T] {a : ι → X}

/-- Homogeneous relabelling of repeated rigid branches fixes the coordinates
inside each copy. -/
theorem rigid_tip [RigidSpace T] (h : PreservesOld a T)
    (e : Branches a T ≃ₜ Branches a T) {i j : ι} (he : e (joint i) = joint j) (t : T) :
    e (tip i t) = tip j t := by
  choose f hf using moves_tip h e he
  choose g hg using moves_tip h e.symm (e.symm_apply_eq.mpr he.symm)
  have hu {l k : ι} (d : Branches a T ≃ₜ Branches a T) (u : T → T)
      (hd : ∀ z, d (tip l z) = tip k (u z)) : Continuous u := by
    rw [(tip_closed (a := a) k).isEmbedding.continuous_iff,
      show tip k ∘ u = d ∘ tip l from funext fun z ↦ (hd z).symm]
    exact d.continuous.comp (tip_closed l).continuous
  let d : T ≃ₜ T :=
    { toFun := f
      invFun := g
      left_inv := fun z ↦ (tip_closed (a := a) i).injective
        (by rw [← hg, ← hf, e.symm_apply_apply])
      right_inv := fun z ↦ (tip_closed (a := a) j).injective
        (by rw [← hf, ← hg, e.apply_symm_apply])
      continuous_toFun := hu e f hf
      continuous_invFun := hu e.symm g hg }
  exact (hf t).trans (congrArg (tip j) (DFunLike.congr_fun (RigidSpace.out d) t))

/-- No point on the unbounded portion of a branch has a closed specialisation. -/
theorem no_closed_tip (ht : ¬HasClosedPoint T) {i : ι} {t : T} {z : Branches a T}
    (hs : tip i t ⤳ z) (hc : IsClosed ({z} : Set (Branches a T))) : False := by
  obtain ⟨u, rfl⟩ := hs.mem_closed (tip_closed i).isClosed_range (mem_range_self _)
  rw [← image_singleton, ← (tip_closed i).isClosed_iff_image_isClosed] at hc
  exact ht ⟨u, hc⟩

/-- Every specialisation of an original point has a closed specialisation. -/
theorem compact_old [CompactSpace X] [T0Space X] {x : X} {z : Branches a T} (hs : old x ⤳ z) :
    ∃ y : Branches a T, z ⤳ y ∧ IsClosed ({y} : Set (Branches a T)) := by
  obtain ⟨u, rfl⟩ := hs.mem_closed old_closed.isClosed_range (mem_range_self _)
  obtain ⟨y, hy, hc⟩ := isClosed_closure.exists_closed_singleton
    (show (closure {u}).Nonempty from ⟨u, subset_closure (mem_singleton _)⟩)
  exact ⟨old y, (specializes_iff_mem_closure.mpr hy).map old_closed.continuous,
    by rw [← image_singleton]; exact old_closed.isClosedMap _ hc⟩

/-- The old compact part is invariant when no branch has a closed point. -/
theorem compact_preserves [CompactSpace X] [T0Space X] [Nonempty T]
    (ht : ¬HasClosedPoint T) : PreservesOld a T := by
  intro e x
  have avoid (i : ι) (t : T) (h : e (old x) ⤳ tip i t) : False := by
    have hs : (old x : Branches a T) ⤳ e.symm (tip i t) := by
      simpa using h.map e.symm.continuous
    obtain ⟨y, hy, hc⟩ := compact_old hs
    exact no_closed_tip ht (i := i) (t := t) (z := e y)
      (by simpa using hy.map e.continuous) (by simpa using e.isClosedMap _ hc)
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | joint i => exact (avoid i (Classical.arbitrary T) (he.symm ▸ to_tip i _)).elim
  | tip i t => exact (avoid i t (he.symm ▸ specializes_rfl)).elim

private theorem joint_permutation (h : PreservesOld a T) (e : Branches a T ≃ₜ Branches a T) :
    ∃ s : Equiv.Perm ι, ∀ i, e (joint i) = joint (s i) := by
  have hj (d : Branches a T ≃ₜ Branches a T) (i : ι) : ∃ j, d (joint i) = joint j := by
    cases he : d (joint i) with
    | joint j => exact ⟨j, rfl⟩
    | old x =>
      obtain ⟨y, hy⟩ := h d.symm x
      rw [← he, d.symm_apply_apply] at hy
      contradiction
    | tip j t =>
      obtain ⟨x, hx⟩ := h d (a i)
      have hs := (to_mark i).map d.continuous
      rw [he, hx] at hs
      obtain ⟨y, hy⟩ := hs.mem_closed (tip_closed j).isClosed_range (mem_range_self _)
      contradiction
  choose s hs using hj
  exact ⟨⟨s e, s e.symm, fun i ↦ joint.inj (a := a) (T := T)
    (by rw [← hs, ← hs, e.symm_apply_apply]), fun i ↦ joint.inj (a := a) (T := T)
    (by rw [← hs, ← hs, e.apply_symm_apply])⟩, hs e⟩

/-- All permutations of the rigid copies act independently of the old homeomorphism group. -/
theorem repeated_actions [RigidSpace T] (h : PreservesOld a T)
    (hp : ∀ f : X ≃ₜ X, ∀ i j, f (a i) = a j) :
    ∃ F : (X ≃ₜ X) × Equiv.Perm ι ≃* (Branches a T ≃ₜ Branches a T),
      (∀ f s x, F (f, s) (old x) = old (f x)) ∧
      (∀ f s i, F (f, s) (joint i) = joint (s i)) ∧
      (∀ f s i t, F (f, s) (tip i t) = tip (s i) t) := by
  let G : (X ≃ₜ X) × Equiv.Perm ι →* (Branches a T ≃ₜ Branches a T) :=
    { toFun := fun p ↦ action p.1 p.2 fun i ↦ hp _ _ _
      map_one' := by apply Homeomorph.ext; rintro (x | i | ⟨i, t⟩) <;> rfl
      map_mul' _ _ := by apply Homeomorph.ext; rintro (x | i | ⟨i, t⟩) <;> rfl }
  have hin : Injective G := by
    intro p q he
    exact Prod.ext (Homeomorph.ext fun x ↦ old.inj (DFunLike.congr_fun he (old x)))
      (Equiv.ext fun i ↦ joint.inj (DFunLike.congr_fun he (joint i)))
  have hsur : Surjective G := by
    intro e
    obtain ⟨f, hf⟩ := restrict h e
    obtain ⟨s, hs⟩ := joint_permutation h e
    refine ⟨(f, s), Homeomorph.ext ?_⟩
    rintro (x | i | ⟨i, t⟩)
    · exact (hf x).symm
    · exact (hs i).symm
    exact (rigid_tip h e (hs i) t).symm
  exact ⟨MulEquiv.ofBijective G ⟨hin, hsur⟩, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl,
    fun _ _ _ _ ↦ rfl⟩

end TopologyByExample.Branches
