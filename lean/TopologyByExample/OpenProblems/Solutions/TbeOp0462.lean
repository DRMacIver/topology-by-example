/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.Hull
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Data.Finsupp.Basic
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# TBE-OP-0462: No separable reflexive Banach space is uniformly universal

Problem TBE-OP-0462 (`Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach`,
from Megrelishvili, *Open Problems in Topology II* (2007), Ch. 43, Question 6.5, p. 430) asks
whether there exists a separable reflexive real Banach space `U` into which every separable real
Banach space uniformly embeds. The answer is no, in ZFC.

This formalizes the theorem of N. J. Kalton, *Coarse and uniform embeddings into reflexive spaces*,
Quart. J. Math. 58 (2007), 393–414, Theorem 3.6, showing that `c₀` does not uniformly embed into
any reflexive real Banach space `U`.

## The proof

1. Realize `c₀` as the closed linear subspace `C0` of `ℕ →ᵇ ℝ` (with discrete `ℕ`) consisting of
   sequences tending to `0`, proving `CompleteSpace C0` and `SeparableSpace C0` (via finitely
   supported rational sequences).
2. From a uniform embedding `f : C0 → U`, extract `δ > 0` (`‖x - y‖ ≥ 1 → ‖f x - f y‖ ≥ δ`),
   `k ≥ 1` (`‖x - y‖ ≤ 1/k → ‖f x - f y‖ < δ/3`), and a uniform bound `M` for `‖f x‖` on the
   unit ball `‖x‖ ≤ 1`.
3. Define the summing-basis map `F : Inc k → U` on strictly increasing `k`-tuples by
   `F a := f ((1/k) • ∑ j, s_{a j})`, where `s_m` is the indicator of `{0, ..., m}`. Then
   `‖F a‖ ≤ M`, strictly interlacing tuples satisfy `‖F a - F b‖ < δ/3`, and separated tuples
   (`a_{k-1} < b_0`) satisfy `‖F a - F b‖ ≥ δ`.
4. Fix a free ultrafilter `𝒰 ≤ atTop` on `ℕ`. Using `IsReflexiveBanach U` and Hahn–Banach
   separation, define weak `𝒰`-limits `G_j : Inc j → U` backwards for `j = k, ..., 0`, with
   `w := G_0 ∅` and `G_r b ∈ closure (convexHull ℝ {G_{r+1} (b ⌢ m) | c < m})` for every `c`.
5. A `k`-step convex interlacing induction finds for every `N₀` a tuple `a ∈ Inc k` with
   `N₀ ≤ a 0` and `‖F a - w‖ < 5δ/12`. Applying this twice yields separated tuples `a, a'` with
   `δ ≤ ‖F a - F a'‖ < 5δ/6`, a contradiction.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology Metric TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0462

open Opit2Ch38To55

/-! ### 1. The separable real Banach space `c₀` -/

/-- The subspace `c₀ ⊆ (ℕ →ᵇ ℝ)` of real sequences vanishing at infinity. -/
private def c0Sub : Submodule ℝ (ℕ →ᵇ ℝ) where
  carrier := {f : ℕ →ᵇ ℝ | Tendsto f atTop (𝓝 0)}
  add_mem' {f g} hf hg := by
    change Tendsto (fun n ↦ f n + g n) atTop (𝓝 0)
    simpa using hf.add hg
  zero_mem' := tendsto_const_nhds
  smul_mem' c {f} hf := by
    change Tendsto (fun n ↦ c * f n) atTop (𝓝 0)
    simpa using hf.const_mul c

private abbrev C0 : Type := c0Sub

private lemma isClosed_c0Sub : IsClosed (c0Sub : Set (ℕ →ᵇ ℝ)) := by
  rw [← closure_eq_iff_isClosed]
  refine Subset.antisymm (fun f hf ↦ ?_) subset_closure
  rw [Metric.mem_closure_iff] at hf
  change Tendsto f atTop (𝓝 0)
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨g, hg, hdist⟩ := hf (ε / 2) (half_pos hε)
  change Tendsto g atTop (𝓝 0) at hg
  rw [Metric.tendsto_atTop] at hg
  obtain ⟨N, hN⟩ := hg (ε / 2) (half_pos hε)
  refine ⟨N, fun n hn ↦ ?_⟩
  have h1 : dist (f n) (g n) ≤ dist f g := BoundedContinuousFunction.dist_coe_le_dist n
  have h2 : dist (g n) 0 < ε / 2 := hN n hn
  calc dist (f n) 0 ≤ dist (f n) (g n) + dist (g n) 0 := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add (lt_of_le_of_lt h1 hdist) h2
    _ = ε := add_halves ε

private lemma completeSpace_C0 : CompleteSpace C0 :=
  isClosed_c0Sub.completeSpace_coe

/-- Embed finite lists of rational pairs `(z, d) ↦ (z : ℝ) / (d : ℝ)` into `C0`. -/
private noncomputable def listRatToC0 (L : List (ℤ × ℕ)) : C0 :=
  let eval : ℕ → ℝ := fun i ↦
    match L[i]? with
    | some p => (p.1 : ℝ) / (p.2 : ℝ)
    | none => 0
  let B : ℝ := ∑ i ∈ Finset.range L.length, ‖eval i‖
  ⟨BoundedContinuousFunction.mkOfBound
      ⟨eval, continuous_of_discreteTopology⟩
      (2 * B)
      (fun i j ↦ by
        have hle : ∀ t : ℕ, ‖eval t‖ ≤ B := fun t ↦ by
          by_cases ht : t < L.length
          · exact Finset.single_le_sum (fun _ _ ↦ norm_nonneg _) (Finset.mem_range.mpr ht)
          · have hnone : L[t]? = none := List.getElem?_eq_none (Nat.le_of_not_lt ht)
            have h0 : eval t = 0 := by simp [eval, hnone]
            rw [h0, norm_zero]
            exact Finset.sum_nonneg fun _ _ ↦ norm_nonneg _
        calc dist (eval i) (eval j) ≤ ‖eval i‖ + ‖eval j‖ := by
              rw [dist_eq_norm]; exact norm_sub_le _ _
          _ ≤ B + B := add_le_add (hle i) (hle j)
          _ = 2 * B := (two_mul B).symm),
    by
      change Tendsto eval atTop (𝓝 0)
      rw [Metric.tendsto_atTop]
      intro ε hε
      refine ⟨L.length, fun n hn ↦ ?_⟩
      have hnone : L[n]? = none := List.getElem?_eq_none hn
      have h0 : eval n = 0 := by simp [eval, hnone]
      simpa [h0] using hε⟩

private lemma separableSpace_C0 : SeparableSpace C0 := by
  refine ⟨⟨range listRatToC0, countable_range _, ?_⟩⟩
  rw [Metric.dense_iff]
  intro x r hr
  have hx : Tendsto x.val atTop (𝓝 0) := x.property
  rw [Metric.tendsto_atTop] at hx
  obtain ⟨M, hM⟩ := hx (r / 2) (half_pos hr)
  have hrat : ∀ i : ℕ, ∃ q : ℚ, |(q : ℝ) - x.val i| < r / 2 := fun i ↦ by
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x.val i - r / 2 < x.val i + r / 2 by linarith)
    refine ⟨q, abs_lt.mpr ⟨by linarith, by linarith⟩⟩
  let L : List (ℤ × ℕ) := List.ofFn fun i : Fin M ↦
    let q := Classical.choose (hrat i.val)
    (q.num, q.den)
  refine ⟨listRatToC0 L, ?_, mem_range_self L⟩
  rw [Metric.mem_ball, Subtype.dist_eq, dist_eq_norm]
  have hnorm : ‖(listRatToC0 L).val - x.val‖ ≤ r / 2 := by
    rw [BoundedContinuousFunction.norm_le (le_of_lt (half_pos hr))]
    intro i
    change |(listRatToC0 L).val i - x.val i| ≤ r / 2
    by_cases hi : i < M
    · have hlen : i < L.length := by simpa [L] using hi
      have hget :
          L[i]? = some ((Classical.choose (hrat i)).num, (Classical.choose (hrat i)).den) := by
        rw [List.getElem?_eq_getElem hlen]
        simp [L]
      have hval : (listRatToC0 L).val i = ((Classical.choose (hrat i) : ℚ) : ℝ) := by
        change (match L[i]? with | some p => (p.1 : ℝ) / (p.2 : ℝ) | none => 0) = _
        rw [hget]
        exact (Rat.cast_def _).symm
      rw [hval]
      exact le_of_lt (Classical.choose_spec (hrat i))
    · have hlen : L.length ≤ i := by simpa [L] using Nat.le_of_not_lt hi
      have hnone : L[i]? = none := List.getElem?_eq_none hlen
      have hval : (listRatToC0 L).val i = 0 := by
        change (match L[i]? with | some p => (p.1 : ℝ) / (p.2 : ℝ) | none => 0) = 0
        rw [hnone]
      rw [hval, zero_sub, abs_neg]
      have hdist : dist (x.val i) 0 < r / 2 := hM i (Nat.le_of_not_lt hi)
      rw [Real.dist_eq, sub_zero] at hdist
      exact le_of_lt hdist
  linarith

