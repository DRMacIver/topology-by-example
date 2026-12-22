/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ErdosSplit
public import TopologyByExample.Theorems.Paracompactness

/-!
# A Baire sequentially discrete totally disconnected space with a countable rim

Adjoin a countable closed discrete rim `ℕ` to `ErdosSplit.CompleteErdos`, with one rim point `n`
assigned to each finitely-supported dyadic sequence `finPt n` at a well-separated target norm
`targetNorm n` (`targetNorm n ≥ ‖finPt n‖ + 2` and `|targetNorm m - targetNorm n| ≥ 2` for
`m ≠ n`). Basic neighbourhoods of `inr n` stay within `δ` of `finPt n` on a finite prefix and on
the `ℓ²`-norm, outside a tame union of closed `ℓ²`-balls whose centres converge weakly to
`finPt n` with norms converging to `targetNorm n` and radii summable and `< 1 / 2`.

The resulting space `ErdosRim.Space` is:
* regular, Hausdorff, Lindelöf, separable, normal, and sequentially discrete;
* totally disconnected;
* Baire (second category), since `ErdosSplit.CompleteErdos` is embedded as an open subspace;
* and every nonempty clopen subset meets the countable closed rim `range Space.inr`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal MeasureTheory
open scoped ENNReal

namespace TopologyByExample.ErdosRim

/-- Alias for `ErdosSplit.CompleteErdos`. -/
abbrev E : Type := ErdosSplit.CompleteErdos

/-- Projection from `E` to `CompleteErdosSpace`. -/
abbrev projE : C(E, CompleteErdosSpace) :=
  SplitIter.proj ErdosSplit.dyadicSeqBasis ErdosSplit.completeCoordMap

/-- Continuous `ℓ²`-norm on `E`. -/
abbrev normE : C(E, ℝ) := ErdosSplit.completeErdosNorm

/-! ### Countable enumeration of finitely-supported points and separated target norms -/

private def finSuppFun (M : ℕ) (f : Fin M → dyadicValues) (k : ℕ) : ℝ :=
  if h : k < M then (f ⟨k, h⟩).val else 0

private theorem memℓp_finSuppFun (M : ℕ) (f : Fin M → dyadicValues) :
    Memℓp (finSuppFun M f) 2 := by
  rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)]
  refine summable_of_ne_finset_zero (s := Finset.range M) fun k hk ↦ ?_
  have hge : ¬ k < M := by rw [Finset.mem_range] at hk; omega
  simp only [finSuppFun, hge, ↓reduceDIte, norm_zero, ENNReal.toReal_ofNat, Real.rpow_ofNat, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]

private def mkFinSupp (s : Σ M : ℕ, (Fin M → dyadicValues)) : CompleteErdosSpace :=
  ⟨⟨finSuppFun s.1 s.2, memℓp_finSuppFun s.1 s.2⟩, fun k ↦ by
    change finSuppFun s.1 s.2 k ∈ dyadicValues
    dsimp only [finSuppFun]
    split_ifs with h
    · exact (s.2 ⟨k, h⟩).property
    · exact Or.inl rfl⟩

/-- The set of finitely-supported points in `CompleteErdosSpace`. -/
def finSuppSet : Set CompleteErdosSpace := {x | ∃ M : ℕ, ∀ k ≥ M, x.val k = 0}

private theorem finSuppSet_countable : finSuppSet.Countable := by
  have : Countable dyadicValues :=
    Set.countable_coe_iff.mpr ((Set.countable_range _).insert 0)
  have hsub : finSuppSet ⊆ range mkFinSupp := by
    rintro x ⟨M, hM⟩
    refine ⟨⟨M, fun i ↦ ⟨x.val i.val, x.property i.val⟩⟩, ?_⟩
    apply Subtype.ext; apply lp.ext; funext k
    change finSuppFun M _ k = x.val k
    dsimp only [finSuppFun]
    split_ifs with hk
    · rfl
    · exact (hM k (not_lt.mp hk)).symm
  exact (countable_range mkFinSupp).mono hsub

private theorem finSuppSet_infinite : finSuppSet.Infinite := by
  have h0 (n : ℕ) : (0 : CompleteErdosSpace).val n = 0 := by
    change (0 : lp (fun _ : ℕ ↦ ℝ) 2) n = 0; simp only [ZeroMemClass.coe_zero, PreLp.zero_apply]
  let seq : ℕ → CompleteErdosSpace := fun n ↦ CompleteErdosSpace.append 0 n 0 (h0 n)
  have hmem : ∀ n, seq n ∈ finSuppSet := fun n ↦ ⟨n + 1, fun k hk ↦ by
    have h1 := CompleteErdosSpace.inclusion_append 0 n 0 (h0 n)
    have h2 : (seq n).val k = ErdosSpace.inclusion (CompleteErdosSpace.inclusion (seq n)) k := rfl
    rw [h2, h1, CompleteErdosSpace.inclusion_zero, zero_add, ErdosSpace.inclusion_single]
    simp [lp.single_apply, show k ≠ n by omega]⟩
  have hinj : Function.Injective seq := fun n₁ n₂ heq ↦ by
    by_contra hne
    have h1 := congrArg (fun x : CompleteErdosSpace ↦
      ErdosSpace.inclusion (CompleteErdosSpace.inclusion x) n₁) heq
    dsimp only [seq] at h1
    rw [CompleteErdosSpace.inclusion_append, CompleteErdosSpace.inclusion_append,
      CompleteErdosSpace.inclusion_zero, zero_add, zero_add,
      ErdosSpace.inclusion_single, ErdosSpace.inclusion_single] at h1
    simp only [one_div, pow_zero, Rat.cast_one, lp.single_apply, Pi.single_eq_same, ne_eq, hne,
        not_false_eq_true, Pi.single_eq_of_ne, one_ne_zero] at h1
  exact (Set.infinite_range_of_injective hinj).mono (by rintro _ ⟨n, rfl⟩; exact hmem n)

theorem finSuppEquiv_exists : Nonempty (ℕ ≃ finSuppSet) := by
  have : Countable finSuppSet := Set.countable_coe_iff.mpr finSuppSet_countable
  have : Infinite finSuppSet := Set.infinite_coe_iff.mpr finSuppSet_infinite
  have hmk : #finSuppSet = ℵ₀ := Cardinal.mk_eq_aleph0 finSuppSet
  exact Cardinal.eq.mp (by rw [Cardinal.mk_nat, hmk])

/-- Bijection between `ℕ` and finitely-supported points of `CompleteErdosSpace`. -/
def finSuppEquiv : ℕ ≃ finSuppSet := Classical.choice finSuppEquiv_exists

/-- The `n`-th finitely-supported point of `CompleteErdosSpace`. -/
def finPt (n : ℕ) : CompleteErdosSpace := (finSuppEquiv n).val

theorem finPt_injective : Function.Injective finPt :=
  Subtype.val_injective.comp finSuppEquiv.injective

theorem exists_finPt_eq_truncate (M : ℕ) (x : CompleteErdosSpace) :
    ∃ n : ℕ, finPt n = CompleteErdosSpace.truncate M x := by
  have hmem : CompleteErdosSpace.truncate M x ∈ finSuppSet :=
    ⟨M, fun k hk ↦ by simp only [CompleteErdosSpace.truncate_apply, not_lt.mpr hk, ↓reduceIte]⟩
  exact ⟨finSuppEquiv.symm ⟨CompleteErdosSpace.truncate M x, hmem⟩, by simp [finPt]⟩

/-- Separated target norms: `targetNorm n ≥ ‖finPt n‖ + 2` and `|targetNorm m - targetNorm n| ≥ 2`
for `m ≠ n`. -/
def targetNorm : ℕ → ℝ
  | 0 => ‖(finPt 0).val‖ + 2
  | n + 1 => max (targetNorm n + 2) (‖(finPt (n + 1)).val‖ + 2)

theorem norm_finPt_add_two_le (n : ℕ) : ‖(finPt n).val‖ + 2 ≤ targetNorm n := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact le_max_right _ _

theorem targetNorm_step (n : ℕ) : targetNorm n + 2 ≤ targetNorm (n + 1) :=
  le_max_left _ _

theorem targetNorm_sep {m n : ℕ} (h : m ≠ n) : 2 ≤ |targetNorm m - targetNorm n| := by
  have hmono : ∀ a b : ℕ, a < b → targetNorm a + 2 ≤ targetNorm b := by
    intro a b hab
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hab
    induction d with
    | zero => exact targetNorm_step a
    | succ d ih =>
      have hih := ih (by omega)
      have hstep := targetNorm_step (a + d + 1)
      have heq : a + (d + 1) + 1 = a + d + 1 + 1 := by omega
      rw [heq]; linarith
  rcases lt_or_gt_of_ne h with hlt | hgt
  · have h1 := hmono m n hlt
    rw [abs_of_neg (by linarith)]; linarith
  · have h1 := hmono n m hgt
    rw [abs_of_pos (by linarith)]; linarith

/-! ### `ℓ²` truncation and Pythagoras helpers -/

private theorem dist_completeErdos (x y : CompleteErdosSpace) : dist x y = ‖x.val - y.val‖ := by
  rw [← CompleteErdosSpace.isometry_inclusion.dist_eq, ← ErdosSpace.isometry_inclusion.dist_eq,
    dist_eq_norm]
  rfl

