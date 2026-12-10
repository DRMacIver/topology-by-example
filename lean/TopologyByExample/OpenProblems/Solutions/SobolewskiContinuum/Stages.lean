/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Basic

/-!
# A weakly chainable uniquely arcwise connected continuum: stages and incidences

For the concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full): the finite stages exhaust the
continuum and are closed; the intersections of the pieces glued at each step of the
construction of the stages are single points; the usual coordinates are injective on each
piece. The model and the arguments are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Uac

/-! ### Stages -/

/-- The stages lie in the continuum. -/
theorem stage_subset_Xset (n : ℕ) : stage n ⊆ Xset := by
  intro q hq
  simp only [stage, mem_union, mem_iUnion, exists_prop] at hq
  rcases hq with (((((h | h) | h) | h) | h) | ⟨k, -, h⟩) | ⟨k, -, h⟩
  · exact fiveOd_subset_Xset h
  · exact segI_subset_Xset h
  · exact segI'_subset_Xset h
  · exact line_subset_Xset one_mem_W h
  · exact line_subset_Xset neg_one_mem_W h
  · exact line_subset_Xset (acc_mem_W k) h
  · exact bridge_subset_Xset k h

theorem stage_zero : stage 0 = fiveOd ∪ segI ∪ segI' ∪ line 1 ∪ line (-1) ∪ line 2 := by
  ext q
  simp [stage, acc_zero]

theorem exists_le_succ' {P : ℕ → Prop} {n : ℕ} :
    (∃ i ≤ n + 1, P i) ↔ (∃ i ≤ n, P i) ∨ P (n + 1) := by
  constructor
  · rintro ⟨i, hi, h⟩
    rcases Nat.lt_or_eq_of_le hi with hi | rfl
    · exact Or.inl ⟨i, by omega, h⟩
    · exact Or.inr h
  · rintro (⟨i, hi, h⟩ | h)
    · exact ⟨i, by omega, h⟩
    · exact ⟨n + 1, le_rfl, h⟩

theorem exists_lt_succ' {P : ℕ → Prop} {n : ℕ} :
    (∃ i < n + 1, P i) ↔ (∃ i < n, P i) ∨ P n := by
  constructor
  · rintro ⟨i, hi, h⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hi | rfl
    · exact Or.inl ⟨i, hi, h⟩
    · exact Or.inr h
  · rintro (⟨i, hi, h⟩ | h)
    · exact ⟨i, by omega, h⟩
    · exact ⟨n, by omega, h⟩

theorem stage_succ (n : ℕ) : stage (n + 1) = stage n ∪ bridge n ∪ line (acc (n + 1)) := by
  ext q
  simp only [stage, mem_union, mem_iUnion, exists_prop, exists_le_succ', exists_lt_succ']
  generalize (∃ i ≤ n, q ∈ line (acc i)) = A
  generalize (∃ i < n, q ∈ bridge i) = B
  tauto

theorem stage_mono : Monotone stage := by
  refine monotone_nat_of_le_succ fun n ↦ ?_
  rw [stage_succ]
  exact subset_union_left.trans subset_union_left

theorem segI_subset_stage (n : ℕ) : segI ∪ segI' ⊆ stage n := by
  rintro q (h | h) <;> simp only [stage, mem_union] <;> tauto

theorem fiveOd_subset_stage (n : ℕ) : fiveOd ⊆ stage n := by
  intro q h; simp only [stage, mem_union]; tauto

theorem line_one_subset_stage (n : ℕ) : line 1 ∪ line (-1) ⊆ stage n := by
  rintro q (h | h) <;> simp only [stage, mem_union] <;> tauto

theorem line_acc_subset_stage {k n : ℕ} (h : k ≤ n) : line (acc k) ⊆ stage n := by
  intro q hq; simp only [stage, mem_union, mem_iUnion, exists_prop]
  exact Or.inl (Or.inr ⟨k, h, hq⟩)

