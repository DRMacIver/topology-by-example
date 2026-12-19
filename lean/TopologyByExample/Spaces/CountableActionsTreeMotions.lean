/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableActionsTree

/-!
# Motions in the history tree

Changing the time variable and adding a common increment to the
histories suffice to move any descendant of a node to any other.
These motions can be confined to the strict upper cone of the node.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BranchingRay

variable {L : Type} [LinearOrder L]

/-- Reparametrise the history and its endpoint. -/
def scale (e : L ≃o L) (x : Space L) : Space L where
  ht := e x.ht
  hist i := x.hist (e.symm i)
  stop _ h := x.stop _ (e.le_symm_apply.mpr h)
  start := by
    obtain ⟨b, hb⟩ := x.start
    exact ⟨e b, fun _ hi ↦ hb _ (e.symm_apply_lt.mpr hi)⟩

theorem scale_mono (e : L ≃o L) : Monotone (scale e) :=
  fun _ _ h ↦ ⟨e.monotone h.1, fun _ hi ↦ h.2 _ (e.symm_apply_lt.mpr hi)⟩

theorem scale_inverse (e : L ≃o L) : LeftInverse (scale e.symm) (scale e) :=
  fun x ↦ ext (e.symm_apply_apply _) fun i _ ↦ congrArg x.hist (e.symm_apply_apply i)

/-- A change of height order acts on the entire tree. -/
def rescale (e : L ≃o L) : Space L ≃o Space L where
  toFun := scale e
  invFun := scale e.symm
  left_inv := scale_inverse e
  right_inv := scale_inverse e.symm
  map_rel_iff' := by
    intro x y
    refine ⟨fun h ↦ ?_, fun h ↦ scale_mono e h⟩
    have H := scale_mono e.symm (show scale e x ≤ scale e y from h)
    rwa [scale_inverse e x, scale_inverse e y] at H

/-- Add the same function along each history, starting at b. -/
def adjust (b : L) (d : L → ℝ) (x : Space L) : Space L where
  ht := x.ht
  hist i := if b ≤ i ∧ i < x.ht then x.hist i + d i else x.hist i
  stop i hi := by simp [not_lt.mpr hi, x.stop i hi]
  start := by
    obtain ⟨a, ha⟩ := x.start
    refine ⟨min a b, fun i hi ↦ ?_⟩
    rw [ite_eq_right (fun h ↦ (hi.trans_le (min_le_right a b)).not_ge h.1)]
    exact ha _ (hi.trans_le (min_le_left a b))

theorem adjust_mono (b : L) (d : L → ℝ) : Monotone (adjust b d) := by
  intro x y h
  refine ⟨h.1, fun i hi ↦ ?_⟩
  change i < x.ht at hi
  simp [adjust, hi, hi.trans_le h.1, h.2 i hi]

theorem adjust_inverse (b : L) (d : L → ℝ) : LeftInverse (adjust b (-d)) (adjust b d) := by
  intro x
  refine ext rfl fun i hi ↦ ?_
  change i < x.ht at hi
  by_cases h : b ≤ i <;> simp [adjust, hi, h]

/-- The tree automorphism obtained by translating histories. -/
def translate (b : L) (d : L → ℝ) : Space L ≃o Space L where
  toFun := adjust b d
  invFun := adjust b (-d)
  left_inv := adjust_inverse b d
  right_inv := fun x ↦ by simpa using adjust_inverse b (-d) x
  map_rel_iff' := by
    intro x y
    refine ⟨fun h ↦ ?_, fun h ↦ adjust_mono b d h⟩
    have H := adjust_mono b (-d) (show adjust b d x ≤ adjust b d y from h)
    rwa [adjust_inverse b d x, adjust_inverse b d y] at H

/-- Keep the action in just one cone. -/
def inside (a : Space L) (f : Space L ≃o Space L) (x : Space L) : Space L :=
  open Classical in if a < x then f x else x

theorem inside_mono {a : Space L} {f : Space L ≃o Space L} (ha : f a = a) :
    Monotone (inside a f) := by
  intro x y h
  by_cases hx : a < x
  · simpa [inside, hx, hx.trans_le h] using f.monotone h
  by_cases hy : a < y
  · have ht : x.ht ≤ a.ht := le_of_not_gt fun ht ↦ hx
      (lt_of_le_of_ne (chain hy.le h ht.le) (fun he ↦ ht.ne (congrArg Space.ht he)))
    have h' := chain h hy.le ht
    simpa [inside, hx, hy] using h'.trans (ha ▸ f.monotone hy.le : a ≤ f y)
  simpa [inside, hx, hy] using h

theorem inside_inverse {a : Space L} {f : Space L ≃o Space L} (ha : f a = a) :
    LeftInverse (inside a f.symm) (inside a f) := by
  intro x
  by_cases hx : a < x
  · have hi : a < f x := ha ▸ f.strictMono hx
    simp [inside, hx, hi]
  simp [inside, hx]

/-- A symmetry supported above a. -/
def localise {a : Space L} {f : Space L ≃o Space L} (ha : f a = a) :
    Space L ≃o Space L where
  toFun := inside a f
  invFun := inside a f.symm
  left_inv := inside_inverse ha
  right_inv := inside_inverse (f.symm_apply_eq.mpr ha.symm)
  map_rel_iff' := by
    intro x y
    refine ⟨fun h ↦ ?_, fun h ↦ inside_mono ha h⟩
    have H := inside_mono (f.symm_apply_eq.mpr ha.symm)
      (show inside a f x ≤ inside a f y from h)
    rwa [inside_inverse ha x, inside_inverse ha y] at H

