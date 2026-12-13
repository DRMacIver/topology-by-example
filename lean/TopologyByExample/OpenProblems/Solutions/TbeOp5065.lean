/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Order.SymmDiff

/-!
# Strong local homogeneity in a non-`T₁` space with a compact-open homeomorphism group

A node at rational height carries a set of branch marks strictly below that height. The
topology has the strict upper cones as a basis. The cone through a node admits supported
height changes and changes of branch marks. For continuity of inversion, two test nodes
in different branches give an upper bound on the position of a common predecessor.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5065

/-- A node of the tree of branch histories at rational heights. -/
structure Node where
  /-- Height at which the history ends. -/
  height : ℚ
  /-- Rational heights at which the marked branch was taken. -/
  marks : Set ℚ
  below : marks ⊆ Iio height

private theorem node_eq {a b : Node} (h : a.height = b.height) (hm : a.marks = b.marks) :
    a = b := by
  cases a
  cases b
  cases h
  cases hm
  rfl

/-- Truncation of a node's branch history at a prescribed height. -/
def cut (a : Node) (t : ℚ) : Node :=
  ⟨t, a.marks ∩ Iio t, inter_subset_right⟩

instance : PartialOrder Node where
  le a b := a.height ≤ b.height ∧ a.marks = b.marks ∩ Iio a.height
  le_refl a := ⟨le_rfl, (inter_eq_left.mpr a.below).symm⟩
  le_trans a b c hab hbc := by
    refine ⟨hab.1.trans hbc.1, ?_⟩
    rw [hab.2, hbc.2, inter_assoc, inter_eq_right.mpr (Iio_subset_Iio hab.1)]
  le_antisymm a b hab hba := by
    have hh := le_antisymm hab.1 hba.1
    exact node_eq hh (by rw [hab.2, hh, inter_eq_left.mpr b.below])

private theorem le_def {a b : Node} :
    a ≤ b ↔ a.height ≤ b.height ∧ a.marks = b.marks ∩ Iio a.height :=
  Iff.rfl

private theorem lt_def {a b : Node} :
    a < b ↔ a.height < b.height ∧ a.marks = b.marks ∩ Iio a.height := by
  constructor
  · intro h
    obtain ⟨hh, hm⟩ := le_def.mp h.le
    refine ⟨hh.lt_of_ne ?_, hm⟩
    intro he
    exact h.ne (node_eq he (hm.trans (by rw [he, inter_eq_left.mpr b.below])))
  · rintro ⟨hh, hm⟩
    exact lt_of_le_not_ge (le_def.mpr ⟨hh.le, hm⟩) fun h ↦
      hh.not_ge (le_def.mp h).1

private theorem cut_le (a : Node) {t : ℚ} (h : t ≤ a.height) : cut a t ≤ a :=
  le_def.mpr ⟨h, rfl⟩

/-- Truncation at a strictly smaller height is a strict predecessor. -/
theorem cut_lt (a : Node) {t : ℚ} (h : t < a.height) : cut a t < a :=
  lt_def.mpr ⟨h, rfl⟩

private theorem lower_le {a b c : Node} (ha : a ≤ c) (hb : b ≤ c)
    (hh : a.height ≤ b.height) : a ≤ b := by
  refine le_def.mpr ⟨hh, ?_⟩
  rw [(le_def.mp ha).2, (le_def.mp hb).2, inter_assoc,
    inter_eq_right.mpr (Iio_subset_Iio hh)]

private theorem lower_total {a b c : Node} (ha : a ≤ c) (hb : b ≤ c) :
    a ≤ b ∨ b ≤ a :=
  (le_total a.height b.height).imp (lower_le ha hb) (lower_le hb ha)

private theorem node_between {a b : Node} (h : a < b) : ∃ c, a < c ∧ c < b := by
  obtain ⟨t, hat, htb⟩ := exists_between (lt_def.mp h).1
  refine ⟨cut b t, ?_, cut_lt b htb⟩
  exact lt_of_le_of_ne (lower_le h.le (cut_le b htb.le) hat.le)
    (fun he ↦ hat.ne (congrArg Node.height he))

/-- The strict upper cone through a node. -/
def cone (a : Node) : Set Node := Ioi a