theorem bridge_subset_stage {k n : ℕ} (h : k < n) : bridge k ⊆ stage n := by
  intro q hq; simp only [stage, mem_union, mem_iUnion, exists_prop]
  exact Or.inr ⟨k, h, hq⟩

/-- The continuum is the union of the stages. -/
theorem Xset_eq_iUnion_stage : Xset = ⋃ n, stage n := by
  apply Subset.antisymm
  · intro q hq
    rcases mem_Xset.1 hq with h | h | ⟨w, hw, h⟩ | ⟨k, h⟩ | h
    · exact mem_iUnion.2 ⟨0, segI_subset_stage 0 (Or.inl h)⟩
    · exact mem_iUnion.2 ⟨0, segI_subset_stage 0 (Or.inr h)⟩
    · rcases hw with rfl | rfl | ⟨k, rfl⟩
      · exact mem_iUnion.2 ⟨0, line_one_subset_stage 0 (Or.inl h)⟩
      · exact mem_iUnion.2 ⟨0, line_one_subset_stage 0 (Or.inr h)⟩
      · exact mem_iUnion.2 ⟨k, line_acc_subset_stage le_rfl h⟩
    · exact mem_iUnion.2 ⟨k + 1, bridge_subset_stage (Nat.lt_succ_self k) h⟩
    · exact mem_iUnion.2 ⟨0, fiveOd_subset_stage 0 h⟩
  · exact iUnion_subset stage_subset_Xset