private theorem norm_sub_truncate_sq (M : ℕ) (x : CompleteErdosSpace) :
    ‖x.val - (CompleteErdosSpace.truncate M x).val‖ ^ 2 =
      ∑' k : ℕ, if k < M then 0 else ‖x.val k‖ ^ 2 := by
  have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
    (x.val - (CompleteErdosSpace.truncate M x).val)
  simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1
  rw [h1]
  congr 1; ext k
  change ‖x.val k - (CompleteErdosSpace.truncate M x).val k‖ ^ 2 = _
  by_cases hk : k < M
  · simp only [CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, sub_self, norm_zero, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
  · simp only [CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, sub_zero, Real.norm_eq_abs,
      sq_abs]

private theorem tendsto_norm_sub_truncate (x : CompleteErdosSpace) :
    Tendsto (fun M ↦ ‖x.val - (CompleteErdosSpace.truncate M x).val‖) atTop (𝓝 0) := by
  have hsum : Summable (fun k : ℕ ↦ ‖x.val k‖ ^ 2) := by
    have h := x.val.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
    simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp hsum.hasSum.tendsto_sum_nat (ε ^ 2) (by positivity)
  refine ⟨M, fun n hn ↦ ?_⟩
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (norm_nonneg _)]
  have hsq_lt : ‖x.val - (CompleteErdosSpace.truncate n x).val‖ ^ 2 < ε ^ 2 := by
    rw [norm_sub_truncate_sq]
    have hsplit : (∑' k : ℕ, if k < n then (0 : ℝ) else ‖x.val k‖ ^ 2) =
        (∑' k : ℕ, ‖x.val k‖ ^ 2) - ∑ k ∈ Finset.range n, ‖x.val k‖ ^ 2 := by
      have hadd := hsum.sum_add_tsum_compl (s := Finset.range n)
      have htsum_eq : (∑' k : ℕ, if k < n then (0 : ℝ) else ‖x.val k‖ ^ 2) =
          ∑' k : ↥(Finset.range n : Set ℕ)ᶜ, ‖x.val k.val‖ ^ 2 := by
        rw [← tsum_subtype_eq_of_support_subset (s := (Finset.range n : Set ℕ)ᶜ)]
        · refine tsum_congr fun k ↦ ?_
          have hk : ¬ k.val < n := by simpa only [not_lt, Finset.coe_range, compl_Iio,
              mem_Ici] using k.property
          simp only [hk, ↓reduceIte, Real.norm_eq_abs, sq_abs]
        · intro k hk
          simp only [Function.mem_support, ne_eq] at hk
          simp only [mem_compl_iff, Finset.mem_coe, Finset.mem_range]
          intro hlt; exact hk (by simp only [hlt, ↓reduceIte])
      rw [htsum_eq]; linarith
    rw [hsplit]
    have hdist : |∑ k ∈ Finset.range n, ‖x.val k‖ ^ 2 - ∑' k, ‖x.val k‖ ^ 2| < ε ^ 2 := by
      simpa only [Real.dist_eq] using hM n hn
    have hnn : 0 ≤ (∑' k, ‖x.val k‖ ^ 2) - ∑ k ∈ Finset.range n, ‖x.val k‖ ^ 2 :=
      sub_nonneg.mpr (hsum.sum_le_tsum (Finset.range n) (fun _ _ ↦ sq_nonneg _))
    rw [abs_sub_comm, abs_of_nonneg hnn] at hdist
    exact hdist
  nlinarith [norm_nonneg (x.val - (CompleteErdosSpace.truncate n x).val)]

private theorem norm_tail_le_norm (L : ℕ) (w : lp (fun _ : ℕ ↦ ℝ) 2)
    (t : lp (fun _ : ℕ ↦ ℝ) 2) (ht : ∀ k, t k = if k < L then 0 else w k) :
    ‖t‖ ≤ ‖w‖ := by
  have hsq : ‖t‖ ^ 2 ≤ ‖w‖ ^ 2 := by
    have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) t
    have h2 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) w
    simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2
    rw [h1, h2]
    have hs1 : Summable (fun k : ℕ ↦ ‖t k‖ ^ 2) := by
      have h := t.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
      simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
    have hs2 : Summable (fun k : ℕ ↦ ‖w k‖ ^ 2) := by
      have h := w.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
      simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
    refine hs1.tsum_le_tsum (fun k ↦ ?_) hs2
    rw [ht k]
    split_ifs
    · simp only [norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]; positivity
    · exact le_rfl
  nlinarith [norm_nonneg t, norm_nonneg w]

private theorem norm_pythagoras (L : ℕ) (x p : CompleteErdosSpace)
    (hpref : ∀ k < L, x.val k = p.val k) (hsupp : ∀ k ≥ L, p.val k = 0) :
    ‖x.val‖ ^ 2 = ‖p.val‖ ^ 2 + ‖x.val - p.val‖ ^ 2 := by
  have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) x.val
  have h2 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) p.val
  have h3 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) (x.val - p.val)
  simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2 h3
  rw [h1, h2, h3]
  have hs2 : Summable (fun k : ℕ ↦ ‖p.val k‖ ^ 2) := by
    have h := p.val.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
    simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
  have hs3 : Summable (fun k : ℕ ↦ ‖(x.val - p.val) k‖ ^ 2) := by
    have h := (x.val - p.val).property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
    simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
  rw [← hs2.tsum_add hs3]
  refine tsum_congr fun k ↦ ?_
  change ‖x.val k‖ ^ 2 = ‖p.val k‖ ^ 2 + ‖x.val k - p.val k‖ ^ 2
  by_cases hk : k < L
  · rw [hpref k hk]; simp only [Real.norm_eq_abs, sq_abs, sub_self, norm_zero, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero]
  · rw [hsupp k (not_lt.mp hk)]; simp only [Real.norm_eq_abs, sq_abs, norm_zero, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero, zero_add]

/-! ### Tame unions of closed `ℓ²`-balls -/

/-- A subset `K ⊆ CompleteErdosSpace` is tame at `(p, r)` if it is covered by closed `ℓ²`-balls
`closedBall (q j) (δ j)` with `q j → p` coordinatewise, `‖q j‖ → r`, `0 ≤ δ j < 1 / 2`, and
`Summable δ`. -/
def IsTameAt (p : CompleteErdosSpace) (r : ℝ) (K : Set CompleteErdosSpace) : Prop :=
  ∃ (q : ℕ → CompleteErdosSpace) (δ : ℕ → ℝ),
    (∀ k : ℕ, Tendsto (fun j ↦ (q j).val k) atTop (𝓝 (p.val k))) ∧
    Tendsto (fun j ↦ ‖(q j).val‖) atTop (𝓝 r) ∧
    (∀ j, 0 ≤ δ j) ∧ (∀ j, δ j < 1 / 2) ∧ Summable δ ∧
    K ⊆ ⋃ j, Metric.closedBall (q j) (δ j)

/-- Helper sequence in `CompleteErdosSpace` converging weakly to `p` with norms converging to `r`
(for `r ≥ ‖p‖ + 2`). -/
private theorem exists_weak_seq_to_norm (n : ℕ) :
    ∃ q : ℕ → CompleteErdosSpace,
      (∀ k : ℕ, Tendsto (fun j ↦ (q j).val k) atTop (𝓝 ((finPt n).val k))) ∧
      Tendsto (fun j ↦ ‖(q j).val‖) atTop (𝓝 (targetNorm n)) := by
  -- Use `finPt n` supported on `< M` and add `m_j` coordinates of `(1 / 2) ^ j` starting at `M + j`
  obtain ⟨M, hM⟩ := (finSuppEquiv n).property
  have hp_lt : ‖(finPt n).val‖ < targetNorm n := by linarith [norm_finPt_add_two_le n]
  have hstep : ∀ j : ℕ, ∃ x : CompleteErdosSpace,
      (∀ k < M + j, x.val k = (finPt n).val k) ∧
      |‖x.val‖ - targetNorm n| < (1 / 2 : ℝ) ^ j := by
    intro j
    have htarget : 0 < (targetNorm n) ^ 2 - ‖(finPt n).val‖ ^ 2 := by
      nlinarith [norm_nonneg (finPt n).val, norm_finPt_add_two_le n]
    have hε : 0 < (1 / 2 : ℝ) ^ j := by positivity
    -- Choose `K` so `(1 / 4) ^ K < min (target^2 - ‖p‖^2) (targetNorm n * ε)`
    have hgap_pos : 0 < targetNorm n * (1 / 2 : ℝ) ^ j := by
      have : 0 < targetNorm n := by linarith [norm_nonneg (finPt n).val, norm_finPt_add_two_le n]
      positivity
    obtain ⟨K, hK⟩ :=
      exists_pow_lt_of_lt_one (lt_min htarget hgap_pos) (by norm_num : (1 / 4 : ℝ) < 1)
    let stepSq : ℝ := ((1 / 2 : ℝ) ^ K) ^ 2
    have hstep_eq : stepSq = (1 / 4 : ℝ) ^ K := by
      dsimp only [stepSq]; rw [← pow_mul, mul_comm, pow_mul]; norm_num
    have hstep_pos : 0 < stepSq := by positivity
    let m : ℕ := Nat.floor (((targetNorm n) ^ 2 - ‖(finPt n).val‖ ^ 2) / stepSq)
    let f : ℕ → ℝ := fun k ↦
      if k < M + j then (finPt n).val k else if k < M + j + m then (1 / 2 : ℝ) ^ K else 0
    have hf_mem : Memℓp f 2 := by
      rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)]
      refine summable_of_ne_finset_zero (s := Finset.range (M + j + m)) fun k hk ↦ ?_
      rw [Finset.mem_range] at hk
      have h1 : ¬ k < M + j := by omega
      have h2 : ¬ k < M + j + m := by omega
      simp only [one_div, inv_pow, h1, ↓reduceIte, h2, norm_zero, ENNReal.toReal_ofNat,
          Real.rpow_ofNat, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, f]
    let x : CompleteErdosSpace := ⟨⟨f, hf_mem⟩, fun k ↦ by
      change f k ∈ dyadicValues
      dsimp only [f]
      split_ifs
      · exact (finPt n).property k
      · exact Or.inr ⟨K, rfl⟩
      · exact Or.inl rfl⟩
    have hx_sq : ‖x.val‖ ^ 2 = ‖(finPt n).val‖ ^ 2 + (m : ℝ) * stepSq := by
      have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) x.val
      have h2 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) (finPt n).val
      simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2
      rw [h1, h2]
      have hs1 : ∑' k : ℕ, ‖x.val k‖ ^ 2 = ∑ k ∈ Finset.range (M + j + m), ‖f k‖ ^ 2 := by
        refine tsum_eq_sum fun k hk ↦ ?_
        rw [Finset.mem_range] at hk
        have h1' : ¬ k < M + j := by omega
        have h2' : ¬ k < M + j + m := by omega
        change ‖f k‖ ^ 2 = 0; simp only [one_div, inv_pow, h1', ↓reduceIte, h2', norm_zero, ne_eq,
            OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, f]
      have hs2 : ∑' k : ℕ, ‖(finPt n).val k‖ ^ 2 =
          ∑ k ∈ Finset.range (M + j), ‖(finPt n).val k‖ ^ 2 := by
        refine tsum_eq_sum fun k hk ↦ ?_
        rw [Finset.mem_range] at hk
        change ‖(finSuppEquiv n).val.val k‖ ^ 2 = 0
        rw [hM k (by omega)]; simp only [norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
            zero_pow]
      rw [hs1, hs2, Finset.sum_range_add]
      congr 1
      · refine Finset.sum_congr rfl fun k hk ↦ ?_
        rw [Finset.mem_range] at hk; simp only [one_div, inv_pow, hk, ↓reduceIte, Real.norm_eq_abs,
            sq_abs, f]
      · calc ∑ k ∈ Finset.range m, ‖f (M + j + k)‖ ^ 2
            = ∑ _k ∈ Finset.range m, stepSq := by
              refine Finset.sum_congr rfl fun k hk ↦ ?_
              rw [Finset.mem_range] at hk
              have h1' : ¬ M + j + k < M + j := by omega
              have h2' : M + j + k < M + j + m := by omega
              simp only [one_div, inv_pow, h1', ↓reduceIte, h2', norm_inv, norm_pow,
                  Real.norm_ofNat, f, stepSq]
          _ = (m : ℝ) * stepSq := by simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    refine ⟨x, fun k hk ↦ by change f k = _; simp only [one_div, inv_pow, hk, ↓reduceIte, f], ?_⟩
    have hm_le : (m : ℝ) * stepSq ≤ (targetNorm n) ^ 2 - ‖(finPt n).val‖ ^ 2 := by
      have := Nat.floor_le (div_nonneg htarget.le hstep_pos.le)
      exact (le_div_iff₀ hstep_pos).mp this
    have hm_gt : (targetNorm n) ^ 2 - ‖(finPt n).val‖ ^ 2 - stepSq < (m : ℝ) * stepSq := by
      have := Nat.lt_floor_add_one (((targetNorm n) ^ 2 - ‖(finPt n).val‖ ^ 2) / stepSq)
      have h1 := (div_lt_iff₀ hstep_pos).mp this
      linarith
    have hx_le : ‖x.val‖ ≤ targetNorm n := by
      have hr_nn : 0 ≤ targetNorm n := by
        linarith [norm_nonneg (finPt n).val, norm_finPt_add_two_le n]
      nlinarith [norm_nonneg x.val]
    have hx_diff : (targetNorm n) ^ 2 - ‖x.val‖ ^ 2 < targetNorm n * (1 / 2 : ℝ) ^ j := by
      have hK2 : stepSq < targetNorm n * (1 / 2 : ℝ) ^ j :=
        hstep_eq ▸ hK.trans_le (min_le_right _ _)
      linarith
    have htn_pos : 0 < targetNorm n := by
      linarith [norm_nonneg (finPt n).val, norm_finPt_add_two_le n]
    rw [abs_lt]
    constructor <;> nlinarith [norm_nonneg x.val]
  choose q hq_pref hq_norm using hstep
  refine ⟨q, fun k ↦ ?_, ?_⟩
  · refine tendsto_const_nhds.congr' (eventually_atTop.mpr ⟨k + 1, fun j hj ↦ ?_⟩)
    exact (hq_pref j k (by omega)).symm
  · rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨J, hJ⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨J, fun j hj ↦ ?_⟩
    rw [Real.dist_eq]
    have hpow : (1 / 2 : ℝ) ^ j ≤ (1 / 2 : ℝ) ^ J :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) hj
    exact (hq_norm j).trans_le (hpow.trans hJ.le)

theorem isTameAt_empty (n : ℕ) : IsTameAt (finPt n) (targetNorm n) ∅ := by
  obtain ⟨q, hq_coord, hq_norm⟩ := exists_weak_seq_to_norm n
  exact ⟨q, fun _ ↦ 0, hq_coord, hq_norm, fun _ ↦ le_rfl, fun _ ↦ by norm_num, summable_zero,
    empty_subset _⟩

