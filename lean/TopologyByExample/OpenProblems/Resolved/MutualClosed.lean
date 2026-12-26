/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.Flow
import TopologyByExample.OpenProblems.Resolved.LabelChain

/-!
# Metrizable spaces which are closed subspaces of each other and are not `l`-equivalent

There are separable metrizable spaces `X` and `Y`, each homeomorphic to a closed subspace of the
other, such that `C_p(X)` and `C_p(Y)` are not linearly homeomorphic. Both are spaces of labelled
points, where the length of the sequence of a label at the position `j` is at most `2 * j + 1` in
`X` and at most `2 * j` in `Y`. A label with a sequence of length `r` occurs in `X` and in `Y` at
the same positions if `r` is even, and at one more position in `X` if `r` is odd. A linear
homeomorphism gives mutually inverse matrices for almost every label, which must therefore shift the
positions by one if `r` is odd, and not at all if `r` is even. Labels with sequences of increasing
length can be chosen such that these matrices change little in total along the way, in a region of
positions of bounded size through which every shift has to pass. Since the number of labels in such
a chain is not bounded, this is impossible.

This answers a question of Arhangel'skii in the negative. For compact metrizable spaces the answer
is positive.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

private theorem finite_row {S S' : Set Pts} (a : S → S' →₀ ℝ) (w : Pts) (i : Idx) :
    {k | mat a w (pt k i) ≠ 0}.Finite := by
  by_cases h : w ∈ S
  · refine Finite.of_finite_image (f := fun k ↦ pt k i) (((a ⟨w, h⟩).support.finite_toSet.image
      Subtype.val).subset ?_) fun k _ k' _ hk ↦ (pt_inj.1 hk).1
    rintro _ ⟨k, hk, rfl⟩
    have hk : mat a w (pt k i) ≠ 0 := hk
    obtain ⟨-, h2⟩ := mem_of_mat_ne_zero hk
    exact ⟨⟨_, h2⟩, Finsupp.mem_support_iff.2 (by rwa [← mat_eq]), rfl⟩
  · refine Set.finite_empty.subset fun k hk ↦ ?_
    have hk : mat a w (pt k i) ≠ 0 := hk
    exact (h (mem_of_mat_ne_zero hk).1).elim

private theorem sum_variation {K K' : ℕ → ℕ} {a : sub K → sub K' →₀ ℝ} {Ω : Finset ℕ} {s : ℕ → Idx}
    {R j : ℕ} {C ε : ℝ} (hε : R * ε ≤ 1)
    (hs : ∀ r < R, mass a Ω (s r) j + ∑ k ∈ Ω, |mat a (pt j (s (r + 1))) (pt k (s (r + 1))) -
      mat a (pt j (s r)) (pt k (s r))| - ε ≤ mass a Ω (s (r + 1)) j)
    (hC : mass a Ω (s R) j ≤ C) :
    ∑ r ∈ Finset.range R, ∑ k ∈ Ω, |mat a (pt j (s (r + 1))) (pt k (s (r + 1))) -
      mat a (pt j (s r)) (pt k (s r))| ≤ C + 1 := by
  have h1 : ∑ r ∈ Finset.range R, ∑ k ∈ Ω, |mat a (pt j (s (r + 1))) (pt k (s (r + 1))) -
      mat a (pt j (s r)) (pt k (s r))| ≤
      ∑ r ∈ Finset.range R, (mass a Ω (s (r + 1)) j - mass a Ω (s r) j + ε) :=
    Finset.sum_le_sum fun r hr ↦ by linarith [hs r (Finset.mem_range.1 hr)]
  rw [Finset.sum_add_distrib, Finset.sum_range_sub (fun r ↦ mass a Ω (s r) j), Finset.sum_const,
    Finset.card_range, nsmul_eq_mul] at h1
  have h2 : 0 ≤ mass a Ω (s 0) j := massOff_nonneg _ _
  linarith

private theorem sum_parity {t r : ℕ} {I : Finset ℕ} (hI : ∀ j < t, j ∈ I) (hr : r ≤ 2 * t) :
    ∑ j ∈ I, (if r ≤ 2 * j + 1 then (1 : ℝ) else 0) - ∑ j ∈ I, (if r ≤ 2 * j then (1 : ℝ) else 0) =
      if r % 2 = 1 then 1 else 0 := by
  rw [← Finset.sum_sub_distrib]
  have h1 (j : ℕ) : (if r ≤ 2 * j + 1 then (1 : ℝ) else 0) - (if r ≤ 2 * j then (1 : ℝ) else 0) =
      if r = 2 * j + 1 then 1 else 0 := by
    split_ifs <;> first | omega | norm_num
  simp only [h1]
  split_ifs with h
  · rw [Finset.sum_eq_single_of_mem (r / 2) (hI _ (by omega)) fun j _ hj ↦
      ite_eq_right (by omega), ite_eq_left (by omega)]
  · exact Finset.sum_eq_zero fun j _ ↦ ite_eq_right (by omega)

