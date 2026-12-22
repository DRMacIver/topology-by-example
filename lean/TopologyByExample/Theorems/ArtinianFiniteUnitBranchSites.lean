/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionBranch
public import TopologyByExample.Theorems.ArtinianFiniteUnitVertical
import all TopologyByExample.Theorems.ArtinianBranchActions
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import all TopologyByExample.Theorems.ArtinianMarkedMotionBranch

/-!
# Recognising unbounded branches attached to a finite space

The original finite subspace consists exactly of the points whose
every specialisation has a closed specialisation. For chains with
no closed points the restriction to the original subspace determines
a homeomorphism, even if only some closed points support branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open Branches InfiniteBase

universe u

variable {X ι T : Type u} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]
  {P : X → Prop}

/-- No point of an attached branch has a closed specialisation. -/
theorem tip_unbounded (ht : ¬HasClosedPoint T) (i : ι) (t : T) :
    Unbounded (tip i t : Branches a T) := by
  intro z hz hc
  obtain ⟨u, rfl⟩ := hz.mem_closed (tip_closed i).isClosed_range (mem_range_self t)
  rw [← image_singleton, ← (tip_closed i).isClosed_iff_image_isClosed] at hc
  exact ht ⟨u, hc⟩

variable [Finite X] [T0Space X]

private theorem old_bounded (x : X) : ¬Unbounded (old x : Branches a T) := by
  obtain ⟨y, hy, hc⟩ := closed_above x
  exact fun h ↦ h (old y) (hy.map old_closed.continuous)
    (by rw [← image_singleton, ← old_closed.isClosed_iff_image_isClosed]; exact hc)

/-- The original finite subspace is invariant if every branch lacks a closed point. -/
theorem old_invariant [Nonempty T] (ht : ¬HasClosedPoint T) : PreservesOld a T := by
  intro e x
  have h (z : Branches a T) (hz : e (old x) ⤳ z) (hu : Unbounded z) : False := by
    have hs : old x ⤳ e.symm z := by simpa using hz.map e.symm.continuous
    obtain ⟨y, hy⟩ := hs.mem_closed old_closed.isClosed_range (mem_range_self _)
    exact old_bounded y (hy.symm ▸ unbounded_map e.symm z hu)
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | joint i =>
    obtain ⟨t⟩ := ‹Nonempty T›
    exact (h _ (he.symm ▸ to_tip i t) (tip_unbounded ht _ _)).elim
  | tip i t => exact (h _ (he.symm ▸ specializes_rfl) (tip_unbounded ht i t)).elim

variable [HereditarilyConnectedSpace T]

/-- In a chain extension of a finite space the points without closed
specialisations all have linearly ordered closures. -/
theorem branch_linear (z : Branches a T) (hz : Unbounded z) : Linear z := by
  cases z with
  | old x => exact (old_bounded x hz).elim
  | joint i =>
    exact (old_bounded (a i) (T := T) (a := a)
      fun _ h ↦ hz _ ((to_mark _).trans h)).elim
  | tip i t =>
    intro y z hy hz
    obtain ⟨s, rfl⟩ := hy.mem_closed (tip_closed i).isClosed_range (mem_range_self t)
    obtain ⟨r, rfl⟩ := hz.mem_closed (tip_closed i).isClosed_range (mem_range_self t)
    exact (HereditarilyConnectedSpace.specializes_or_specializes s r).imp
      (fun h ↦ h.map (tip_closed _).continuous) (fun h ↦ h.map (tip_closed _).continuous)

variable [Nonempty T] [ArtinianSpace T] [T0Space T] [Finite ι]

private theorem fixed_when_old (ht : ¬HasClosedPoint T) (ha : ∀ i j, a i ⤳ a j → i = j)
    (e : Branches a T ≃ₜ Branches a T) (he : ∀ x, e (old x) = old x) :
    e = Homeomorph.refl _ := by
  rw [Branches.unique (old_invariant ht) ha e (Homeomorph.refl X) (Equiv.refl ι)
    (fun _ ↦ rfl) he]
  apply Homeomorph.ext
  rintro (x | i | ⟨i, t⟩) <;> rfl

private theorem equal_on_old (ht : ¬HasClosedPoint T) (ha : ∀ i j, a i ⤳ a j → i = j)
    (e d : Branches a T ≃ₜ Branches a T) (he : ∀ x, e (old x) = d (old x)) : e = d := by
  have h := fixed_when_old ht ha (e.trans d.symm) (fun x ↦ by simp [he])
  exact Homeomorph.ext fun x ↦ d.symm.injective
    ((DFunLike.congr_fun h x).trans (d.symm_apply_apply _).symm)

/-- Every symmetry is determined by its restriction to the finite subspace. -/
theorem finite_branch_action (ht : ¬HasClosedPoint T) (ha : ∀ i j, a i ⤳ a j → i = j) :
    FiniteHomeomorphismGroup (Branches a T) := by
  choose f hf using fun e ↦ Branches.restrict (old_invariant (a := a) ht) e
  refine ⟨Finite.of_injective (fun e x ↦ f e x) ?_⟩
  intro e d hed
  refine equal_on_old ht ha e d (fun x ↦ ?_)
  rw [hf, hf, show f e x = f d x from congrFun hed x]

/-- If only marked sites receive a branch, no new omitted points arise.
Control of the original marking suffices. -/
theorem controlled_sites (ht : ¬HasClosedPoint T) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hm : ∀ i, P (a i)) (hc : MarkedFibres.Controlled P) :
    MarkedFibres.Controlled (branchMarks (a := a) (T := T) P) := by
  have keep {e : Branches a T ≃ₜ Branches a T} {f : X ≃ₜ X}
      (he : ∀ x, e (old x) = old (f x)) (hk : ∀ z, branchMarks P (e z) ↔ branchMarks P z)
      (x : X) : P (f x) ↔ P x := by
    simpa only [he, branchMarks, comp_apply, project] using hk (old x)
  constructor
  · intro e d he hd
    obtain ⟨f, hf⟩ := Branches.restrict (old_invariant ht) e
    obtain ⟨g, hg⟩ := Branches.restrict (old_invariant ht) d
    refine equal_on_old ht ha _ _ (fun x ↦ ?_)
    simp only [Homeomorph.trans_apply, hf, hg]
    exact congrArg old (DFunLike.congr_fun (hc.1 f g (keep hf he) (keep hg hd)) x)
  intro e he z hz
  obtain ⟨f, hf⟩ := Branches.restrict (old_invariant ht) e
  cases z with
  | old x => exact (hf x).trans (congrArg old (hc.2 _ (keep hf he) _ hz))
  | joint i | tip i _ => exact (hz (hm i)).elim

end TopologyByExample.MarkedFibres.Moving
