/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2446.Step
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Normed.Group.InfiniteSum

/-!
# `F_σ` characterized subgroups of the additive circle are countable

Let `u : ℕ → ℤ` have infinitely many nonzero terms, and suppose that the characterized subgroup
`H = {x | u n • x → 0}` of `UnitAddCircle` is a countable union of closed sets. Then `H` is
countable.

If `|u n|` is bounded, some value `c ≠ 0` is taken infinitely often, and `H` lies in the finite
`c`-torsion. Otherwise suppose `H` uncountable. In the complete metric
`N(x) = max(‖x‖, sup_n ‖u n • x‖)` on `H` the Baire category theorem gives `p ∈ H` and `r > 0`
with `p + x` in one of the closed sets whenever `N(x) < r`. With `η = min(r / 4, 1 / 8)` and
`e j = η / 16 · 2^(-j)`, iterate the block construction to get indices `1 = b 0 < b 1 < ⋯` and
`y j ∈ H` with `N(y j) ≤ 2η`, the coordinates of `y j` outside the block `[b j, b (j + 1))` of
norm `< e j`, and one coordinate inside it of norm `> η / 2`. The partial sums of the `y j`
have norm `≤ 2η + η / 8 < r`, so their translates by `p` lie in the closed set; the sum
`y = ∑ y j` converges in the circle, and `p + y` and hence `y` lie in `H`. But the coordinate of
index in block `j` of every long partial sum, hence of `y`, has norm `≥ 3η / 8`, against
`u n • y → 0`.

The question is Question 4.4 of D. Dikranjan and D. Impieri, *Questions on the Borel complexity
of characterized subgroups*, arXiv:1309.6228. The answer also follows from P. Leonetti,
*Complexity and Polishability of characterized subgroups on the unit circle*,
arXiv:2608.23801 (2026, preprint), Theorem 2.19 and the remark after it. The argument
formalized here (a Baire-category argument in the complete metric `N` followed by a block-sum
construction) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- A finite sum of nonnegative terms all bounded by `e i` except one bounded by `A ≥ 0` is at
most `A + ∑ e i`. -/
theorem sum_le_add_sum_of_le {a e : ℕ → ℝ} {A : ℝ} (i₀ J : ℕ) (hA : 0 ≤ A)
    (he : ∀ i, 0 ≤ e i) (hae : ∀ i, i ≠ i₀ → a i ≤ e i) (hai : a i₀ ≤ A) :
    ∑ i ∈ Finset.range J, a i ≤ A + ∑ i ∈ Finset.range J, e i := by
  by_cases hi : i₀ ∈ Finset.range J
  · rw [← Finset.add_sum_erase _ _ hi]
    refine add_le_add hai ((Finset.sum_le_sum fun i hi' => hae i (Finset.ne_of_mem_erase hi')).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _) fun i _ _ => he i))
  · have : ∑ i ∈ Finset.range J, a i ≤ ∑ i ∈ Finset.range J, e i :=
      Finset.sum_le_sum fun i hi' => hae i fun h => hi (h ▸ hi')
    linarith

/-- If the sequence `u` is bounded and has infinitely many nonzero terms, its characterized
subgroup of the circle is countable. -/
theorem charSet_countable_of_bounded {u : ℕ → ℤ} (hu : {n | u n ≠ 0}.Infinite) {B : ℝ}
    (hB : ∀ n, |(u n : ℝ)| ≤ B) : (charSet u).Countable := by
  have hc : ∃ c : ℤ, c ≠ 0 ∧ {n | u n = c}.Infinite := by
    by_contra! h
    refine hu (((Set.finite_Icc (-⌈B⌉) ⌈B⌉).sdiff (s := Set.Icc (-⌈B⌉) ⌈B⌉) (t := {0})).biUnion
      (fun c hc => h c hc.2) |>.subset fun n hn => ?_)
    have hle := abs_le.1 (hB n)
    have h1 : (u n : ℝ) ≤ ⌈B⌉ := hle.2.trans (Int.le_ceil B)
    have h2 : -(⌈B⌉ : ℝ) ≤ u n := by linarith [Int.le_ceil B]
    refine mem_iUnion₂.2 ⟨u n, ⟨⟨?_, ?_⟩, hn⟩, rfl⟩
    · exact_mod_cast h2
    · exact_mod_cast h1
  obtain ⟨c, hc0, hc⟩ := hc
  exact (countable_zsmul_eq_zero hc0).mono fun x hx => zsmul_eq_zero_of_tendsto hx hc

