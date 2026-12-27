/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LongCircle
import all TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import Mathlib.Algebra.Order.Group.End

/-!
# The intervals of the open long ray, ordered by inclusion

An interval is a pair of points `a < b` of the open long ray. We order the intervals by inclusion.
For intervals `A < B`, all intervals between them are comparable exactly when `A` and `B` have a
common end point. The intervals with the same left end point have no countable cofinal family,
while the ones with the same right end point do. So each automorphism of the ordered set respects
both relations, and it is induced by an automorphism of the open long ray.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.IntervalPoset

/-- The open long ray. -/
abbrev L : Type := OpenLongRay

/-- An interval of the open long ray, given by its end points. -/
@[ext]
structure Arc where
  /-- The left end point. -/
  left : L
  /-- The right end point. -/
  right : L
  /-- The end points are in increasing order. -/
  lt : left < right

/-- Intervals are ordered by inclusion. -/
instance : PartialOrder Arc where
  le p q := q.left ≤ p.left ∧ p.right ≤ q.right
  le_refl p := ⟨le_rfl, le_rfl⟩
  le_trans p q r h h' := ⟨h'.1.trans h.1, h.2.trans h'.2⟩
  le_antisymm p q h h' := Arc.ext (h'.1.antisymm h.1) (h.2.antisymm h'.2)

theorem le_def {p q : Arc} : p ≤ q ↔ q.left ≤ p.left ∧ p.right ≤ q.right := Iff.rfl

/-- All intervals between the two given ones are comparable. -/
private def OneSided (A B : Arc) : Prop :=
  A < B ∧ ∀ C D, A ≤ C → C ≤ B → A ≤ D → D ≤ B → C ≤ D ∨ D ≤ C

private theorem OneSided.share {A B : Arc} (h : OneSided A B) :
    A.left = B.left ∨ A.right = B.right := by
  by_contra! hn
  have h1 : B.left < A.left := h.1.le.1.lt_of_ne hn.1.symm
  have h2 : A.right < B.right := h.1.le.2.lt_of_ne hn.2
  rcases h.2 ⟨B.left, A.right, h1.trans A.lt⟩ ⟨A.left, B.right, A.lt.trans h2⟩ ⟨h1.le, le_rfl⟩
    ⟨le_rfl, h2.le⟩ ⟨le_rfl, h2.le⟩ ⟨h1.le, le_rfl⟩ with h | h
  · exact h1.not_ge h.1
  · exact h2.not_ge h.2

private theorem oneSided_left {A B : Arc} (h : A.left = B.left) (hr : A.right < B.right) :
    OneSided A B := by
  refine ⟨lt_of_le_of_ne ⟨h.ge, hr.le⟩ fun he ↦ hr.ne (congrArg Arc.right he), ?_⟩
  intro C D hAC hCB hAD hDB
  have h1 : C.left = D.left :=
    (hAC.1.antisymm (h.trans_le hCB.1)).trans (hAD.1.antisymm (h.trans_le hDB.1)).symm
  rcases le_total C.right D.right with h2 | h2
  · exact Or.inl ⟨h1.ge, h2⟩
  · exact Or.inr ⟨h1.le, h2⟩

private theorem oneSided_right {A B : Arc} (h : A.right = B.right) (hl : B.left < A.left) :
    OneSided A B := by
  refine ⟨lt_of_le_of_ne ⟨hl.le, h.le⟩ fun he ↦ hl.ne (congrArg Arc.left he.symm), ?_⟩
  intro C D hAC hCB hAD hDB
  have h1 : C.right = D.right :=
    ((hCB.2.trans h.ge).antisymm hAC.2).trans ((hDB.2.trans h.ge).antisymm hAD.2).symm
  rcases le_total C.left D.left with h2 | h2
  · exact Or.inr ⟨h2, h1.ge⟩
  · exact Or.inl ⟨h2, h1.le⟩

/-- The one-sided extensions of `A` on the same side as `B` have a countable cofinal family. -/
private def Short (A B : Arc) : Prop :=
  ∃ D : Set Arc, D.Countable ∧ ∀ C, OneSided A C → (C ≤ B ∨ B ≤ C) → ∃ E ∈ D, C ≤ E

private theorem short_of_right {A B : Arc} (h : A.right = B.right) (hl : B.left < A.left) :
    Short A B := by
  classical
  refine ⟨range fun n ↦ if hn : OpenLongRay.r n < A.right then ⟨OpenLongRay.r n, A.right, hn⟩
    else A, countable_range _, fun C hC hB ↦ ?_⟩
  have hr : C.right = A.right := by
    rcases hC.share with h1 | h1
    · exfalso
      rcases hB with h2 | h2
      · refine hC.1.not_ge ⟨h1.le, ?_⟩
        rw [h]
        exact h2.2
      · exact hl.not_ge (h1 ▸ h2.1)
    · exact h1.symm
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt C.left
  have h1 : OpenLongRay.r n < A.right := hn.trans (hr ▸ C.lt)
  refine ⟨_, ⟨n, rfl⟩, ?_⟩
  simp only [h1, dite_true]
  exact ⟨hn.le, hr.le⟩

private theorem not_short_of_left {A B : Arc} (h : A.left = B.left) (hr : A.right < B.right) :
    ¬Short A B := by
  rintro ⟨D, hD, hc⟩
  obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (hD.image Arc.right)
  obtain ⟨v, hv⟩ := exists_gt (max u B.right)
  have h1 : A.right < v := hr.trans ((le_max_right _ _).trans_lt hv)
  obtain ⟨E, hE, hCE⟩ := hc ⟨A.left, v, A.lt.trans h1⟩ (oneSided_left rfl h1)
    (Or.inr ⟨h.le, ((le_max_right _ _).trans_lt hv).le⟩)
  exact (hCE.2.trans (hu (mem_image_of_mem _ hE))).not_gt ((le_max_left _ _).trans_lt hv)

variable (F : Arc ≃o Arc)

private theorem oneSided_map {A B : Arc} (h : OneSided A B) : OneSided (F A) (F B) := by
  refine ⟨F.lt_iff_lt.2 h.1, fun C D hAC hCB hAD hDB ↦ ?_⟩
  have := h.2 (F.symm C) (F.symm D) (F.le_symm_apply.2 hAC) (F.symm_apply_le.2 hCB)
    (F.le_symm_apply.2 hAD) (F.symm_apply_le.2 hDB)
  simpa only [F.symm.le_iff_le] using this

private theorem short_of_map {A B : Arc} (h : Short (F A) (F B)) : Short A B := by
  obtain ⟨D, hD, hc⟩ := h
  refine ⟨F.symm '' D, hD.image _, fun C hC hB ↦ ?_⟩
  obtain ⟨E, hE, hCE⟩ := hc (F C) (oneSided_map F hC) (by simpa only [F.le_iff_le] using hB)
  exact ⟨_, mem_image_of_mem _ hE, F.le_symm_apply.2 hCE⟩

private theorem left_map {A B : Arc} (h : A.left = B.left) : (F A).left = (F B).left := by
  have key {A B : Arc} (h : A.left = B.left) (hr : A.right < B.right) :
      (F A).left = (F B).left := by
    have h1 := oneSided_map F (oneSided_left h hr)
    refine h1.share.resolve_right fun h2 ↦ not_short_of_left h hr (short_of_map F ?_)
    refine short_of_right h2 (h1.1.le.1.lt_of_ne fun h3 ↦ h1.1.ne (Arc.ext h3.symm h2))
  rcases lt_trichotomy A.right B.right with h1 | h1 | h1
  · exact key h h1
  · rw [Arc.ext h h1]
  · exact (key h.symm h1).symm

private theorem right_map {A B : Arc} (h : A.right = B.right) : (F A).right = (F B).right := by
  have key {A B : Arc} (h : A.right = B.right) (hl : B.left < A.left) :
      (F A).right = (F B).right := by
    have h1 := oneSided_map F (oneSided_right h hl)
    refine h1.share.resolve_left fun h2 ↦ ?_
    have h3 : (F A).right < (F B).right :=
      h1.1.le.2.lt_of_ne fun h3 ↦ h1.1.ne (Arc.ext h2 h3)
    refine not_short_of_left h2 h3 (short_of_map F.symm ?_)
    rw [F.symm_apply_apply, F.symm_apply_apply]
    exact short_of_right h hl
  rcases lt_trichotomy A.left B.left with h1 | h1 | h1
  · exact (key h.symm h1).symm
  · rw [Arc.ext h1 h]
  · exact key h h1

/-- Every automorphism of the ordered set of intervals comes from an automorphism of the open long
ray. -/
theorem exists_orderIso : ∃ e : L ≃o L, ∀ A : Arc,
    (F A).left = e A.left ∧ (F A).right = e A.right := by
  choose u hu using fun a : L ↦ exists_gt a
  choose d hd using fun a : L ↦ exists_lt a
  let f : L → L := fun a ↦ (F ⟨a, u a, hu a⟩).left
  let g : L → L := fun b ↦ (F ⟨d b, b, hd b⟩).right
  have hf (A : Arc) : (F A).left = f A.left := left_map F rfl
  have hg (A : Arc) : (F A).right = g A.right := right_map F rfl
  have hfg {a b : L} (h : a < b) : f a < g b := by
    have := (F ⟨a, b, h⟩).lt
    rwa [hf, hg] at this
  have hinj {a b a' b' : L} (h : a < b) (h' : a' < b') (h1 : f a = f a') (h2 : g b = g b') :
      a = a' ∧ b = b' := by
    have h3 : (⟨a, b, h⟩ : Arc) = ⟨a', b', h'⟩ :=
      F.injective (Arc.ext (by rw [hf, hf]; exact h1) (by rw [hg, hg]; exact h2))
    exact ⟨congrArg Arc.left h3, congrArg Arc.right h3⟩
  have hmono : StrictMono f := by
    intro a a' h
    have h1 : (⟨a', u a', hu a'⟩ : Arc) ≤ ⟨a, u a', h.trans (hu a')⟩ := ⟨h.le, le_rfl⟩
    have h2 := (F.le_iff_le.2 h1).1
    rw [hf, hf] at h2
    exact h2.lt_of_ne fun he ↦ h.ne (hinj (h.trans (hu a')) (hu a') he rfl).1
  have hsurj (p q : L) (h : p < q) : ∃ a b, a < b ∧ f a = p ∧ g b = q := by
    let A := F.symm ⟨p, q, h⟩
    have hA : F A = ⟨p, q, h⟩ := F.apply_symm_apply _
    exact ⟨A.left, A.right, A.lt, by rw [← hf, hA], by rw [← hg, hA]⟩
  have heq (b : L) : g b = f b := by
    rcases lt_trichotomy (g b) (f b) with h | h | h
    · obtain ⟨a, b', hab, ha, hb⟩ := hsurj _ _ h
      have h1 : a < b := hmono.lt_iff_lt.1 (ha.trans_lt h)
      exact ((hfg h1).ne ha).elim
    · exact h
    · obtain ⟨a, b', hab, ha, hb⟩ := hsurj _ _ h
      obtain rfl := hmono.injective ha
      exact (hab.ne ((hinj (hd a) ((hd a).trans hab) rfl hb.symm).2)).elim
  have hs : Function.Surjective f := fun p ↦ by
    obtain ⟨a, b, -, ha, -⟩ := hsurj p _ (hu p)
    exact ⟨a, ha⟩
  refine ⟨hmono.orderIsoOfSurjective f hs, fun A ↦ ⟨hf A, ?_⟩⟩
  exact (hg A).trans (heq _)

/-- The automorphism of the ordered set of intervals induced by an automorphism of the ray. -/
@[expose] noncomputable def lift (e : L ≃o L) : Arc ≃o Arc where
  toFun A := ⟨e A.left, e A.right, e.strictMono A.lt⟩
  invFun A := ⟨e.symm A.left, e.symm A.right, e.symm.strictMono A.lt⟩
  left_inv A := Arc.ext (e.symm_apply_apply _) (e.symm_apply_apply _)
  right_inv A := Arc.ext (e.apply_symm_apply _) (e.apply_symm_apply _)
  map_rel_iff' := by
    intro A B
    exact and_congr e.le_iff_le e.le_iff_le

/-- Any two intervals are related by an automorphism of the ray. -/
theorem exists_lift_eq (A B : Arc) : ∃ e : L ≃o L, lift e A = B := by
  obtain ⟨b, hb⟩ := exists_gt (max A.right B.right)
  have hA2 := (le_max_left _ _).trans_lt hb
  have hB2 := (le_max_right _ _).trans_lt hb
  have hA1 := A.lt.trans hA2
  have hB1 := B.lt.trans hB2
  obtain ⟨c⟩ := SpaceProperties.OpenLongRayHomeo.initialChart b
  let p : Iio b := ⟨A.left, hA1⟩
  let q : Iio b := ⟨A.right, hA2⟩
  let p' : Iio b := ⟨B.left, hB1⟩
  let q' : Iio b := ⟨B.right, hB2⟩
  have h1 : 0 < c q - c p := sub_pos.2 (c.strictMono A.lt)
  have h2 : 0 < c q' - c p' := sub_pos.2 (c.strictMono B.lt)
  have h3 : 0 < (c q' - c p') / (c q - c p) := div_pos h2 h1
  let s : ℝ ≃o ℝ := (OrderIso.addRight (-c p)).trans
    ((OrderIso.mulRight₀ _ h3).trans (OrderIso.addRight (c p')))
  have hs (t : ℝ) : s t = (t + -c p) * ((c q' - c p') / (c q - c p)) + c p' := rfl
  have hp : s (c p) = c p' := by rw [hs, add_neg_cancel, zero_mul, zero_add]
  have hq : s (c q) = c q' := by
    rw [hs, ← sub_eq_add_neg, mul_div_cancel₀ _ h1.ne', sub_add_cancel]
  let shift := (c.trans s).trans c.symm
  have hp' : shift p = p' := (congrArg c.symm hp).trans (c.symm_apply_apply _)
  have hq' : shift q = q' := (congrArg c.symm hq).trans (c.symm_apply_apply _)
  let split := OrderIso.sumLexIioIci b
  let g := (split.symm.trans (shift.sumLexCongr (OrderIso.refl (Ici b)))).trans split
  have hg (x : L) (hx : x < b) : g x = (shift ⟨x, hx⟩).val := by
    change split ((shift.sumLexCongr _) (split.symm x)) = _
    rw [OrderIso.sumLexIioIci_symm_apply_of_lt hx]
    rfl
  refine ⟨g, Arc.ext ?_ ?_⟩
  · exact (hg _ hA1).trans (congrArg Subtype.val hp')
  · exact (hg _ hA2).trans (congrArg Subtype.val hq')

/-- An automorphism of the open long ray has arbitrarily large fixed points. -/
private theorem exists_fixed (e : L ≃o L) (c : L) : ∃ x, c ≤ x ∧ e x = x := by
  let x (n : ℤ) : L := (e ^ n) c
  have step (n : ℤ) : e (x n) = x (1 + n) := by
    change e ((e ^ n) c) = (e ^ (1 + n)) c
    rw [zpow_add, zpow_one]
    rfl
  have hinv : e '' range x = range x := by
    ext z
    constructor
    · rintro ⟨_, ⟨n, rfl⟩, rfl⟩
      exact ⟨_, (step n).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨_, mem_range_self (n - 1), by simpa using step (n - 1)⟩
  have hb := OpenLongRay.bddAbove_of_countable (countable_range x)
  have hsup := isLUB_csSup (range_nonempty x) hb
  have hsup' := e.isLUB_image'.mpr hsup
  rw [hinv] at hsup'
  exact ⟨_, hsup.1 ⟨0, by simp [x]⟩, hsup'.unique hsup⟩

/-- Every automorphism of the ordered set of intervals has a fixed point. -/
theorem exists_apply_eq : ∃ A, F A = A := by
  obtain ⟨e, he⟩ := exists_orderIso F
  obtain ⟨x, -, hx⟩ := exists_fixed e default
  obtain ⟨c, hc⟩ := exists_gt x
  obtain ⟨y, hy, hy'⟩ := exists_fixed e c
  refine ⟨⟨x, y, hc.trans_le hy⟩, Arc.ext ?_ ?_⟩
  · rw [(he _).1]; exact hx
  · rw [(he _).2]; exact hy'

/-- Three inequalities force an automorphism to fix a given interval. -/
theorem exists_test (A : Arc) : ∃ B C : Arc, ∀ F : Arc ≃o Arc,
    F A ≤ A → F B ≤ B → F C ≤ C → F A = A := by
  obtain ⟨d, hd⟩ := exists_lt A.left
  obtain ⟨c, hc⟩ := exists_gt A.right
  refine ⟨⟨d, A.left, hd⟩, ⟨A.right, c, hc⟩, fun F hA hB hC ↦ ?_⟩
  obtain ⟨e, he⟩ := exists_orderIso F
  have h1 := hA.1
  have h2 := hA.2
  have h3 := hB.2
  have h4 := hC.1
  rw [(he _).1] at h1 h4
  rw [(he _).2] at h2 h3
  exact Arc.ext ((he A).1.trans (h3.antisymm h1)) ((he A).2.trans (h2.antisymm h4))

end TopologyByExample.OpenProblems.Resolved.IntervalPoset
