/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParityTreeBasis
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# The path obstruction in the parity tree

A path reaching a limit from the rest of its punctured cone must cross
arbitrarily late children, while avoiding the focal points of one parity.
Crossing any one of those children gives a closed subinterval on which
the same obstruction recurs. Nested closed intervals would force a point
with an infinitely long address.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ParityTree

open ParityTree.Space

private def tips (w : List ℕ) : Set Space := insert (p w) (range (r w))

private def side (w : List ℕ) (s : Set ℕ) : Set Space := ⋃ i ∈ s, Bq (i :: w)

variable {w : List ℕ} {x : Space} {j i k : ℕ}

private theorem open_side (w : List ℕ) (s : Set ℕ) : IsOpen (side w s) :=
  isOpen_biUnion fun _ _ ↦ open_Bq _

private theorem unique_index (h : x ∈ cone (i :: w)) (g : x ∈ cone (j :: w)) : i = j :=
  (List.cons.inj ((List.suffix_of_suffix_length_le
    (mem_cone.mp h) (mem_cone.mp g) le_rfl).eq_of_length rfl)).1

private theorem not_child (ha : addr x = w) (h : x ∈ cone (i :: w)) : False := by
  have he := (mem_cone.mp h).length_le
  rw [ha] at he
  simp at he

private theorem outside_prev (hx : x ∈ Y w) (he : x ∈ prevEdges w) : False := by
  rcases w with _ | ⟨_ | j, w⟩
  · exact he
  · exact he
  change x = e w j at he
  subst x
  exact not_child (w := w) rfl hx.1

private theorem outside_incoming (hx : x ∈ Y w) (he : x ∈ incomingEdges w) : False := by
  cases w with
  | nil => exact he
  | cons j w =>
    change x = e w j at he
    subst x
    exact not_child (w := w) rfl hx.1

private theorem cone_to_Bq (h : x ∈ cone w) : x ∈ Bq w := by
  by_cases he : x = q w
  · exact .inl he
  exact Z_subset_Bq w (Y_subset_Z w ⟨h, he⟩)

private theorem at_child (hx : x ∈ Y w) (h : x ∈ Bq (i :: w)) :
    x ∈ cone (i :: w) ∨ ∃ n, x = e w n ∧ (i = n ∨ i = n + 1) := by
  rcases h with h | (((h | h) | h) | h)
  · exact .inl (by rw [h]; simp)
  · exact .inl h.1
  · exact .inr ⟨i, h, .inl rfl⟩
  · cases i with
    | zero => exact h.elim
    | succ n => exact .inr ⟨n, h, .inr rfl⟩
  cases i with
  | zero => exact (outside_prev hx h).elim
  | succ n => exact h.elim

private theorem in_side_iff (hx : x ∈ Y w) (s : Set ℕ) :
    x ∈ side w s ↔ (∃ i ∈ s, x ∈ cone (i :: w)) ∨
      ∃ n, x = e w n ∧ (n ∈ s ∨ n + 1 ∈ s) := by
  constructor
  · intro h
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
    rcases at_child hx hm with h | ⟨n, rfl, rfl | rfl⟩
    · exact .inl ⟨i, hi, h⟩
    · exact .inr ⟨_, rfl, .inl hi⟩
    exact .inr ⟨n, rfl, .inr hi⟩
  rintro (⟨i, hi, h⟩ | ⟨n, rfl, hn | hn⟩)
  · exact mem_iUnion₂.mpr ⟨i, hi, cone_to_Bq h⟩
  · exact mem_iUnion₂.mpr ⟨n, hn, Z_subset_Bq _ (.inl (.inr rfl))⟩
  exact mem_iUnion₂.mpr ⟨n + 1, hn, Z_subset_Bq _ (.inr rfl)⟩