theorem isTameAt_range {p : CompleteErdosSpace} {r : ℝ} {q : ℕ → CompleteErdosSpace}
    (hcoord : ∀ k, Tendsto (fun j ↦ (q j).val k) atTop (𝓝 (p.val k)))
    (hnorm : Tendsto (fun j ↦ ‖(q j).val‖) atTop (𝓝 r)) :
    IsTameAt p r (range q) :=
  ⟨q, fun _ ↦ 0, hcoord, hnorm, fun _ ↦ le_rfl, fun _ ↦ by norm_num, summable_zero,
    by rintro _ ⟨j, rfl⟩; exact mem_iUnion.mpr ⟨j, Metric.mem_closedBall_self le_rfl⟩⟩

theorem isTameAt_union {p : CompleteErdosSpace} {r : ℝ} {K₁ K₂ : Set CompleteErdosSpace}
    (h₁ : IsTameAt p r K₁) (h₂ : IsTameAt p r K₂) : IsTameAt p r (K₁ ∪ K₂) := by
  obtain ⟨q₁, δ₁, hc₁, hn₁, h0₁, hlt₁, hsum₁, hcov₁⟩ := h₁
  obtain ⟨q₂, δ₂, hc₂, hn₂, h0₂, hlt₂, hsum₂, hcov₂⟩ := h₂
  let q : ℕ → CompleteErdosSpace := fun j ↦ if j % 2 = 0 then q₁ (j / 2) else q₂ (j / 2)
  let δ : ℕ → ℝ := fun j ↦ if j % 2 = 0 then δ₁ (j / 2) else δ₂ (j / 2)
  refine ⟨q, δ, fun k ↦ ?_, ?_,
    fun j ↦ by dsimp [δ]; split_ifs <;> [exact h0₁ _; exact h0₂ _],
    fun j ↦ by dsimp [δ]; split_ifs <;> [exact hlt₁ _; exact hlt₂ _], ?_, ?_⟩
  · rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N₁, hN₁⟩ := Metric.tendsto_atTop.mp (hc₁ k) ε hε
    obtain ⟨N₂, hN₂⟩ := Metric.tendsto_atTop.mp (hc₂ k) ε hε
    refine ⟨2 * max N₁ N₂, fun j hj ↦ ?_⟩
    dsimp only [q]; split_ifs
    · exact hN₁ (j / 2) (by omega)
    · exact hN₂ (j / 2) (by omega)
  · rw [Metric.tendsto_atTop] at hn₁ hn₂ ⊢
    intro ε hε
    obtain ⟨N₁, hN₁⟩ := hn₁ ε hε
    obtain ⟨N₂, hN₂⟩ := hn₂ ε hε
    refine ⟨2 * max N₁ N₂, fun j hj ↦ ?_⟩
    dsimp only [q]; split_ifs
    · exact hN₁ (j / 2) (by omega)
    · exact hN₂ (j / 2) (by omega)
  · have hnn : ∀ j, 0 ≤ δ j := fun j ↦ by dsimp [δ]; split_ifs <;> [exact h0₁ _; exact h0₂ _]
    rw [summable_iff_not_tendsto_nat_atTop_of_nonneg hnn]
    intro hdiv
    have hbound : ∀ m, ∑ i ∈ Finset.range m, δ i ≤ (∑' k, δ₁ k) + (∑' k, δ₂ k) := fun m ↦ by
      let S₁ := (Finset.range m).image (fun k ↦ 2 * k)
      let S₂ := (Finset.range m).image (fun k ↦ 2 * k + 1)
      have hsub : Finset.range m ⊆ S₁ ∪ S₂ := by
        intro i hi; rw [Finset.mem_range] at hi
        rw [Finset.mem_union, Finset.mem_image, Finset.mem_image]
        by_cases hmod : i % 2 = 0
        · exact Or.inl ⟨i / 2, Finset.mem_range.mpr (by omega), by omega⟩
        · exact Or.inr ⟨i / 2, Finset.mem_range.mpr (by omega), by omega⟩
      have hdisjS : Disjoint S₁ S₂ := by
        rw [Finset.disjoint_left]
        intro x hx1 hx2
        obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hx1
        obtain ⟨b, _, heq⟩ := Finset.mem_image.mp hx2
        omega
      have h1 := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ ↦ hnn i)
      rw [Finset.sum_union hdisjS] at h1
      have hs1 : ∑ i ∈ S₁, δ i ≤ ∑' k, δ₁ k := by
        rw [Finset.sum_image (fun x _ y _ h ↦ by omega)]
        have : (fun k ↦ δ (2 * k)) = δ₁ := by ext k; simp only [Nat.mul_mod_right, ↓reduceIte,
            ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, mul_div_cancel_left₀, δ]
        rw [this]; exact hsum₁.sum_le_tsum _ (fun k _ ↦ h0₁ k)
      have hs2 : ∑ i ∈ S₂, δ i ≤ ∑' k, δ₂ k := by
        rw [Finset.sum_image (fun x _ y _ h ↦ by omega)]
        have : (fun k ↦ δ (2 * k + 1)) = δ₂ := by
          ext k
          have hmod : (2 * k + 1) % 2 ≠ 0 := by omega
          have hdiv : (2 * k + 1) / 2 = k := by omega
          simp only [δ, hmod, ↓reduceIte, hdiv]
        rw [this]; exact hsum₂.sum_le_tsum _ (fun k _ ↦ h0₂ k)
      linarith
    obtain ⟨m, hm⟩ := (tendsto_atTop.mp hdiv ((∑' k, δ₁ k) + (∑' k, δ₂ k) + 1)).exists
    linarith [hbound m]
  · rintro x (hx | hx)
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov₁ hx)
      refine mem_iUnion.mpr ⟨2 * j, ?_⟩
      simpa only [q, δ, Nat.mul_mod_right, ↓reduceIte, Nat.mul_div_right _ two_pos] using hj
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov₂ hx)
      refine mem_iUnion.mpr ⟨2 * j + 1, ?_⟩
      have hmod : (2 * j + 1) % 2 ≠ 0 := by omega
      have hdiv : (2 * j + 1) / 2 = j := by omega
      simpa only [q, δ, hmod, ↓reduceIte, hdiv] using hj