private theorem no_rows {a : sub (fun j ↦ 2 * j) → sub (fun j ↦ 2 * j + 1) →₀ ℝ}
    {c : sub (fun j ↦ 2 * j + 1) → sub (fun j ↦ 2 * j) →₀ ℝ} (ha : IsRows a) (hc : IsRows c)
    (h₁ : ∀ x, ∑ y ∈ (c x).support, c x y * a y x = 1)
    (h₂ : ∀ y, ∑ x ∈ (a y).support, a y x * c x y = 1) : False := by
  classical
  obtain ⟨g₁, hg₁⟩ := exists_diagonal ha hc h₁
  obtain ⟨g₂, hg₂⟩ := exists_diagonal hc ha h₂
  obtain ⟨q₁, C₁, hC₁⟩ := exists_bound_near ha
  obtain ⟨q₂, C₂, hC₂⟩ := exists_bound_near hc
  obtain ⟨C, hC0, hCa, hCc⟩ : ∃ C : ℝ, 0 ≤ C ∧ C₁ ≤ C ∧ C₂ ≤ C :=
    ⟨max 0 (max C₁ C₂), le_max_left _ _, (le_max_left _ _).trans (le_max_right _ _),
      (le_max_right _ _).trans (le_max_right _ _)⟩
  obtain ⟨p₁, hp1, hp2, hp3⟩ : ∃ p, q₁ ≤ p ∧ q₂ ≤ p ∧ 1 ≤ p := ⟨q₁ + q₂ + 1, by omega⟩
  obtain ⟨q₃, hq₃, t₃, h₃⟩ := exists_escape ha p₁
  obtain ⟨q₄, hq₄, t₄, h₄⟩ := exists_escape hc p₁
  obtain ⟨q₅, hq₅, t₅, h₅⟩ := exists_escape ha (max q₃ q₄)
  obtain ⟨q₆, hq₆, t₆, h₆⟩ := exists_escape hc (max q₃ q₄)
  set p := max q₃ q₄ with hp
  have hp4 : q₃ ≤ p := le_max_left _ _
  have hp5 : q₄ ≤ p := le_max_right _ _
  obtain ⟨q, hq1, hq2⟩ : ∃ q, q₅ ≤ q ∧ q₆ ≤ q := ⟨_, le_max_left _ _, le_max_right _ _⟩
  obtain ⟨N, hN⟩ := exists_nat_gt (4 * C * (C + 1) * q)
  obtain ⟨t, ht1, ht2, ht3, ht4, ht5, ht6⟩ : ∃ t, N ≤ t ∧ q ≤ t ∧ t₃ ≤ t ∧ t₄ ≤ t ∧ t₅ ≤ t ∧
    t₆ ≤ t := ⟨N + q + t₃ + t₄ + t₅ + t₆, by omega⟩
  let Ω : Finset ℕ := {j ∈ Finset.range (2 * t + 1) | p₁ ≤ height t j ∧ height t j < q}
  let I : Finset ℕ := {j ∈ Finset.range (2 * t + 1) | p ≤ height t j}
  have hheight (j : ℕ) : height t j = t - (j - t) := rfl
  have hmem {j : ℕ} : j ∈ Ω ↔ p₁ ≤ height t j ∧ height t j < q := by
    simp only [Ω, Finset.mem_filter, Finset.mem_range, and_iff_right_iff_imp]
    rw [hheight]
    omega
  have hmemI {j : ℕ} : j ∈ I ↔ p ≤ height t j := by
    simp only [I, Finset.mem_filter, Finset.mem_range, and_iff_right_iff_imp]
    rw [hheight]
    omega
  have hΩt {j : ℕ} (hj : j ∈ Ω) : t < j := by
    have h := hmem.1 hj
    rw [hheight] at h
    omega
  have hcard : Ω.card ≤ q := by
    refine (Finset.card_le_card_of_injOn (t := Finset.range q) (height t)
      (fun j hj ↦ Finset.mem_coe.2 (Finset.mem_range.2 (hmem.1 hj).2)) fun j hj k hk h ↦ ?_).trans
      (Finset.card_range q).le
    have h1 := hmem.1 (Finset.mem_coe.1 hj)
    have h2 := hmem.1 (Finset.mem_coe.1 hk)
    rw [hheight] at h1 h2
    rw [hheight, hheight] at h
    omega
  let ε : ℝ := 1 / (2 * t + 1)
  have hε : 0 < ε := by positivity
  have hstep (i : Idx) (hi : max g₁ g₂ < i ∧ (cls i).1 = t ∧ (cls i).2.length < 2 * t) :
      ∃ i', (max g₁ g₂ < i' ∧ (cls i').1 = t ∧ (cls i').2.length = (cls i).2.length + 1) ∧
        (∀ j ∈ Ω, mass a Ω i j + ∑ k ∈ Ω, |mat a (pt j i') (pt k i') - mat a (pt j i) (pt k i)| -
          ε ≤ mass a Ω i' j) ∧
        ∀ j ∈ Ω, mass c Ω i j + ∑ k ∈ Ω, |mat c (pt j i') (pt k i') - mat c (pt j i) (pt k i)| -
          ε ≤ mass c Ω i' j := by
    choose g hg hgc using fun n ↦ exists_cls ((cls i).1, (cls i).2 ++ [n]) (max g₁ g₂)
    have := near_neBot (lab_mem i)
    have h1 : ∀ j ∈ Ω, (cls i).2.length + 1 ≤ 2 * j := fun j hj ↦ by
      have := hΩt hj
      omega
    have h2 : ∀ j ∈ Ω, (cls i).2.length + 1 ≤ 2 * j + 1 := fun j hj ↦ by
      have := h1 j hj
      omega
    obtain ⟨n, h3, h4⟩ := ((eventually_mass ha h1 h2 hgc hε).and
      (eventually_mass hc h2 h1 hgc hε)).exists
    exact ⟨g n, ⟨hg n, by rw [hgc]; exact hi.2.1, by simp [hgc]⟩, h3, h4⟩
  choose! f hf hfa hfc using hstep
  obtain ⟨i₀, hi₀, hci₀⟩ := exists_cls (t, []) (max g₁ g₂)
  let s (r : ℕ) : Idx := f^[r] i₀
  have hsucc (r : ℕ) : s (r + 1) = f (s r) := iterate_succ_apply' f r i₀
  have hs (r : ℕ) (hr : r ≤ 2 * t) :
      max g₁ g₂ < s r ∧ (cls (s r)).1 = t ∧ (cls (s r)).2.length = r := by
    induction r with
    | zero => exact ⟨hi₀, by simp [s, hci₀], by simp [s, hci₀]⟩
    | succ r ih =>
      obtain ⟨h1, h2, h3⟩ := ih (by omega)
      have h4 := hf (s r) ⟨h1, h2, by omega⟩
      rwa [h3, ← hsucc] at h4
  have hsize {K : ℕ → ℕ} {j r m : ℕ} (hj : j ∈ Ω) (hr : r ≤ 2 * t) (hm : m ≤ p₁) (w : sub K)
      (hw : (w : Pts) = pt j (s r)) : size w ≤ (1 / 2) ^ m := by
    rw [hw, size_pt, (hs r hr).2.1]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (hm.trans (hmem.1 hj).1)
  have hAC (r : ℕ) (hr : r ≤ 2 * t) (j : ℕ) (hj : j ∈ Ω) (k : ℕ) :
      |mat c (pt j (s r)) (pt k (s r))| ≤ C :=
    abs_mat_le hC0 fun h ↦ (hC₂ _ (hsize hj hr hp2 ⟨_, h⟩ rfl)).trans hCc
  have hBC (r : ℕ) (hr : r ≤ 2 * t) (j : ℕ) (hj : j ∈ Ω) (k : ℕ) :
      |mat a (pt j (s r)) (pt k (s r))| ≤ C :=
    abs_mat_le hC0 fun h ↦ (hC₁ _ (hsize hj hr hp1 ⟨_, h⟩ rfl)).trans hCa
  have hRε : ((2 * t : ℕ) : ℝ) * ε ≤ 1 := by
    rw [mul_one_div, div_le_one (by positivity)]
    push_cast
    linarith
  have hlen := (hs (2 * t) le_rfl).2.2
  have hAV (j : ℕ) (hj : j ∈ Ω) := sum_variation (a := c) (Ω := Ω) (s := s) (j := j) (C := C) hRε
    (fun r hr ↦ by
      obtain ⟨h1, h2, h3⟩ := hs r hr.le
      rw [hsucc]
      exact hfc (s r) ⟨h1, h2, by omega⟩ j hj)
    ((massOff_le _ _).trans ((hC₂ _ (hsize hj le_rfl hp2 _ (ptS_val (by
      have := hΩt hj
      omega)))).trans hCc))
  have hBV (j : ℕ) (hj : j ∈ Ω) := sum_variation (a := a) (Ω := Ω) (s := s) (j := j) (C := C) hRε
    (fun r hr ↦ by
      obtain ⟨h1, h2, h3⟩ := hs r hr.le
      rw [hsucc]
      exact hfa (s r) ⟨h1, h2, by omega⟩ j hj)
    ((massOff_le _ _).trans ((hC₁ _ (hsize hj le_rfl hp1 _ (ptS_val (by
      have := hΩt hj
      omega)))).trans hCa))
  have hE (r : ℕ) : ∃ E : Finset ℕ, I ⊆ E ∧ ∀ j ∈ I, ∀ k ∉ E,
      mat c (pt j (s r)) (pt k (s r)) = 0 ∧ mat a (pt j (s r)) (pt k (s r)) = 0 := by
    refine ⟨I ∪ (I.biUnion fun j ↦ (finite_row c (pt j (s r)) (s r)).toFinset ∪
      (finite_row a (pt j (s r)) (s r)).toFinset), Finset.subset_union_left, fun j hj k hk ↦ ?_⟩
    constructor <;> by_contra h <;>
    refine hk (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨j, hj, ?_⟩))
    · exact Finset.mem_union_left _ (by simpa using h)
    · exact Finset.mem_union_right _ (by simpa using h)
  choose E hIE hE using hE
  have hdiag (r : ℕ) (hr : r ≤ 2 * t) :
      ∑ j ∈ I, ∑ k ∈ E r, mat c (pt j (s r)) (pt k (s r)) * mat a (pt k (s r)) (pt j (s r)) -
      ∑ j ∈ I, ∑ k ∈ E r, mat a (pt j (s r)) (pt k (s r)) * mat c (pt k (s r)) (pt j (s r)) =
      if r % 2 = 1 then 1 else 0 := by
    obtain ⟨h1, h2, h3⟩ := hs r hr
    rw [← sum_parity (t := t) (I := I) (fun j hj ↦ hmemI.2 (by rw [hheight]; omega)) hr]
    refine congrArg₂ _ (Finset.sum_congr rfl fun j hj ↦ ?_) (Finset.sum_congr rfl fun j hj ↦ ?_)
    · split_ifs with h
      · exact hg₁ _ ((le_max_left _ _).trans_lt h1) j _ (fun k hk ↦ (hE r j hj k hk).1)
          (pt_mem_sub.2 (by rwa [h3]))
      · refine Finset.sum_eq_zero fun k _ ↦ ?_
        by_contra h4
        have h5 := pt_mem_sub.1 (mem_of_mat_ne_zero (left_ne_zero_of_mul h4)).1
        rw [h3] at h5
        exact h h5
    · split_ifs with h
      · exact hg₂ _ ((le_max_right _ _).trans_lt h1) j _ (fun k hk ↦ (hE r j hj k hk).2)
          (pt_mem_sub.2 (by rwa [h3]))
      · refine Finset.sum_eq_zero fun k _ ↦ ?_
        by_contra h4
        have h5 := pt_mem_sub.1 (mem_of_mat_ne_zero (left_ne_zero_of_mul h4)).1
        rw [h3] at h5
        exact h h5
  have hfinal := flow_bound (R := 2 * t) (A := fun r j k ↦ mat c (pt j (s r)) (pt k (s r)))
    (B := fun r j k ↦ mat a (pt j (s r)) (pt k (s r))) (I := I) (Ω := Ω) (E := E) (V := C + 1) hC0
    hIE (fun r j hj k hk ↦ (hE r j hj k hk).1) (fun r j hj k hk ↦ (hE r j hj k hk).2)
    (fun r hr j hj k hk h ↦ by
      have h1 := (hs r hr).2.1
      have h2 := hmemI.1 hj
      have h3 : height t k < p := not_le.1 fun h ↦ hk (hmemI.2 h)
      rw [hmem, hmem]
      rcases h with h | h
      · have h4 := h₄ (s r) j k (by rw [h1]; exact ht4) (by rw [h1]; omega) h
        have h5 := h₆ (s r) j k (by rw [h1]; exact ht6)
        rw [h1] at h4 h5
        have h6 : height t j < q₆ := not_le.1 fun h7 ↦ by
          have := h5 h7 h
          omega
        omega
      · have h4 := h₃ (s r) j k (by rw [h1]; exact ht3) (by rw [h1]; omega) h
        have h5 := h₅ (s r) j k (by rw [h1]; exact ht5)
        rw [h1] at h4 h5
        have h6 : height t j < q₅ := not_le.1 fun h7 ↦ by
          have := h5 h7 h
          omega
        omega)
    (fun r hr j hj k _ ↦ hAC r hr j hj k) (fun r hr j hj k _ ↦ hBC r hr j hj k) hAV hBV
    (fun r hr ↦ by
      rw [hdiag (r + 1) hr, hdiag r hr.le]
      rcases Nat.mod_two_eq_zero_or_one r with h | h
      · rw [ite_eq_left (by omega), ite_eq_right (by omega)]
        norm_num
      · rw [ite_eq_right (by omega), ite_eq_left h]
        norm_num)
  have h1 : 4 * C * (C + 1) * Ω.card ≤ 4 * C * (C + 1) * q :=
    mul_le_mul_of_nonneg_left (by exact_mod_cast hcard) (by positivity)
  have h2 : (N : ℝ) ≤ (2 * t : ℕ) := by exact_mod_cast (by omega : N ≤ 2 * t)
  linarith