private theorem child_side (hx : x ∈ cone (i :: w)) (s : Set ℕ) :
    x ∈ side w s ↔ i ∈ s := by
  rw [in_side_iff (child_subset w i hx)]
  constructor
  · rintro (⟨j, hj, hm⟩ | ⟨n, rfl, _⟩)
    · exact (unique_index hx hm).symm ▸ hj
    exact (not_child (w := w) rfl hx).elim
  exact fun hi ↦ .inl ⟨_, hi, hx⟩

private theorem edge_side (w : List ℕ) (i : ℕ) (s : Set ℕ) :
    e w i ∈ side w s ↔ i ∈ s ∨ i + 1 ∈ s := by
  rw [in_side_iff (e_mem_Y _ _)]
  constructor
  · rintro (⟨j, _, hm⟩ | ⟨n, he, hn⟩)
    · exact (not_child (w := w) rfl hm).elim
    exact (e.inj he).2.symm ▸ hn
  exact fun hi ↦ .inr ⟨_, rfl, hi⟩

private theorem tip_addr (h : x ∈ tips w) : addr x = w := by
  rcases h with rfl | ⟨_, rfl⟩ <;> rfl

private theorem tip_not_side (hx : x ∈ Y w) (h : x ∈ tips w) {s : Set ℕ}
    (hs : x ∈ side w s) : False := by
  rcases (in_side_iff hx s).mp hs with ⟨_, _, hm⟩ | ⟨n, rfl, _⟩
  · exact not_child (tip_addr h) hm
  simp [tips] at h

private theorem side_full (hx : x ∈ Y w) (h : x ∉ tips w) : x ∈ side w univ := by
  rcases decompose hx with rfl | ⟨b, rfl⟩ | ⟨i, rfl⟩ | ⟨i, hi⟩
  · exact (h (.inl rfl)).elim
  · exact (h (.inr (mem_range_self _))).elim
  · exact (edge_side _ _ _).mpr (.inl trivial)
  exact (child_side hi _).mpr trivial

private theorem child_case (hx : x ∈ Bq (i :: w)) :
    x ∈ Y w ∨ x ∈ prevEdges w := by
  rcases hx with h | (((h | h) | h) | h)
  · exact .inl (child_subset _ i (by rw [h]; simp))
  · exact .inl (child_subset _ i h.1)
  · change x = e w i at h
    exact .inl (h.symm ▸ e_mem_Y _ _)
  · cases i with
    | zero => exact h.elim
    | succ n =>
      change x = e w n at h
      exact .inl (h.symm ▸ e_mem_Y _ _)
  cases i with
  | zero => exact .inr h
  | succ n => exact h.elim

private theorem deep_child (hi : 1 ≤ i) (hx : x ∈ Bq (i :: w)) : x ∈ Y w := by
  cases i with
  | zero => omega
  | succ n =>
    rcases hx with h | (((h | h) | h) | h)
    · exact child_subset _ (n+1) (by rw [h]; simp)
    · exact child_subset _ _ h.1
    · change x = e w (n+1) at h
      exact h.symm ▸ e_mem_Y _ _
    · change x = e w n at h
      exact h.symm ▸ e_mem_Y _ _
    exact h.elim

private theorem tips_Br (hx : x ∈ tips w) : ∃ b, ∀ N, x ∈ Br w b N := by
  rcases hx with rfl | ⟨b, rfl⟩
  · exact ⟨false, fun _ ↦ .inr (.inl (.inl rfl))⟩
  exact ⟨b, fun _ ↦ .inl rfl⟩

private theorem Br_cases {b : Bool} {N : ℕ} (hx : x ∈ Br w b N) :
    x ∈ tips w ∨ x ∈ incomingEdges w ∨
      ∃ i ≥ N, x ∈ Bq (i :: w) ∧ (x = q (i :: w) → parity i = b) := by
  rcases hx with rfl | ((rfl | (hx | hx)) | hx)
  · exact .inl (.inr (mem_range_self _))
  · exact .inl (.inl rfl)
  · exact .inr (.inl hx)
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hx
    refine .inr (.inr ⟨i, hi, Z_subset_Bq _ hm, ?_⟩)
    rintro rfl
    rcases hm with ((h | h) | h)
    · exact (h.2 rfl).elim
    · cases h
    cases i <;> simp [prevEdges] at h
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hx
  split at hm
  · exact .inr (.inr ⟨i, hi, hm, fun _ ↦ by assumption⟩)
  exact hm.elim