theorem isClosed_stage (n : ℕ) : IsClosed (stage n) := by
  induction n with
  | zero =>
    rw [stage_zero]
    have h0 : IsClosed (fiveOd ∪ segI ∪ segI') :=
      ((isCompact_fiveOd.union isCompact_segI).union isCompact_segI').isClosed
    have hI : ∀ T : Set E4, fiveOd ∪ segI ∪ segI' ⊆ T → segI ∪ segI' ⊆ T := fun T hT ↦
      union_subset (fun _ h ↦ hT (Or.inl (Or.inr h))) (fun _ h ↦ hT (Or.inr h))
    have h1 := isClosed_union_line h0 (hI _ subset_rfl) 1
    have h2 := isClosed_union_line h1 (hI _ subset_union_left) (-1)
    exact isClosed_union_line h2 (hI _ (subset_union_left.trans subset_union_left)) 2
  | succ n ih =>
    rw [stage_succ]
    exact isClosed_union_line (ih.union (isCompact_bridge n).isClosed)
      ((segI_subset_stage n).trans subset_union_left) _

/-! ### Incidences used by the gluings -/

theorem armP_ptO (m : ℝ) : ArmP m ptO := by
  refine ⟨rfl, ⟨le_rfl, by norm_num [ptO]⟩, ?_, rfl⟩
  simp [ptO, gA]

theorem armH_ptO {e lo hi : ℝ} (hlo : lo ≤ 1) (hhi : 1 ≤ hi) : ArmH e lo hi ptO :=
  ⟨rfl, rfl, Or.inr ⟨rfl, hlo, hhi⟩⟩

theorem eq_ptO_of_armP_armP {m m' : ℝ} (hm : m ≠ m') {q : E4} (h : ArmP m q) (h' : ArmP m' q) :
    q = ptO := by
  obtain ⟨a, b, c, d⟩ := q
  obtain ⟨h1, -, h3, h4⟩ := h
  obtain ⟨-, -, h3', -⟩ := h'
  simp only at h1 h3 h4 h3'
  have hg : gA b = 0 := by
    have : (m - m') * gA b = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hm)
  have hb := gA_eq_zero hg
  simp only [ptO, h1, h3, hg, h4, mul_zero]
  rw [hb]

theorem eq_ptO_of_armP_armH {m e lo hi : ℝ} (hm : m ≠ 0) {q : E4} (h : ArmP m q)
    (h' : ArmH e lo hi q) : q = ptO := by
  obtain ⟨a, b, c, d⟩ := q
  obtain ⟨h1, -, h3, h4⟩ := h
  obtain ⟨h3', -, -⟩ := h'
  simp only at h1 h3 h4 h3'
  have hg : gA b = 0 := (mul_eq_zero.1 (h3.symm.trans h3')).resolve_left hm
  have hb := gA_eq_zero hg
  simp only [ptO, h1, hb, h3', h4]

theorem eq_ptO_of_armD_armB {q : E4} (h : ArmH 0 0 1 q) (h' : ArmH 2 1 2 q) : q = ptO := by
  obtain ⟨a, b, c, d⟩ := q
  obtain ⟨h3, h4, ⟨h1, -⟩ | ⟨h2, ha1, ha2⟩⟩ := h <;>
    obtain ⟨-, -, ⟨h1', -⟩ | ⟨-, ha1', -⟩⟩ := h' <;> simp only at * <;> try linarith
  have : a = 1 := le_antisymm ha2 ha1'
  simp only [ptO, this, h2, h3, h4]

theorem armA_inter_armC : armA ∩ armC = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨?_, ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armC_eq]; exact armP_ptO (-1)
  · rintro q ⟨h, h'⟩
    rw [armA_eq] at h; rw [armC_eq] at h'
    exact eq_ptO_of_armP_armP (by norm_num) h h'

theorem armAC_inter_armQ : (armA ∪ armC) ∩ armQ = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨Or.inl ?_, ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armQ_eq]; exact armP_ptO 2
  · rintro q ⟨h | h, h'⟩
    · rw [armA_eq] at h; rw [armQ_eq] at h'
      exact eq_ptO_of_armP_armP (by norm_num) h h'
    · rw [armC_eq] at h; rw [armQ_eq] at h'
      exact eq_ptO_of_armP_armP (by norm_num) h h'

theorem armACQ_inter_armD : (armA ∪ armC ∪ armQ) ∩ armD = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨Or.inl (Or.inl ?_), ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armD_eq]; exact armH_ptO (by norm_num) le_rfl
  · rintro q ⟨(h | h) | h, h'⟩ <;> rw [armD_eq] at h'
    · rw [armA_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armC_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armQ_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'

theorem armACQD_inter_armB : (armA ∪ armC ∪ armQ ∪ armD) ∩ armB = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨Or.inl (Or.inl (Or.inl ?_)), ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armB_eq]; exact armH_ptO le_rfl (by norm_num)
  · rintro q ⟨((h | h) | h) | h, h'⟩ <;> rw [armB_eq] at h'
    · rw [armA_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armC_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armQ_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armD_eq] at h; exact eq_ptO_of_armD_armB h h'

theorem fiveOd_eq_arms : fiveOd = armA ∪ armC ∪ armQ ∪ armD ∪ armB := by
  ext q; simp only [fiveOd, mem_union]; tauto

theorem segI_inter : segI ∩ segI' = ∅ := by
  ext q; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro h h'; have := (of_mem_segI h).1; rw [(of_mem_segI' h').1] at this; norm_num at this

theorem fiveOd_inter_segI : fiveOd ∩ segI = {((0 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ))} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨?_, ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩⟩, ?_⟩
  · rw [fiveOd_eq_arms, armD_eq]
    exact Or.inl (Or.inr ⟨rfl, rfl, Or.inl ⟨rfl, by norm_num, le_rfl⟩⟩)
  · rintro q ⟨h, h'⟩
    obtain ⟨h1, hb, -⟩ := of_mem_segI h'
    have hb' : q.2.1 = -1 := le_antisymm (b_le_of_mem_fiveOd h) hb.1
    rcases eq_of_mem_fiveOd_b h hb' with rfl | rfl | rfl | rfl | rfl <;>
      first | rfl | norm_num at h1

theorem fiveOd_segI_inter_segI' :
    (fiveOd ∪ segI) ∩ segI' = {((2 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ))} := by
  refine eq_singleton_iff_unique_mem.2
    ⟨⟨Or.inl ?_, ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩⟩, ?_⟩
  · rw [fiveOd_eq_arms, armB_eq]
    exact Or.inr ⟨rfl, rfl, Or.inl ⟨rfl, by norm_num, le_rfl⟩⟩
  · rintro q ⟨h | h, h'⟩
    · obtain ⟨h1, hb, -⟩ := of_mem_segI' h'
      have hb' : q.2.1 = -1 := le_antisymm (b_le_of_mem_fiveOd h) hb.1
      rcases eq_of_mem_fiveOd_b h hb' with rfl | rfl | rfl | rfl | rfl <;>
      first | rfl | norm_num at h1
    · have := (of_mem_segI h).1; rw [(of_mem_segI' h').1] at this; norm_num at this

theorem not_mem_segI_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q ∉ segI ∪ segI' := by
  have ha := fst_mem_Ioo_of_mem_line h
  rintro (h' | h')
  · rw [(of_mem_segI h').1] at ha; exact lt_irrefl _ ha.1
  · rw [(of_mem_segI' h').1] at ha; exact lt_irrefl _ ha.2

theorem not_mem_segI_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q ∉ segI ∪ segI' := by
  have ha := fst_of_mem_bridge h
  have h0 := alpha_mem_Ioo (sk k)
  rintro (h' | h')
  · rw [(of_mem_segI h').1] at ha; rw [← ha] at h0; exact lt_irrefl _ h0.1
  · rw [(of_mem_segI' h').1] at ha; rw [← ha] at h0; exact lt_irrefl _ h0.2

theorem not_mem_fiveOd_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q ∉ fiveOd := by
  intro h'; have := b_le_of_mem_fiveOd h'; rw [b_of_mem_bridge h] at this; norm_num at this

/-- Gluing a page `w ∈ {1, -1, 2}` to a set meeting it only in the 5-od. -/
theorem inter_line_of_fiveOd {T : Set E4} {w : ℝ} (hw : w = 1 ∨ w = -1 ∨ w = 2)
    (hT : T ⊆ fiveOd ∪ segI ∪ segI' ∪ ⋃ v ∈ ({v | v ≠ w} : Set ℝ), line v)
    (hfT : fiveOd ⊆ T) : T ∩ line w = {pt 0 w} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨hfT ?_, pt_mem_line 0 w⟩, ?_⟩
  · rw [fiveOd_eq_arms, pt_zero]
    rcases hw with rfl | rfl | rfl
    · rw [armA_eq]
      exact Or.inl (Or.inl (Or.inl (Or.inl ⟨rfl, by norm_num, by norm_num [gA], rfl⟩)))
    · rw [armC_eq]
      exact Or.inl (Or.inl (Or.inl (Or.inr ⟨rfl, by norm_num, by norm_num [gA], rfl⟩)))
    · rw [armQ_eq]; exact Or.inl (Or.inl (Or.inr ⟨rfl, by norm_num, by norm_num [gA], rfl⟩))
  · rintro q ⟨h, h'⟩
    rcases hT h with ((h | h) | h) | h
    · obtain ⟨s, rfl⟩ := h'
      obtain ⟨rfl, -⟩ := pt_mem_fiveOd h
      rfl
    · exact (not_mem_segI_of_mem_line h' (Or.inl h)).elim
    · exact (not_mem_segI_of_mem_line h' (Or.inr h)).elim
    · obtain ⟨v, hv, h⟩ := mem_iUnion₂.1 h
      exact (Set.disjoint_left.1 (line_disjoint hv) h h').elim

theorem pt_sk_mem_bridge (k : ℕ) : pt (sk k) (acc k) ∈ bridge k ∧
    pt (sk k) (acc (k + 1)) ∈ bridge k := by
  have h0 : bridgePt k 0 ∈ bridge k := ⟨0, ⟨le_rfl, Real.pi_pos.le⟩, rfl⟩
  have hπ : bridgePt k π ∈ bridge k := ⟨π, ⟨Real.pi_pos.le, le_rfl⟩, rfl⟩
  rw [bridgePt_zero] at h0; rw [bridgePt_pi] at hπ
  rcases wPlus_wMinus k with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [h1] at h0; rw [h2] at hπ; exact ⟨h0, hπ⟩
  · rw [h1] at h0; rw [h2] at hπ; exact ⟨hπ, h0⟩

theorem mem_bridge_line {q : E4} {k : ℕ} {w : ℝ} (h : q ∈ bridge k) (hl : q ∈ line w) :
    q = pt (sk k) w ∧ (w = acc k ∨ w = acc (k + 1)) := by
  obtain ⟨h1, h2⟩ := bridge_inter_line h hl
  refine ⟨h1, ?_⟩
  rcases wPlus_wMinus k with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;> rw [h3, h4] at h2 <;> tauto

theorem mem_stage {q : E4} {n : ℕ} : q ∈ stage n ↔ q ∈ fiveOd ∨ q ∈ segI ∨ q ∈ segI' ∨
    q ∈ line 1 ∨ q ∈ line (-1) ∨ (∃ k ≤ n, q ∈ line (acc k)) ∨ (∃ k < n, q ∈ bridge k) := by
  simp only [stage, mem_union, mem_iUnion, exists_prop, or_assoc]

theorem stage_inter_bridge (n : ℕ) : stage n ∩ bridge n = {pt (sk n) (acc n)} := by
  refine eq_singleton_iff_unique_mem.2
    ⟨⟨line_acc_subset_stage le_rfl (pt_mem_line _ _), (pt_sk_mem_bridge n).1⟩, ?_⟩
  rintro q ⟨h, h'⟩
  rcases mem_stage.1 h with h | h | h | h | h | ⟨k, hk, h⟩ | ⟨k, hk, h⟩
  · exact (not_mem_fiveOd_of_mem_bridge h' h).elim
  · exact (not_mem_segI_of_mem_bridge h' (Or.inl h)).elim
  · exact (not_mem_segI_of_mem_bridge h' (Or.inr h)).elim
  · obtain ⟨-, h2 | h2⟩ := mem_bridge_line h' h
    · exact (acc_ne_one n h2.symm).elim
    · exact (acc_ne_one _ h2.symm).elim
  · obtain ⟨-, h2 | h2⟩ := mem_bridge_line h' h
    · exact (acc_ne_neg_one n h2.symm).elim
    · exact (acc_ne_neg_one _ h2.symm).elim
  · obtain ⟨h1, h2 | h2⟩ := mem_bridge_line h' h
    · rw [h1, h2]
    · have := acc_injective h2; omega
  · exact (Set.disjoint_left.1 (bridge_disjoint (show n ≠ k by omega)) h' h).elim

theorem not_mem_line_acc_succ {q : E4} {n : ℕ} (h : q ∈ stage n) (h' : q ∈ line (acc (n + 1))) :
    False := by
  rcases mem_stage.1 h with h | h | h | h | h | ⟨k, hk, h⟩ | ⟨k, hk, h⟩
  · obtain ⟨s, rfl⟩ := h'
    obtain ⟨-, hw | hw | hw⟩ := pt_mem_fiveOd h
    · exact acc_ne_one _ hw
    · exact acc_ne_neg_one _ hw
    · rw [← acc_zero] at hw; have := acc_injective hw; omega
  · exact not_mem_segI_of_mem_line h' (Or.inl h)
  · exact not_mem_segI_of_mem_line h' (Or.inr h)
  · exact Set.disjoint_left.1 (line_disjoint (acc_ne_one (n + 1))) h' h
  · exact Set.disjoint_left.1 (line_disjoint (acc_ne_neg_one (n + 1))) h' h
  · exact Set.disjoint_left.1 (line_disjoint (fun e ↦ by have := acc_injective e; omega)) h' h
  · obtain ⟨-, h2 | h2⟩ := mem_bridge_line h h'
    · have := acc_injective h2; omega
    · have := acc_injective h2; omega

theorem stage_bridge_inter_line (n : ℕ) :
    (stage n ∪ bridge n) ∩ line (acc (n + 1)) = {pt (sk n) (acc (n + 1))} := by
  refine eq_singleton_iff_unique_mem.2
    ⟨⟨Or.inr (pt_sk_mem_bridge n).2, pt_mem_line _ _⟩, ?_⟩
  rintro q ⟨h | h, h'⟩
  · exact (not_mem_line_acc_succ h h').elim
  · obtain ⟨h1, h2 | h2⟩ := mem_bridge_line h h'
    · have := acc_injective h2; omega
    · exact h1

/-! ### Coordinates injective on the pieces -/

theorem injOn_fst_line (w : ℝ) : InjOn Prod.fst (line w) := by
  rintro _ ⟨s, rfl⟩ _ ⟨s', rfl⟩ h
  rw [alpha_injective h]

theorem injOn_b_segI : InjOn (fun q : E4 ↦ q.2.1) segI := by
  rintro _ ⟨b, -, rfl⟩ _ ⟨b', -, rfl⟩ h
  simp only at h; rw [h]

theorem injOn_b_segI' : InjOn (fun q : E4 ↦ q.2.1) segI' := by
  rintro _ ⟨b, -, rfl⟩ _ ⟨b', -, rfl⟩ h
  simp only at h; rw [h]

theorem injOn_b_arm (m : ℝ) : InjOn (fun q : E4 ↦ q.2.1) {q | ArmP m q} := by
  rintro ⟨a, b, c, d⟩ ⟨h1, -, h3, h4⟩ ⟨a', b', c', d'⟩ ⟨h1', -, h3', h4'⟩ h
  simp only at h h1 h3 h4 h1' h3' h4'
  subst h
  rw [h1, h3, h4, h1', h3', h4']

theorem injOn_armD : InjOn (fun q : E4 ↦ q.1 - q.2.1) {q | ArmH 0 0 1 q} := by
  rintro ⟨a, b, c, d⟩ ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩ ⟨a', b', c', d'⟩
    ⟨h3', h4', ⟨h1', hb1', hb2'⟩ | ⟨h2', ha1', ha2'⟩⟩ h <;>
    simp only at * <;> subst h3 h4 h3' h4'
  · have : b = b' := by linarith
    rw [h1, h1', this]
  · have hb : b = -3 := by linarith
    have ha : a' = 0 := by linarith
    rw [h1, hb, h2', ha]
  · have hb : b' = -3 := by linarith
    have ha : a = 0 := by linarith
    rw [h1', hb, h2, ha]
  · have : a = a' := by linarith
    rw [h2, h2', this]

theorem injOn_armB : InjOn (fun q : E4 ↦ -q.1 - q.2.1) {q | ArmH 2 1 2 q} := by
  rintro ⟨a, b, c, d⟩ ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩ ⟨a', b', c', d'⟩
    ⟨h3', h4', ⟨h1', hb1', hb2'⟩ | ⟨h2', ha1', ha2'⟩⟩ h <;>
    simp only at * <;> subst h3 h4 h3' h4'
  · have : b = b' := by linarith
    rw [h1, h1', this]
  · have hb : b = -3 := by linarith
    have ha : a' = 2 := by linarith
    rw [h1, hb, h2', ha]
  · have hb : b' = -3 := by linarith
    have ha : a = 2 := by linarith
    rw [h1', hb, h2, ha]
  · have : a = a' := by linarith
    rw [h2, h2', this]

end Uac

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
