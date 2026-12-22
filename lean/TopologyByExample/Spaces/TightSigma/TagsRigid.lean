/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Tags

/-!
# Rigidity from strict comparison tags

The four levels are distinguished by lengths of specialization chains.
At a comparison tag the unique incident tag on the preceding level
identifies the larger endpoint. This recovers the strict well-order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TightTags

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)
local notation "A" => Point.a (o := o)
local notation "B" => Point.b (o := o)
local notation "C" => Point.c (o := o)

private def level : P → ℕ
  | .old _ => 0
  | .a _ => 1
  | .b _ => 2
  | .c _ => 3

private theorem lower_open (p : P) (hp : 0 < level p) :
    IsOpen {q : P | level q < level p ∨ q = p} := by
  have step {q r : P} (h : level q < level r) (hr : level r < level p ∨ r = p) :
      level q < level p :=
    h.trans_le (hr.elim (fun l ↦ l.le) (fun e ↦ le_of_eq (congrArg level e)))
  refine ⟨?_, fun _ _ ↦ Or.inl hp, fun x h ↦ Or.inl (step (r := B x) ?_ h),
    fun z h ↦ ⟨Or.inl (step (r := C z) ?_ h), Or.inl (step (r := C z) ?_ h)⟩⟩
  · have he : ι ⁻¹' {q | level q < level p ∨ q = p} = univ :=
      eq_univ_of_forall fun _ ↦ Or.inl hp
    rw [he]
    exact isOpen_univ
  all_goals norm_num [level]

private def traceSet (F G : Set X) (H : Set (Edge X)) : Set P :=
  {p | match p with
  | .old _ => True
  | .a x => x ∈ F
  | .b x => x ∈ G
  | .c z => z ∈ H}

private theorem partner {x y : X} (h : A x ⤳ B y) : x = y := by
  have ho : IsOpen (traceSet {y} {y} ∅) :=
    ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ h ↦ h, fun _ h ↦ False.elim h⟩
  exact specializes_iff_forall_open.mp h _ ho rfl

private theorem around (z : Edge X) :
    IsOpen (traceSet {z.val.1, z.val.2} {z.val.2} {z}) := by
  refine ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ h ↦ Or.inr h, ?_⟩
  intro w h
  have : w = z := h
  subst w
  exact ⟨Or.inl rfl, rfl⟩

private theorem sees_a {x : X} {z : Edge X} (h : A x ⤳ C z) :
    x = z.val.1 ∨ x = z.val.2 :=
  specializes_iff_forall_open.mp h _ (around z) rfl

private theorem sees_b {x : X} {z : Edge X} (h : B x ⤳ C z) : x = z.val.2 :=
  specializes_iff_forall_open.mp h _ (around z) rfl

variable [T1Space X]

private theorem original {x y : X} (h : ι x ⤳ A y) : x = y := by
  apply specializes_iff_eq.mp
  refine specializes_iff_forall_open.mpr fun U hu hy ↦ ?_
  let V : Set P := {p | match p with
    | .old z => z ∈ U
    | .a z => z ∈ U
    | _ => False}
  have hv : IsOpen V := ⟨hu, fun _ h ↦ h, fun _ h ↦ False.elim h, fun _ h ↦ False.elim h⟩
  exact specializes_iff_forall_open.mp h _ hv hy

private theorem strict_level {q p : P} (h : q ⤳ p) (hne : q ≠ p) : level q < level p := by
  have hp : 0 < level p := by
    cases p with
    | old x =>
      obtain ⟨y, rfl⟩ := specializes_iff_forall_open.mp h _ oldEmbedding.isOpen_range
        (mem_range_self x)
      exact (hne (congrArg ι (oldEmbedding.isInducing.specializes_iff.mp h).eq)).elim
    | _ => norm_num [level]
  exact (specializes_iff_forall_open.mp h _ (lower_open p hp) (Or.inr rfl)).resolve_right hne

/-- Proper specializations increase the level, so points are distinguishable. -/
theorem t0 : T0Space P := by
  refine (t0Space_iff_inseparable P).mpr fun p q h ↦ ?_
  exact by_contra fun hn ↦ (strict_level h.specializes hn).not_ge
    (strict_level h.symm.specializes (Ne.symm hn)).le