/-- Every tame union of closed balls is CLOSED in `CompleteErdosSpace` when `‖p‖ ≠ r`. -/
theorem isClosed_tame_balls {p : CompleteErdosSpace} {r : ℝ} (hne : ‖p.val‖ ≠ r)
    {q : ℕ → CompleteErdosSpace} {δ : ℕ → ℝ}
    (hcoord : ∀ k, Tendsto (fun j ↦ (q j).val k) atTop (𝓝 (p.val k)))
    (hnorm : Tendsto (fun j ↦ ‖(q j).val‖) atTop (𝓝 r))
    (h0 : ∀ j, 0 ≤ δ j) (hsum : Summable δ) :
    IsClosed (⋃ j, Metric.closedBall (q j) (δ j)) := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro x hx
  -- Either `x ≠ p` (differs at some coordinate `k`) or `‖x‖ ≠ r`
  have hsep : ∃ (N : ℕ) (η : ℝ), 0 < η ∧
      ∀ j ≥ N, Metric.closedBall (q j) (δ j) ∩ Metric.ball x η = ∅ := by
    have hδ0 : Tendsto δ atTop (𝓝 0) := hsum.tendsto_atTop_zero
    by_cases hxp : x = p
    · subst hxp
      let g : ℝ := |‖x.val‖ - r|
      have hg : 0 < g := abs_pos.mpr (sub_ne_zero.mpr hne)
      obtain ⟨N₁, hN₁⟩ := Metric.tendsto_atTop.mp hnorm (g / 4) (by positivity)
      obtain ⟨N₂, hN₂⟩ := Metric.tendsto_atTop.mp hδ0 (g / 4) (by positivity)
      refine ⟨max N₁ N₂, g / 4, by positivity, fun j hj ↦ ?_⟩
      ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro hz1 hz2
      have h1 : |‖(q j).val‖ - r| < g / 4 := by
        simpa only [Real.dist_eq] using hN₁ j (le_trans (le_max_left _ _) hj)
      have h2 : δ j < g / 4 := by
        have := hN₂ j (le_trans (le_max_right _ _) hj)
        rw [Real.dist_eq, sub_zero, abs_of_nonneg (h0 j)] at this; exact this
      have h3 : |‖z.val‖ - ‖(q j).val‖| ≤ δ j := by
        have hz1' : ‖z.val - (q j).val‖ ≤ δ j := by
          rw [Metric.mem_closedBall, dist_completeErdos] at hz1; exact hz1
        exact (abs_norm_sub_norm_le z.val (q j).val).trans hz1'
      have h4 : |‖z.val‖ - ‖x.val‖| < g / 4 := by
        have hz2' : ‖z.val - x.val‖ < g / 4 := by
          rw [Metric.mem_ball, dist_completeErdos] at hz2; exact hz2
        exact (abs_norm_sub_norm_le z.val x.val).trans_lt hz2'
      have htri : |‖x.val‖ - r| ≤
          |‖x.val‖ - ‖z.val‖| + |‖z.val‖ - ‖(q j).val‖| + |‖(q j).val‖ - r| := by
        have h1' : ‖x.val‖ - r =
            ((‖x.val‖ - ‖z.val‖) + (‖z.val‖ - ‖(q j).val‖)) + (‖(q j).val‖ - r) := by ring
        rw [h1']
        linarith [abs_add_le ((‖x.val‖ - ‖z.val‖) + (‖z.val‖ - ‖(q j).val‖)) (‖(q j).val‖ - r),
          abs_add_le (‖x.val‖ - ‖z.val‖) (‖z.val‖ - ‖(q j).val‖)]
      have hcomm : |‖x.val‖ - ‖z.val‖| = |‖z.val‖ - ‖x.val‖| := abs_sub_comm _ _
      linarith
    · have hex : ∃ k : ℕ, x.val k ≠ p.val k := by
        by_contra hall; push Not at hall
        exact hxp (Subtype.ext (lp.ext (funext hall)))
      obtain ⟨k, hk⟩ := hex
      let g : ℝ := |x.val k - p.val k|
      have hg : 0 < g := abs_pos.mpr (sub_ne_zero.mpr hk)
      obtain ⟨N₁, hN₁⟩ := Metric.tendsto_atTop.mp (hcoord k) (g / 4) (by positivity)
      obtain ⟨N₂, hN₂⟩ := Metric.tendsto_atTop.mp hδ0 (g / 4) (by positivity)
      refine ⟨max N₁ N₂, g / 4, by positivity, fun j hj ↦ ?_⟩
      ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro hz1 hz2
      have h1 : |(q j).val k - p.val k| < g / 4 := by
        simpa only [Real.dist_eq] using hN₁ j (le_trans (le_max_left _ _) hj)
      have h2 : δ j < g / 4 := by
        have := hN₂ j (le_trans (le_max_right _ _) hj)
        rw [Real.dist_eq, sub_zero, abs_of_nonneg (h0 j)] at this; exact this
      have h3 : |z.val k - (q j).val k| ≤ δ j := by
        have hz1' : ‖z.val - (q j).val‖ ≤ δ j := by
          rw [Metric.mem_closedBall, dist_completeErdos] at hz1; exact hz1
        have hle : ‖(z.val - (q j).val) k‖ ≤ ‖z.val - (q j).val‖ :=
          lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0) (z.val - (q j).val) k
        have hle' : |z.val k - (q j).val k| ≤ ‖z.val - (q j).val‖ := by
          simpa only [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs] using hle
        exact hle'.trans hz1'
      have h4 : |z.val k - x.val k| < g / 4 := by
        have hz2' : ‖z.val - x.val‖ < g / 4 := by
          rw [Metric.mem_ball, dist_completeErdos] at hz2; exact hz2
        have hle : ‖(z.val - x.val) k‖ ≤ ‖z.val - x.val‖ :=
          lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0) (z.val - x.val) k
        have hle' : |z.val k - x.val k| ≤ ‖z.val - x.val‖ := by
          simpa only [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs] using hle
        exact hle'.trans_lt hz2'
      have htri : |x.val k - p.val k| ≤
          |x.val k - z.val k| + |z.val k - (q j).val k| + |(q j).val k - p.val k| := by
        have h1' : x.val k - p.val k =
            ((x.val k - z.val k) + (z.val k - (q j).val k)) + ((q j).val k - p.val k) := by ring
        rw [h1']
        linarith [abs_add_le ((x.val k - z.val k) + (z.val k - (q j).val k))
          ((q j).val k - p.val k), abs_add_le (x.val k - z.val k) (z.val k - (q j).val k)]
      have hcomm : |x.val k - z.val k| = |z.val k - x.val k| := abs_sub_comm _ _
      linarith
  obtain ⟨N, η, hη, hdisj⟩ := hsep
  have hfin_open : IsOpen (⋃ j ∈ Finset.range N, Metric.closedBall (q j) (δ j))ᶜ :=
    ((Finset.finite_toSet (Finset.range N)).isClosed_biUnion fun j _ ↦
      Metric.isClosed_closedBall).isOpen_compl
  have hx_fin : x ∈ (⋃ j ∈ Finset.range N, Metric.closedBall (q j) (δ j))ᶜ := by
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    intro j _ hmem; exact hx (mem_iUnion.mpr ⟨j, hmem⟩)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hfin_open x hx_fin
  refine ⟨min ε η, lt_min hε hη, fun z hz ↦ ?_⟩
  simp only [mem_compl_iff, mem_iUnion, not_exists]
  intro j hzj
  by_cases hjN : j < N
  · exact hball (Metric.ball_subset_ball (min_le_left _ _) hz)
      (mem_iUnion₂.mpr ⟨j, Finset.mem_range.mpr hjN, hzj⟩)
  · exact Set.notMem_empty z (hdisj j (not_lt.mp hjN) ▸
      ⟨hzj, Metric.ball_subset_ball (min_le_right _ _) hz⟩)

/-- Fattening a tame cover produces a strictly larger tame cover whose open balls contain the
original closed balls. -/
theorem exists_fatten_tame {p : CompleteErdosSpace} {r : ℝ} {K : Set CompleteErdosSpace}
    (h : IsTameAt p r K) :
    ∃ (q : ℕ → CompleteErdosSpace) (δ' : ℕ → ℝ),
      (∀ k, Tendsto (fun j ↦ (q j).val k) atTop (𝓝 (p.val k))) ∧
      Tendsto (fun j ↦ ‖(q j).val‖) atTop (𝓝 r) ∧
      (∀ j, 0 ≤ δ' j) ∧ (∀ j, δ' j < 1 / 2) ∧ Summable δ' ∧
      K ⊆ ⋃ j, Metric.ball (q j) (δ' j) := by
  obtain ⟨q, δ, hc, hn, h0, hlt, hsum, hcov⟩ := h
  let ε : ℕ → ℝ := fun j ↦ min ((1 / 2 - δ j) / 2) ((1 / 2 : ℝ) ^ j / 4)
  have hε_pos : ∀ j, 0 < ε j := fun j ↦ lt_min (by linarith [hlt j]) (by positivity)
  let δ' : ℕ → ℝ := fun j ↦ δ j + ε j
  refine ⟨q, δ', hc, hn, fun j ↦ by linarith [h0 j, hε_pos j],
    fun j ↦ by have : ε j ≤ (1 / 2 - δ j) / 2 := min_le_left _ _; dsimp only [δ']; linarith [hlt j],
    ?_, ?_⟩
  · have hgeom : Summable (fun j : ℕ ↦ (1 / 2 : ℝ) ^ j / 4) :=
      (summable_geometric_of_lt_one (by norm_num) (by norm_num)).div_const 4
    exact Summable.of_nonneg_of_le (fun j ↦ by linarith [h0 j, hε_pos j])
      (fun j ↦ by dsimp [δ']; linarith [min_le_right ((1 / 2 - δ j) / 2) ((1 / 2 : ℝ) ^ j / 4)])
      (hsum.add hgeom)
  · intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hx)
    exact mem_iUnion.mpr ⟨j, Metric.closedBall_subset_ball (by dsimp [δ']; linarith [hε_pos j]) hj⟩

/-! ### The space `ErdosRim.Space` and its topology -/

/-- The carrier `ErdosSplit.CompleteErdos ⊕ ℕ` as a dedicated inductive type. -/
inductive Space : Type where
  | inl (y : E)
  | inr (n : ℕ)

theorem Space.inl_injective : Function.Injective Space.inl := fun _ _ h ↦ by cases h; rfl
theorem Space.inr_injective : Function.Injective Space.inr := fun _ _ h ↦ by cases h; rfl

/-- The countable rim `range Space.inr`. -/
def rim : Set Space := range Space.inr

theorem countable_rim : rim.Countable := countable_range _

/-- Basic neighbourhood condition at rim point `inr n`. -/
def RimNhdsAt (U : Set Space) (n : ℕ) : Prop :=
  ∃ (N : ℕ) (δ : ℝ) (K : Set CompleteErdosSpace), 0 < δ ∧ IsTameAt (finPt n) (targetNorm n) K ∧
    ∀ y : E, (∀ k < N, |(projE y).val k - (finPt n).val k| < δ) →
      |normE y - targetNorm n| < δ → projE y ∉ K → (Space.inl y : Space) ∈ U

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (Space.inl ⁻¹' U) ∧ ∀ n : ℕ, Space.inr n ∈ U → RimNhdsAt U n
  isOpen_univ := ⟨isOpen_univ, fun n _ ↦
    ⟨0, 1, ∅, one_pos, isTameAt_empty n, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun n ⟨hnU, hnV⟩ ↦ ?_⟩
    obtain ⟨N₁, δ₁, K₁, hδ₁, hK₁, hsub₁⟩ := hU.2 n hnU
    obtain ⟨N₂, δ₂, K₂, hδ₂, hK₂, hsub₂⟩ := hV.2 n hnV
    refine ⟨max N₁ N₂, min δ₁ δ₂, K₁ ∪ K₂, lt_min hδ₁ hδ₂, isTameAt_union hK₁ hK₂,
      fun y hpref hlt hnotK ↦ ⟨?_, ?_⟩⟩
    · exact hsub₁ y (fun k hk ↦ (hpref k (lt_of_lt_of_le hk (le_max_left _ _))).trans_le
          (min_le_left _ _))
        (lt_of_lt_of_le hlt (min_le_left _ _)) (fun h ↦ hnotK (Or.inl h))
    · exact hsub₂ y (fun k hk ↦ (hpref k (lt_of_lt_of_le hk (le_max_right _ _))).trans_le
          (min_le_right _ _))
        (lt_of_lt_of_le hlt (min_le_right _ _)) (fun h ↦ hnotK (Or.inr h))
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1, fun n hn ↦ ?_⟩
    obtain ⟨U, hUS, hnU⟩ := mem_sUnion.mp hn
    obtain ⟨N, δ, K, hδ, hK, hsub⟩ := (hS U hUS).2 n hnU
    exact ⟨N, δ, K, hδ, hK, fun y hp h1 h2 ↦ mem_sUnion.mpr ⟨U, hUS, hsub y hp h1 h2⟩⟩

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (Space.inl ⁻¹' U) ∧ ∀ n : ℕ, Space.inr n ∈ U → RimNhdsAt U n := Iff.rfl

/-- Explicit open basic neighbourhood of `inr n`. -/
def basicRimOpen (n N : ℕ) (δ : ℝ) (q : ℕ → CompleteErdosSpace) (δf : ℕ → ℝ) : Set Space :=
  {Space.inr n} ∪ Space.inl '' {y : E | (∀ k < N, |(projE y).val k - (finPt n).val k| < δ) ∧
    |normE y - targetNorm n| < δ ∧ projE y ∉ ⋃ j, Metric.closedBall (q j) (δf j)}

theorem isOpen_basicRimOpen (n N : ℕ) {δ : ℝ} (hδ : 0 < δ) {q : ℕ → CompleteErdosSpace}
    {δf : ℕ → ℝ} (hc : ∀ k, Tendsto (fun j ↦ (q j).val k) atTop (𝓝 ((finPt n).val k)))
    (hn : Tendsto (fun j ↦ ‖(q j).val‖) atTop (𝓝 (targetNorm n)))
    (h0 : ∀ j, 0 ≤ δf j) (hlt : ∀ j, δf j < 1 / 2) (hsum : Summable δf) :
    IsOpen (basicRimOpen n N δ q δf) := by
  rw [isOpen_iff]
  constructor
  · have hpre : Space.inl ⁻¹' basicRimOpen n N δ q δf =
        (⋂ k ∈ Finset.range N, {y : E | |(projE y).val k - (finPt n).val k| < δ}) ∩
        ({y : E | |normE y - targetNorm n| < δ} ∩
          projE ⁻¹' (⋃ j, Metric.closedBall (q j) (δf j))ᶜ) := by
      ext y
      simp only [basicRimOpen, mem_preimage, mem_union, mem_singleton_iff, mem_image,
        reduceCtorEq, false_or, Space.inl.injEq, exists_eq_right, mem_inter_iff, mem_iInter,
        Finset.mem_range, mem_ofPred_eq, mem_compl_iff]
    rw [hpre]
    have hne : ‖(finPt n).val‖ ≠ targetNorm n := by linarith [norm_finPt_add_two_le n]
    refine (isOpen_biInter_finset fun k _ ↦ ?_).inter
      ((isOpen_Iio.preimage (continuous_abs.comp (normE.continuous.sub continuous_const))).inter
        ((isClosed_tame_balls hne hc hn h0 hsum).isOpen_compl.preimage projE.continuous))
    have hcoord : Continuous (fun y : E ↦ (projE y).val k) :=
      (ErdosSpace.continuous_coordinate k).comp
        (CompleteErdosSpace.isometry_inclusion.continuous.comp projE.continuous)
    exact isOpen_Iio.preimage (continuous_abs.comp (hcoord.sub continuous_const))
  · intro m hm
    have hmn : m = n := by
      rcases hm with h | ⟨_, _, h⟩
      · exact Space.inr_injective h
      · cases h
    subst hmn
    refine ⟨N, δ, ⋃ j, Metric.closedBall (q j) (δf j), hδ,
      ⟨q, δf, hc, hn, h0, hlt, hsum, Subset.rfl⟩,
      fun y hp h1 h2 ↦ Or.inr ⟨y, ⟨hp, h1, h2⟩, rfl⟩⟩

theorem isOpenEmbedding_inl : IsOpenEmbedding (Space.inl : E → Space) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ Space.inl_injective ?_
  · exact continuous_def.mpr fun _ hU ↦ hU.1
  · intro U hU
    rw [isOpen_iff]
    refine ⟨by rwa [preimage_image_eq _ Space.inl_injective], fun n hn ↦ ?_⟩
    rcases hn with ⟨_, _, h⟩; cases h

theorem isClosed_rim : IsClosed rim := by
  have heq : rim = (range (Space.inl : E → Space))ᶜ := by
    ext x; cases x <;> simp [rim]
  rw [heq]
  exact isOpenEmbedding_inl.isOpen_range.isClosed_compl

instance : Nonempty Space := ⟨Space.inr 0⟩

instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  cases x with
  | inl y =>
    refine ⟨?_, fun n _ ↦ ?_⟩
    · have : Space.inl ⁻¹' ({Space.inl y}ᶜ : Set Space) = {y}ᶜ := by ext z; simp only [
        preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, Space.inl.injEq]
      rw [this]; exact isClosed_singleton.isOpen_compl
    · by_cases hn : normE y = targetNorm n
      · have hne : projE y ≠ finPt n := fun h ↦ by
          have h1 : normE y = ‖(finPt n).val‖ := by change ‖(projE y).val‖ = _; rw [h]
          linarith [norm_finPt_add_two_le n]
        have hex : ∃ k : ℕ, (projE y).val k ≠ (finPt n).val k := by
          by_contra hall; push Not at hall
          exact hne (Subtype.ext (lp.ext (funext hall)))
        obtain ⟨k, hk⟩ := hex
        let δ : ℝ := |(projE y).val k - (finPt n).val k|
        have hδ : 0 < δ := abs_pos.mpr (sub_ne_zero.mpr hk)
        refine ⟨k + 1, δ, ∅, hδ, isTameAt_empty n, fun z hpref _ _ hzeq ↦ ?_⟩
        have hzy : z = y := Space.inl_injective hzeq
        subst hzy
        exact lt_irrefl δ (hpref k (Nat.lt_succ_self k))
      · refine ⟨0, |normE y - targetNorm n|, ∅, abs_pos.mpr (sub_ne_zero.mpr hn),
          isTameAt_empty n, fun z _ hlt _ hzeq ↦ ?_⟩
        have hzy : z = y := Space.inl_injective hzeq
        subst hzy
        exact lt_irrefl _ hlt
  | inr m =>
    refine ⟨?_, fun n _ ↦ ?_⟩
    · have : Space.inl ⁻¹' ({Space.inr m}ᶜ : Set Space) = Set.univ := by
        ext z; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
            reduceCtorEq, not_false_eq_true, mem_univ]
      rw [this]; exact isOpen_univ
    · exact ⟨0, 1, ∅, one_pos, isTameAt_empty n, fun _ _ _ _ h ↦ by cases h⟩

instance : RegularSpace Space := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hU_nhds ↦ ?_
  obtain ⟨U₀, hU₀_sub, hU, hxU⟩ := mem_nhds_iff.mp hU_nhds
  cases x with
  | inl y =>
    have hyU : y ∈ Space.inl ⁻¹' U₀ := hxU
    obtain ⟨W, ⟨hyW, hW_closed⟩, hWsub⟩ := (closed_nhds_basis y).mem_iff.mp (hU.1.mem_nhds hyU)
    obtain ⟨V, hVsub, hVopen, hyV⟩ := mem_nhds_iff.mp hyW
    have hsep_one : ∃ (V' : Set E), IsOpen V' ∧ y ∈ V' ∧ closure V' ⊆ Space.inl ⁻¹' U₀ ∧
        ∀ n : ℕ, Space.inr n ∉ closure (Space.inl '' V' : Set Space) := by
      by_cases hnear : ∃ n : ℕ, |normE y - targetNorm n| < 1
      · obtain ⟨n₀, hn₀⟩ := hnear
        have hne_pt : projE y ≠ finPt n₀ := fun h ↦ by
          have h1 : normE y = ‖(finPt n₀).val‖ := by change ‖(projE y).val‖ = _; rw [h]
          have h2 := norm_finPt_add_two_le n₀
          rw [abs_lt] at hn₀; linarith
        have hex : ∃ k : ℕ, (projE y).val k ≠ (finPt n₀).val k := by
          by_contra hall; push Not at hall
          exact hne_pt (Subtype.ext (lp.ext (funext hall)))
        obtain ⟨k, hk⟩ := hex
        let η : ℝ := min (1 / 4) (|(projE y).val k - (finPt n₀).val k| / 4)
        have hη : 0 < η :=
          lt_min (by norm_num) (by have := abs_pos.mpr (sub_ne_zero.mpr hk); positivity)
        have hcoord : Continuous (fun z : E ↦ (projE z).val k) :=
          (ErdosSpace.continuous_coordinate k).comp
            (CompleteErdosSpace.isometry_inclusion.continuous.comp projE.continuous)
        let B₁ : Set E := {z | |normE z - normE y| < 1 / 4} ∩
          {z | |(projE z).val k - (projE y).val k| < η}
        have hB₁_open : IsOpen B₁ :=
          (isOpen_Iio.preimage (continuous_abs.comp (normE.continuous.sub continuous_const))).inter
            (isOpen_Iio.preimage (continuous_abs.comp (hcoord.sub continuous_const)))
        have hyB₁ : y ∈ B₁ := ⟨by simp, by simpa using hη⟩
        refine ⟨V ∩ B₁, hVopen.inter hB₁_open, ⟨hyV, hyB₁⟩,
          (closure_mono inter_subset_left).trans ((closure_minimal hVsub hW_closed).trans hWsub),
          fun m hm ↦ ?_⟩
        by_cases hmn : m = n₀
        · subst hmn
          obtain ⟨q, δf, hc, hn, h0, hlt, hsum, _⟩ := isTameAt_empty m
          let O := basicRimOpen m (k + 1) η q δf
          have hO_open : IsOpen O := isOpen_basicRimOpen m (k + 1) hη hc hn h0 hlt hsum
          obtain ⟨_, hmemO, z, ⟨_, _, hzk⟩, rfl⟩ := mem_closure_iff.mp hm O hO_open (Or.inl rfl)
          rcases hmemO with h | ⟨z', hz', hzz'⟩
          · cases h
          · obtain rfl : z' = z := Space.inl_injective hzz'
            have h1 := hz'.1 k (Nat.lt_succ_self k)
            have h2 : η ≤ |(projE y).val k - (finPt m).val k| / 4 := min_le_right _ _
            have htri : |(projE y).val k - (finPt m).val k| ≤
                |(projE y).val k - (projE z').val k| + |(projE z').val k - (finPt m).val k| := by
              have : (projE y).val k - (finPt m).val k =
                  ((projE y).val k - (projE z').val k) + ((projE z').val k - (finPt m).val k) := by
                ring
              rw [this]; exact abs_add_le _ _
            have hcomm :
                |(projE y).val k - (projE z').val k| = |(projE z').val k - (projE y).val k| :=
              abs_sub_comm _ _
            have hzk' : |(projE z').val k - (projE y).val k| < η := hzk
            linarith [hzk', h1]
        · obtain ⟨q, δf, hc, hn, h0, hlt, hsum, _⟩ := isTameAt_empty m
          let O := basicRimOpen m 0 (1 / 4) q δf
          have hO_open : IsOpen O := isOpen_basicRimOpen m 0 (by norm_num) hc hn h0 hlt hsum
          obtain ⟨_, hmemO, z, ⟨_, hzn, _⟩, rfl⟩ := mem_closure_iff.mp hm O hO_open (Or.inl rfl)
          rcases hmemO with h | ⟨z', hz', hzz'⟩
          · cases h
          · obtain rfl : z' = z := Space.inl_injective hzz'
            have hsep := targetNorm_sep hmn
            have htri : |targetNorm m - targetNorm n₀| ≤
                |targetNorm m - normE z'| + |normE z' - normE y| + |normE y - targetNorm n₀| := by
              have h1' : targetNorm m - targetNorm n₀ =
                  ((targetNorm m - normE z') + (normE z' - normE y)) +
                    (normE y - targetNorm n₀) := by ring
              rw [h1']
              linarith [abs_add_le ((targetNorm m - normE z') + (normE z' - normE y))
                (normE y - targetNorm n₀),
                abs_add_le (targetNorm m - normE z') (normE z' - normE y)]
            have hcomm : |targetNorm m - normE z'| = |normE z' - targetNorm m| := abs_sub_comm _ _
            have hzn' : |normE z' - normE y| < 1 / 4 := hzn
            linarith [hzn', hz'.2.1, hn₀]
      · push Not at hnear
        let B₁ : Set E := {z | |normE z - normE y| < 1 / 4}
        have hB₁_open : IsOpen B₁ :=
          isOpen_Iio.preimage (continuous_abs.comp (normE.continuous.sub continuous_const))
        refine ⟨V ∩ B₁, hVopen.inter hB₁_open, ⟨hyV, by simp [B₁]⟩,
          (closure_mono inter_subset_left).trans ((closure_minimal hVsub hW_closed).trans hWsub),
          fun m hm ↦ ?_⟩
        obtain ⟨q, δf, hc, hn, h0, hlt, hsum, _⟩ := isTameAt_empty m
        let O := basicRimOpen m 0 (1 / 4) q δf
        have hO_open : IsOpen O := isOpen_basicRimOpen m 0 (by norm_num) hc hn h0 hlt hsum
        obtain ⟨_, hmemO, z, ⟨_, hzn⟩, rfl⟩ := mem_closure_iff.mp hm O hO_open (Or.inl rfl)
        rcases hmemO with h | ⟨z', hz', hzz'⟩
        · cases h
        · obtain rfl : z' = z := Space.inl_injective hzz'
          have h1 := hnear m
          have htri : |normE y - targetNorm m| ≤
              |normE y - normE z'| + |normE z' - targetNorm m| := by
            have : normE y - targetNorm m = (normE y - normE z') + (normE z' - targetNorm m) := by
              ring
            rw [this]; exact abs_add_le _ _
          have hcomm : |normE y - normE z'| = |normE z' - normE y| := abs_sub_comm _ _
          have hzn' : |normE z' - normE y| < 1 / 4 := hzn
          linarith [hzn', hz'.2.1]
    obtain ⟨V', hV'_open, hyV', hV'_cl, hV'_norim⟩ := hsep_one
    refine ⟨closure (Space.inl '' V'), Filter.mem_of_superset
      ((isOpenEmbedding_inl.isOpenMap _ hV'_open).mem_nhds ⟨y, hyV', rfl⟩) subset_closure,
      isClosed_closure, fun z hz ↦ hU₀_sub ?_⟩
    cases z with
    | inr m => exact (hV'_norim m hz).elim
    | inl w =>
      have hw : w ∈ closure V' := by
        rw [mem_closure_iff]
        intro G hG hwG
        obtain ⟨_, huG, u, huV', rfl⟩ :=
          mem_closure_iff.mp hz (Space.inl '' G) (isOpenEmbedding_inl.isOpenMap _ hG) ⟨w, hwG, rfl⟩
        rcases huG with ⟨u', hu'G, hu'eq⟩
        exact ⟨u, Space.inl_injective hu'eq ▸ hu'G, huV'⟩
      exact hV'_cl hw
  | inr n =>
    obtain ⟨N, δ, K, hδ, hK, hsub⟩ := hU.2 n hxU
    obtain ⟨q, δ', hc, hn, h0, hlt, hsum, hKball⟩ := exists_fatten_tame hK
    let η : ℝ := min (δ / 2) (1 / 2)
    have hη : 0 < η := lt_min (half_pos hδ) (by norm_num)
    let O := basicRimOpen n N η q δ'
    have hO_open : IsOpen O := isOpen_basicRimOpen n N hη hc hn h0 hlt hsum
    refine ⟨closure O, Filter.mem_of_superset (hO_open.mem_nhds (Or.inl rfl)) subset_closure,
      isClosed_closure, fun z hz ↦ hU₀_sub ?_⟩
    cases z with
    | inr m =>
      by_cases hmn : m = n
      · subst hmn; exact hxU
      · obtain ⟨qm, δm, hcm, hnm, h0m, hltm, hsumm, _⟩ := isTameAt_empty m
        let Om := basicRimOpen m 0 (1 / 2) qm δm
        have hOm_open : IsOpen Om := isOpen_basicRimOpen m 0 (by norm_num) hcm hnm h0m hltm hsumm
        obtain ⟨w, hwOm, hwO⟩ := mem_closure_iff.mp hz Om hOm_open (Or.inl rfl)
        cases w with
        | inr k =>
          have hk1 : k = n := by
            rcases hwO with h | ⟨_, _, h⟩
            · exact Space.inr_injective h
            · cases h
          have hk2 : k = m := by
            rcases hwOm with h | ⟨_, _, h⟩
            · exact Space.inr_injective h
            · cases h
          exact (hmn (hk2.symm.trans hk1)).elim
        | inl y =>
          have hy1 : |normE y - targetNorm n| < η := by
            rcases hwO with h | ⟨y', hy', heq⟩
            · cases h
            · exact Space.inl_injective heq ▸ hy'.2.1
          have hy2 : |normE y - targetNorm m| < 1 / 2 := by
            rcases hwOm with h | ⟨y', hy', heq⟩
            · cases h
            · exact Space.inl_injective heq ▸ hy'.2.1
          have hsep := targetNorm_sep hmn
          have htri : |targetNorm m - targetNorm n| ≤
              |targetNorm m - normE y| + |normE y - targetNorm n| := by
            have : targetNorm m - targetNorm n =
                (targetNorm m - normE y) + (normE y - targetNorm n) := by ring
            rw [this]; exact abs_add_le _ _
          have hcomm : |targetNorm m - normE y| = |normE y - targetNorm m| := abs_sub_comm _ _
          have hη_le : η ≤ 1 / 2 := min_le_right _ _
          linarith
    | inl y =>
      have hy_cl : y ∈ closure (Space.inl ⁻¹' O) := by
        rw [mem_closure_iff]
        intro G hG hyG
        obtain ⟨_, ⟨w, hwG, rfl⟩, hwO⟩ :=
          mem_closure_iff.mp hz (Space.inl '' G) (isOpenEmbedding_inl.isOpenMap _ hG) ⟨y, hyG, rfl⟩
        exact ⟨w, hwG, hwO⟩
      have hpref : ∀ k < N, |(projE y).val k - (finPt n).val k| < δ := fun k hk ↦ by
        have hcoord : Continuous (fun w : E ↦ (projE w).val k) :=
          (ErdosSpace.continuous_coordinate k).comp
            (CompleteErdosSpace.isometry_inclusion.continuous.comp projE.continuous)
        have hcl : IsClosed {w : E | |(projE w).val k - (finPt n).val k| ≤ η} :=
          isClosed_Iic.preimage (continuous_abs.comp (hcoord.sub continuous_const))
        have hle : |(projE y).val k - (finPt n).val k| ≤ η :=
          closure_minimal (fun w hw ↦ by
            rcases hw with h | ⟨w', hw', heq⟩
            · cases h
            · exact (Space.inl_injective heq ▸ hw'.1 k hk).le) hcl hy_cl
        exact hle.trans_lt (lt_of_le_of_lt (min_le_left _ _) (by linarith))
      have hnorm_lt : |normE y - targetNorm n| < δ := by
        have hcl : IsClosed {w : E | |normE w - targetNorm n| ≤ η} :=
          isClosed_Iic.preimage (continuous_abs.comp (normE.continuous.sub continuous_const))
        have hle : |normE y - targetNorm n| ≤ η :=
          closure_minimal (fun w hw ↦ by
            rcases hw with h | ⟨w', hw', heq⟩
            · cases h
            · exact (Space.inl_injective heq ▸ hw'.2.1).le) hcl hy_cl
        exact hle.trans_lt (lt_of_le_of_lt (min_le_left _ _) (by linarith))
      have hnotK : projE y ∉ K := fun hyK ↦ by
        obtain ⟨j, hj⟩ := mem_iUnion.mp (hKball hyK)
        have hopen_j : IsOpen (projE ⁻¹' Metric.ball (q j) (δ' j)) :=
          Metric.isOpen_ball.preimage projE.continuous
        obtain ⟨w, hwB, hwO⟩ := mem_closure_iff.mp hy_cl _ hopen_j hj
        rcases hwO with h | ⟨w', hw', heq⟩
        · cases h
        · have heqw : w' = w := Space.inl_injective heq
          subst heqw
          exact hw'.2.2 (mem_iUnion.mpr ⟨j, Metric.ball_subset_closedBall hwB⟩)
      exact hsub y hpref hnorm_lt hnotK

instance : LindelofSpace Space := by
  refine isLindelof_univ_iff.mp ?_
  have heq : (univ : Set Space) = range Space.inl ∪ range Space.inr := by
    ext x; cases x <;> simp
  rw [heq]
  exact (isLindelof_range isOpenEmbedding_inl.continuous).union (countable_rim.isLindelof)

instance : SeparableSpace Space := by
  refine isSeparable_univ_iff.mp ?_
  have heq : (univ : Set Space) = range Space.inl ∪ range Space.inr := by
    ext x; cases x <;> simp
  rw [heq]
  exact (isSeparable_range isOpenEmbedding_inl.continuous).union countable_rim.isSeparable

instance : ParacompactSpace Space := paracompactSpace_of_regularSpace_of_lindelofSpace
instance : NormalSpace Space := normalSpace_of_paracompactSpace_of_t2Space

theorem not_isMeagre_compl_rim : ¬ IsMeagre (rimᶜ : Set Space) := by
  intro hm
  have hsub : range (Space.inl : E → Space) = rimᶜ := by
    ext x; cases x <;> simp [rim]
  have hmE : IsMeagre (univ : Set E) := by
    have hpre :=
      hm.preimage_of_isOpenMap isOpenEmbedding_inl.continuous isOpenEmbedding_inl.isOpenMap
    simpa only [← hsub, preimage_range] using hpre
  exact not_isMeagre_univ_of_baireSpace hmE

theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set Space) :=
  fun h ↦ not_isMeagre_compl_rim (h.mono (subset_univ _))

/-! ### Total disconnectedness and sequential discreteness -/

/-- Continuous coordinate map `Space → (ℕ → dyadicValues)`. -/
def coordRim : Space → (ℕ → dyadicValues)
  | .inl y => ErdosSplit.completeCoordMap (projE y)
  | .inr n => ErdosSplit.completeCoordMap (finPt n)

theorem continuous_coordRim : Continuous coordRim := by
  refine continuous_pi fun k ↦ ?_
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  cases x with
  | inl y =>
    have hcont : Continuous (fun z : E ↦ ErdosSplit.completeCoordMap (projE z) k) :=
      (continuous_apply k).comp (ErdosSplit.completeCoordMap.continuous.comp projE.continuous)
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    have hU : IsOpen (Space.inl '' ((fun z : E ↦ ErdosSplit.completeCoordMap (projE z) k) ⁻¹'
        Metric.ball (coordRim (.inl y) k) ε)) :=
      isOpenEmbedding_inl.isOpenMap _ (Metric.isOpen_ball.preimage hcont)
    filter_upwards [hU.mem_nhds ⟨y, Metric.mem_ball_self hε, rfl⟩] with z hz
    rcases hz with ⟨w, hw, rfl⟩
    exact hw
  | inr n =>
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨q, δf, hc, hn, h0, hlt, hsum, _⟩ := isTameAt_empty n
    let O := basicRimOpen n (k + 1) ε q δf
    have hO_open : IsOpen O := isOpen_basicRimOpen n (k + 1) hε hc hn h0 hlt hsum
    filter_upwards [hO_open.mem_nhds (Or.inl rfl)] with z hz
    rcases hz with rfl | ⟨y, hy, rfl⟩
    · rw [dist_self]; exact hε
    · simpa [coordRim, ErdosSplit.completeCoordMap, Subtype.dist_eq, Real.dist_eq] using
        hy.1 k (Nat.lt_succ_self k)

instance : TotallyDisconnectedSpace Space := by
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  refine ⟨fun C _ hC x hx y hy ↦ ?_⟩
  have hsame : coordRim x = coordRim y :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hC.image coordRim continuous_coordRim.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  -- Show `C` lies in a single fibre of `coordRim`, which is totally disconnected
  have hfib : ∀ z ∈ C, coordRim z = coordRim x := fun z hz ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hC.image coordRim continuous_coordRim.continuousOn)
      (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
  -- Check if any `inr n ∈ C`
  by_cases hrim : ∃ n : ℕ, Space.inr n ∈ C
  · obtain ⟨n, hnC⟩ := hrim
    have hCn : ∀ z ∈ C, z = Space.inr n := by
      intro z hz
      -- `basicRimOpen n 0 (1 / 2)` separates `inr n` from ALL other points in the same fibre!
      obtain ⟨q, δf, hc, hn, h0, hlt, hsum, _⟩ := isTameAt_empty n
      let O := basicRimOpen n 0 (1 / 2) q δf
      have hO_open : IsOpen O := isOpen_basicRimOpen n 0 (by norm_num) hc hn h0 hlt hsum
      have hdisj_compl : C ∩ O = {Space.inr n} := by
        ext w; constructor
        · rintro ⟨hwC, hwO⟩
          rcases hwO with rfl | ⟨u, hu, rfl⟩
          · rfl
          · have hfu : coordRim (.inl u) = coordRim (.inr n) :=
              (hfib _ hwC).trans (hfib _ hnC).symm
            have hpu : projE u = finPt n := ErdosSplit.completeCoordMap_injective hfu
            have hnu : normE u = ‖(finPt n).val‖ := by change ‖(projE u).val‖ = _; rw [hpu]
            have h1 := hu.2.1
            have h2 := norm_finPt_add_two_le n
            rw [hnu, abs_lt] at h1
            linarith
        · rintro rfl; exact ⟨hnC, Or.inl rfl⟩
      have hsub_cov : C ⊆ O ∪ ({Space.inr n}ᶜ : Set Space) := fun w _ ↦ by
        by_cases hwn : w = Space.inr n
        · exact Or.inl (hwn ▸ Or.inl rfl)
        · exact Or.inr hwn
      by_contra hzn
      obtain ⟨w, hwC, hwO, hwne⟩ := hC O ({Space.inr n}ᶜ) hO_open isClosed_singleton.isOpen_compl
        hsub_cov ⟨Space.inr n, hnC, Or.inl rfl⟩ ⟨z, hz, hzn⟩
      have hwn : w = Space.inr n := by
        have : w ∈ C ∩ O := ⟨hwC, hwO⟩
        rw [hdisj_compl] at this; exact this
      exact hwne hwn
    exact (hCn x hx).trans (hCn y hy).symm
  · push Not at hrim
    have hCsub : C ⊆ range (Space.inl : E → Space) := fun z hz ↦ by
      cases z with
      | inl w => exact ⟨w, rfl⟩
      | inr n => exact (hrim n hz).elim
    have hpre : IsPreconnected (Space.inl ⁻¹' C) := by
      rw [← isOpenEmbedding_inl.isInducing.isPreconnected_image,
        image_preimage_eq_of_subset hCsub]
      exact hC
    obtain ⟨ux, rfl⟩ := hCsub hx
    obtain ⟨uy, rfl⟩ := hCsub hy
    exact congrArg Space.inl
      (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy)

instance : SequentiallyDiscreteSpace Space := by
  classical
  refine ⟨fun u x hconv ↦ ?_⟩
  cases x with
  | inl y =>
    have hev : ∀ᶠ n in atTop, u n ∈ range (Space.inl : E → Space) :=
      hconv (isOpenEmbedding_inl.isOpen_range.mem_nhds ⟨y, rfl⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    let v : ℕ → E := fun k ↦
      match u (N + k) with
      | .inl w => w
      | .inr _ => y
    have hv_eq : ∀ k, u (N + k) = Space.inl (v k) := fun k ↦ by
      obtain ⟨w, hw⟩ := hN (N + k) (Nat.le_add_right _ _)
      dsimp only [v]; rw [← hw]
    have hv_conv : Tendsto v atTop (𝓝 y) := by
      refine isOpenEmbedding_inl.isInducing.tendsto_nhds_iff.mpr ?_
      have h1 : (Space.inl ∘ v) = fun k ↦ u (k + N) := funext fun k ↦ by
        rw [Nat.add_comm]; exact (hv_eq k).symm
      rw [h1]
      exact hconv.comp (tendsto_add_atTop_nat N)
    obtain ⟨M, hM⟩ := eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v y hv_conv)
    refine eventually_atTop.mpr ⟨N + M, fun n hn ↦ ?_⟩
    have h1 := hv_eq (n - N)
    rw [Nat.add_sub_cancel' (by omega)] at h1
    rw [h1, hM (n - N) (by omega)]
  | inr n =>
    by_contra hnot
    have hfreq : ∃ᶠ j in atTop, u j ≠ Space.inr n := Filter.not_eventually.mp hnot
    obtain ⟨φ, hφ_strict, hφ_ne⟩ := extraction_of_frequently_atTop hfreq
    -- `basicRimOpen n 0 (1 / 2)` avoids all other rim points, so eventually `u (φ j) = inl (w j)`
    obtain ⟨q₀, δ₀, hc₀, hn₀, h0₀, hlt₀, hsum₀, _⟩ := isTameAt_empty n
    let O₀ := basicRimOpen n 0 (1 / 2) q₀ δ₀
    have hO₀_open : IsOpen O₀ := isOpen_basicRimOpen n 0 (by norm_num) hc₀ hn₀ h0₀ hlt₀ hsum₀
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((hconv.comp hφ_strict.tendsto_atTop) (hO₀_open.mem_nhds (Or.inl rfl)))
    have hval : ∀ k, ∃ w : E, u (φ (N + k)) = Space.inl w := fun k ↦ by
      rcases hN (N + k) (Nat.le_add_right _ _) with h | ⟨w, _, hw⟩
      · exact (hφ_ne (N + k) h).elim
      · exact ⟨w, hw.symm⟩
    choose w hw using hval
    -- `projE (w k) → finPt n` coordinatewise and `normE (w k) → targetNorm n`
    have hw_coord : ∀ m : ℕ, Tendsto (fun k ↦ (projE (w k)).val m) atTop (𝓝 ((finPt n).val m)) := by
      intro m
      rw [Metric.tendsto_atTop]
      intro ε hε
      let O := basicRimOpen n (m + 1) ε q₀ δ₀
      have hO_open : IsOpen O := isOpen_basicRimOpen n (m + 1) hε hc₀ hn₀ h0₀ hlt₀ hsum₀
      obtain ⟨M, hM⟩ := eventually_atTop.mp
        (((hconv.comp hφ_strict.tendsto_atTop).comp (tendsto_add_atTop_nat N))
          (hO_open.mem_nhds (Or.inl rfl)))
      refine ⟨M, fun k hk ↦ ?_⟩
      have hmem : u (φ (N + k)) ∈ O := by rw [Nat.add_comm]; exact hM k hk
      rw [hw k] at hmem
      rcases hmem with h | ⟨w', hw', heq⟩
      · cases h
      · simpa only [Real.dist_eq] using (Space.inl_injective heq ▸ hw'.1 m (Nat.lt_succ_self m))
    have hw_norm : Tendsto (fun k ↦ ‖(projE (w k)).val‖) atTop (𝓝 (targetNorm n)) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      let O := basicRimOpen n 0 ε q₀ δ₀
      have hO_open : IsOpen O := isOpen_basicRimOpen n 0 hε hc₀ hn₀ h0₀ hlt₀ hsum₀
      obtain ⟨M, hM⟩ := eventually_atTop.mp
        (((hconv.comp hφ_strict.tendsto_atTop).comp (tendsto_add_atTop_nat N))
          (hO_open.mem_nhds (Or.inl rfl)))
      refine ⟨M, fun k hk ↦ ?_⟩
      have hmem : u (φ (N + k)) ∈ O := by rw [Nat.add_comm]; exact hM k hk
      rw [hw k] at hmem
      rcases hmem with h | ⟨w', hw', heq⟩
      · cases h
      · simpa only [Real.dist_eq] using (Space.inl_injective heq ▸ hw'.2.1)
    let O_avoid := basicRimOpen n 0 1 (fun k ↦ projE (w k)) (fun _ ↦ 0)
    have hOa_open : IsOpen O_avoid :=
      isOpen_basicRimOpen n 0 one_pos hw_coord hw_norm (fun _ ↦ le_rfl) (fun _ ↦ by norm_num)
        summable_zero
    obtain ⟨M, hM⟩ := eventually_atTop.mp
      (((hconv.comp hφ_strict.tendsto_atTop).comp (tendsto_add_atTop_nat N))
        (hOa_open.mem_nhds (Or.inl rfl)))
    have hmem : u (φ (N + M)) ∈ O_avoid := by rw [Nat.add_comm]; exact hM M le_rfl
    rw [hw M] at hmem
    rcases hmem with h | ⟨w', hw', heq⟩
    · cases h
    · have hww : w' = w M := Space.inl_injective heq
      subst hww
      exact hw'.2.2 (mem_iUnion.mpr ⟨M, Metric.mem_closedBall_self le_rfl⟩)

/-! ### Every nonempty clopen subset meets the rim -/

/-- Pick a radius `t ∈ (r - η', r + η')`, a tail index `J`, and a truncation threshold `L ≥ L₀`
such that `t` avoids all balls `closedBall ‖q (J + k)‖ (δ (J + k))` and all earlier `q j` (`j < J`)
have `ℓ²`-tail `< 1 / 2` beyond `L`. -/
private theorem exists_radius_and_truncation (r η' : ℝ) (hη'_pos : 0 < η') (L₀ : ℕ)
    (q : ℕ → CompleteErdosSpace) (δ : ℕ → ℝ) (h0 : ∀ j, 0 ≤ δ j) (hsum : Summable δ) :
    ∃ (J L : ℕ) (t : ℝ), L₀ ≤ L ∧ t ∈ Ioo (r - η') (r + η') ∧
      t ∉ (⋃ k : ℕ, Metric.closedBall ‖(q (J + k)).val‖ (δ (J + k))) ∧
      ∀ j < J, ‖(q j).val - (CompleteErdosSpace.truncate L (q j)).val‖ < 1 / 2 := by
  obtain ⟨J, hJ⟩ := Metric.tendsto_atTop.mp hsum.hasSum.tendsto_sum_nat (η' / 4) (by positivity)
  have htail_sum : ∑' k : ℕ, δ (J + k) ≤ η' / 4 := by
    have hadd : (∑ j ∈ Finset.range J, δ j) + ∑' k : ℕ, δ (J + k) = ∑' j, δ j := by
      simpa only [Nat.add_comm] using hsum.sum_add_tsum_nat_add J
    have hdist : |∑ j ∈ Finset.range J, δ j - ∑' j, δ j| < η' / 4 := by
      simpa only [Real.dist_eq] using hJ J le_rfl
    have heq : ∑' k : ℕ, δ (J + k) = (∑' j, δ j) - ∑ j ∈ Finset.range J, δ j := by linarith
    rw [heq]
    have hnn : 0 ≤ (∑' j, δ j) - ∑ j ∈ Finset.range J, δ j :=
      sub_nonneg.mpr (hsum.sum_le_tsum (Finset.range J) (fun j _ ↦ h0 j))
    rw [abs_sub_comm, abs_of_nonneg hnn] at hdist
    exact hdist.le
  let I : Set ℝ := Ioo (r - η') (r + η')
  let Btail : Set ℝ := ⋃ k : ℕ, Metric.closedBall ‖(q (J + k)).val‖ (δ (J + k))
  have ht_ex : ∃ t ∈ I, t ∉ Btail := by
    have hshift : Summable (fun k : ℕ ↦ 2 * δ (J + k)) :=
      (hsum.comp_injective (fun _ _ h ↦ by omega)).mul_left 2
    have hvol_le : volume Btail ≤ ENNReal.ofReal (η' / 2) := calc
      volume Btail
          ≤ ∑' k : ℕ, volume (Metric.closedBall ‖(q (J + k)).val‖ (δ (J + k))) :=
            measure_iUnion_le _
      _ = ∑' k : ℕ, ENNReal.ofReal (2 * δ (J + k)) := by
            refine tsum_congr fun k ↦ ?_
            rw [Real.closedBall_eq_Icc, Real.volume_Icc]; congr 1; ring
      _ = ENNReal.ofReal (∑' k : ℕ, 2 * δ (J + k)) :=
            (ENNReal.ofReal_tsum_of_nonneg (fun k ↦ mul_nonneg (by norm_num) (h0 _)) hshift).symm
      _ = ENNReal.ofReal (2 * ∑' k : ℕ, δ (J + k)) := by rw [tsum_mul_left]
      _ ≤ ENNReal.ofReal (η' / 2) := ENNReal.ofReal_le_ofReal (by linarith)
    have hvolI : volume I = ENNReal.ofReal (2 * η') := by
      dsimp only [I]; rw [Real.volume_Ioo]; congr 1; ring
    have hlt_vol : volume Btail < volume I := by
      rw [hvolI]
      exact hvol_le.trans_lt ((ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr (by linarith))
    by_contra hall; push Not at hall
    exact lt_irrefl _ ((measure_mono hall).trans_lt hlt_vol)
  obtain ⟨t, htI, htBtail⟩ := ht_ex
  have hL_ex : ∀ m : ℕ, ∃ L : ℕ, L₀ ≤ L ∧
      ∀ j < m, ‖(q j).val - (CompleteErdosSpace.truncate L (q j)).val‖ < 1 / 2 := by
    intro m
    induction m with
    | zero => exact ⟨L₀, le_rfl, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
    | succ m ih =>
      obtain ⟨L', hL'ge, hL'lt⟩ := ih
      obtain ⟨L₂, hL₂⟩ :=
        Metric.tendsto_atTop.mp (tendsto_norm_sub_truncate (q m)) (1 / 2) (by norm_num)
      refine ⟨max L' L₂, hL'ge.trans (le_max_left _ _), fun j hj ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hltm | rfl
      · have hmono : ‖(q j).val - (CompleteErdosSpace.truncate (max L' L₂) (q j)).val‖ ≤
            ‖(q j).val - (CompleteErdosSpace.truncate L' (q j)).val‖ := by
          refine norm_tail_le_norm (max L' L₂) _ _ fun k ↦ ?_
          change (q j).val k - (CompleteErdosSpace.truncate (max L' L₂) (q j)).val k =
            if k < max L' L₂ then 0 else (q j).val k - (CompleteErdosSpace.truncate L' (q j)).val k
          by_cases hk : k < max L' L₂
          · simp only [CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, sub_self]
          · have hk' : ¬ k < L' := fun h ↦ hk (lt_of_lt_of_le h (le_max_left _ _))
            simp only [CompleteErdosSpace.truncate_apply, hk, ↓reduceIte, sub_zero, hk']
        exact hmono.trans_lt (hL'lt j hltm)
      · have := hL₂ (max L' L₂) (le_max_right _ _)
        rwa [Real.dist_eq, sub_zero, abs_of_nonneg (norm_nonneg _)] at this
  obtain ⟨L, hL_ge, hL_tail⟩ := hL_ex J
  exact ⟨J, L, t, hL_ge, htI, htBtail, hL_tail⟩

theorem clopen_hits_rim {A : Set Space} (hA : IsClopen A) (hne : A.Nonempty) :
    ∃ x ∈ A, x ∈ rim := by
  by_contra hno
  push Not at hno
  have hA_sub : A ⊆ range (Space.inl : E → Space) := fun x hx ↦ by
    cases x with
    | inl y => exact ⟨y, rfl⟩
    | inr n => exact (hno (.inr n) hx ⟨n, rfl⟩).elim
  let C : Set E := Space.inl ⁻¹' A
  have hC_cl : IsClopen C := hA.preimage isOpenEmbedding_inl.continuous
  have hC_ne : C.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨y, rfl⟩ := hA_sub hx
    exact ⟨y, hx⟩
  obtain ⟨T, hTcnt, W, hW_cl, hW_iff⟩ := SplitIter.clopen_factors_off_countable
    ErdosSplit.dyadicSeqBasis ErdosSplit.completeCoordMap
    ErdosSplit.completeCoordMap_finite_fibres ErdosSplit.completeErdos_open_uncountable hC_cl
  have hd := SplitIter.dense_preimage_compl_countable ErdosSplit.dyadicSeqBasis
    ErdosSplit.completeCoordMap ErdosSplit.completeCoordMap_finite_fibres
    ErdosSplit.completeErdos_open_uncountable hTcnt
  obtain ⟨y₀, hy₀C, hy₀T⟩ := hd.inter_open_nonempty C hC_cl.isOpen hC_ne
  let x₀ : CompleteErdosSpace := projE y₀
  have hx₀W : (⟨x₀, hy₀T⟩ : {b : CompleteErdosSpace // ErdosSplit.completeCoordMap b ∉ T}) ∈ W :=
    (hW_iff y₀ hy₀T).mp hy₀C
  obtain ⟨U₀, hU₀_open, hU₀_eq⟩ := isOpen_induced_iff.mp hW_cl.isOpen
  have hx₀U₀ : x₀ ∈ U₀ := by
    have : (⟨x₀, hy₀T⟩ : {b : CompleteErdosSpace // ErdosSplit.completeCoordMap b ∉ T}) ∈
        Subtype.val ⁻¹' U₀ := hU₀_eq.symm ▸ hx₀W
    exact this
  obtain ⟨ε₀, hε₀_pos, hball_x₀⟩ := Metric.isOpen_iff.mp hU₀_open x₀ hx₀U₀
  let ε : ℝ := min ε₀ (1 / 2)
  have hε_pos : 0 < ε := lt_min hε₀_pos (by norm_num)
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp (tendsto_norm_sub_truncate x₀) (ε / 4) (by positivity)
  let p : CompleteErdosSpace := CompleteErdosSpace.truncate M x₀
  have hp_dist : ‖x₀.val - p.val‖ < ε / 4 := by
    have := hM M le_rfl
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (norm_nonneg _)] at this
    exact this
  obtain ⟨n, hn_eq⟩ := exists_finPt_eq_truncate M x₀
  have hinr_notA : Space.inr n ∉ A := fun h ↦ hno (.inr n) h ⟨n, rfl⟩
  obtain ⟨N, η, K, hη_pos, hK_tame, hsub_compl⟩ := hA.isClosed.isOpen_compl.2 n hinr_notA
  obtain ⟨q, δ, _, _, h0, hlt_half, hsum, hKcov⟩ := hK_tame
  let η' : ℝ := min η (1 / 2)
  have hη'_pos : 0 < η' := lt_min hη_pos (by norm_num)
  obtain ⟨J, L, t, hL_ge, htI, htBtail, hL_tail⟩ :=
    exists_radius_and_truncation (targetNorm n) η' hη'_pos (max M N) q δ h0 hsum
  have hp_supp_L : ∀ k ≥ L, p.val k = 0 := fun k hk ↦ by
    have hkM : ¬ k < M := by have := le_max_left M N; omega
    simp only [CompleteErdosSpace.truncate_apply, hkM, ↓reduceIte, p]
  obtain ⟨M', hM'⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 8 by positivity)
    (by norm_num : (1 / 2 : ℝ) < 1)
  have hS_cnt : (ErdosSplit.completeCoordMap ⁻¹' T).Countable :=
    hTcnt.preimage ErdosSplit.completeCoordMap_injective
  obtain ⟨a, ha⟩ := ErdosSplit.exists_avoiding_bool hS_cnt
    (ErdosSplit.spliceComplete L M' p hp_supp_L)
    (fun hne z₁ z₂ ↦ ErdosSplit.spliceComplete_disjoint L M' p hp_supp_L hne z₁ z₂)
  let φ : CompleteErdosSpace → CompleteErdosSpace := ErdosSplit.spliceComplete L M' p hp_supp_L a
  have hφ_cont : Continuous φ := (ErdosSplit.isometry_spliceComplete L M' p hp_supp_L a).continuous
  have hφ_prefix : ∀ z k, k < L → (φ z).val k = p.val k := fun z k hk ↦ by
    change p.val k + ErdosSplit.evenTailFun L M' a k + ErdosSplit.oddShiftFun L z.val k = p.val k
    have he : ErdosSplit.evenTailFun L M' a k = 0 := by
      simp only [ErdosSplit.evenTailFun, not_le.mpr hk, false_and, ↓reduceIte]
    have ho : ErdosSplit.oddShiftFun L z.val k = 0 := by
      simp only [ErdosSplit.oddShiftFun, not_le.mpr hk, false_and, ↓reduceIte]
    rw [he, ho, add_zero, add_zero]
  let ψ : CompleteErdosSpace → {b : CompleteErdosSpace // ErdosSplit.completeCoordMap b ∉ T} :=
    fun z ↦ ⟨φ z, ha z⟩
  have hψ_cont : Continuous ψ := hφ_cont.subtype_mk _
  have hfnorm_cont : Continuous (fun z : CompleteErdosSpace ↦ ‖(φ z).val‖) :=
    continuous_norm.comp (continuous_subtypeVal.comp hφ_cont)
  let WL : Set CompleteErdosSpace := {z | ‖(φ z).val‖ < t} ∩ (ψ ⁻¹' W)
  have hWL_open : IsOpen WL :=
    (isOpen_Iio.preimage hfnorm_cont).inter (hW_cl.isOpen.preimage hψ_cont)
  have hWL_eq : WL = {z | ‖(φ z).val‖ ≤ t} ∩ (ψ ⁻¹' W) := by
    ext z; constructor
    · rintro ⟨hlt, hzW⟩; exact ⟨le_of_lt (show ‖(φ z).val‖ < t from hlt), hzW⟩
    · rintro ⟨hle, hzW⟩
      refine ⟨lt_of_le_of_ne (show ‖(φ z).val‖ ≤ t from hle) fun heq ↦ ?_, hzW⟩
      -- If `‖(φ z).val‖ = t`, then a lift `y` of `φ z` lies in the neighbourhood of `inr n` in `Aᶜ`
      obtain ⟨y, hyproj⟩ := SplitIter.proj_surjective ErdosSplit.dyadicSeqBasis
        ErdosSplit.completeCoordMap ErdosSplit.completeCoordMap_finite_fibres
        ErdosSplit.completeErdos_open_uncountable (φ z)
      have hyT : ErdosSplit.completeCoordMap (projE y) ∉ T := by rw [hyproj]; exact ha z
      have hyC : y ∈ C := (hW_iff y hyT).mpr (by
        have hsubeq : (⟨projE y, hyT⟩ :
            {b : CompleteErdosSpace // ErdosSplit.completeCoordMap b ∉ T}) = ψ z :=
          Subtype.ext hyproj
        exact hsubeq.symm ▸ hzW)
      have hy_pref : ∀ k < N, |(projE y).val k - (finPt n).val k| < η := fun k hk ↦ by
        rw [hyproj, hn_eq, hφ_prefix z k (lt_of_lt_of_le hk ((le_max_right M N).trans hL_ge))]
        dsimp only [p]
        simpa only [CompleteErdosSpace.truncate_apply, sub_self, abs_zero] using hη_pos
      have hy_norm : |normE y - targetNorm n| < η := by
        have hny : normE y = t := by change ‖(projE y).val‖ = t; rw [hyproj, heq]
        rw [hny]
        have h1 : |t - targetNorm n| < η' := by rw [abs_lt]; constructor <;> linarith [htI.1, htI.2]
        exact h1.trans_le (min_le_left _ _)
      have hy_notK : projE y ∉ K := by
        rw [hyproj]
        intro hmemK
        obtain ⟨j, hj⟩ := mem_iUnion.mp (hKcov hmemK)
        by_cases hjJ : j < J
        · -- `ℓ²`-Pythagoras lower bound on `‖(φ z).val - (q j).val‖`
          have hpyth := norm_pythagoras L (φ z) p (hφ_prefix z) hp_supp_L
          have ht_gt : ‖p.val‖ + 3 / 2 < t := by
            have h1 := norm_finPt_add_two_le n
            have h2 : η' ≤ 1 / 2 := min_le_right _ _
            rw [hn_eq] at h1
            linarith [htI.1]
          have htail_φ : 3 / 2 < ‖(φ z).val - p.val‖ := by
            nlinarith [norm_nonneg p.val, norm_nonneg ((φ z).val - p.val), heq]
          have htail_diff : ‖((φ z).val - p.val) -
              ((q j).val - (CompleteErdosSpace.truncate L (q j)).val)‖ ≤
              ‖(φ z).val - (q j).val‖ := by
            refine norm_tail_le_norm L _ _ fun k ↦ ?_
            change ((φ z).val k - p.val k) -
                ((q j).val k - (CompleteErdosSpace.truncate L (q j)).val k) =
              if k < L then 0 else (φ z).val k - (q j).val k
            by_cases hk : k < L
            · rw [hφ_prefix z k hk]; simp only [sub_self, CompleteErdosSpace.truncate_apply, hk,
                ↓reduceIte]
            · rw [hp_supp_L k (not_lt.mp hk)]; simp only [sub_zero,
                CompleteErdosSpace.truncate_apply, hk, ↓reduceIte]
          have hrev : ‖(φ z).val - p.val‖ -
              ‖(q j).val - (CompleteErdosSpace.truncate L (q j)).val‖ ≤
              ‖((φ z).val - p.val) -
                ((q j).val - (CompleteErdosSpace.truncate L (q j)).val)‖ :=
            (le_abs_self _).trans (abs_norm_sub_norm_le _ _)
          have hdist_le : ‖(φ z).val - (q j).val‖ ≤ δ j := by
            rw [Metric.mem_closedBall, dist_completeErdos] at hj; exact hj
          linarith [hL_tail j hjJ, hlt_half j]
        · -- Radial avoidance for `j ≥ J`
          have hj' : ‖(φ z).val - (q j).val‖ ≤ δ j := by
            rw [Metric.mem_closedBall, dist_completeErdos] at hj; exact hj
          have h1 : |‖(φ z).val‖ - ‖(q j).val‖| ≤ δ j :=
            (abs_norm_sub_norm_le (φ z).val (q j).val).trans hj'
          rw [heq] at h1
          exact htBtail (mem_iUnion.mpr ⟨j - J, by
            rw [Nat.add_sub_cancel' (not_lt.mp hjJ)]
            simpa only [Metric.mem_closedBall, Real.dist_eq] using h1⟩)
      exact hsub_compl y hy_pref hy_norm hy_notK hyC
  have hWL_closed : IsClosed WL := by
    rw [hWL_eq]
    exact (isClosed_Iic.preimage hfnorm_cont).inter (hW_cl.isClosed.preimage hψ_cont)
  have h0_mem : (0 : CompleteErdosSpace) ∈ WL := by
    have heq0 : (φ 0).val = p.val + ErdosSplit.evenTail L M' a := by
      change p.val + ErdosSplit.evenTail L M' a + ErdosSplit.oddShift L 0 = _
      rw [ErdosSplit.oddShift_zero, add_zero]
    have hnorm0_diff : ‖(φ 0).val - x₀.val‖ < ε := by
      have h1 : (φ 0).val - x₀.val = ErdosSplit.evenTail L M' a - (x₀.val - p.val) := by
        rw [heq0]; abel
      rw [h1]
      linarith [norm_sub_le (ErdosSplit.evenTail L M' a) (x₀.val - p.val),
        ErdosSplit.norm_evenTail_le L M' a]
    have h0_in_W : ψ 0 ∈ W := by
      rw [← hU₀_eq]
      exact hball_x₀ (by
        rw [Metric.mem_ball]
        change dist (φ 0) x₀ < ε₀
        rw [dist_completeErdos]
        exact hnorm0_diff.trans_le (min_le_left _ _))
    have h0_norm : ‖(φ 0).val‖ < t := by
      have h1 : ‖(φ 0).val‖ ≤ ‖p.val‖ + 2 * (1 / 2 : ℝ) ^ M' := by
        rw [heq0]
        linarith [norm_add_le p.val (ErdosSplit.evenTail L M' a),
          ErdosSplit.norm_evenTail_le L M' a]
      have h2 := norm_finPt_add_two_le n
      rw [hn_eq] at h2
      have h3 : η' ≤ 1 / 2 := min_le_right _ _
      have h4 : ε ≤ 1 / 2 := min_le_right _ _
      linarith [htI.1]
    exact ⟨h0_norm, h0_in_W⟩
  refine CompleteErdosSpace.not_clopen_bounded_zero ⟨hWL_closed, hWL_open⟩ h0_mem
    (t + ‖p.val‖ + 2 * (1 / 2 : ℝ) ^ M') fun z hz ↦ ?_
  have hlt_t : ‖(φ z).val‖ < t := hz.1
  change ‖z.val‖ ≤ t + ‖p.val‖ + 2 * (1 / 2 : ℝ) ^ M'
  rw [← ErdosSplit.norm_oddShift L z.val]
  have heq : ErdosSplit.oddShift L z.val =
      (φ z).val - (p.val + ErdosSplit.evenTail L M' a) := by
    change ErdosSplit.oddShift L z.val =
      (p.val + ErdosSplit.evenTail L M' a + ErdosSplit.oddShift L z.val) -
        (p.val + ErdosSplit.evenTail L M' a)
    abel
  rw [heq]
  linarith [norm_sub_le (φ z).val (p.val + ErdosSplit.evenTail L M' a),
    norm_add_le p.val (ErdosSplit.evenTail L M' a), ErdosSplit.norm_evenTail_le L M' a]

end TopologyByExample.ErdosRim