instance : TopologicalSpace Node where
  IsOpen U := ∀ x ∈ U, ∃ a, a < x ∧ cone a ⊆ U
  isOpen_univ := fun x _ ↦ ⟨cut x (x.height - 1), cut_lt x (by linarith), subset_univ _⟩
  isOpen_inter := by
    intro U V hU hV x hx
    obtain ⟨a, ha, haU⟩ := hU x hx.1
    obtain ⟨b, hb, hbV⟩ := hV x hx.2
    rcases lower_total ha.le hb.le with hab | hba
    · exact ⟨b, hb, fun z hz ↦ ⟨haU (hab.trans_lt hz), hbV hz⟩⟩
    · exact ⟨a, ha, fun z hz ↦ ⟨haU hz, hbV (hba.trans_lt hz)⟩⟩
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, haU⟩ := hS U hU x hxU
    exact ⟨a, ha, haU.trans (subset_sUnion_of_mem hU)⟩

private theorem open_iff {U : Set Node} :
    IsOpen U ↔ ∀ x ∈ U, ∃ a, a < x ∧ cone a ⊆ U :=
  Iff.rfl

/-- Strict upper cones form open sets. -/
theorem isOpen_cone (a : Node) : IsOpen (cone a) := by
  intro x hx
  obtain ⟨c, hac, hcx⟩ := node_between hx
  exact ⟨c, hcx, fun _ hz ↦ hac.trans hz⟩

private theorem specializes_iff {a b : Node} : a ⤳ b ↔ b ≤ a := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    have hc (t : ℚ) (ht : t < b.height) : cut b t < a :=
      h _ (isOpen_cone _) (cut_lt b ht)
    have hh : b.height ≤ a.height := by
      by_contra! hn
      obtain ⟨t, hat, htb⟩ := exists_between hn
      exact hat.not_gt (lt_def.mp (hc t htb)).1
    refine le_def.mpr ⟨hh, ?_⟩
    ext t
    by_cases ht : t < b.height
    · obtain ⟨r, htr, hrb⟩ := exists_between ht
      have hm := Set.ext_iff.mp (lt_def.mp (hc r hrb)).2 t
      simpa [cut, htr, ht] using hm
    · have hnb : t ∉ b.marks := fun htb ↦ ht (b.below htb)
      simp [hnb, ht]
  · intro h U hU hbu
    obtain ⟨c, hc, hcu⟩ := open_iff.mp hU b hbu
    exact hcu (hc.trans_le h)

instance : T0Space Node := by
  refine (t0Space_iff_inseparable Node).mpr fun a b h ↦ ?_
  obtain ⟨hab, hba⟩ := inseparable_iff_specializes_and.mp h
  exact le_antisymm (specializes_iff.mp hba) (specializes_iff.mp hab)

/-- The tree has distinct comparable points, so its topology is not `T₁`. -/
theorem not_t1 : ¬T1Space Node := by
  intro h
  let a : Node := ⟨0, ∅, empty_subset _⟩
  have hlt : cut a (-1) < a := cut_lt a (by norm_num [a])
  exact hlt.ne (specializes_iff_eq.mp (specializes_iff.mpr hlt.le)).symm

private theorem homeomorph_mono (f : Node ≃ₜ Node) : Monotone f :=
  fun _ _ h ↦ specializes_iff.mp ((specializes_iff.mpr h).map f.continuous)

private theorem homeomorph_strictMono (f : Node ≃ₜ Node) : StrictMono f :=
  (homeomorph_mono f).strictMono_of_injective f.injective

private theorem continuous_orderIso (e : Node ≃o Node) : Continuous e := by
  refine continuous_def.mpr fun U hU ↦ open_iff.mpr fun x hx ↦ ?_
  obtain ⟨a, ha, haU⟩ := open_iff.mp hU (e x) hx
  refine ⟨e.symm a, e.symm_apply_lt.mpr ha, fun y hy ↦ haU ?_⟩
  change a < e y
  simpa only [e.apply_symm_apply] using e.strictMono hy

private def orderHomeo (e : Node ≃o Node) : Node ≃ₜ Node :=
  ⟨e.toEquiv, continuous_orderIso e, continuous_orderIso e.symm⟩

private def relabel (e : ℚ ≃o ℚ) (a : Node) : Node :=
  ⟨e a.height, e '' a.marks, fun _ ⟨_t, ht, he⟩ ↦ he ▸ e.strictMono (a.below ht)⟩