/-! ### 2. Strictly increasing tuples and summing-basis vectors in `C0` -/

/-- Strictly increasing `j`-tuples of natural numbers `[ℕ]^j`. -/
private abbrev Inc (j : ℕ) : Type := {a : Fin j → ℕ // StrictMono a}

private def emptyInc : Inc 0 := ⟨Fin.elim0, fun i ↦ Fin.elim0 i⟩

private def snocInc {r : ℕ} (c : Inc r) (m : ℕ) (hm : ∀ i : Fin r, c.val i < m) : Inc (r + 1) :=
  ⟨Fin.snoc c.val m, by
    intro i j hij
    revert i hij
    refine Fin.lastCases ?_ (fun j' ↦ ?_) j
    · intro i
      refine Fin.lastCases (fun h ↦ (lt_irrefl _ h).elim) (fun i' _ ↦ ?_) i
      simp only [Fin.snoc_castSucc, Fin.snoc_last]
      exact hm i'
    · intro i
      refine Fin.lastCases (fun h ↦ (not_lt_of_ge (Fin.le_last _) h).elim) (fun i' h ↦ ?_) i
      simp only [Fin.snoc_castSucc]
      exact c.property (Fin.castSucc_lt_castSucc_iff.mp h)⟩

private lemma snocInc_castSucc {r : ℕ} (c : Inc r) (m : ℕ) (hm : ∀ i : Fin r, c.val i < m)
    (i : Fin r) : (snocInc c m hm).val i.castSucc = c.val i := by
  simp [snocInc]

private lemma snocInc_last {r : ℕ} (c : Inc r) (m : ℕ) (hm : ∀ i : Fin r, c.val i < m) :
    (snocInc c m hm).val (Fin.last r) = m := by
  simp [snocInc]

/-- The `m`-th summing-basis element `s_m ∈ C0`: `1` on `{0, ..., m}` and `0` beyond `m`. -/
private noncomputable def sumElem (m : ℕ) : C0 :=
  ⟨BoundedContinuousFunction.mkOfBound
      ⟨fun i ↦ if i ≤ m then (1 : ℝ) else 0, continuous_of_discreteTopology⟩
      1
      (fun i j ↦ by
        by_cases hi : i ≤ m <;> by_cases hj : j ≤ m <;>
          simp [hi, hj, Real.dist_eq]),
    by
      change Tendsto (fun i ↦ if i ≤ m then (1 : ℝ) else 0) atTop (𝓝 0)
      rw [Metric.tendsto_atTop]
      intro ε hε
      refine ⟨m + 1, fun n hn ↦ ?_⟩
      have hnot : ¬ n ≤ m := by omega
      change dist (if n ≤ m then (1 : ℝ) else 0) 0 < ε
      simpa [hnot] using hε⟩

private lemma sumElem_apply (m i : ℕ) :
    (sumElem m).val i = if i ≤ m then (1 : ℝ) else 0 := rfl

/-- Averaged summing-basis vector `y(a) = (1/k) • ∑ j, s_{a j} ∈ C0`. -/
private noncomputable def yVec (k : ℕ) (a : Inc k) : C0 :=
  ((k : ℝ)⁻¹) • ∑ j : Fin k, sumElem (a.val j)

private lemma yVec_apply (k : ℕ) (a : Inc k) (i : ℕ) :
    (yVec k a).val i = ((Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card : ℝ) / (k : ℝ) := by
  have hsum : (∑ j : Fin k, sumElem (a.val j)).val i =
      ∑ j : Fin k, (if i ≤ a.val j then (1 : ℝ) else 0) := by
    have hcoe : (∑ j : Fin k, sumElem (a.val j)).val = ∑ j : Fin k, (sumElem (a.val j)).val :=
      map_sum c0Sub.subtype (fun j : Fin k ↦ sumElem (a.val j)) Finset.univ
    rw [hcoe, FunLike.coe_sum, Finset.sum_apply]
    rfl
  change (k : ℝ)⁻¹ * (∑ j : Fin k, sumElem (a.val j)).val i = _
  rw [hsum, Finset.sum_boole, div_eq_inv_mul]

private lemma norm_yVec_le_one {k : ℕ} (hk : 0 < k) (a : Inc k) : ‖yVec k a‖ ≤ 1 := by
  change ‖(yVec k a).val‖ ≤ 1
  rw [BoundedContinuousFunction.norm_le zero_le_one]
  intro i
  rw [Real.norm_eq_abs, yVec_apply]
  have hkpos : (0 : ℝ) < k := Nat.cast_pos.mpr hk
  have hcard : ((Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card : ℝ) ≤ k := by
    have hle : (Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card ≤ k := by
      simpa using Finset.card_le_univ (Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j)
    exact_mod_cast hle
  have hnonneg : 0 ≤ ((Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card : ℝ) / (k : ℝ) :=
    div_nonneg (Nat.cast_nonneg _) (le_of_lt hkpos)
  rw [abs_of_nonneg hnonneg, div_le_one hkpos]
  exact hcard

/-- Strict interlacing of two `k`-tuples: `a 0 < b 0 < a 1 < b 1 < ⋯ < a (k-1) < b (k-1)`. -/
private def Interlaces {k : ℕ} (a b : Inc k) : Prop :=
  (∀ j : Fin k, a.val j < b.val j) ∧
  (∀ (j : Fin k) (hj : j.val + 1 < k), b.val j < a.val ⟨j.val + 1, hj⟩)

private lemma norm_yVec_sub_le_of_interlaces {k : ℕ} (hk : 0 < k) {a b : Inc k}
    (hint : Interlaces a b) : ‖yVec k a - yVec k b‖ ≤ (k : ℝ)⁻¹ := by
  change ‖(yVec k a).val - (yVec k b).val‖ ≤ (k : ℝ)⁻¹
  have hkpos : (0 : ℝ) < k := Nat.cast_pos.mpr hk
  rw [BoundedContinuousFunction.norm_le (inv_nonneg.mpr (le_of_lt hkpos))]
  intro i
  change |(yVec k a).val i - (yVec k b).val i| ≤ (k : ℝ)⁻¹
  rw [yVec_apply, yVec_apply]
  let A : Finset (Fin k) := Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j
  let B : Finset (Fin k) := Finset.univ.filter fun j : Fin k ↦ i ≤ b.val j
  have hAB : A ⊆ B := by
    intro j hj
    rw [Finset.mem_filter] at hj ⊢
    exact ⟨Finset.mem_univ _, le_of_lt (lt_of_le_of_lt hj.2 (hint.1 j))⟩
  have hle1 : A.card ≤ B.card := Finset.card_le_card hAB
  -- Inject `B \ {last}` into `A` via `j ↦ j + 1`.
  let lastFin : Fin k := ⟨k - 1, Nat.sub_lt hk Nat.zero_lt_one⟩
  let B' : Finset (Fin k) := B.erase lastFin
  have hB'le : B'.card ≤ A.card := by
    let shift : Fin k → Fin k := fun j ↦
      if hj : j.val + 1 < k then ⟨j.val + 1, hj⟩ else lastFin
    have himg : B'.image shift ⊆ A := by
      intro x hx
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hx
      have hne : j ≠ lastFin := (Finset.mem_erase.mp hj).1
      have hjB : i ≤ b.val j := (Finset.mem_filter.mp (Finset.mem_erase.mp hj).2).2
      have hjlt : j.val + 1 < k := by
        have hlt : j.val < k := j.isLt
        have hvalne : j.val ≠ k - 1 := fun e ↦ hne (Fin.ext e)
        omega
      simp only [shift, dite_eq_left hjlt]
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_of_lt (lt_of_le_of_lt hjB (hint.2 j hjlt))⟩
    have hinj : Set.InjOn shift B' := by
      intro j₁ hj₁ j₂ hj₂ heq
      have h1 : j₁.val + 1 < k := by
        have hne : j₁ ≠ lastFin := (Finset.mem_erase.mp hj₁).1
        have hlt : j₁.val < k := j₁.isLt
        have hvalne : j₁.val ≠ k - 1 := fun e ↦ hne (Fin.ext e)
        omega
      have h2 : j₂.val + 1 < k := by
        have hne : j₂ ≠ lastFin := (Finset.mem_erase.mp hj₂).1
        have hlt : j₂.val < k := j₂.isLt
        have hvalne : j₂.val ≠ k - 1 := fun e ↦ hne (Fin.ext e)
        omega
      simp only [shift, dite_eq_left h1, dite_eq_left h2] at heq
      have hval : j₁.val + 1 = j₂.val + 1 := congr_arg Fin.val heq
      exact Fin.ext (Nat.succ.inj hval)
    calc B'.card = (B'.image shift).card := (Finset.card_image_of_injOn hinj).symm
      _ ≤ A.card := Finset.card_le_card himg
  have hle2 : B.card ≤ A.card + 1 := by
    have her : B.card - 1 ≤ B'.card := Finset.pred_card_le_card_erase
    omega
  have hdiff_nonneg : (0 : ℝ) ≤ (B.card : ℝ) - (A.card : ℝ) := by
    have : (A.card : ℝ) ≤ (B.card : ℝ) := Nat.cast_le.mpr hle1
    linarith
  have hdiff_le_one : (B.card : ℝ) - (A.card : ℝ) ≤ 1 := by
    have : (B.card : ℝ) ≤ (A.card : ℝ) + 1 := by exact_mod_cast hle2
    linarith
  rw [← sub_div, abs_div, abs_of_pos hkpos, abs_sub_comm, abs_of_nonneg hdiff_nonneg,
    div_le_iff₀ hkpos, inv_mul_cancel₀ (ne_of_gt hkpos)]
  exact hdiff_le_one

private lemma one_le_norm_yVec_sub_of_sep {k : ℕ} (hk : 0 < k) {a b : Inc k}
    (hsep : a.val ⟨k - 1, Nat.sub_lt hk Nat.zero_lt_one⟩ < b.val ⟨0, hk⟩) :
    1 ≤ ‖yVec k a - yVec k b‖ := by
  let i : ℕ := b.val ⟨0, hk⟩
  have hle : ‖(yVec k a - yVec k b).val i‖ ≤ ‖yVec k a - yVec k b‖ :=
    BoundedContinuousFunction.norm_coe_le_norm (yVec k a - yVec k b).val i
  have ha0 : (yVec k a).val i = 0 := by
    rw [yVec_apply]
    have hemp : (Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j) = ∅ := by
      rw [Finset.filter_eq_empty_iff]
      intro j _
      have hjle : a.val j ≤ a.val ⟨k - 1, Nat.sub_lt hk Nat.zero_lt_one⟩ :=
        a.property.monotone (show j ≤ ⟨k - 1, _⟩ by change j.val ≤ k - 1; omega)
      exact not_le_of_gt (lt_of_le_of_lt hjle hsep)
    simp [hemp]
  have hb1 : (yVec k b).val i = 1 := by
    rw [yVec_apply]
    have hall : (Finset.univ.filter fun j : Fin k ↦ i ≤ b.val j) = Finset.univ := by
      rw [Finset.filter_eq_self]
      intro j _
      exact b.property.monotone (show ⟨0, hk⟩ ≤ j by change 0 ≤ j.val; exact Nat.zero_le _)
    rw [hall, Finset.card_univ, Fintype.card_fin]
    exact div_self (Nat.cast_ne_zero.mpr (ne_of_gt hk))
  have heval : ‖(yVec k a - yVec k b).val i‖ = 1 := by
    change |(yVec k a).val i - (yVec k b).val i| = 1
    rw [ha0, hb1]
    norm_num
  linarith

/-! ### 3. Weak ultrafilter limits in a reflexive real Banach space -/

private lemma exists_weak_ulimit {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    (href : IsReflexiveBanach U) (𝒰 : Ultrafilter ℕ) {M : ℝ} (hM : 0 ≤ M)
    (u : ℕ → U) (hu : ∀ n : ℕ, ‖u n‖ ≤ M) :
    ∃ v : U, ‖v‖ ≤ M ∧
      (∀ φ : U →L[ℝ] ℝ, Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 (φ v))) ∧
      (∀ S : Set U, {n : ℕ | u n ∈ S} ∈ (𝒰 : Filter ℕ) → v ∈ closure (convexHull ℝ S)) := by
  -- For each `φ : U →L[ℝ] ℝ`, `n ↦ φ (u n)` lies in compact `Icc (-(‖φ‖ * M)) (‖φ‖ * M)`.
  have hlim : ∀ φ : U →L[ℝ] ℝ,
      ∃ r : ℝ, r ∈ Icc (-(‖φ‖ * M)) (‖φ‖ * M) ∧
        Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 r) := by
    intro φ
    have hmem : ∀ n : ℕ, φ (u n) ∈ Icc (-(‖φ‖ * M)) (‖φ‖ * M) := fun n ↦ by
      have hbound : |φ (u n)| ≤ ‖φ‖ * M := by
        calc |φ (u n)| = ‖φ (u n)‖ := (Real.norm_eq_abs _).symm
          _ ≤ ‖φ‖ * ‖u n‖ := φ.le_opNorm (u n)
          _ ≤ ‖φ‖ * M := mul_le_mul_of_nonneg_left (hu n) (norm_nonneg φ)
      exact abs_le.mp hbound
    have hle : Filter.map (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) ≤ 𝓟 (Icc (-(‖φ‖ * M)) (‖φ‖ * M)) := by
      rw [Filter.le_principal_iff, Filter.mem_map]
      exact Filter.univ_mem' hmem
    obtain ⟨r, hrIcc, hrTend⟩ := isCompact_Icc.ultrafilter_le_nhds (𝒰.map (fun n ↦ φ (u n))) hle
    exact ⟨r, hrIcc, hrTend⟩
  let Lval : (U →L[ℝ] ℝ) → ℝ := fun φ ↦ Classical.choose (hlim φ)
  have hLspec : ∀ φ : U →L[ℝ] ℝ,
      Lval φ ∈ Icc (-(‖φ‖ * M)) (‖φ‖ * M) ∧
        Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 (Lval φ)) :=
    fun φ ↦ Classical.choose_spec (hlim φ)
  let Llin : (U →L[ℝ] ℝ) →ₗ[ℝ] ℝ :=
    { toFun := Lval
      map_add' := fun φ ψ ↦ by
        have h1 := (hLspec φ).2.add (hLspec ψ).2
        have h2 := (hLspec (φ + ψ)).2
        exact tendsto_nhds_unique h2 h1
      map_smul' := fun c φ ↦ by
        have h1 := (hLspec φ).2.const_mul c
        have h2 := (hLspec (c • φ)).2
        exact tendsto_nhds_unique h2 h1 }
  let Φ : (U →L[ℝ] ℝ) →L[ℝ] ℝ := Llin.mkContinuous M fun φ ↦ by
    change |Lval φ| ≤ M * ‖φ‖
    have hIcc := (hLspec φ).1
    have habs : |Lval φ| ≤ ‖φ‖ * M := abs_le.mpr hIcc
    linarith
  obtain ⟨v, hv⟩ := href.2 Φ
  have hv_tend : ∀ φ : U →L[ℝ] ℝ, Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 (φ v)) := by
    intro φ
    have heq : φ v = Lval φ := (hv φ).symm
    rw [heq]
    exact (hLspec φ).2
  have hv_norm : ‖v‖ ≤ M := by
    obtain ⟨φ, hφnorm, hφv⟩ := exists_dual_vector'' ℝ v
    have hφv' : φ v = ‖v‖ := by simpa using hφv
    have h1 : φ v = Lval φ := (hv φ).symm
    have h2 : Lval φ ≤ ‖φ‖ * M := (hLspec φ).1.2
    have h3 : ‖φ‖ * M ≤ 1 * M := mul_le_mul_of_nonneg_right hφnorm hM
    linarith
  have hv_hull : ∀ S : Set U, {n : ℕ | u n ∈ S} ∈ (𝒰 : Filter ℕ) →
      v ∈ closure (convexHull ℝ S) := by
    intro S hS
    by_contra hnot
    obtain ⟨φ, c, hφv, hφt⟩ :=
      geometric_hahn_banach_point_closed (convex_convexHull ℝ S).closure isClosed_closure hnot
    have hgt : {n : ℕ | c < φ (u n)} ∈ (𝒰 : Filter ℕ) := by
      refine Filter.mem_of_superset hS fun n hn ↦ ?_
      exact hφt (u n) (subset_closure (subset_convexHull ℝ S hn))
    have hlt : {n : ℕ | φ (u n) < c} ∈ (𝒰 : Filter ℕ) :=
      (hv_tend φ).eventually (isOpen_Iio.mem_nhds hφv)
    have hemp : ({n : ℕ | c < φ (u n)} ∩ {n : ℕ | φ (u n) < c}) ∈ (𝒰 : Filter ℕ) :=
      Filter.inter_mem hgt hlt
    have hdisj : ({n : ℕ | c < φ (u n)} ∩ {n : ℕ | φ (u n) < c}) = ∅ := by
      ext n
      simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      intro h1 h2
      linarith
    rw [hdisj] at hemp
    exact (𝒰 : Filter ℕ).empty_notMem hemp
  exact ⟨v, hv_norm, hv_tend, hv_hull⟩

/-- Extract a finite convex list approximation from `v ∈ closure (convexHull ℝ (g '' s))`. -/
private lemma exists_list_convex_approx {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {α : Type} {s : Set α} {g : α → U} {v : U}
    (hv : v ∈ closure (convexHull ℝ (g '' s))) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : List (ℝ × α),
      (∀ p ∈ L, 0 ≤ p.1 ∧ p.2 ∈ s) ∧
      (L.map Prod.fst).sum = 1 ∧
      ‖v - (L.map fun p ↦ p.1 • g p.2).sum‖ < ε := by
  classical
  rw [Metric.mem_closure_iff] at hv
  obtain ⟨y, hyHull, hdist⟩ := hv ε hε
  rw [convexHull_eq] at hyHull
  obtain ⟨ι, t, w, z, hw, hsum, hz, hcm⟩ := hyHull
  have hpick : ∀ i : ι, i ∈ t → ∃ a ∈ s, g a = z i := fun i hi ↦ hz i hi
  let pickA : ι → α := fun i ↦ if h : i ∈ t then Classical.choose (hpick i h) else
    Classical.choose (show s.Nonempty by
      have htne : t.Nonempty := by
        by_contra hemp
        rw [Finset.not_nonempty_iff_eq_empty] at hemp
        simp [hemp] at hsum
      obtain ⟨i₀, hi₀⟩ := htne
      obtain ⟨a₀, ha₀, _⟩ := hz i₀ hi₀
      exact ⟨a₀, ha₀⟩)
  let L : List (ℝ × α) := t.toList.map fun i ↦ (w i, pickA i)
  refine ⟨L, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hp
    have hit : i ∈ t := Finset.mem_toList.mp hi
    refine ⟨hw i hit, ?_⟩
    simp only [pickA, dite_eq_left hit]
    exact (Classical.choose_spec (hpick i hit)).1
  · have hmap : L.map Prod.fst = t.toList.map w := by
      simp [L, List.map_map, Function.comp_def]
    have hsum_toList : (t.toList.map w).sum = ∑ i ∈ t, w i := by
      rw [← Multiset.sum_coe, ← Multiset.map_coe, Finset.coe_toList]
      rfl
    rw [hmap, hsum_toList]
    exact hsum
  · have hsum_eq : (L.map fun p ↦ p.1 • g p.2).sum = y := by
      have hmap : (L.map fun p ↦ p.1 • g p.2) = t.toList.map fun i ↦ w i • g (pickA i) := by
        simp [L, List.map_map, Function.comp_def]
      have hsum_toList : (t.toList.map fun i ↦ w i • g (pickA i)).sum =
          ∑ i ∈ t, w i • g (pickA i) := by
        rw [← Multiset.sum_coe, ← Multiset.map_coe, Finset.coe_toList]
        rfl
      rw [hmap, hsum_toList]
      have hcongr : ∑ i ∈ t, w i • g (pickA i) = ∑ i ∈ t, w i • z i := by
        refine Finset.sum_congr rfl fun i hi ↦ ?_
        simp only [pickA, dite_eq_left hi]
        rw [(Classical.choose_spec (hpick i hi)).2]
      rw [hcongr]
      have hcm' : t.centerMass w z = ∑ i ∈ t, w i • z i := by
        rw [Finset.centerMass_eq_of_sum_1 t z hsum]
      exact hcm'.symm.trans hcm
    rw [hsum_eq, ← dist_eq_norm]
    exact hdist

/-! ### 4. List convex combination helpers -/

private lemma list_flatMap_sum_eq {α β : Type} (L : List (ℝ × α))
    (M : α → List (ℝ × β)) (hM : ∀ p ∈ L, ((M p.2).map Prod.fst).sum = 1) :
    ((L.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map Prod.fst).sum =
      (L.map Prod.fst).sum := by
  induction L with
  | nil => simp
  | cons p ps ih =>
    simp only [List.flatMap_cons, List.map_append, List.sum_append, List.map_cons, List.sum_cons]
    have hhead : (((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map Prod.fst).sum = p.1 := by
      have hm : ((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map Prod.fst =
          ((M p.2).map Prod.fst).map (p.1 * ·) := by
        simp [List.map_map, Function.comp_def]
      rw [hm, List.sum_map_mul_left, List.map_id', hM p List.mem_cons_self, mul_one]
    rw [hhead, ih fun x hx ↦ hM x (List.mem_cons_of_mem p hx)]

private lemma list_convex_approx_step {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {α β : Type} (L : List (ℝ × α)) (G₁ : α → U) (G₂ : β → U)
    (M : α → List (ℝ × β)) {ε : ℝ}
    (hnonneg : ∀ p ∈ L, 0 ≤ p.1)
    (happrox : ∀ p ∈ L, ‖G₁ p.2 - ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum‖ ≤ ε) :
    ‖(L.map fun p ↦ p.1 • G₁ p.2).sum -
      ((L.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map fun r ↦ r.1 • G₂ r.2).sum‖ ≤
      (L.map Prod.fst).sum * ε := by
  induction L with
  | nil => simp
  | cons p ps ih =>
    simp only [List.map_cons, List.sum_cons, List.flatMap_cons, List.map_append, List.sum_append]
    have hhead_eq :
        (((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map fun r ↦ r.1 • G₂ r.2).sum =
          p.1 • ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum := by
      have hm : (((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map fun r ↦ r.1 • G₂ r.2) =
          ((M p.2).map fun q ↦ q.1 • G₂ q.2).map (p.1 • ·) := by
        simp [List.map_map, Function.comp_def, mul_smul]
      rw [hm]
      induction (M p.2).map (fun q ↦ q.1 • G₂ q.2) with
      | nil => simp
      | cons x xs ihx => simp [ihx, smul_add]
    rw [hhead_eq]
    have hsplit : (p.1 • G₁ p.2 + (ps.map fun p ↦ p.1 • G₁ p.2).sum) -
        (p.1 • ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum +
          ((ps.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map
            fun r ↦ r.1 • G₂ r.2).sum) =
        p.1 • (G₁ p.2 - ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum) +
        ((ps.map fun p ↦ p.1 • G₁ p.2).sum -
          ((ps.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map
            fun r ↦ r.1 • G₂ r.2).sum) := by
      rw [smul_sub]; abel
    rw [hsplit]
    have hp0 : 0 ≤ p.1 := hnonneg p List.mem_cons_self
    have h1 : ‖p.1 • (G₁ p.2 - ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum)‖ ≤ p.1 * ε := by
      rw [norm_smul, Real.norm_of_nonneg hp0]
      exact mul_le_mul_of_nonneg_left (happrox p List.mem_cons_self) hp0
    have h2 := ih (fun x hx ↦ hnonneg x (List.mem_cons_of_mem p hx))
      (fun x hx ↦ happrox x (List.mem_cons_of_mem p hx))
    calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
      _ ≤ p.1 * ε + (ps.map Prod.fst).sum * ε := add_le_add h1 h2
      _ = (p.1 + (ps.map Prod.fst).sum) * ε := (add_mul _ _ _).symm

private lemma list_convex_dist_bound {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {α : Type} (L : List (ℝ × α)) (x : U) (F : α → U) {c : ℝ}
    (hnonneg : ∀ p ∈ L, 0 ≤ p.1) (hsum : (L.map Prod.fst).sum = 1)
    (hbd : ∀ p ∈ L, ‖x - F p.2‖ < c) :
    ‖x - (L.map fun p ↦ p.1 • F p.2).sum‖ < c := by
  have haux : ∀ (L' : List (ℝ × α)),
      (∀ p ∈ L', 0 ≤ p.1) → (∀ p ∈ L', ‖x - F p.2‖ < c) →
      ‖(L'.map Prod.fst).sum • x - (L'.map fun p ↦ p.1 • F p.2).sum‖ ≤
        (L'.map Prod.fst).sum * c ∧
      (L' ≠ [] → ‖(L'.map Prod.fst).sum • x - (L'.map fun p ↦ p.1 • F p.2).sum‖ <
        (L'.map Prod.fst).sum * c ∨ (L'.map Prod.fst).sum = 0) := by
    intro L'
    induction L' with
    | nil =>
      intro _ _
      exact ⟨by simp, fun h ↦ (h rfl).elim⟩
    | cons p ps ih =>
      intro hnn hb
      have hp0 : 0 ≤ p.1 := hnn p List.mem_cons_self
      have hpc : ‖x - F p.2‖ < c := hb p List.mem_cons_self
      have ⟨ih_le, ih_lt⟩ := ih (fun q hq ↦ hnn q (List.mem_cons_of_mem p hq))
        (fun q hq ↦ hb q (List.mem_cons_of_mem p hq))
      have hsplit : ((p.1 + (ps.map Prod.fst).sum) • x -
          (p.1 • F p.2 + (ps.map fun q ↦ q.1 • F q.2).sum)) =
          p.1 • (x - F p.2) + ((ps.map Prod.fst).sum • x - (ps.map fun q ↦ q.1 • F q.2).sum) := by
        rw [add_smul, smul_sub]; abel
      simp only [List.map_cons, List.sum_cons]
      rw [hsplit]
      have h1 : ‖p.1 • (x - F p.2)‖ ≤ p.1 * c := by
        rw [norm_smul, Real.norm_of_nonneg hp0]
        exact mul_le_mul_of_nonneg_left (le_of_lt hpc) hp0
      refine ⟨?_, ?_⟩
      · calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
          _ ≤ p.1 * c + (ps.map Prod.fst).sum * c := add_le_add h1 ih_le
          _ = (p.1 + (ps.map Prod.fst).sum) * c := (add_mul _ _ _).symm
      · intro _
        by_cases hppos : 0 < p.1
        · left
          have h1s : ‖p.1 • (x - F p.2)‖ < p.1 * c := by
            rw [norm_smul, Real.norm_of_nonneg hp0]
            exact mul_lt_mul_of_pos_left hpc hppos
          calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
            _ < p.1 * c + (ps.map Prod.fst).sum * c := add_lt_add_of_lt_of_le h1s ih_le
            _ = (p.1 + (ps.map Prod.fst).sum) * c := (add_mul _ _ _).symm
        · have hpzero : p.1 = 0 := le_antisymm (le_of_not_gt hppos) hp0
          cases ps with
          | nil =>
            right
            simp [hpzero]
          | cons q qs =>
            rcases ih_lt (List.cons_ne_nil q qs) with hlt | hzero
            · left
              calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
                _ < p.1 * c + ((q :: qs).map Prod.fst).sum * c := add_lt_add_of_le_of_lt h1 hlt
                _ = (p.1 + ((q :: qs).map Prod.fst).sum) * c := (add_mul _ _ _).symm
            · right
              rw [hpzero, zero_add]
              exact hzero
  have hne : L ≠ [] := by
    intro hemp
    simp [hemp] at hsum
  rcases (haux L hnonneg hbd).2 hne with hlt | hzero
  · simpa [hsum] using hlt
  · linarith

/-! ### 5. Main Kalton disproof -/

private lemma exists_weak_tower
    {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    (href : IsReflexiveBanach U) {M : ℝ} (hMnonneg : 0 ≤ M) :
    ∀ (n : ℕ) (H : Inc n → U), (∀ a, ‖H a‖ ≤ M) →
      ∃ G : ∀ j : Fin (n + 1), Inc j.val → U,
        (∀ a : Inc n, G (Fin.last n) a = H a) ∧
        (∀ (j : Fin n) (c : Inc j.val) (cut : ℕ),
          G j.castSucc c ∈ closure (convexHull ℝ
            ((fun m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} ↦
                G j.succ (snocInc c m.val m.property)) ''
              {m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} | cut < m.val}))) := by
  classical
  let 𝒰 : Ultrafilter ℕ := Ultrafilter.of atTop
  have h𝒰_tail : ∀ c : ℕ, {m : ℕ | c < m} ∈ (𝒰 : Filter ℕ) := fun c ↦
    Ultrafilter.of_le atTop (Filter.eventually_atTop.mpr ⟨c + 1, fun m hm ↦ by omega⟩)
  have hweakStep : ∀ {j : ℕ} (H : Inc (j + 1) → U), (∀ b, ‖H b‖ ≤ M) →
      ∃ H' : Inc j → U, (∀ c, ‖H' c‖ ≤ M) ∧
        ∀ (c : Inc j) (cut : ℕ),
          H' c ∈ closure (convexHull ℝ
            ((fun m : {m : ℕ // ∀ i : Fin j, c.val i < m} ↦ H (snocInc c m.val m.property)) ''
              {m : {m : ℕ // ∀ i : Fin j, c.val i < m} | cut < m.val})) := by
    intro j H hH
    have hfor : ∀ c : Inc j,
        ∃ v : U, ‖v‖ ≤ M ∧
          ∀ cut : ℕ,
            v ∈ closure (convexHull ℝ
              ((fun m : {m : ℕ // ∀ i : Fin j, c.val i < m} ↦ H (snocInc c m.val m.property)) ''
                {m : {m : ℕ // ∀ i : Fin j, c.val i < m} | cut < m.val})) := by
      intro c
      let u : ℕ → U := fun m ↦
        if hm : ∀ i : Fin j, c.val i < m then H (snocInc c m hm) else 0
      have hu : ∀ m : ℕ, ‖u m‖ ≤ M := fun m ↦ by
        by_cases hm : ∀ i : Fin j, c.val i < m
        · simp only [u, dite_eq_left hm]; exact hH _
        · simp only [u, dite_eq_right hm, norm_zero]; exact hMnonneg
      obtain ⟨v, hvM, _, hvhull⟩ := exists_weak_ulimit href 𝒰 hMnonneg u hu
      refine ⟨v, hvM, fun cut ↦ ?_⟩
      apply hvhull
      let bound : ℕ := max cut (Finset.univ.sup c.val)
      refine Filter.mem_of_superset (h𝒰_tail bound) fun m hm ↦ ?_
      have hmc : ∀ i : Fin j, c.val i < m := fun i ↦
        lt_of_le_of_lt
          (le_trans (Finset.le_sup (f := c.val) (Finset.mem_univ i)) (le_max_right _ _)) hm
      have hmcut : cut < m := lt_of_le_of_lt (le_max_left _ _) hm
      refine ⟨⟨m, hmc⟩, hmcut, ?_⟩
      simp [u, dite_eq_left hmc]
    exact ⟨fun c ↦ Classical.choose (hfor c),
      fun c ↦ (Classical.choose_spec (hfor c)).1,
      fun c cut ↦ (Classical.choose_spec (hfor c)).2 cut⟩
  intro n
  induction n with
  | zero =>
    intro H _
    refine ⟨fun j c ↦
      H ((show j.val = 0 from Nat.eq_zero_of_le_zero (Nat.lt_succ_iff.mp j.isLt)) ▸ c),
      fun _ ↦ rfl, fun j ↦ Fin.elim0 j⟩
  | succ n ih =>
    intro H hH
    obtain ⟨H', hH'bound, hH'step⟩ := hweakStep H hH
    obtain ⟨G', hG'top, hG'step⟩ := ih H' hH'bound
    let G : ∀ j : Fin (n + 2), Inc j.val → U := fun j c ↦
      if h : j.val = n + 1 then H (h ▸ c) else G' ⟨j.val, by omega⟩ c
    refine ⟨G, fun a ↦ by simp [G], fun j ↦ ?_⟩
    refine Fin.lastCases ?_ (fun j' ↦ ?_) j
    · intro c cut
      have hnot : ¬ (Fin.last n).castSucc.val = n + 1 := by simp
      have hsucc : (Fin.last n).succ.val = n + 1 := by simp
      have h1 : G (Fin.last n).castSucc c = H' c := by
        simp only [G, dite_eq_right hnot]
        exact hG'top c
      have h2 : ∀ (m : {m : ℕ // ∀ i : Fin n, c.val i < m}),
          G (Fin.last n).succ (snocInc c m.val m.property) = H (snocInc c m.val m.property) := by
        intro m
        simp only [G, dite_eq_left hsucc]
      rw [h1]
      simp_rw [h2]
      exact hH'step c cut
    · intro c cut
      have hnot1 : ¬ j'.castSucc.castSucc.val = n + 1 := by simp; omega
      have hnot2 : ¬ j'.castSucc.succ.val = n + 1 := by simp; omega
      have h1 : G j'.castSucc.castSucc c = G' j'.castSucc c := by
        simp only [G, dite_eq_right hnot1]; rfl
      have h2 : ∀ (m : {m : ℕ // ∀ i : Fin j'.val, c.val i < m}),
          G j'.castSucc.succ (snocInc c m.val m.property) =
            G' j'.succ (snocInc c m.val m.property) := by
        intro m
        simp only [G, dite_eq_right hnot2]; rfl
      rw [h1]
      simp_rw [h2]
      exact hG'step j' c cut

private lemma exists_interlacing_approx
    {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {k : ℕ} (hkpos : 0 < k) {δ : ℝ} (hδ : 0 < δ)
    (F : Inc k → U)
    (hF_interlace : ∀ {a b : Inc k}, Interlaces a b → ‖F a - F b‖ < δ / 3)
    (G : ∀ j : Fin (k + 1), Inc j.val → U)
    (hG_top : ∀ a : Inc k, G (Fin.last k) a = F a)
    (hG_step : ∀ (j : Fin k) (c : Inc j.val) (cut : ℕ),
      G j.castSucc c ∈ closure (convexHull ℝ
        ((fun m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} ↦
            G j.succ (snocInc c m.val m.property)) ''
          {m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} | cut < m.val})))
    (N₀ : ℕ) :
    ∃ a : Inc k,
      N₀ ≤ a.val ⟨0, hkpos⟩ ∧ ‖F a - G ⟨0, Nat.zero_lt_succ k⟩ emptyInc‖ < δ / 3 + δ / 12 := by
  let w : U := G ⟨0, Nat.zero_lt_succ k⟩ emptyInc
  let ε' : ℝ := δ / (12 * ((k : ℝ) + 1))
  have hε' : 0 < ε' := div_pos hδ (by positivity)
  have hind : ∀ (r : ℕ) (hr : r ≤ k),
      ∃ (a : Inc r) (L : List (ℝ × Inc r)),
        (∀ h0 : 0 < r, N₀ ≤ a.val ⟨0, h0⟩) ∧
        (∀ p ∈ L, 0 ≤ p.1 ∧ Interlaces a p.2) ∧
        (L.map Prod.fst).sum = 1 ∧
        ‖w - (L.map fun p ↦ p.1 • G ⟨r, Nat.lt_succ_of_le hr⟩ p.2).sum‖ < ((r : ℝ) + 1) * ε' := by
    intro r
    induction r with
    | zero =>
      intro hr
      refine ⟨emptyInc, [(1, emptyInc)], fun h0 ↦ (lt_irrefl 0 h0).elim, ?_, by simp, ?_⟩
      · intro p hp
        simp only [List.mem_singleton] at hp
        subst hp
        exact ⟨zero_le_one, ⟨fun j ↦ Fin.elim0 j, fun j ↦ Fin.elim0 j⟩⟩
      · simp [w, hε']
    | succ r ih =>
      intro hr
      obtain ⟨a, L, hN₀a, hLprop, hLsum, hLdist⟩ := ih (Nat.le_of_succ_le hr)
      let maxL : ℕ :=
        if hr0 : 0 < r then
          (L.map fun p ↦ p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩).foldr max 0
        else 0
      let ar : ℕ := max N₀ (maxL + 1)
      have har_gt_L : ∀ p ∈ L, ∀ i : Fin r, p.2.val i < ar := by
        intro p hp i
        have hr0 : 0 < r := Nat.pos_of_ne_zero (fun e ↦ by subst e; exact Fin.elim0 i)
        have hle1 : p.2.val i ≤ p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ :=
          p.2.property.monotone (show i ≤ ⟨r - 1, _⟩ by change i.val ≤ r - 1; omega)
        have hmem : p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ ∈
            L.map fun q ↦ q.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ :=
          List.mem_map.mpr ⟨p, hp, rfl⟩
        have hle_fold : ∀ (xs : List ℕ) (x : ℕ), x ∈ xs → x ≤ xs.foldr max 0 := by
          intro xs
          induction xs with
          | nil => intro _ h; cases h
          | cons y ys ihy =>
            intro x hx
            rcases List.mem_cons.mp hx with rfl | hmem'
            · exact le_max_left _ _
            · exact le_trans (ihy x hmem') (le_max_right _ _)
        have hle2 : p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ ≤ maxL := by
          simp only [maxL, dite_eq_left hr0]
          exact hle_fold _ _ hmem
        have hlt : maxL < ar := lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
        exact lt_of_le_of_lt (le_trans hle1 hle2) hlt
      have har_gt_a : ∀ i : Fin r, a.val i < ar := by
        intro i
        have hLne : L ≠ [] := by
          intro hemp; simp [hemp] at hLsum
        obtain ⟨p₀, hp₀⟩ := List.exists_mem_of_ne_nil L hLne
        exact lt_trans ((hLprop p₀ hp₀).2.1 i) (har_gt_L p₀ hp₀ i)
      let a' : Inc (r + 1) := snocInc a ar har_gt_a
      have happrox_each : ∀ b : Inc r,
          ∃ M : List (ℝ × Inc (r + 1)),
            (∀ q ∈ M, 0 ≤ q.1 ∧ (∃ (m : ℕ) (hm : ∀ i : Fin r, b.val i < m),
              ar < m ∧ q.2 = snocInc b m hm)) ∧
            (M.map Prod.fst).sum = 1 ∧
            ‖G ⟨r, Nat.lt_succ_of_le (Nat.le_of_succ_le hr)⟩ b -
              (M.map fun q ↦ q.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ q.2).sum‖ < ε' := by
        intro b
        obtain ⟨M0, hM0prop, hM0sum, hM0dist⟩ :=
          exists_list_convex_approx (hG_step ⟨r, hr⟩ b ar) hε'
        let M : List (ℝ × Inc (r + 1)) :=
          M0.map fun q ↦ (q.1, snocInc b q.2.val q.2.property)
        refine ⟨M, ?_, ?_, ?_⟩
        · intro q hq
          obtain ⟨q₀, hq₀, rfl⟩ := List.mem_map.mp hq
          have hspec := hM0prop q₀ hq₀
          exact ⟨hspec.1, q₀.2.val, q₀.2.property, hspec.2, rfl⟩
        · have hm : M.map Prod.fst = M0.map Prod.fst := by
            simp [M, List.map_map, Function.comp_def]
          rw [hm]
          exact hM0sum
        · have hm : (M.map fun q ↦ q.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ q.2) =
              (M0.map fun q ↦
                q.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ (snocInc b q.2.val q.2.property)) := by
            simp [M, List.map_map, Function.comp_def]
          rw [hm]
          exact hM0dist
      let Mof : Inc r → List (ℝ × Inc (r + 1)) := fun b ↦ Classical.choose (happrox_each b)
      let L' : List (ℝ × Inc (r + 1)) :=
        L.flatMap fun p ↦ (Mof p.2).map fun q ↦ (p.1 * q.1, q.2)
      refine ⟨a', L', ?_, ?_, ?_, ?_⟩
      · intro _
        cases r with
        | zero =>
          change N₀ ≤ a'.val (Fin.last 0)
          rw [snocInc_last]
          exact le_max_left _ _
        | succ r' =>
          change N₀ ≤ a'.val (Fin.castSucc ⟨0, Nat.zero_lt_succ r'⟩)
          rw [snocInc_castSucc]
          exact hN₀a (Nat.zero_lt_succ r')
      · intro r' hr'
        obtain ⟨p, hp, hqmem⟩ := List.mem_flatMap.mp hr'
        obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hqmem
        have hps := hLprop p hp
        have hqs := (Classical.choose_spec (happrox_each p.2)).1 q hq
        obtain ⟨m, hm, harm, hqeq⟩ := hqs.2
        refine ⟨mul_nonneg hps.1 hqs.1, ?_, ?_⟩
        · intro j
          rw [hqeq]
          refine Fin.lastCases ?_ (fun j' ↦ ?_) j
          · rw [snocInc_last, snocInc_last]
            exact harm
          · rw [snocInc_castSucc, snocInc_castSucc]
            exact hps.2.1 j'
        · intro j hj
          rw [hqeq]
          revert hj
          refine Fin.lastCases (fun h ↦ (lt_irrefl _ h).elim) (fun j' h ↦ ?_) j
          rw [snocInc_castSucc]
          dsimp only [Fin.val_castSucc] at h ⊢
          by_cases hlast : j'.val + 1 < r
          · have hcast :
                (⟨j'.val + 1, h⟩ : Fin (r + 1)) = (⟨j'.val + 1, hlast⟩ : Fin r).castSucc := rfl
            rw [hcast, snocInc_castSucc]
            exact hps.2.2 j' hlast
          · have hcast : (⟨j'.val + 1, h⟩ : Fin (r + 1)) = Fin.last r := by
              ext; dsimp; omega
            rw [hcast, snocInc_last]
            exact har_gt_L p hp j'
      · rw [list_flatMap_sum_eq L Mof fun p _ ↦ (Classical.choose_spec (happrox_each p.2)).2.1]
        exact hLsum
      · have hstep := list_convex_approx_step L
          (G ⟨r, Nat.lt_succ_of_le (Nat.le_of_succ_le hr)⟩)
          (G ⟨r + 1, Nat.lt_succ_of_le hr⟩) Mof
          (fun p hp ↦ (hLprop p hp).1)
          (fun p _ ↦ le_of_lt (Classical.choose_spec (happrox_each p.2)).2.2)
        rw [hLsum, one_mul] at hstep
        let s1 : U := (L.map fun p ↦ p.1 • G ⟨r, Nat.lt_succ_of_le (Nat.le_of_succ_le hr)⟩ p.2).sum
        let s2 : U := (L'.map fun p ↦ p.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ p.2).sum
        have htri : ‖w - s2‖ ≤ ‖w - s1‖ + ‖s1 - s2‖ := by
          simpa using norm_add_le (w - s1) (s1 - s2)
        push_cast
        linarith
  obtain ⟨a, L, hN₀a, hLprop, hLsum, hLdist⟩ := hind k le_rfl
  refine ⟨a, hN₀a hkpos, ?_⟩
  have hLdistF : ‖w - (L.map fun p ↦ p.1 • F p.2).sum‖ < δ / 12 := by
    have heq : (L.map fun p ↦ p.1 • G ⟨k, Nat.lt_succ_self k⟩ p.2) =
        (L.map fun p ↦ p.1 • F p.2) := by
      congr 1; funext p; exact congr_arg (p.1 • ·) (hG_top p.2)
    rw [← heq]
    have hval : ((k : ℝ) + 1) * ε' = δ / 12 := by
      simp only [ε']
      have hne : (k : ℝ) + 1 ≠ 0 := by positivity
      field_simp
    linarith
  have hF_to_sum : ‖F a - (L.map fun p ↦ p.1 • F p.2).sum‖ < δ / 3 :=
    list_convex_dist_bound L (F a) F (fun p hp ↦ (hLprop p hp).1) hLsum
      (fun p hp ↦ hF_interlace (hLprop p hp).2)
  have htri : ‖F a - w‖ ≤ ‖F a - (L.map fun p ↦ p.1 • F p.2).sum‖ +
      ‖(L.map fun p ↦ p.1 • F p.2).sum - w‖ := by
    simpa using norm_add_le
      (F a - (L.map fun p ↦ p.1 • F p.2).sum)
      ((L.map fun p ↦ p.1 • F p.2).sum - w)
  rw [norm_sub_rev (L.map fun p ↦ p.1 • F p.2).sum w] at htri
  linarith

private lemma not_uniform_embed_C0_into_reflexive
    {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    (href : IsReflexiveBanach U)
    (f : C0 → U) (hf : UniformContinuous f)
    (hinv : ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ x y : C0, dist (f x) (f y) < δ → dist x y < ε) :
    False := by
  -- Step 1: Moduli `δ > 0`, `k ≥ 1`, and unit-ball bound `M ≥ 0`.
  obtain ⟨δ, hδ, hδspec⟩ := hinv 1 zero_lt_one
  have hsep_bound : ∀ x y : C0, 1 ≤ ‖x - y‖ → δ ≤ ‖f x - f y‖ := by
    intro x y hxy
    by_contra hlt
    push Not at hlt
    have hd : dist x y < 1 := hδspec x y (by simpa [dist_eq_norm] using hlt)
    rw [Subtype.dist_eq, dist_eq_norm] at hd
    change 1 ≤ ‖x.val - y.val‖ at hxy
    linarith
  rw [Metric.uniformContinuous_iff] at hf
  obtain ⟨η, hη, hηspec⟩ := hf (δ / 3) (by linarith)
  obtain ⟨k, hkgt⟩ := exists_nat_gt η⁻¹
  have hkpos : 0 < k := by
    by_contra h0
    have hk0 : k = 0 := Nat.eq_zero_of_not_pos h0
    rw [hk0, Nat.cast_zero] at hkgt
    exact not_lt_of_ge (inv_nonneg.mpr (le_of_lt hη)) hkgt
  have hkinv : (k : ℝ)⁻¹ < η := by
    rw [inv_lt_comm₀ (Nat.cast_pos.mpr hkpos) hη]
    exact hkgt
  have hclose_bound : ∀ x y : C0, ‖x - y‖ ≤ (k : ℝ)⁻¹ → ‖f x - f y‖ < δ / 3 := by
    intro x y hxy
    have hd : dist x y < η := by
      rw [Subtype.dist_eq, dist_eq_norm]
      change ‖x.val - y.val‖ ≤ (k : ℝ)⁻¹ at hxy
      exact lt_of_le_of_lt hxy hkinv
    simpa [dist_eq_norm] using hηspec hd
  -- Uniform bound `M` on `{x : C0 | ‖x‖ ≤ 1}`.
  obtain ⟨r, hr, hrspec⟩ := hf 1 zero_lt_one
  obtain ⟨N, hNgt⟩ := exists_nat_gt r⁻¹
  have hNpos : 0 < N := by
    by_contra h0
    have hN0 : N = 0 := Nat.eq_zero_of_not_pos h0
    rw [hN0, Nat.cast_zero] at hNgt
    exact not_lt_of_ge (inv_nonneg.mpr (le_of_lt hr)) hNgt
  have hNinv : (N : ℝ)⁻¹ < r := by
    rw [inv_lt_comm₀ (Nat.cast_pos.mpr hNpos) hr]
    exact hNgt
  let M : ℝ := ‖f 0‖ + (N : ℝ)
  have hMnonneg : 0 ≤ M := add_nonneg (norm_nonneg _) (Nat.cast_nonneg _)
  have hball_bound : ∀ x : C0, ‖x‖ ≤ 1 → ‖f x‖ ≤ M := by
    intro x hx
    have hstep : ∀ m : ℕ, m ≤ N → ‖f (((m : ℝ) / (N : ℝ)) • x)‖ ≤ ‖f 0‖ + (m : ℝ) := by
      intro m
      induction m with
      | zero =>
        intro _
        simp
      | succ m ih =>
        intro hm
        have hstep_dist :
            dist ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) (((m : ℝ) / (N : ℝ)) • x) < r := by
          rw [Subtype.dist_eq, dist_eq_norm]
          change ‖((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x.val - ((m : ℝ) / (N : ℝ)) • x.val)‖ < r
          have hsub_smul : ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x.val - ((m : ℝ) / (N : ℝ)) • x.val) =
              (((m + 1 : ℕ) : ℝ) / (N : ℝ) - (m : ℝ) / (N : ℝ)) • x.val :=
            (sub_smul (((m + 1 : ℕ) : ℝ) / (N : ℝ)) ((m : ℝ) / (N : ℝ)) x.val).symm
          rw [hsub_smul, norm_smul, Real.norm_eq_abs]
          have hsub : ((m + 1 : ℕ) : ℝ) / (N : ℝ) - (m : ℝ) / (N : ℝ) = (N : ℝ)⁻¹ := by
            push_cast
            rw [← sub_div, add_sub_cancel_left, one_div]
          rw [hsub, abs_of_pos (inv_pos.mpr (Nat.cast_pos.mpr hNpos))]
          change (N : ℝ)⁻¹ * ‖x‖ < r
          calc (N : ℝ)⁻¹ * ‖x‖ ≤ (N : ℝ)⁻¹ * 1 :=
                mul_le_mul_of_nonneg_left hx (inv_nonneg.mpr (Nat.cast_nonneg _))
            _ = (N : ℝ)⁻¹ := mul_one _
            _ < r := hNinv
        have hdiff : ‖f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) - f (((m : ℝ) / (N : ℝ)) • x)‖ < 1 := by
          simpa [dist_eq_norm] using hrspec hstep_dist
        have hprev := ih (Nat.le_of_succ_le hm)
        have htri : ‖f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x)‖ ≤
            ‖f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) - f (((m : ℝ) / (N : ℝ)) • x)‖ +
            ‖f (((m : ℝ) / (N : ℝ)) • x)‖ := by
          simpa using norm_add_le
            (f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) - f (((m : ℝ) / (N : ℝ)) • x))
            (f (((m : ℝ) / (N : ℝ)) • x))
        have hcast : ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 := Nat.cast_succ m
        linarith
    have hN' := hstep N le_rfl
    have hdiv : ((N : ℝ) / (N : ℝ)) = 1 := div_self (Nat.cast_ne_zero.mpr (ne_of_gt hNpos))
    simpa [hdiv, M] using hN'
  -- Step 2: Summing-basis map `F : Inc k → U`.
  let F : Inc k → U := fun a ↦ f (yVec k a)
  have hF_bound : ∀ a : Inc k, ‖F a‖ ≤ M := fun a ↦
    hball_bound (yVec k a) (norm_yVec_le_one hkpos a)
  have hF_interlace : ∀ {a b : Inc k}, Interlaces a b → ‖F a - F b‖ < δ / 3 := fun hint ↦
    hclose_bound _ _ (norm_yVec_sub_le_of_interlaces hkpos hint)
  have hF_sep : ∀ {a b : Inc k},
      a.val ⟨k - 1, Nat.sub_lt hkpos Nat.zero_lt_one⟩ < b.val ⟨0, hkpos⟩ → δ ≤ ‖F a - F b‖ :=
    fun hsep ↦ hsep_bound _ _ (one_le_norm_yVec_sub_of_sep hkpos hsep)
  -- Step 3–4: Backward weak tower and convex interlacing approximation.
  obtain ⟨G, hG_top, hG_step⟩ := exists_weak_tower href hMnonneg k F hF_bound
  let w : U := G ⟨0, Nat.zero_lt_succ k⟩ emptyInc
  have hfind : ∀ N₀ : ℕ, ∃ a : Inc k, N₀ ≤ a.val ⟨0, hkpos⟩ ∧ ‖F a - w‖ < δ / 3 + δ / 12 :=
    exists_interlacing_approx hkpos hδ F hF_interlace G hG_top hG_step
  -- Step 5: Two separated tuples yield `δ ≤ ‖F a - F a'‖ < 5δ/6`, contradiction.
  obtain ⟨a, _, haw⟩ := hfind 0
  obtain ⟨a', ha'ge, ha'w⟩ := hfind (a.val ⟨k - 1, Nat.sub_lt hkpos Nat.zero_lt_one⟩ + 1)
  have hsep : a.val ⟨k - 1, Nat.sub_lt hkpos Nat.zero_lt_one⟩ < a'.val ⟨0, hkpos⟩ := by omega
  have hge : δ ≤ ‖F a - F a'‖ := hF_sep hsep
  have htri : ‖F a - F a'‖ ≤ ‖F a - w‖ + ‖w - F a'‖ := by
    simpa using norm_add_le (F a - w) (w - F a')
  rw [norm_sub_rev w (F a')] at htri
  linarith

/-- Disproof of `Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach`
(TBE-OP-0462): by N. J. Kalton (2007), the separable Banach space `c₀` does not uniformly embed
into any reflexive real Banach space. -/
theorem disproved : ¬ Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach := by
  rintro ⟨U, _, _, href, _, huniv⟩
  obtain ⟨f, hf, hinv⟩ := huniv C0 completeSpace_C0 separableSpace_C0
  exact not_uniform_embed_C0_into_reflexive href f hf hinv

end TopologyByExample.OpenProblems.Solutions.TbeOp0462