/-- The first of the two spaces. -/
private abbrev SpX : Type := sub fun j ↦ 2 * j + 1

/-- The second of the two spaces. -/
private abbrev SpY : Type := sub fun j ↦ 2 * j

private theorem t35Space (S : Set Pts) : T35Space S := by
  let := TopologicalSpace.metrizableSpaceMetric S
  infer_instance

private theorem not_lEquivalent : ¬ LEquivalent SpX SpY := fun h ↦ by
  have := t35Space (sub fun j ↦ 2 * j + 1)
  have := t35Space (sub fun j ↦ 2 * j)
  obtain ⟨a, c, ha, hc, h1, h2⟩ := exists_rows h
  exact no_rows ha hc h1 h2

private theorem exists_embedding : ∃ e : SpX → SpY, IsClosedEmbedding e := by
  have h1 : IsClosedEmbedding fun w : SpX ↦ shift w :=
    isClosedEmbedding_shift.comp (isClosed_sub _).isClosedEmbedding_subtypeVal
  have h2 (w : SpX) : shift w ∈ sub fun j ↦ 2 * j := by
    obtain ⟨w, hw⟩ := w
    rcases w.cases with rfl | ⟨j, i, rfl⟩
    · exact infty_mem_sub _
    · have h3 := pt_mem_sub.1 hw
      refine pt_mem_sub.2 ?_
      change (cls i).2.length ≤ 2 * (j + 1)
      omega
  exact ⟨fun w ↦ ⟨shift w, h2 w⟩, ((isClosed_sub _).isClosedEmbedding_subtypeVal.of_comp_iff).1 h1⟩

private theorem exists_embedding' : ∃ e : SpY → SpX, IsClosedEmbedding e :=
  have h : sub (fun j ↦ 2 * j) ⊆ sub fun j ↦ 2 * j + 1 := fun _ hw j i hi ↦
    (hw j i hi).trans (Nat.le_succ _)
  ⟨inclusion h, ((isClosed_sub _).isClosedEmbedding_subtypeVal.of_comp_iff).1
    (isClosed_sub _).isClosedEmbedding_subtypeVal⟩

/-- **TBE-OP-0849**, negative answer. -/
theorem op0849 : ¬ TkachukCpVol4.MetrizableMutualClosedEmbedImpliesLEquiv := fun h ↦
  not_lEquivalent (h SpX SpY (t35Space _) (t35Space _) inferInstance inferInstance
    exists_embedding exists_embedding')

/-- **TBE-OP-1429**, negative answer. -/
theorem op1429 : ¬ Opit1MobiOrderedCpMauldin.WeaklyTopEquivMetrizableLEquiv := fun h ↦
  not_lEquivalent (h SpX SpY inferInstance inferInstance ⟨exists_embedding, exists_embedding'⟩)

end TopologyByExample.OpenProblems.Resolved.MutualClosed