private theorem relabel_le_iff (e : ℚ ≃o ℚ) {a b : Node} :
    relabel e a ≤ relabel e b ↔ a ≤ b := by
  rw [le_def, le_def]
  change e a.height ≤ e b.height ∧ e '' a.marks = e '' b.marks ∩ Iio (e a.height) ↔ _
  have hio : e '' Iio a.height = Iio (e a.height) := by
    ext t
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact e.strictMono hs
    · intro ht
      exact ⟨e.symm t, e.symm_apply_lt.mpr ht, e.apply_symm_apply _⟩
  rw [← hio, ← image_inter e.injective, e.le_iff_le,
    (image_injective.mpr e.injective).eq_iff]

private def relabelIso (e : ℚ ≃o ℚ) : Node ≃o Node where
  toFun := relabel e
  invFun := relabel e.symm
  left_inv a := node_eq (e.symm_apply_apply _) (by
    change e.symm '' (e '' a.marks) = _
    rw [image_image]
    simp)
  right_inv a := node_eq (e.apply_symm_apply _) (by
    change e '' (e.symm '' a.marks) = _
    rw [image_image]
    simp)
  map_rel_iff' := relabel_le_iff e

private def toggle (D : Set ℚ) (a : Node) : Node :=
  ⟨a.height, a.marks ∆ (D ∩ Iio a.height),
    fun t ht ↦ (show t ∈ a.marks \ (D ∩ Iio a.height) ∨
      t ∈ (D ∩ Iio a.height) \ a.marks from ht).elim (fun h ↦ a.below h.1) (fun h ↦ h.1.2)⟩

private theorem toggle_involutive (D : Set ℚ) : Function.Involutive (toggle D) :=
  fun _a ↦ node_eq rfl (symmDiff_symmDiff_cancel_right _ _)

private theorem toggle_mono (D : Set ℚ) : Monotone (toggle D) := by
  intro a b hab
  obtain ⟨hh, hm⟩ := le_def.mp hab
  refine le_def.mpr ⟨hh, ?_⟩
  change a.marks ∆ (D ∩ Iio a.height) = (b.marks ∆ (D ∩ Iio b.height)) ∩ Iio a.height
  rw [hm]
  ext t
  have hsub : t ∈ Iio a.height → t ∈ Iio b.height := fun ht ↦ Iio_subset_Iio hh ht
  simp only [symmDiff, mem_union, Set.mem_sdiff, mem_inter_iff]
  tauto

private def toggleIso (D : Set ℚ) : Node ≃o Node where
  toFun := toggle D
  invFun := toggle D
  left_inv := toggle_involutive D
  right_inv := toggle_involutive D
  map_rel_iff' := by
    intro a b
    change toggle D a ≤ toggle D b ↔ a ≤ b
    refine ⟨fun h ↦ ?_, fun h ↦ toggle_mono D h⟩
    have hm := toggle_mono D h
    rw [toggle_involutive D a, toggle_involutive D b] at hm
    exact hm

private theorem freeze_below_relabel {e : ℚ ≃o ℚ} (a : Node)
    (h : ∀ t ≤ a.height, e t = t) : relabelIso e a = a := by
  refine node_eq (h _ le_rfl) ?_
  exact image_congr (fun t ht ↦ h t (a.below ht).le) |>.trans (image_id _)

private theorem freeze_below_toggle (D : Set ℚ) (a : Node) (h : Disjoint D (Iio a.height)) :
    toggleIso D a = a := by
  refine node_eq rfl ?_
  change a.marks ∆ (D ∩ Iio a.height) = a.marks
  rw [Set.disjoint_iff_inter_eq_empty.mp h]
  exact symmDiff_bot _