/-- If the characterized subgroup of the additive circle is a countable union of closed sets
and `u` has infinitely many nonzero terms, it is countable. -/
theorem charSet_countable {u : ℕ → ℤ} (hu : {n | u n ≠ 0}.Infinite) {F : ℕ → Set UnitAddCircle}
    (hF : ∀ m, IsClosed (F m)) (hH : charSet u = ⋃ m, F m) : (charSet u).Countable := by
  by_cases hb : ∃ B : ℝ, ∀ n, |(u n : ℝ)| ≤ B
  · obtain ⟨B, hB⟩ := hb
    exact charSet_countable_of_bounded hu hB
  push Not at hb
  by_contra hcount
  have hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable := fun h =>
    hcount ((h.image _).mono (charSet_subset_image u))
  obtain ⟨m, p, hp, r, hr, hball⟩ := exists_ball_subset hF hH
  set η : ℝ := min (r / 4) (1 / 8) with hηdef
  have hη : 0 < η := lt_min (by positivity) (by norm_num)
  have hη8 : η ≤ 1 / 8 := min_le_right _ _
  have hηr : η ≤ r / 4 := min_le_left _ _
  set e : ℕ → ℝ := fun j => η / 16 * (1 / 2) ^ j with hedef
  have he : ∀ j, 0 < e j := fun j => by positivity
  have heη : ∀ j, e j < η / 2 := fun j => by
    have : ((1 : ℝ) / 2) ^ j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    have := mul_le_mul_of_nonneg_left this (by positivity : (0 : ℝ) ≤ η / 16)
    simp only [hedef]
    linarith
  have hesum : ∀ J, ∑ i ∈ Finset.range J, e i ≤ η / 8 := fun J => by
    rw [← Finset.mul_sum]
    have := mul_le_mul_of_nonneg_left (sum_geometric_two_le J) (by positivity : (0 : ℝ) ≤ η / 16)
    linarith
  have hesummable : Summable e := summable_geometric_two.mul_left (η / 16)
  have step := fun j b => exists_step hS hb hη hη8 (he j) (heη j) b
  choose g hgS b' hbb' hgn hhead htail hlarge using step
  let bs : ℕ → ℕ := fun j => Nat.rec (motive := fun _ => ℕ) 1 (fun j bj => b' j bj) j
  have hbs0 : bs 0 = 1 := rfl
  have hbs : ∀ j, bs (j + 1) = b' j (bs j) := fun _ => rfl
  have hmono : StrictMono bs := strictMono_nat_of_lt_succ fun j => (hbs j) ▸ hbb' j (bs j)
  have hbs1 : ∀ j, 1 ≤ bs j := fun j => hbs0 ▸ hmono.monotone (Nat.zero_le j)
  let G : ℕ → ℕ →ᵇ UnitAddCircle := fun j => g j (bs j)
  -- Coordinates in the block of `j` are small for every other `i`.
  have hoff : ∀ i j k, i ≠ j → bs j ≤ k → k < bs (j + 1) → ‖G i k‖ < e i := by
    intro i j k hij hjk hkj
    rcases lt_or_gt_of_ne hij with h | h
    · exact htail i (bs i) k ((hbs i ▸ hmono.monotone h).trans hjk)
    · exact hhead i (bs i) k (hkj.trans_le (hmono.monotone h))
  set P : ℕ → ℕ →ᵇ UnitAddCircle := fun J => ∑ i ∈ Finset.range J, G i with hPdef
  have hPS : ∀ J, P J ∈ seqSubgroup u := fun J =>
    AddSubgroup.sum_mem _ fun i _ => hgS i (bs i)
  have hPapply : ∀ J k, P J k = ∑ i ∈ Finset.range J, G i k := fun J k => by simp [hPdef]
  have hPnorm : ∀ J, ‖P J‖ < r := by
    intro J
    refine ((norm_le (by positivity : (0 : ℝ) ≤ 2 * η + η / 8)).2 fun k => ?_).trans_lt
      (by linarith)
    rw [hPapply]
    refine (norm_sum_le _ _).trans ?_
    have hGle : ∀ i, ‖G i k‖ ≤ 2 * η := fun i => (norm_coe_le_norm _ k).trans (hgn i (bs i))
    by_cases hk : ∃ j, bs j ≤ k ∧ k < bs (j + 1)
    · obtain ⟨j, hj1, hj2⟩ := hk
      exact (sum_le_add_sum_of_le j J (by positivity) (fun i => (he i).le)
        (fun i hi => (hoff i j k hi hj1 hj2).le) (hGle j)).trans (by linarith [hesum J])
    · push Not at hk
      refine (sum_le_add_sum_of_le 0 J (by positivity) (fun i => (he i).le) (fun i _ => ?_)
        (hGle 0)).trans (by linarith [hesum J])
      by_cases hik : bs i ≤ k
      · exact (htail i (bs i) k (hbs i ▸ hk i hik)).le
      · exact (hhead i (bs i) k (not_le.1 hik)).le
  have hbase : ∀ J, p 0 + ∑ i ∈ Finset.range J, G i 0 ∈ F m := fun J => by
    rw [← hPapply]
    exact hball (P J) (hPS J) (hPnorm J)
  have hG0 : ∀ i, ‖G i 0‖ ≤ e i := fun i => (hhead i (bs i) 0 (hbs1 i)).le
  have hsum : Summable fun i => G i 0 := Summable.of_norm_bounded hesummable hG0
  set y := ∑' i, G i 0 with hydef
  have htend : Tendsto (fun J => ∑ i ∈ Finset.range J, G i 0) atTop (𝓝 y) :=
    hsum.hasSum.tendsto_sum_nat
  have hyF : p 0 + y ∈ F m :=
    (hF m).mem_of_tendsto (tendsto_const_nhds.add htend) (Eventually.of_forall hbase)
  have hyH : y ∈ charSet u := by
    have h1 : p 0 + y ∈ charSet u := hH ▸ mem_iUnion.2 ⟨m, hyF⟩
    have h2 : p 0 ∈ charSet u := apply_zero_mem hp
    have h3 := (show Tendsto (fun n => u n • (p 0 + y)) atTop (𝓝 0) from h1).sub
      (show Tendsto (fun n => u n • p 0) atTop (𝓝 0) from h2)
    change Tendsto (fun n => u n • y) atTop (𝓝 0)
    simpa [smul_add] using h3
  have hyc : Tendsto (fun k => coef u k • y) atTop (𝓝 0) := (tendsto_add_atTop_iff_nat 1).1 hyH
  have hlow : ∀ j, ∃ k, j ≤ k ∧ 3 * η / 8 ≤ ‖coef u k • y‖ := by
    intro j
    obtain ⟨k, hk1, hk2, hk3⟩ := hlarge j (bs j)
    refine ⟨k, (hmono.id_le j).trans hk1, ?_⟩
    have htk : Tendsto (fun J => coef u k • ∑ i ∈ Finset.range J, G i 0) atTop
        (𝓝 (coef u k • y)) := ((continuous_zsmul _).tendsto y).comp htend
    refine ge_of_tendsto htk.norm ?_
    filter_upwards [eventually_gt_atTop j] with J hJ
    have hPk := (mem_seqSubgroup.1 (hPS J)).1 k
    rw [hPapply, hPapply] at hPk
    rw [← hPk, ← Finset.add_sum_erase _ _ (Finset.mem_range.2 hJ)]
    have hrest : ‖∑ i ∈ (Finset.range J).erase j, G i k‖ ≤ η / 8 := by
      refine (norm_sum_le _ _).trans ?_
      refine (Finset.sum_le_sum fun i hi => (hoff i j k (Finset.ne_of_mem_erase hi) hk1
        (hbs j ▸ hk2)).le).trans ?_
      exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
        fun i _ _ => (he i).le).trans (hesum J)
    have htri := norm_sub_le (G j k + ∑ i ∈ (Finset.range J).erase j, G i k)
      (∑ i ∈ (Finset.range J).erase j, G i k)
    rw [add_sub_cancel_right] at htri
    linarith
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hyc (3 * η / 8) (by positivity)
  obtain ⟨k, hk, hk'⟩ := hlow N
  have := hN k hk
  rw [dist_zero_right] at this
  linarith

end TopologyByExample.CharacterizedFSigma