private theorem Br_child {b : Bool} {N : ℕ} (hx : x ∈ Br w b N)
    (hy : x ∈ Y w) (hn : x ∉ tips w) :
    ∃ i ≥ N, x ∈ Bq (i :: w) ∧ (x = q (i :: w) → parity i = b) := by
  exact ((Br_cases hx).resolve_left hn).resolve_left (outside_incoming hy)

/-- No sufficiently small neighbourhood at the tips contains all the focal points. -/
private theorem omit_parity {b : Bool} (hj : parity j ≠ b) : q (j :: w) ∉ Br w b 1 := by
  intro h
  have hy := child_subset w j (show q (j :: w) ∈ cone (j :: w) by simp)
  obtain ⟨i, _, hm, he⟩ := Br_child h hy (by simp [tips])
  rcases at_child hy hm with hx | ⟨_, hh, _⟩
  · obtain rfl := unique_index (show q (j :: w) ∈ cone (j :: w) by simp) hx
    exact hj (he rfl)
  cases hh

private theorem right_of_tip {b : Bool} (hx : x ∈ Br w b (j + 2)) (hy : x ∈ Y w)
    (hn : x ∉ tips w) : x ∈ side w (Ioi j) := by
  obtain ⟨i, hi, hm, _⟩ := Br_child hx hy hn
  exact mem_iUnion₂.mpr ⟨i, show j < i by omega, hm⟩

private theorem disjoint_sides (hy : x ∈ Y w)
    (hl : x ∈ side w (Iio j)) (hr : x ∈ side w (Ioi j)) : False := by
  rcases (in_side_iff hy _).mp hl with ⟨i, hi, hm⟩ | ⟨i, rfl, hi⟩
  · exact not_lt_of_ge (le_of_lt (show i < j from hi)) ((child_side hm _).mp hr)
  rw [edge_side] at hr
  simp only [mem_Iio, mem_Ioi] at hi hr
  omega

private theorem between (hy : x ∈ Y w) (hn : x ∉ tips w) (hq : x ≠ q (j :: w))
    (hl : x ∉ side w (Iio j)) (hr : x ∉ side w (Ioi j)) : x ∈ Y (j :: w) := by
  rcases decompose hy with rfl | ⟨b, rfl⟩ | ⟨i, rfl⟩ | ⟨i, hi⟩
  · exact (hn (.inl rfl)).elim
  · exact (hn (.inr (mem_range_self _))).elim
  · simp only [edge_side, mem_Iio, mem_Ioi] at hl hr
    omega
  have he : i = j := le_antisymm
    (le_of_not_gt fun h ↦ hr ((child_side hi _).mpr h))
    (le_of_not_gt fun h ↦ hl ((child_side hi _).mpr h))
  exact ⟨he ▸ hi, hq⟩

private theorem left_boundary
    (hl : x ∈ closure (side w (Iio j))) : x ∉ tips (j :: w) := by
  intro ht
  obtain ⟨b, hb⟩ := tips_Br ht
  obtain ⟨z, hz, hm⟩ := mem_closure_iff.mp hl _ (open_Br _ _ _) (hb 1)
  rcases Br_cases hz with h | h | ⟨i, hi, h, _⟩
  · exact lt_irrefl j ((child_side (mem_cone.mpr
      (show j :: w <:+ addr z by rw [tip_addr h])) _).mp hm)
  · change z = e w j at h
    subst z
    simp [edge_side] at hm
  exact lt_irrefl j ((child_side (deep_child hi h).1 _).mp hm)