private theorem level_le (e : P ≃ₜ P) (p : P) : level p ≤ level (e p) := by
  have step {q r : P} (h : q ⤳ r) (hne : q ≠ r) : level (e q) < level (e r) :=
    strict_level (h.map e.continuous) (e.injective.ne hne)
  have ha (x : X) : 1 ≤ level (e (A x)) :=
    Nat.succ_le_of_lt (lt_of_le_of_lt (Nat.zero_le _) (step (old_a x) (by simp)))
  have hb (x : X) : 2 ≤ level (e (B x)) :=
    Nat.succ_le_of_lt (lt_of_le_of_lt (ha x) (step (a_b x) (by simp)))
  cases p with
  | old x => exact Nat.zero_le _
  | a x => exact ha x
  | b x => exact hb x
  | c z => exact Nat.succ_le_of_lt (lt_of_le_of_lt (hb _) (step (right z) (by simp)))

private theorem level_map (e : P ≃ₜ P) (p : P) : level (e p) = level p :=
  le_antisymm (by simpa only [e.symm_apply_apply] using level_le e.symm (e p)) (level_le e p)

private theorem tag_image (e : P ≃ₜ P) (x : X) : ∃ y, e (A x) = A y := by
  have hh := level_map e (A x)
  cases h : e (A x) with
  | a y => exact ⟨y, rfl⟩
  | _ => rw [h] at hh; norm_num [level] at hh

private theorem paired (e : P ≃ₜ P) {x y : X} (hx : e (A x) = A y) : e (B x) = B y := by
  have hh := level_map e (B x)
  cases h : e (B x) with
  | b z =>
    have hs := (a_b x).map e.continuous
    rw [hx, h] at hs
    exact congrArg B (partner hs).symm
  | _ => rw [h] at hh; norm_num [level] at hh

private theorem comparison (e : P ≃ₜ P) (z : Edge X) {u v : X}
    (hu : e (A z.val.1) = A u) (hv : e (A z.val.2) = A v) :
    ∃ w : Edge X, e (C z) = C w ∧ (u, v) = w.val := by
  have hh := level_map e (C z)
  cases h : e (C z) with
  | c w =>
    have hs := (left z).map e.continuous
    have ht := (right z).map e.continuous
    rw [hu, h] at hs
    rw [paired e hv, h] at ht
    have hv' := sees_b ht
    have hu' := (sees_a hs).resolve_right (fun he ↦ z.property.ne
      (Point.a.inj (e.injective (hu.trans ((congrArg A (he.trans hv'.symm)).trans hv.symm)))))
    exact ⟨w, rfl, Prod.ext hu' hv'⟩
  | _ => rw [h] at hh; norm_num [level] at hh

private theorem increasing (e : P ≃ₜ P) {x y u v : X}
    (hu : e (A x) = A u) (hv : e (A y) = A v) (h : x < y) : u < v := by
  obtain ⟨w, _, he⟩ := comparison e ⟨(x, y), h⟩ hu hv
  exact show (u, v).1 < (u, v).2 by rw [he]; exact w.property

variable [WellFoundedLT X]

private theorem fixed (e : P ≃ₜ P) (x : X) : e (A x) = A x := by
  have inc (g : P ≃ₜ P) (s : X) : ∀ t, g (A s) = A t → s ≤ t := by
    induction s using WellFoundedLT.induction with
    | ind s ih =>
      intro t ht
      by_contra! h
      obtain ⟨u, hu⟩ := tag_image g t
      exact (increasing g hu ht h).not_ge (ih t h u hu)
  obtain ⟨y, hy⟩ := tag_image e x
  have hr : e.symm (A y) = A x := by rw [← hy, e.symm_apply_apply]
  rw [hy, le_antisymm (inc e.symm y x hr) (inc e x y hy)]

/-- Each homeomorphism acts by a strictly increasing permutation on the upper
tags, so the well-order forces it to fix every point. -/
theorem rigid : RigidSpace P := by
  constructor
  intro e
  ext p
  cases p with
  | old x =>
    change e (ι x) = ι x
    have hh := level_map e (ι x)
    cases h : e (ι x) with
    | old y =>
      have hs := (old_a x).map e.continuous
      rw [h, fixed] at hs
      exact congrArg ι (original hs)
    | _ => rw [h] at hh; norm_num [level] at hh
  | a x => exact fixed e x
  | b x => exact paired e (fixed e x)
  | c z =>
    obtain ⟨w, hw, he⟩ := comparison e z (fixed e _) (fixed e _)
    exact hw.trans (congrArg C (Subtype.ext he.symm))

end TopologyByExample.TightTags