private theorem heightMove (a b c : ℚ) (hab : a < b) (hac : a < c) :
    ∃ e : ℚ ≃o ℚ, (∀ t ≤ a, e t = t) ∧ e b = c := by
  let d := (c - a) / (b - a)
  have hd : 0 < d := div_pos (sub_pos.mpr hac) (sub_pos.mpr hab)
  let f (t : ℚ) := if t ≤ a then t else a + d * (t - a)
  have hf : StrictMono f := by
    intro t u htu
    by_cases hua : u ≤ a
    · simpa [f, hua, htu.le.trans hua] using htu
    · rw [show f u = a + d * (u - a) by simp [f, hua]]
      by_cases hta : t ≤ a
      · rw [show f t = t by simp [f, hta]]
        linarith [mul_pos hd (sub_pos.mpr (lt_of_not_ge hua))]
      · rw [show f t = a + d * (t - a) by simp [f, hta]]
        exact add_lt_add_right (mul_lt_mul_of_pos_left (sub_lt_sub_right htu _) hd) _
  have hs : Function.Surjective f := by
    intro t
    by_cases ht : t ≤ a
    · exact ⟨t, by simp [f, ht]⟩
    · have hpos := div_pos (sub_pos.mpr (lt_of_not_ge ht)) hd
      refine ⟨a + (t - a) / d, ?_⟩
      have hn : ¬a + (t - a) / d ≤ a := by linarith
      simp only [f, ite_eq_right hn, add_sub_cancel_left]
      field_simp [hd.ne']
      ring
  refine ⟨hf.orderIsoOfSurjective f hs, fun t ht ↦ ite_eq_left ht, ?_⟩
  change f b = c
  simp only [f, ite_eq_right hab.not_ge, d]
  field_simp [(sub_pos.mpr hab).ne']
  ring

private theorem cone_move_global {a b c : Node} (hab : a < b) (hac : a < c) :
    ∃ e : Node ≃o Node, e a = a ∧ e b = c := by
  obtain ⟨f, hf, hfbc⟩ := heightMove a.height b.height c.height (lt_def.mp hab).1 (lt_def.mp hac).1
  let b' := relabelIso f b
  have hea := freeze_below_relabel a hf
  have hbb : b'.height = c.height := hfbc
  have hab' : a < b' := hea ▸ (relabelIso f).strictMono hab
  let D := b'.marks ∆ c.marks
  have hD : Disjoint D (Iio a.height) := by
    rw [Set.disjoint_left]
    intro t ht hta
    have h₁ := Set.ext_iff.mp (lt_def.mp hab').2 t
    have h₂ := Set.ext_iff.mp (lt_def.mp hac).2 t
    simp only [mem_inter_iff, hta, and_true] at h₁ h₂
    have he : t ∈ b'.marks ↔ t ∈ c.marks := h₁.symm.trans h₂
    simp [D, symmDiff, he] at ht
  have hDb : D ⊆ Iio b'.height := by
    intro t ht
    exact (show t ∈ b'.marks \ c.marks ∨ t ∈ c.marks \ b'.marks from ht).elim
      (fun h ↦ b'.below h.1) (fun h ↦ hbb ▸ c.below h.1)
  refine ⟨(relabelIso f).trans (toggleIso D), ?_, ?_⟩
  · change toggleIso D (relabelIso f a) = a
    rw [hea]
    exact freeze_below_toggle D a hD
  · refine node_eq hbb ?_
    change b'.marks ∆ (D ∩ Iio b'.height) = c.marks
    rw [inter_eq_left.mpr hDb]
    exact symmDiff_symmDiff_cancel_left _ _

private theorem cone_mem_image_iff (e : Node ≃o Node) {a : Node} (ha : e a = a) (x : Node) :
    e x ∈ cone a ↔ x ∈ cone a := by
  change a < e x ↔ a < x
  conv_lhs => rw [← ha]
  exact e.lt_iff_lt

private noncomputable def localMap (e : Node ≃o Node) (a : Node) (x : Node) : Node := by
  classical
  exact if x ∈ cone a then e x else x

private theorem localMap_mono (e : Node ≃o Node) {a : Node} (ha : e a = a) :
    Monotone (localMap e a) := by
  classical
  intro x y hxy
  simp only [localMap]
  by_cases hy : y ∈ cone a
  · rw [ite_eq_left hy]
    by_cases hx : x ∈ cone a
    · rw [ite_eq_left hx]
      exact e.monotone hxy
    · rw [ite_eq_right hx]
      have hxa : x ≤ a := by
        rcases lower_total hxy (show a < y from hy).le with h | h
        · exact h
        · exact (lt_or_eq_of_le h).elim (fun hlt ↦ (hx hlt).elim) (fun he ↦ he.symm.le)
      exact hxa.trans ((cone_mem_image_iff e ha y).mpr hy : a < e y).le
  · have hx : x ∉ cone a := fun hx ↦ hy ((show a < x from hx).trans_le hxy)
    simpa [hx, hy] using hxy

private noncomputable def localIso (e : Node ≃o Node) {a : Node} (ha : e a = a) :
    Node ≃o Node := by
  classical
  have hsa : e.symm a = a := e.symm_apply_eq.mpr ha.symm
  have hleft (x : Node) : localMap e.symm a (localMap e a x) = x := by
    by_cases hx : x ∈ cone a
    · simp [localMap, hx, (cone_mem_image_iff e ha x).mpr hx]
    · simp [localMap, hx]
  have hright (x : Node) : localMap e a (localMap e.symm a x) = x := by
    by_cases hx : x ∈ cone a
    · simp [localMap, hx, (cone_mem_image_iff e.symm hsa x).mpr hx]
    · simp [localMap, hx]
  exact {
    toFun := localMap e a
    invFun := localMap e.symm a
    left_inv := hleft
    right_inv := hright
    map_rel_iff' := by
      intro x y
      change localMap e a x ≤ localMap e a y ↔ x ≤ y
      exact ⟨fun h ↦ by simpa only [hleft] using localMap_mono e.symm hsa h,
        fun h ↦ localMap_mono e ha h⟩ }

/-- The strict upper cones admit supported homeomorphisms moving any point to any other. -/
theorem slh : StronglyLocallyHomogeneousSpace Node := by
  classical
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨a, ha, haW⟩ := open_iff.mp hW x hx
  refine ⟨cone a, isOpen_cone a, ha, haW, fun b hb c hc ↦ ?_⟩
  obtain ⟨e, hea, heb⟩ := cone_move_global hb hc
  refine ⟨orderHomeo (localIso e hea), ?_, fun z hz ↦ ?_⟩
  · change localMap e a b = c
    simp [localMap, hb, heb]
  · change localMap e a z = z
    simp [localMap, hz]

private def branch (a : Node) (right : Bool) (d : ℚ) (hd : 0 < d) : Node :=
  ⟨a.height + d, a.marks ∪ (if right then {a.height} else ∅), by
    intro t ht
    rcases ht with h | h
    · exact (a.below h).trans (lt_add_of_pos_right _ hd)
    · by_cases hr : right
      · have he : t = a.height := by simpa [hr] using h
        exact he ▸ lt_add_of_pos_right _ hd
      · simp [hr] at h⟩

private theorem lt_branch (a : Node) (right : Bool) (d : ℚ) (hd : 0 < d) :
    a < branch a right d hd := by
  refine lt_def.mpr ⟨lt_add_of_pos_right _ hd, ?_⟩
  ext t
  have hnot : t = a.height → ¬t < a.height := by rintro rfl; exact lt_irrefl _
  by_cases hr : right <;> simp [branch, hr] <;> grind [Node.below]

private theorem branch_lt_branch (a : Node) (right : Bool) {d e : ℚ} (hd : 0 < d)
    (he : 0 < e) (hde : d < e) : branch a right d hd < branch a right e he := by
  refine lt_def.mpr ⟨add_lt_add_right hde _, ?_⟩
  exact (inter_eq_left.mpr (branch a right d hd).below).symm

private theorem continuous_eval (x : Node) :
    let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
    Continuous (fun f : Node ≃ₜ Node ↦ f x) := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  have he : Continuous (fun f : C(Node, Node) ↦ f x) := continuous_eval_const x
  have hc : Continuous (Homeomorph.toContinuousMap : (Node ≃ₜ Node) → C(Node, Node)) :=
    continuous_induced_dom
  exact he.comp hc

private theorem continuous_eval_joint :
    let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
    Continuous (fun p : (Node ≃ₜ Node) × Node ↦ p.1 p.2) := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun ⟨f, x⟩ hx ↦ ?_
  obtain ⟨a, ha, haU⟩ := open_iff.mp hU (f x) hx
  have hax : f.symm a < x := by
    simpa using homeomorph_strictMono f.symm ha
  obtain ⟨b, hab, hbx⟩ := node_between hax
  have hfab : a < f b := by
    simpa using homeomorph_strictMono f hab
  refine mem_nhds_iff.mpr ⟨((fun g : Node ≃ₜ Node ↦ g b) ⁻¹' cone a) ×ˢ cone b, ?_,
    ((isOpen_cone a).preimage (continuous_eval b)).prod (isOpen_cone b), ⟨hfab, hbx⟩⟩
  intro ⟨g, y⟩ hy
  exact haU ((show a < g b from hy.1).trans (homeomorph_strictMono g hy.2))

private theorem continuous_inverse_eval_joint :
    let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
    Continuous (fun p : (Node ≃ₜ Node) × Node ↦ p.1.symm p.2) := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun ⟨f, x⟩ hx ↦ ?_
  obtain ⟨q, hq, hqU⟩ := open_iff.mp hU (f.symm x) hx
  have hfx : f q < x := by
    simpa using homeomorph_strictMono f hq
  obtain ⟨a, hqa, hax⟩ := node_between hfx
  let left := branch a false 1 zero_lt_one
  let right := branch a true 1 zero_lt_one
  let l := f.symm (branch a false 2 (by norm_num))
  let r := f.symm (branch a true 2 (by norm_num))
  have hl : left < f l := by
    simpa [l, left] using branch_lt_branch a false zero_lt_one (by norm_num : (0 : ℚ) < 2)
      (by norm_num : (1 : ℚ) < 2)
  have hr : right < f r := by
    simpa [r, right] using branch_lt_branch a true zero_lt_one (by norm_num : (0 : ℚ) < 2)
      (by norm_num : (1 : ℚ) < 2)
  have hql : q < l := by
    have h := hqa.trans ((lt_branch a false 1 zero_lt_one).trans hl)
    simpa using homeomorph_strictMono f.symm h
  have hqr : q < r := by
    have h := hqa.trans ((lt_branch a true 1 zero_lt_one).trans hr)
    simpa using homeomorph_strictMono f.symm h
  let L := (fun g : Node ≃ₜ Node ↦ g l) ⁻¹' cone left
  let R := (fun g : Node ≃ₜ Node ↦ g r) ⁻¹' cone right
  refine mem_nhds_iff.mpr ⟨(L ∩ R) ×ˢ cone a, ?_, ?_, ⟨⟨hl, hr⟩, hax⟩⟩
  · intro ⟨g, y⟩ hy
    apply hqU
    have hgl := homeomorph_mono g hql.le
    have hgr := homeomorph_mono g hqr.le
    have hll : left ≤ g l := (show left < g l from hy.1.1).le
    have hrr : right ≤ g r := (show right < g r from hy.1.2).le
    have hh : (g q).height ≤ a.height := by
      by_contra! hn
      have h₁ := Set.ext_iff.mp (le_def.mp hgl).2 a.height
      have h₂ := Set.ext_iff.mp (le_def.mp hgr).2 a.height
      have h₃ := Set.ext_iff.mp (le_def.mp hll).2 a.height
      have h₄ := Set.ext_iff.mp (le_def.mp hrr).2 a.height
      have hleft : a.height ∉ left.marks := by
        simp only [left, branch, Bool.false_eq_true, ite_eq_right, not_false_eq_true, union_empty]
        exact fun ha ↦ (lt_irrefl _ : ¬a.height < a.height) (a.below ha)
      have hright : a.height ∈ right.marks := by simp [right, branch]
      have hfor : a.height < left.height := lt_add_of_pos_right _ zero_lt_one
      have hfrr : a.height < right.height := hfor
      simp only [mem_inter_iff, mem_Iio, hn, hfor, hfrr, and_true, hleft, hright,
        false_iff, true_iff] at h₁ h₂ h₃ h₄
      exact h₃ (h₁.mp (h₂.mpr h₄))
    have hga : g q ≤ a := lower_le hgl ((lt_branch a false 1 zero_lt_one).le.trans hll) hh
    have hgy : g q < y := hga.trans_lt hy.2
    change q < g.symm y
    simpa using homeomorph_strictMono g.symm hgy
  · exact (((isOpen_cone left).preimage (continuous_eval l)).inter
      ((isOpen_cone right).preimage (continuous_eval r))).prod (isOpen_cone a)

/-- Composition and inversion are continuous for the compact-open topology on this tree. -/
theorem compactOpen : CompactOpenHomeoGroup Node := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  constructor
  · rw [continuous_induced_rng]
    apply ContinuousMap.continuous_of_continuous_uncurry
    change Continuous (fun p : ((Node ≃ₜ Node) × (Node ≃ₜ Node)) × Node ↦
      p.1.2 (p.1.1 p.2))
    exact continuous_eval_joint.comp
      ((continuous_snd.comp continuous_fst).prodMk
        (continuous_eval_joint.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))
  · rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ continuous_inverse_eval_joint

open FrontierMined

/-- The rational-height branching tree resolves TBE-OP-5065. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x052CompactOpenHomeoGroupAndStronglyLocallyHomoH0D1E82 :=
  ⟨Node, inferInstance, compactOpen, slh, inferInstance, not_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5065
