/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpWeights
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# Making future charges small

Preserve the function on a finite set and on the first N controls.
On the other controls raise it pointwise to infinity. Requiring the
new values to dominate the old witness wherever that witness is large
provides a summable majorant. Dominated convergence leaves only the
charges from the first N steps.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CpSignals

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem raise (f g : CpSpace X) {H K : Set X} (hh : H.Finite)
    (hk : IsClosed K) (hd : Disjoint H K) (t : ℕ) :
    ∃ u : CpSpace X, EqOn u.val f.val H ∧
      ∀ x ∈ K, |g.val x| + t ≤ u.val x := by
  classical
  have : Fintype H := hh.fintype
  choose v hv hz he using fun x : H ↦
    CompletelyRegularSpace.completely_regular x.val K hk (disjoint_left.mp hd x.property)
  let p (x : X) := ∏ i : H, v i x
  have hp : Continuous p := continuous_finsetProd _ fun i _ ↦ hv i
  let u (x : X) := f.val x + (p x).val * (|f.val x| + |g.val x| + t)
  have hu : Continuous u := f.property.add ((continuous_subtypeVal.comp hp).mul
    ((f.property.abs.add g.property.abs).add continuous_const))
  refine ⟨⟨u, hu⟩, ?_, ?_⟩
  · intro x hx
    have h : p x = 0 := Finset.prod_eq_zero (Finset.mem_univ (⟨x, hx⟩ : H)) (hz _)
    change u x = _
    simp [u, h]
  · intro x hx
    have h : p x = 1 := Finset.prod_eq_one fun i _ ↦ he i hx
    change _ ≤ u x
    simp only [u, h, show (1 : unitInterval).val = 1 by rfl, one_mul]
    linarith [neg_le_abs (f.val x)]

