/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCrown
public import TopologyByExample.Theorems.ArtinianActionEquiv
import all TopologyByExample.Theorems.ArtinianEndActions
import Mathlib.Tactic.TypeStar

/-!
# The action on closed points determined by the isolated points

Every original point specialises to at least two closed points. The
links and closed points move exactly with the isolated points that
index them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipPair

open MinChains (Marks)
open ChainAttachment (Stabilizers)

variable {X : Type*} [TopologicalSpace X]

/-- Collapse each added pair to the associated isolated point. -/
@[expose] def label : TipPair X → X
  | old x => x
  | link i | tip i => i.val

private def index (f : X ≃ₜ X) (i : Marks X) : Marks X :=
  ⟨f i.val, by rw [← image_singleton]; exact f.isOpenMap _ i.property⟩

private def move (f : X ≃ₜ X) : TipPair X → TipPair X
  | old x => old (f x)
  | link i => link (index f i)
  | tip i => tip (index f i)

private theorem continuous_move (f : X ≃ₜ X) : Continuous (move f) :=
  continuous_of_parts (old_open.continuous.comp f.continuous)
    (fun i ↦ to_link (index f i)) (fun i ↦ to_tip (index f i)) (fun _ _ ↦ across _ _)

private theorem inverse (f : X ≃ₜ X) : Function.LeftInverse (move f.symm) (move f) := by
  have he (i : Marks X) : index f.symm (index f i) = i :=
    Subtype.ext (f.symm_apply_apply i.val)
  rintro (x | i | i) <;> simp [move, he]

private def action : (X ≃ₜ X) →* (TipPair X ≃ₜ TipPair X) where
  toFun f := ⟨⟨move f, move f.symm, inverse f, inverse f.symm⟩,
    continuous_move _, continuous_move _⟩
  map_one' := by apply Homeomorph.ext; rintro (_ | _ | _) <;> rfl
  map_mul' _ _ := by apply Homeomorph.ext; rintro (_ | _ | _) <;> rfl

variable [Nontrivial (Marks X)]

/-- Only tips are closed. -/
theorem closed_iff (z : TipPair X) : IsClosed ({z} : Set (TipPair X)) ↔ ∃ i, z = tip i := by
  constructor
  · intro h
    cases z with
    | old x =>
      have he : tip (Classical.arbitrary (Marks X)) = old x :=
        (across _ _).mem_closed h (mem_singleton _)
      contradiction
    | link i =>
      have he : tip i = link i := (to_tip i).mem_closed h (mem_singleton _)
      contradiction
    | tip i => exact ⟨i, rfl⟩
  rintro ⟨i, rfl⟩
  exact closed_tip _

private theorem invariant (e : TipPair X ≃ₜ TipPair X) (x : X) : ∃ y, e (old x) = old y := by
  have ht (i : Marks X) : ∃ j, e (tip i) = tip j :=
    (closed_iff _).mp (by rw [← image_singleton]; exact e.isClosedMap _ (closed_tip _))
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | link i =>
    have eq (j : Marks X) : e (tip j) = tip i := by
      obtain ⟨k, hk⟩ := ht j
      have hs := (across x j).map e.continuous
      rw [he, hk] at hs
      rw [hk, link_tip hs]
    obtain ⟨a, b, hn⟩ := exists_pair_ne (Marks X)
    exact (hn (tip.inj (e.injective ((eq a).trans (eq b).symm)))).elim
  | tip i =>
    have hx := ((across x i).map e.continuous).mem_closed (closed_tip i) he
    cases e.injective ((show e (tip i) = tip i from hx).trans he.symm)

private theorem acts (e : TipPair X ≃ₜ TipPair X) : ∃ f, action f = e := by
  obtain ⟨f, hf⟩ := ArtinianEnds.End.restrict old_open.isEmbedding e invariant
  have hl (i : Marks X) : e (link i) = link (index f i) := by
    cases he : e (link i) with
    | old x =>
      obtain ⟨y, hy⟩ := invariant e.symm x
      rw [← he, e.symm_apply_apply] at hy
      contradiction
    | tip j =>
      have hx := ((to_tip i).map e.continuous).mem_closed (closed_tip j) he
      cases e.injective ((show e (tip i) = tip j from hx).trans he.symm)
    | link j =>
      have hs := (to_link i).map e.continuous
      rw [← hf, he] at hs
      exact congrArg link (Subtype.ext (below_link hs).symm)
  refine ⟨f, Homeomorph.ext ?_⟩
  rintro (x | i | i)
  · exact hf x
  · exact (hl i).symm
  obtain ⟨j, hj⟩ := (closed_iff (e (tip i))).mp (by
    rw [← image_singleton]; exact e.isClosedMap _ (closed_tip i))
  have hs := (to_tip i).map e.continuous
  rw [hl, hj] at hs
  exact (congrArg tip (link_tip hs)).trans hj.symm

/-- Extension gives a group isomorphism and matching stabilisers. -/
theorem actions :
    ∃ E : (X ≃ₜ X) ≃* (TipPair X ≃ₜ TipPair X),
      (∀ f x, E f (old x) = old (f x)) ∧ ∀ f z, E f z = z ↔ f (label z) = label z := by
  have hinj : Function.Injective (action (X := X)) := by
    intro f g h
    exact Homeomorph.ext fun x ↦ old.inj
      (congrArg (fun d : TipPair X ≃ₜ TipPair X ↦ d (old x)) h)
  refine ⟨MulEquiv.ofBijective action ⟨hinj, acts⟩, fun _ _ ↦ rfl, ?_⟩
  rintro f (x | i | i)
  · exact ⟨fun h ↦ old.inj h, fun h ↦ congrArg old h⟩
  · exact ⟨fun h ↦ congrArg Subtype.val (link.inj h), fun h ↦ congrArg link (Subtype.ext h)⟩
  exact ⟨fun h ↦ congrArg Subtype.val (tip.inj h), fun h ↦ congrArg tip (Subtype.ext h)⟩

/-- Every automorphism test concerning fixed points is inherited from the old space. -/
theorem action_tests :
    (HomeomorphismFixedPointProperty (TipPair X) ↔ HomeomorphismFixedPointProperty X) ∧
    (Stabilizers (TipPair X) ↔ Stabilizers X) := by
  obtain ⟨E, ho, he⟩ := actions (X := X)
  have hn (f : X ≃ₜ X) : E f ≠ Homeomorph.refl _ ↔ f ≠ Homeomorph.refl _ := by
    change E f ≠ 1 ↔ f ≠ 1
    rw [← E.map_one, E.injective.ne_iff]
  refine ⟨⟨fun h ↦ ⟨fun f ↦ ?_⟩, fun h ↦ ⟨fun e ↦ ?_⟩⟩, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := h.out (E f)
    exact ⟨_, (he f x).mp hx⟩
  · obtain ⟨f, rfl⟩ := E.surjective e
    obtain ⟨x, hx⟩ := h.out f
    exact ⟨old x, (ho _ _).trans (congrArg old hx)⟩
  · intro h x
    obtain ⟨e, hx, hh⟩ := h (old x)
    obtain ⟨f, rfl⟩ := E.surjective e
    exact ⟨f, (he f _).mp hx, (hn f).mp hh⟩
  intro h z
  obtain ⟨f, hx, hh⟩ := h (label z)
  exact ⟨E f, (he f z).mpr hx, (hn f).mpr hh⟩

end TopologyByExample.TipPair