private theorem right_boundary (hy : x ∈ Y (j :: w))
    (hr : x ∈ closure (side w (Ioi j))) : x ∈ tips (j :: w) := by
  by_contra hn
  obtain ⟨z, hz, hm⟩ := mem_closure_iff.mp hr _ (open_side _ _) (side_full hy hn)
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hz
  rcases child_case hi with h | h
  · exact lt_irrefl j ((child_side h.1 _).mp hm)
  cases j with
  | zero => exact h
  | succ k =>
    change z = e w k at h
    subst z
    simp [edge_side] at hm

variable {f : ℝ → Space} {a b : ℝ}

/-- The last visit to one open set before the first visit to another,
with endpoints taken in their closures. -/
private theorem gap (hf : Continuous f) (hab : a ≤ b) {U V : Set Space}
    (hu : IsOpen U) (hv : IsOpen V) (ha : f a ∈ U) (hb : f b ∈ V)
    (hd : ∀ t ∈ Icc a b, f t ∈ U → f t ∈ V → False) :
    ∃ c d : ℝ, a ≤ c ∧ c ≤ d ∧ d ≤ b ∧ f c ∈ closure U ∧ f d ∈ closure V ∧
      ∀ t ∈ Icc c d, f t ∉ U ∧ f t ∉ V := by
  let B := Icc a b ∩ f ⁻¹' V
  have hn : B.Nonempty := ⟨b, right_mem_Icc.mpr hab, hb⟩
  have hk : IsCompact (closure B) :=
    isCompact_Icc.of_isClosed_subset isClosed_closure
      (closure_minimal inter_subset_left isClosed_Icc)
  obtain ⟨d, hdm, hdmin⟩ := hk.exists_isLeast hn.closure
  have hdab : d ∈ Icc a b := closure_minimal inter_subset_left isClosed_Icc hdm
  have hdu : f d ∉ U := by
    intro h
    obtain ⟨t, ht, htx, htv⟩ := mem_closure_iff.mp hdm _ (hu.preimage hf) h
    exact hd t htx ht htv
  have had : a < d := lt_of_le_of_ne hdab.1 fun he ↦ hdu (he ▸ ha)
  have hnV (t : ℝ) (ht : t ∈ Icc a d) : f t ∉ V := by
    intro h
    have he := ht.2.antisymm (hdmin (subset_closure
      (show t ∈ B from ⟨⟨ht.1, ht.2.trans hdab.2⟩, h⟩)))
    subst t
    obtain ⟨u, hu', hv'⟩ := exists_Ioc_subset_of_mem_nhds' ((hv.preimage hf).mem_nhds
      (show d ∈ f ⁻¹' V from h)) had
    obtain ⟨v, hvu, hvd⟩ := exists_between hu'.2
    exact hvd.not_ge (hdmin (subset_closure ⟨⟨hu'.1.trans hvu.le, hvd.le.trans hdab.2⟩,
      hv' ⟨hvu, hvd.le⟩⟩))
  let A := Icc a d ∩ f ⁻¹' U
  have hna : A.Nonempty := ⟨a, left_mem_Icc.mpr had.le, ha⟩
  have hka : IsCompact (closure A) :=
    isCompact_Icc.of_isClosed_subset isClosed_closure
      (closure_minimal inter_subset_left isClosed_Icc)
  obtain ⟨c, hcm, hcmax⟩ := hka.exists_isGreatest hna.closure
  have hcad : c ∈ Icc a d := closure_minimal inter_subset_left isClosed_Icc hcm
  refine ⟨c, d, hcad.1, hcad.2, hdab.2, hf.closure_preimage_subset _
    (closure_mono inter_subset_right hcm), hf.closure_preimage_subset _
    (closure_mono inter_subset_right hdm), fun t ht ↦ ⟨?_, hnV t ⟨hcad.1.trans ht.1, ht.2⟩⟩⟩
  intro h
  have he := ht.1.antisymm (hcmax (subset_closure
    (show t ∈ A from ⟨⟨hcad.1.trans ht.1, ht.2⟩, h⟩)))
  subst t
  have hcd := lt_of_le_of_ne hcad.2 fun he ↦ hdu (he ▸ h)
  obtain ⟨u, hu', hv'⟩ := exists_Ico_subset_of_mem_nhds' ((hu.preimage hf).mem_nhds
    (show c ∈ f ⁻¹' U from h)) hcd
  obtain ⟨v, hvc, hvu⟩ := exists_between hu'.1
  exact hvc.not_ge (hcmax (subset_closure
    ⟨⟨hcad.1.trans hvc.le, hvu.le.trans hu'.2⟩, hv' ⟨hvc.le, hvu⟩⟩))

private theorem choose_index (hx : x ∈ Y w) (hn : x ∉ tips w) (b : Bool) :
    ∃ j, parity j ≠ b ∧ x ∈ side w (Iio j) := by
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (side_full hx hn)
  obtain ⟨j, hj, hb⟩ : ∃ j > i, parity j ≠ b := by
    cases b with
    | false => exact ⟨2 * i + 2, by omega, by simp [parity]⟩
    | true => exact ⟨2 * i + 1, by omega, by simp [parity]⟩
  exact ⟨j, hb, mem_iUnion₂.mpr ⟨i, hj, hi⟩⟩

private theorem interval_step (hf : Continuous f) (hab : a ≤ b)
    (hy : ∀ t ∈ Icc a b, f t ∈ Y w) (ha : f a ∉ tips w) (hb : f b ∈ tips w) :
    ∃ j c d, a ≤ c ∧ c ≤ d ∧ d ≤ b ∧ (∀ t ∈ Icc c d, f t ∈ Y (j :: w)) ∧
      f c ∉ tips (j :: w) ∧ f d ∈ tips (j :: w) := by
  have hc := isCompact_Icc (a := a) (b := b) |>.diff ((open_side w univ).preimage hf)
  obtain ⟨s, ⟨hs, hs'⟩, hmin⟩ := hc.exists_isLeast
    ⟨b, right_mem_Icc.mpr hab, tip_not_side (hy b (right_mem_Icc.mpr hab)) hb⟩
  have ht : f s ∈ tips w := by_contra fun h ↦ hs' (side_full (hy s hs) h)
  have has : a < s := lt_of_le_of_ne hs.1 fun he ↦ ha (he.symm ▸ ht)
  have hn (t) (hat : a ≤ t) (hts : t < s) : f t ∉ tips w := by
    intro h
    have htab : t ∈ Icc a b := ⟨hat, hts.le.trans hs.2⟩
    exact hts.not_ge (hmin ⟨htab, tip_not_side (hy t htab) h⟩)
  obtain ⟨z, hz⟩ := tips_Br ht
  have htail (N : ℕ) : ∃ t ∈ Ioo a s, ∀ u ∈ Icc t s, f u ∈ Br w z N := by
    obtain ⟨t, ht, hu⟩ := exists_Ioc_subset_of_mem_nhds'
      (((open_Br w z N).preimage hf).mem_nhds (show s ∈ f ⁻¹' Br w z N from hz N)) has
    obtain ⟨v, htv, hvs⟩ := exists_between ht.2
    exact ⟨v, ⟨ht.1.trans_lt htv, hvs⟩, fun u hh ↦ hu ⟨htv.trans_le hh.1, hh.2⟩⟩
  obtain ⟨u, hu, hU⟩ := htail 1
  obtain ⟨j, hj, hl⟩ := choose_index (hy u ⟨hu.1.le, hu.2.le.trans hs.2⟩)
    (hn u hu.1.le hu.2) z
  obtain ⟨v, hv, hV⟩ := htail (j+2)
  let m := max u v
  have hm : m < s := max_lt hu.2 hv.2
  have ha' : a ≤ m := hu.1.le.trans (le_max_left _ _)
  have hr := right_of_tip (hV m ⟨le_max_right _ _, hm.le⟩)
    (hy m ⟨ha', hm.le.trans hs.2⟩) (hn m ha' hm)
  obtain ⟨c, d, huc, hcd, hdm, hcl, hdr, hmid⟩ := gap hf (le_max_left u v)
    (open_side _ _) (open_side _ _) hl hr (fun t h ↦ disjoint_sides
      (hy t ⟨hu.1.le.trans h.1, h.2.trans (hm.le.trans hs.2)⟩))
  have hac := hu.1.le.trans huc
  have hds := hdm.trans_lt hm
  have step (t) (h : t ∈ Icc c d) : f t ∈ Y (j :: w) :=
    between (hy t ⟨hac.trans h.1, h.2.trans (hds.le.trans hs.2)⟩)
      (hn t (hac.trans h.1) (h.2.trans_lt hds))
      (fun he ↦ omit_parity hj (he ▸ hU t ⟨huc.trans h.1, h.2.trans hds.le⟩))
      (hmid t h).1 (hmid t h).2
  exact ⟨j, c, d, hac, hcd, hds.le.trans hs.2, step,
    left_boundary hcl,
    right_boundary (step d (right_mem_Icc.mpr hcd)) hdr⟩

private structure Segment (f : ℝ → Space) where
  word : List ℕ
  left : ℝ
  right : ℝ
  le : left ≤ right
  inside : ∀ t ∈ Icc left right, f t ∈ Y word
  start : f left ∉ tips word
  finish : f right ∈ tips word

private theorem impossible (hf : Continuous f) (s : Segment f) : False := by
  have step (u : Segment f) : ∃ v : Segment f, u.left ≤ v.left ∧ v.right ≤ u.right ∧
      u.word.length + 1 = v.word.length := by
    obtain ⟨j, c, d, hl, hcd, hr, hi, hc, hd⟩ :=
      interval_step hf u.le u.inside u.start u.finish
    exact ⟨⟨j :: u.word, c, d, hcd, hi, hc, hd⟩, hl, hr, rfl⟩
  choose next hn using step
  let seq : ℕ → Segment f := Nat.rec s fun _ t ↦ next t
  let I (n : ℕ) := Icc (seq n).left (seq n).right
  have dec (n : ℕ) : I (n + 1) ⊆ I n :=
    Icc_subset_Icc (hn (seq n)).1 (hn (seq n)).2.1
  have len (n : ℕ) : n ≤ (seq n).word.length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (hn (seq n)).2.2 ▸ Nat.succ_le_succ ih
  obtain ⟨t, ht⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed I dec
    (fun n ↦ nonempty_Icc.mpr (seq n).le) isCompact_Icc (fun _ ↦ isClosed_Icc)
  let n := (addr (f t)).length + 1
  have h := (mem_cone.mp ((seq n).inside t (mem_iInter.mp ht n)).1).length_le
  exact Nat.not_succ_le_self _ ((len n).trans h)

private theorem not_joined (i : ℕ) : ¬ JoinedIn (Y []) (p []) (p [i]) := by
  intro h
  obtain ⟨γ, hγ⟩ := h.symm
  refine impossible γ.continuous_extend ⟨[], 0, 1, zero_le_one, fun t ht ↦ ?_, ?_, ?_⟩
  · rw [Path.extend_apply γ ht]
    exact hγ _
  · simp [tips]
  simp [tips]

/-- Removing the focal point at the root destroys path connectedness. -/
theorem not_path_root : ¬ IsPathConnected (Y []) := by
  intro h
  exact not_joined 0 (h.joinedIn _ (p_mem_Y _) _ (child_subset [] 0 (p_mem_Y _).1))

/-- Every neighbourhood of the ordinary limit contains a point that cannot
be joined to it inside the punctured root cone. -/
theorem not_locallyPathConnected : ¬ LocallyPathConnectedSpace Space := by
  intro _
  have h := pathComponentIn_mem_nhds (open_root.mem_nhds (p_mem_Y []))
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨i, hi⟩ := ((rules ho).tail [] hx).exists
  exact not_joined i (hv (hi (p_mem_Y _)))

end TopologyByExample.ParityTree