private theorem controls (z : ℕ → X) (f g : CpSpace X) {H : Set X} (hh : H.Finite)
    (N : ℕ) (hN : ∀ n ≥ N, z n ∉ H) :
    ∃ (M : ℝ) (u : ℕ → CpSpace X), 0 ≤ M ∧ (∀ t, EqOn (u t).val f.val H) ∧
      (∀ n ≥ N, Tendsto (fun t ↦ (u t).val (z n)) atTop atTop) ∧
      ∀ t x, M ≤ |g.val x| → |g.val x| ≤ (u t).val x := by
  obtain ⟨B, hB⟩ := (hh.image (fun x ↦ |g.val x|)).bddAbove
  let M := max 0 B + 1
  have hm : 0 ≤ M := by unfold M; positivity
  let K (t : ℕ) := {x | M ≤ |g.val x|} ∪ z '' Icc N t
  have hk (t : ℕ) : IsClosed (K t) :=
    (isClosed_le continuous_const g.property.abs).union ((finite_Icc _ _).image _).isClosed
  have hd (t : ℕ) : Disjoint H (K t) := by
    rw [disjoint_left]
    rintro x hx (h | ⟨n, hn, rfl⟩)
    · have hb : |g.val x| ≤ B := hB (mem_image_of_mem _ hx)
      exact (show |g.val x| < M by unfold M; linarith [le_max_right (0 : ℝ) B]).not_ge h
    · exact hN n hn.1 hx
  choose u hu hu' using fun t ↦ raise f g hh (hk t) (hd t) t
  refine ⟨M, u, hm, hu, ?_, fun t x hx ↦ le_trans (le_add_of_nonneg_right
    (Nat.cast_nonneg t)) (hu' t x (Or.inl hx))⟩
  intro n hn
  refine tendsto_atTop_mono' _ ?_ (tendsto_natCast_atTop_atTop (R := ℝ))
  filter_upwards [eventually_ge_atTop n] with t ht
  exact le_trans (le_add_of_nonneg_left (abs_nonneg _))
    (hu' t _ (Or.inr ⟨n, ⟨hn, ht⟩, rfl⟩))

private theorem bound {a b c M : ℝ} (ha : 0 ≤ a) (hm : 0 ≤ M)
    (h : M ≤ |b| → |b| ≤ c) :
    a / (1 + |c|) ≤ (1 + M) * (a / (1 + |b|)) := by
  rcases le_total M |b| with hb | hb
  · exact (div_le_div_of_nonneg_left ha (by positivity)
      (add_le_add le_rfl ((h hb).trans (le_abs_self c)))).trans
      (le_mul_of_one_le_left (by positivity) (le_add_of_nonneg_right hm))
  · refine (div_le_self ha (le_add_of_nonneg_right (abs_nonneg c))).trans ?_
    rw [← mul_div_assoc, le_div_iff₀ (by positivity), mul_comm]
    exact mul_le_mul_of_nonneg_right (add_le_add le_rfl hb) ha

public theorem amplify (z : ℕ → X) (hz : Injective z) (f : CpSpace X)
    {F : Set X} (hf : F.Finite) (N : ℕ) (hN : ∀ i ≥ N, z i ∉ F)
    {y : ℕ → ℝ} (hy : y ∈ cone z) (hl : 0 < left (charge z y f) N) :
    ∃ u : CpSpace X, EqOn u.val f.val F ∧ (∀ i < N, u.val (z i) = f.val (z i)) ∧
      Summable (charge z y u) ∧ ∑' i, charge z y u i < 1 := by
  obtain ⟨hy, g, hg⟩ := hy
  let H := F ∪ z '' Iio N
  have hN' (i : ℕ) (hi : N ≤ i) : z i ∉ H := by
    rintro (h | ⟨j, hj, he⟩)
    · exact hN i hi h
    · exact hi.not_gt ((hz he) ▸ (show j < N from hj))
  obtain ⟨M, u, hm, hu, ht, hd⟩ := controls z f g (hf.union ((finite_Iio N).image z)) N hN'
  have head (t i : ℕ) (hi : i < N) : (u t).val (z i) = f.val (z i) :=
    hu t (Or.inr ⟨i, hi, rfl⟩)
  let w (i : ℕ) := if i < N then charge z y f i else 0
  have hw : (∑' i, w i) = ∑ i ∈ Finset.range N, charge z y f i := by
    rw [tsum_eq_sum (s := Finset.range N) (fun i hi ↦ ite_eq_right
      (show ¬ i < N from mt Finset.mem_range.mpr hi))]
    exact Finset.sum_congr rfl fun i hi ↦ ite_eq_left (Finset.mem_range.mp hi)
  have h₀ (t i : ℕ) : 0 ≤ charge z y (u t) i := div_nonneg (hy i) (by positivity)
  have hb (t i : ℕ) : charge z y (u t) i ≤ (1 + M) * charge z y g i :=
    bound (hy i) hm (hd t _)
  have hconv (i : ℕ) : Tendsto (fun t ↦ charge z y (u t) i) atTop (𝓝 (w i)) := by
    unfold w
    split_ifs with hi
    · exact tendsto_const_nhds.congr fun t ↦ by unfold charge; rw [head t i hi]
    · refine tendsto_const_nhds.div_atTop ?_
      exact tendsto_atTop_mono (fun t ↦ (le_abs_self _).trans
        (le_add_of_nonneg_left zero_le_one)) (ht i (le_of_not_gt hi))
  have hsum := hg.mul_left (1 + M)
  have hlim := tendsto_tsum_of_dominated_convergence hsum hconv
    (Eventually.of_forall fun t i ↦ by rw [Real.norm_eq_abs, abs_of_nonneg (h₀ t i)]; exact hb t i)
  obtain ⟨t, h⟩ := (hlim.eventually (gt_mem_nhds (show (∑' i, w i) < 1 by
    rw [hw]; exact sub_pos.mp hl))).exists
  exact ⟨u t, (hu t).mono subset_union_left, head t, Summable.of_nonneg_of_le
    (h₀ t) (hb t) hsum, h⟩

end TopologyByExample.OpenProblems.Resolved.CpSignals