variable [DenselyOrdered L] [NoMinOrder L]

omit [DenselyOrdered L] in
theorem continuous_iso (e : Space L ≃o Space L) : Continuous e := by
  apply continuous_def.mpr
  intro U hu x hx
  obtain ⟨a, ha, hs⟩ := basis hu (show e x ∈ U from hx)
  exact ⟨e.symm a, e.symm_apply_lt.mpr ha, fun _ h ↦ hs (e.symm_apply_lt.mp h)⟩

/-- Every order automorphism is a homeomorphism. -/
def act (e : Space L ≃o Space L) : Space L ≃ₜ Space L :=
  ⟨e.toEquiv, continuous_iso e, continuous_iso e.symm⟩

variable [NoMaxOrder L]

omit [NoMinOrder L] in
private theorem heights (hc : ∀ a b : L, (Ioo a b).Countable) {a p q : L}
    (hp : a < p) (hq : a < q) :
    ∃ e : L ≃o L, e p = q ∧ ∀ i ≤ a, e i = i := by
  classical
  obtain ⟨b, hb⟩ := exists_gt (max p q)
  have hpb : p ∈ Ioo a b := ⟨hp, (le_max_left _ _).trans_lt hb⟩
  have hqb : q ∈ Ioo a b := ⟨hq, (le_max_right _ _).trans_lt hb⟩
  have : Countable (Ioo a b) := (hc a b).to_subtype
  have : Nonempty (Ioo a b) := ⟨⟨p, hpb⟩⟩
  let e := (Order.iso_of_countable_dense (Ioo a b) ℚ).some
  let g := e.trans ((OrderIso.addRight (e ⟨q, hqb⟩ - e ⟨p, hpb⟩)).trans e.symm)
  have hg : g ⟨p, hpb⟩ = ⟨q, hqb⟩ := by simp [g]
  let f := Equiv.Perm.ofSubtype g.toEquiv
  have inB (i) (h : i ∈ Ioo a b) : f i = g ⟨i, h⟩ := Equiv.Perm.ofSubtype_apply_of_mem _ h
  have outB (i) (h : i ∉ Ioo a b) : f i = i := Equiv.Perm.ofSubtype_apply_of_not_mem _ h
  have hmono : StrictMono f := by
    intro u v huv
    by_cases h : u ∈ Ioo a b
    · rw [inB u h]
      by_cases k : v ∈ Ioo a b
      · rw [inB v k]
        exact g.strictMono (show (⟨u, h⟩ : Ioo a b) < ⟨v, k⟩ from huv)
      rw [outB v k]
      exact (g ⟨u, h⟩).property.2.trans_le (le_of_not_gt fun hv ↦ k ⟨h.1.trans huv, hv⟩)
    rw [outB u h]
    by_cases k : v ∈ Ioo a b
    · rw [inB v k]
      exact (le_of_not_gt fun hu ↦ h ⟨hu, huv.trans k.2⟩).trans_lt (g ⟨v, k⟩).property.1
    rwa [outB v k]
  exact ⟨⟨f, hmono.le_iff_le⟩, (inB p hpb).trans (congrArg Subtype.val hg),
    fun i hi ↦ outB i fun h ↦ hi.not_gt h.1⟩

theorem slh (hc : ∀ a b : L, (Ioo a b).Countable) :
    StronglyLocallyHomogeneousSpace (Space L) := by
  classical
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨a, ha, hs⟩ := basis hu hx
  refine ⟨Ioi a, open_cone _, ha, hs, fun p hp q hq ↦ ?_⟩
  obtain ⟨e, he, hfix⟩ := heights hc (lt_iff.mp hp).1 (lt_iff.mp hq).1
  have hroot : rescale e a = a := by
    refine ext (hfix _ le_rfl) fun i hi ↦ ?_
    exact congrArg a.hist (e.symm_apply_eq.mpr (hfix _ (hi.le.trans_eq (hfix _ le_rfl))).symm)
  let d (i : L) := q.hist i - (rescale e p).hist i
  let f := (rescale e).trans (translate a.ht d)
  have fa : f a = a := by
    change adjust a.ht d (rescale e a) = _
    rw [hroot]
    refine ext rfl fun i hi ↦ ?_
    exact ite_eq_right fun h ↦ (show i < a.ht from hi).not_ge h.1
  have fp : f p = q := by
    change adjust a.ht d (rescale e p) = q
    refine ext he fun i hi ↦ ?_
    change i < (rescale e p).ht at hi
    by_cases hm : a.ht ≤ i
    · rw [show (adjust a.ht d (rescale e p)).hist i = _ from ite_eq_left ⟨hm, hi⟩]
      exact add_sub_cancel _ _
    have hpp : a < rescale e p := hroot ▸ (rescale e).strictMono (show a < p from hp)
    have ht : i < a.ht := lt_of_not_ge hm
    exact (ite_eq_right (fun h ↦ hm h.1)).trans
      ((hpp.le.2 _ ht).symm.trans ((show a < q from hq).le.2 _ ht))
  refine ⟨act (localise fa), ?_, fun z hz ↦ ?_⟩
  · exact (show inside a f p = f p from ite_eq_left hp).trans fp
  exact ite_eq_right hz

end TopologyByExample.BranchingRay
