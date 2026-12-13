/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Spaces.CompleteErdosInfinity

/-!
# Solution to TBE-OP-5431

We prove `FrontierMined.PolishSpacesRowMUA3x079NotPathConnectedAndBiconnectedAndFixedPointProperty`:
there exists a non-path-connected, biconnected Polish space with the fixed-point property.

## Witness

`CompleteErdosInfinity` (the one-point connectification `E_c ∪ {∞}` of complete dyadic Erdős space)
is Polish and has a dispersion point `point` (hence is biconnected and not path-preconnected).
We prove `FixedPointProperty CompleteErdosInfinity`: any continuous map `f` without fixed points
must satisfy `f point = q ≠ point`, so `F = (f ∘ ofErdos) ⁻¹' {point}` is closed, nonempty, and
bounded in `ℓ²`. Using the connected prefix-replacement cones `replacePrefix N x`, `f ∘ ofErdos`
equals `q` on `U = {x | ∃ N, P(x, N) ∩ F = ∅}` and hence on `closure U`, giving
`Disjoint F (closure U)`. A greedy norm-maximizing sequence `(a_j, N_j)` in `F` converges in `ℓ²`
to a limit `a_∞ ∈ F`, whose neighborhood avoids `U`; perturbing a tail coordinate of `a_j` to a
small power of `1 / 2` yields a point `y ∈ P(a_{j-1}, N_j) ∩ F` whose squared norm strictly
exceeds `sup {‖z‖² | z ∈ P(a_{j-1}, N_j) ∩ F}`, a contradiction.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5431

open Set Filter Topology TopologicalSpace
open scoped lp

private theorem summable_sq (x : ℓ²(ℕ, ℝ)) : Summable (fun i : ℕ ↦ (x i) ^ 2) := by
  have h := (lp.memℓp x).summable (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)
  refine h.congr fun i ↦ ?_
  have h2 : (2 : ENNReal).toReal = (2 : ℝ) := by norm_num
  rw [h2, Real.rpow_two, Real.norm_eq_abs, sq_abs]

private theorem sq_norm_eq_tsum (x : ℓ²(ℕ, ℝ)) : ‖x‖ ^ 2 = ∑' i : ℕ, (x i) ^ 2 := by
  have h := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal) x
  have h2 : (2 : ENNReal).toReal = (2 : ℝ) := by norm_num
  rw [h2, Real.rpow_two] at h
  rw [h]
  refine tsum_congr fun i ↦ ?_
  rw [Real.rpow_two, Real.norm_eq_abs, sq_abs]

private theorem sq_norm_truncate (N : ℕ) (x : CompleteErdosSpace) :
    ‖(CompleteErdosSpace.truncate N x).val‖ ^ 2 = ∑ i ∈ Finset.range N, (x.val i) ^ 2 := by
  rw [sq_norm_eq_tsum]
  rw [tsum_eq_sum (s := Finset.range N) (fun i hi ↦ by
    have hge : ¬ i < N := by simpa [Finset.mem_range] using hi
    rw [CompleteErdosSpace.truncate_apply]
    simp [hge])]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  have hlt : i < N := Finset.mem_range.mp hi
  rw [CompleteErdosSpace.truncate_apply]
  simp [hlt]

private theorem sq_norm_eq_add_tail (N : ℕ) (x : CompleteErdosSpace) :
    ‖x.val‖ ^ 2 = ‖(CompleteErdosSpace.truncate N x).val‖ ^ 2 +
      ‖x.val - (CompleteErdosSpace.truncate N x).val‖ ^ 2 := by
  rw [sq_norm_eq_tsum x.val, sq_norm_eq_tsum (CompleteErdosSpace.truncate N x).val,
    sq_norm_eq_tsum (x.val - (CompleteErdosSpace.truncate N x).val)]
  rw [← (summable_sq _).tsum_add (summable_sq _)]
  refine tsum_congr fun i ↦ ?_
  change (x.val i) ^ 2 = ((CompleteErdosSpace.truncate N x).val i) ^ 2 +
    (x.val i - (CompleteErdosSpace.truncate N x).val i) ^ 2
  rw [CompleteErdosSpace.truncate_apply]
  split_ifs <;> ring

private theorem truncate_eq_of_eq_prefix {N : ℕ} {x y : CompleteErdosSpace}
    (h : ∀ i < N, y.val i = x.val i) :
    CompleteErdosSpace.truncate N y = CompleteErdosSpace.truncate N x := by
  apply Subtype.ext
  apply lp.ext
  funext i
  rw [CompleteErdosSpace.truncate_apply, CompleteErdosSpace.truncate_apply]
  split_ifs with hi
  · exact h i hi
  · rfl

open Classical in
private def prefixCone (N : ℕ) (x : CompleteErdosSpace) :
    CompleteErdosInfinity → CompleteErdosInfinity := fun z ↦
  if hz : z = CompleteErdosInfinity.point then CompleteErdosInfinity.point
  else CompleteErdosInfinity.ofErdos
    (CompleteErdosSpace.replacePrefix N x (CompleteErdosInfinity.punctureRecover ⟨z, hz⟩))

private theorem prefixCone_continuous (N : ℕ) (x : CompleteErdosSpace) :
    Continuous (prefixCone N x) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z = CompleteErdosInfinity.point
  · subst hz
    rw [Metric.continuousAt_iff]
    intro ε hε
    let R : ℝ := ε⁻¹ + ‖(CompleteErdosSpace.truncate N x).val‖ + (N : ℝ)
    have hR : 0 < 1 + R := by dsimp [R]; positivity
    refine ⟨(1 + R)⁻¹, inv_pos.mpr hR, fun w hw ↦ ?_⟩
    by_cases hwp : w = CompleteErdosInfinity.point
    · subst hwp
      simpa [prefixCone] using hε
    · have hcone_p : prefixCone N x CompleteErdosInfinity.point = CompleteErdosInfinity.point := by
        simp [prefixCone]
      have hcone_w : prefixCone N x w = CompleteErdosInfinity.ofErdos
          (CompleteErdosSpace.replacePrefix N x
            (CompleteErdosInfinity.punctureRecover ⟨w, hwp⟩)) := by
        simp [prefixCone, hwp]
      rw [hcone_p, hcone_w, CompleteErdosInfinity.dist_ofErdos_point]
      let u := CompleteErdosInfinity.punctureRecover ⟨w, hwp⟩
      have hwu : CompleteErdosInfinity.ofErdos u = w :=
        CompleteErdosInfinity.ofErdos_punctureRecover ⟨w, hwp⟩
      have hdist_w : dist w CompleteErdosInfinity.point = (1 + ‖u.val‖)⁻¹ := by
        rw [← hwu, CompleteErdosInfinity.dist_ofErdos_point]
      rw [hdist_w] at hw
      have hu_pos : 0 < 1 + ‖u.val‖ := by positivity
      have hlt : 1 + R < 1 + ‖u.val‖ := (inv_lt_inv₀ hu_pos hR).mp hw
      have hrep := CompleteErdosSpace.norm_le_replacePrefix N x u
      have hnorm : ε⁻¹ < ‖(CompleteErdosSpace.replacePrefix N x u).val‖ := by
        dsimp [R] at hlt
        linarith
      have hpos1 : 0 < 1 + ‖(CompleteErdosSpace.replacePrefix N x u).val‖ := by positivity
      have hinv : (1 + ‖(CompleteErdosSpace.replacePrefix N x u).val‖)⁻¹ < (ε⁻¹)⁻¹ :=
        (inv_lt_inv₀ hpos1 (inv_pos.mpr hε)).mpr (by linarith)
      simpa using hinv
  · let U : Set CompleteErdosInfinity := {CompleteErdosInfinity.point}ᶜ
    have hU : IsOpen U := isClosed_singleton.isOpen_compl
    have hzU : z ∈ U := hz
    let g : U → CompleteErdosInfinity := fun w ↦
      CompleteErdosInfinity.ofErdos
        (CompleteErdosSpace.replacePrefix N x (CompleteErdosInfinity.punctureRecover w))
    have hg : Continuous g :=
      CompleteErdosInfinity.continuous_ofErdos.comp
        ((CompleteErdosSpace.continuous_replacePrefix N x).comp
          CompleteErdosInfinity.continuous_punctureRecover)
    have hcon_on : ContinuousOn (prefixCone N x) U := by
      rw [continuousOn_iff_continuous_domRestrict]
      have heq : U.domRestrict (prefixCone N x) = g := by
        funext ⟨w, hw⟩
        have hwp : w ≠ CompleteErdosInfinity.point := hw
        simp only [Set.domRestrict, prefixCone, g, hwp, ↓reduceDIte]
        rfl
      rw [heq]
      exact hg
    exact hcon_on.continuousAt (hU.mem_nhds hzU)

private theorem eq_q_of_prefix_disjoint {f : CompleteErdosInfinity → CompleteErdosInfinity}
    (hf : Continuous f) (hq : f CompleteErdosInfinity.point ≠ CompleteErdosInfinity.point)
    {x : CompleteErdosSpace} {N : ℕ}
    (hdisj : ∀ y : CompleteErdosSpace, (∀ i < N, y.val i = x.val i) →
      f (CompleteErdosInfinity.ofErdos y) ≠ CompleteErdosInfinity.point) :
    f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := by
  have hcone_cont : Continuous (prefixCone N x) := prefixCone_continuous N x
  have hsub : range (f ∘ prefixCone N x) ⊆
      ({CompleteErdosInfinity.point}ᶜ : Set CompleteErdosInfinity) := by
    rintro _ ⟨z, rfl⟩
    by_cases hz : z = CompleteErdosInfinity.point
    · subst hz
      simpa [prefixCone] using hq
    · simp only [Function.comp_apply, prefixCone, hz, ↓reduceDIte, mem_compl_iff,
        mem_singleton_iff]
      apply hdisj
      intro i hi
      change (CompleteErdosSpace.truncate N x).val i +
          (CompleteErdosInfinity.punctureRecover ⟨z, hz⟩).val i -
          (CompleteErdosSpace.truncate N (CompleteErdosInfinity.punctureRecover ⟨z, hz⟩)).val i =
        x.val i
      rw [CompleteErdosSpace.truncate_apply, CompleteErdosSpace.truncate_apply]
      simp [hi]
  have hpre : IsPreconnected (range (f ∘ prefixCone N x)) :=
    isPreconnected_range (hf.comp hcone_cont)
  have hsing : (range (f ∘ prefixCone N x)).Subsingleton :=
    CompleteErdosInfinity.isTotallyDisconnected_compl_point _ hsub hpre
  have hmem_x : f (CompleteErdosInfinity.ofErdos x) ∈ range (f ∘ prefixCone N x) := by
    refine ⟨CompleteErdosInfinity.ofErdos x, ?_⟩
    simp only [Function.comp_apply, prefixCone, CompleteErdosInfinity.ofErdos_ne_point, ↓reduceDIte]
    congr 1
    have hrec : CompleteErdosInfinity.punctureRecover
        ⟨CompleteErdosInfinity.ofErdos x, CompleteErdosInfinity.ofErdos_ne_point x⟩ = x := by
      apply CompleteErdosInfinity.ofErdos_injective
      exact CompleteErdosInfinity.ofErdos_punctureRecover _
    rw [hrec]
    congr 1
    apply Subtype.ext
    apply lp.ext
    funext i
    change (CompleteErdosSpace.truncate N x).val i + x.val i -
        (CompleteErdosSpace.truncate N x).val i = x.val i
    ring
  have hmem_p : f CompleteErdosInfinity.point ∈ range (f ∘ prefixCone N x) :=
    ⟨CompleteErdosInfinity.point, by simp [prefixCone]⟩
  exact hsing hmem_x hmem_p

private def prefixSet (F : Set CompleteErdosSpace) (a : CompleteErdosSpace) (N : ℕ) :
    Set CompleteErdosSpace :=
  {y ∈ F | ∀ i < N, y.val i = a.val i}

private def maxSq (F : Set CompleteErdosSpace) (a : CompleteErdosSpace) (N : ℕ) : ℝ :=
  sSup ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F a N)

private theorem bddAbove_sq_of_bounded {F : Set CompleteErdosSpace} {R : ℝ}
    (hR : ∀ y ∈ F, ‖y.val‖ ≤ R) (a : CompleteErdosSpace) (N : ℕ) :
    BddAbove ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F a N) := by
  refine ⟨R ^ 2, ?_⟩
  rintro _ ⟨y, ⟨hyF, _⟩, rfl⟩
  exact sq_le_sq' (by linarith [norm_nonneg y.val, hR y hyF]) (hR y hyF)

private theorem sq_le_maxSq {F : Set CompleteErdosSpace} {R : ℝ}
    (hR : ∀ y ∈ F, ‖y.val‖ ≤ R) {a y : CompleteErdosSpace} {N : ℕ}
    (hy : y ∈ prefixSet F a N) :
    ‖y.val‖ ^ 2 ≤ maxSq F a N :=
  le_csSup (bddAbove_sq_of_bounded hR a N) ⟨y, hy, rfl⟩

private structure GreedyState (F : Set CompleteErdosSpace) (j : ℕ) where
  pt : CompleteErdosSpace
  cut : ℕ
  memF : pt ∈ F
  prevPt : CompleteErdosSpace
  prevCut : ℕ
  inPrev : pt ∈ prefixSet F prevPt prevCut
  nearMax : maxSq F prevPt prevCut - (1 / 4 : ℝ) ^ j < ‖pt.val‖ ^ 2

private theorem exists_greedy_step {F : Set CompleteErdosSpace}
    {j : ℕ} (s : GreedyState F j) :
    ∃ s' : GreedyState F (j + 1),
      s.cut < s'.cut ∧
      s'.prevPt = s.pt ∧
      s'.prevCut = s'.cut ∧
      ‖s.pt.val - (CompleteErdosSpace.truncate s'.cut s.pt).val‖ < (1 / 2 : ℝ) ^ (j + 1) := by
  have hrad : (0 : ℝ) < (1 / 2 : ℝ) ^ (j + 1) := by positivity
  have htend := CompleteErdosSpace.tendsto_truncate s.pt
  rw [Metric.tendsto_atTop] at htend
  obtain ⟨N₀, hN₀⟩ := htend ((1 / 2 : ℝ) ^ (j + 1)) hrad
  let N : ℕ := max N₀ (s.cut + 1)
  have hN_gt : s.cut < N := by dsimp [N]; omega
  have htail : ‖s.pt.val - (CompleteErdosSpace.truncate N s.pt).val‖ < (1 / 2 : ℝ) ^ (j + 1) := by
    have hd := hN₀ N (le_max_left _ _)
    change dist (CompleteErdosSpace.truncate N s.pt).val s.pt.val < _ at hd
    rw [dist_comm, dist_eq_norm] at hd
    exact hd
  have hne : ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F s.pt N).Nonempty :=
    ⟨‖s.pt.val‖ ^ 2, s.pt, ⟨s.memF, fun _ _ ↦ rfl⟩, rfl⟩
  have hgap : (0 : ℝ) < (1 / 4 : ℝ) ^ (j + 1) := by positivity
  obtain ⟨_, ⟨y, hy, rfl⟩, hy_gt⟩ :=
    exists_lt_of_lt_csSup hne (sub_lt_self (maxSq F s.pt N) hgap)
  exact ⟨⟨y, N, hy.1, s.pt, N, hy, hy_gt⟩, hN_gt, rfl, rfl, htail⟩

private theorem greedy_step_dist {F : Set CompleteErdosSpace} {R : ℝ}
    (hR : ∀ y ∈ F, ‖y.val‖ ≤ R) (seq : ∀ j, GreedyState F j)
    (hstep : ∀ j,
      (seq j).cut < (seq (j + 1)).cut ∧
      (seq (j + 1)).prevPt = (seq j).pt ∧
      (seq (j + 1)).prevCut = (seq (j + 1)).cut ∧
      ‖(seq j).pt.val - (CompleteErdosSpace.truncate (seq (j + 1)).cut (seq j).pt).val‖ <
        (1 / 2 : ℝ) ^ (j + 1))
    (hcut0 : (seq 0).prevCut = 0) (j : ℕ) :
    dist (seq j).pt (seq (j + 1)).pt ≤ 3 * (1 / 2 : ℝ) ^ j := by
  have hprev_le : ‖(seq (j + 1)).pt.val‖ ^ 2 ≤ maxSq F (seq j).prevPt (seq j).prevCut := by
    apply sq_le_maxSq hR
    refine ⟨(seq (j + 1)).memF, fun i hi ↦ ?_⟩
    have h1 : (seq (j + 1)).pt ∈ prefixSet F (seq j).pt (seq (j + 1)).cut := by
      have h := (seq (j + 1)).inPrev
      rwa [(hstep j).2.1, (hstep j).2.2.1] at h
    have hi' : i < (seq (j + 1)).cut := by
      cases j with
      | zero => rw [hcut0] at hi; exact (Nat.not_lt_zero i hi).elim
      | succ k =>
        have hpc := (hstep k).2.2.1
        have hlt := (hstep (k + 1)).1
        omega
    exact (h1.2 i hi').trans ((seq j).inPrev.2 i hi)
  let N := (seq (j + 1)).cut
  have htr : CompleteErdosSpace.truncate N (seq (j + 1)).pt =
      CompleteErdosSpace.truncate N (seq j).pt := by
    apply truncate_eq_of_eq_prefix
    have h := (seq (j + 1)).inPrev
    rw [(hstep j).2.1, (hstep j).2.2.1] at h
    exact h.2
  have hsq1 := sq_norm_eq_add_tail N (seq (j + 1)).pt
  have hsq2 := sq_norm_eq_add_tail N (seq j).pt
  rw [htr] at hsq1
  have hlt_sq : ‖(seq (j + 1)).pt.val‖ ^ 2 < ‖(seq j).pt.val‖ ^ 2 + (1 / 4 : ℝ) ^ j := by
    linarith [hprev_le, (seq j).nearMax]
  have htail_j : ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ <
      (1 / 2 : ℝ) ^ (j + 1) := (hstep j).2.2.2
  have htail_j_sq : ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2 <
      (1 / 4 : ℝ) ^ (j + 1) := by
    have hnn := norm_nonneg ((seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val)
    calc ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2
        < ((1 / 2 : ℝ) ^ (j + 1)) ^ 2 := by nlinarith
      _ = (1 / 4 : ℝ) ^ (j + 1) := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  have htail_succ_sq :
      ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2 <
        (2 * (1 / 2 : ℝ) ^ j) ^ 2 := by
    have h1 : ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2 <
        (1 / 4 : ℝ) ^ (j + 1) + (1 / 4 : ℝ) ^ j := by linarith
    have h2 : (1 / 4 : ℝ) ^ (j + 1) ≤ (1 / 4 : ℝ) ^ j :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ j)
    have h3 : (2 * (1 / 2 : ℝ) ^ j) ^ 2 = 4 * (1 / 4 : ℝ) ^ j := by
      rw [mul_pow, ← pow_mul, mul_comm j 2, pow_mul]; norm_num
    have h4 : (0 : ℝ) < (1 / 4 : ℝ) ^ j := by positivity
    linarith
  have htail_succ :
      ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ <
        2 * (1 / 2 : ℝ) ^ j := by
    have hnn :=
      norm_nonneg ((seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val)
    have hp : (0 : ℝ) < 2 * (1 / 2 : ℝ) ^ j := by positivity
    nlinarith
  have htri : dist (seq j).pt (seq (j + 1)).pt ≤
      ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ +
      ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ := by
    change dist (seq j).pt.val (seq (j + 1)).pt.val ≤ _
    rw [dist_eq_norm]
    have heq : (seq j).pt.val - (seq (j + 1)).pt.val =
        ((seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val) -
        ((seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val) := by abel
    rw [heq]
    exact norm_sub_le _ _
  have hhalf : (1 / 2 : ℝ) ^ (j + 1) ≤ (1 / 2 : ℝ) ^ j :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ j)
  linarith

private theorem no_closed_bounded_avoiding_prefix {F : Set CompleteErdosSpace}
    (hFclosed : IsClosed F) (hFne : F.Nonempty) {R : ℝ} (hR : ∀ y ∈ F, ‖y.val‖ ≤ R)
    (havoid : Disjoint F (closure {x : CompleteErdosSpace | ∃ N, prefixSet F x N = ∅})) :
    False := by
  let U : Set CompleteErdosSpace := {x : CompleteErdosSpace | ∃ N, prefixSet F x N = ∅}
  obtain ⟨x₀, hx₀⟩ := hFne
  have hne0 : ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F x₀ 0).Nonempty :=
    ⟨‖x₀.val‖ ^ 2, x₀, ⟨hx₀, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩, rfl⟩
  obtain ⟨_, ⟨a₀, ha₀, rfl⟩, ha₀_gt⟩ :=
    exists_lt_of_lt_csSup hne0 (sub_lt_self (maxSq F x₀ 0) (by norm_num : (0 : ℝ) < 1))
  let s₀ : GreedyState F 0 :=
    ⟨a₀, 0, ha₀.1, x₀, 0, ha₀, by simpa using ha₀_gt⟩
  let step : ∀ j, GreedyState F j → GreedyState F (j + 1) :=
    fun _ s ↦ Classical.choose (exists_greedy_step s)
  let seq : ∀ j, GreedyState F j := Nat.rec s₀ step
  have hstep : ∀ j,
      (seq j).cut < (seq (j + 1)).cut ∧
      (seq (j + 1)).prevPt = (seq j).pt ∧
      (seq (j + 1)).prevCut = (seq (j + 1)).cut ∧
      ‖(seq j).pt.val - (CompleteErdosSpace.truncate (seq (j + 1)).cut (seq j).pt).val‖ <
        (1 / 2 : ℝ) ^ (j + 1) := fun j ↦
    Classical.choose_spec (exists_greedy_step (seq j))
  have hcauchy : CauchySeq (fun j ↦ (seq j).pt) :=
    cauchySeq_of_le_geometric (1 / 2) 3 (by norm_num) (greedy_step_dist hR seq hstep rfl)
  obtain ⟨a_inf, hlim⟩ := cauchySeq_tendsto_of_complete hcauchy
  have ha_inf_F : a_inf ∈ F :=
    hFclosed.mem_of_tendsto hlim (Eventually.of_forall fun j ↦ (seq j).memF)
  have hnot_cl : a_inf ∉ closure U := Set.disjoint_left.mp havoid ha_inf_F
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isClosed_closure.isOpen_compl a_inf hnot_cl
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (by linarith : (0 : ℝ) < ε / 4)
    (by norm_num : (1 / 2 : ℝ) < 1)
  rw [Metric.tendsto_atTop] at hlim
  obtain ⟨J₀, hJ₀⟩ := hlim (ε / 4) (by linarith)
  let j : ℕ := max J₀ (k + 2)
  have hj_lim : dist (seq j).pt a_inf < ε / 4 := hJ₀ j (le_max_left _ _)
  let L : ℕ := (seq (j + 1)).cut
  have htail_j : ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ <
      (1 / 2 : ℝ) ^ (j + 1) := (hstep j).2.2.2
  have h4j_strict : (1 / 4 : ℝ) ^ j < (1 / 4 : ℝ) * (1 / 4 : ℝ) ^ k := by
    have hk2 : k + 2 ≤ j := le_max_right _ _
    have hle := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
      (by norm_num : (1 / 4 : ℝ) ≤ 1) hk2
    have hpow : (1 / 4 : ℝ) ^ (k + 2) = (1 / 16 : ℝ) * (1 / 4 : ℝ) ^ k := by
      rw [pow_add]; ring
    have hpos4k : (0 : ℝ) < (1 / 4 : ℝ) ^ k := by positivity
    linarith
  have htail_sq : ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 <
      (1 / 4 : ℝ) * (1 / 4 : ℝ) ^ k := by
    have hnn := norm_nonneg ((seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val)
    have h1 : ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 <
        (1 / 4 : ℝ) ^ (j + 1) := by
      calc ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2
          < ((1 / 2 : ℝ) ^ (j + 1)) ^ 2 := by nlinarith
        _ = (1 / 4 : ℝ) ^ (j + 1) := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    have h2 : (1 / 4 : ℝ) ^ (j + 1) ≤ (1 / 4 : ℝ) ^ j :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ j)
    linarith
  have haL_nonneg : 0 ≤ (seq j).pt.val L := by
    rcases (seq j).pt.property L with h | ⟨m, hm⟩
    · linarith
    · rw [← hm]; positivity
  have haL_le : (seq j).pt.val L ≤ (1 / 2 : ℝ) ^ k := by
    have hterm : ((seq j).pt.val L) ^ 2 ≤
        ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 := by
      rw [sq_norm_eq_tsum]
      have hL : (((seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val) L) ^ 2 =
          ((seq j).pt.val L) ^ 2 := by
        change ((seq j).pt.val L - (CompleteErdosSpace.truncate L (seq j).pt).val L) ^ 2 = _
        rw [CompleteErdosSpace.truncate_apply]
        simp
      rw [← hL]
      exact (summable_sq _).le_tsum L (fun i _ ↦ sq_nonneg _)
    have hsq_lt : ((seq j).pt.val L) ^ 2 < ((1 / 2 : ℝ) ^ k) ^ 2 := by
      have hpow : ((1 / 2 : ℝ) ^ k) ^ 2 = (1 / 4 : ℝ) ^ k := by
        rw [← pow_mul, mul_comm, pow_mul]; norm_num
      have hpos4k : (0 : ℝ) < (1 / 4 : ℝ) ^ k := by positivity
      linarith
    have hpos2k : (0 : ℝ) < (1 / 2 : ℝ) ^ k := by positivity
    nlinarith
  let x : CompleteErdosSpace :=
    ⟨(seq j).pt.val + lp.single 2 L ((1 / 2 : ℝ) ^ k - (seq j).pt.val L), fun i ↦ by
      by_cases hi : i = L
      · subst hi
        simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same,
          add_sub_cancel]
        exact Or.inr ⟨k, rfl⟩
      · simpa [lp.single_apply, hi] using (seq j).pt.property i⟩
  have hdist_x : dist x (seq j).pt < ε / 4 := by
    change dist x.val (seq j).pt.val < ε / 4
    rw [dist_eq_norm]
    have hsub : x.val - (seq j).pt.val = lp.single 2 L ((1 / 2 : ℝ) ^ k - (seq j).pt.val L) := by
      dsimp [x]; abel
    rw [hsub, lp.norm_single (by norm_num), Real.norm_eq_abs, abs_of_nonneg (by linarith)]
    linarith
  have hx_notU : x ∉ U := by
    intro hxU
    have hx_ball : dist x a_inf < ε := lt_of_le_of_lt (dist_triangle x (seq j).pt a_inf)
      (by linarith)
    exact hball hx_ball (subset_closure hxU)
  obtain ⟨y, hy⟩ : (prefixSet F x (L + 1)).Nonempty :=
    Set.ne_empty_iff_nonempty.mp fun hempty ↦ hx_notU ⟨L + 1, hempty⟩
  have hy_prev : y ∈ prefixSet F (seq j).prevPt (seq j).prevCut := by
    refine ⟨hy.1, fun i hi ↦ ?_⟩
    have hj_ne : j ≠ 0 := by dsimp [j]; omega
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hj_ne
    have hpc : (seq j).prevCut = (seq j).cut := by rw [hm]; exact (hstep m).2.2.1
    have hlt : (seq j).cut < L := (hstep j).1
    have hiL : i < L := by omega
    have h1 : y.val i = x.val i := hy.2 i (by omega)
    have h2 : x.val i = (seq j).pt.val i := by
      have hne : i ≠ L := by omega
      change (seq j).pt.val i + lp.single (E := fun _ : ℕ ↦ ℝ) 2 L _ i = _
      simp [lp.single_apply, hne]
    exact h1.trans (h2.trans ((seq j).inPrev.2 i hi))
  have hy_le : ‖y.val‖ ^ 2 ≤ maxSq F (seq j).prevPt (seq j).prevCut :=
    sq_le_maxSq hR hy_prev
  have hy_ge : ‖(CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 + (1 / 4 : ℝ) ^ k ≤
      ‖y.val‖ ^ 2 := by
    rw [sq_norm_truncate, sq_norm_eq_tsum y.val]
    have hsum_le : ∑ i ∈ Finset.range (L + 1), (y.val i) ^ 2 ≤ ∑' i, (y.val i) ^ 2 :=
      (summable_sq y.val).sum_le_tsum (Finset.range (L + 1)) (fun i _ ↦ sq_nonneg _)
    rw [Finset.sum_range_succ] at hsum_le
    have hpref_sum : ∑ i ∈ Finset.range L, (y.val i) ^ 2 =
        ∑ i ∈ Finset.range L, ((seq j).pt.val i) ^ 2 := by
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      have hiL : i < L := Finset.mem_range.mp hi
      have h1 : y.val i = x.val i := hy.2 i (by omega)
      have h2 : x.val i = (seq j).pt.val i := by
        have hne : i ≠ L := by omega
        change (seq j).pt.val i + lp.single (E := fun _ : ℕ ↦ ℝ) 2 L _ i = _
        simp [lp.single_apply, hne]
      rw [h1, h2]
    have hyL : (y.val L) ^ 2 = (1 / 4 : ℝ) ^ k := by
      have h1 : y.val L = x.val L := hy.2 L (Nat.lt_succ_self L)
      have h2 : x.val L = (1 / 2 : ℝ) ^ k := by
        change (seq j).pt.val L + lp.single (E := fun _ : ℕ ↦ ℝ) 2 L _ L = _
        simp [lp.single_apply]
      rw [h1, h2, ← pow_mul, mul_comm, pow_mul]; norm_num
    linarith
  have hsq_j := sq_norm_eq_add_tail L (seq j).pt
  have hpos4k : (0 : ℝ) < (1 / 4 : ℝ) ^ k := by positivity
  linarith [(seq j).nearMax]

/-- `CompleteErdosInfinity` has the fixed-point property. -/
theorem completeErdosInfinity_fixedPointProperty : FixedPointProperty CompleteErdosInfinity := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hnofix
  push Not at hnofix
  have hq : f CompleteErdosInfinity.point ≠ CompleteErdosInfinity.point :=
    hnofix CompleteErdosInfinity.point
  let F : Set CompleteErdosSpace :=
    (f ∘ CompleteErdosInfinity.ofErdos) ⁻¹' {CompleteErdosInfinity.point}
  have hFclosed : IsClosed F :=
    isClosed_singleton.preimage (hf.comp CompleteErdosInfinity.continuous_ofErdos)
  have hFne : F.Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    have hsub : range f ⊆ ({CompleteErdosInfinity.point}ᶜ : Set CompleteErdosInfinity) := by
      rintro _ ⟨z, rfl⟩
      rcases CompleteErdosInfinity.eq_point_or_mem_range z with rfl | ⟨x, rfl⟩
      · exact hq
      · intro hfx
        have hxF : x ∈ F := hfx
        rw [hempty] at hxF
        exact hxF
    have hsing : (range f).Subsingleton :=
      CompleteErdosInfinity.isTotallyDisconnected_compl_point _ hsub (isPreconnected_range hf)
    have heq : f (f CompleteErdosInfinity.point) = f CompleteErdosInfinity.point :=
      hsing ⟨f CompleteErdosInfinity.point, rfl⟩ ⟨CompleteErdosInfinity.point, rfl⟩
    exact hnofix (f CompleteErdosInfinity.point) heq
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp
    ((isClosed_singleton.isOpen_compl).preimage hf) CompleteErdosInfinity.point hq
  have hR : ∀ y ∈ F, ‖y.val‖ ≤ r⁻¹ := by
    intro y hy
    by_contra hgt
    push Not at hgt
    have hd : dist (CompleteErdosInfinity.ofErdos y) CompleteErdosInfinity.point < r := by
      rw [CompleteErdosInfinity.dist_ofErdos_point]
      have hpos : 0 < 1 + ‖y.val‖ := by positivity
      have hinv : (1 + ‖y.val‖)⁻¹ < (r⁻¹)⁻¹ :=
        (inv_lt_inv₀ hpos (inv_pos.mpr hr)).mpr (by linarith)
      simpa using hinv
    exact hball hd hy
  let U : Set CompleteErdosSpace := {x : CompleteErdosSpace | ∃ N, prefixSet F x N = ∅}
  have hU_eq : ∀ x ∈ U,
      f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := by
    rintro x ⟨N, hN⟩
    exact eq_q_of_prefix_disjoint hf hq (N := N) fun y hy hfy ↦ by
      have hy_mem : y ∈ prefixSet F x N := ⟨hfy, hy⟩
      rw [hN] at hy_mem
      exact hy_mem
  have hcl_eq : ∀ x ∈ closure U,
      f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := by
    have hcl_sub : closure U ⊆
        (f ∘ CompleteErdosInfinity.ofErdos) ⁻¹' {f CompleteErdosInfinity.point} :=
      closure_minimal hU_eq
        (isClosed_singleton.preimage (hf.comp CompleteErdosInfinity.continuous_ofErdos))
    exact fun x hx ↦ hcl_sub hx
  have havoid : Disjoint F (closure U) := by
    refine Set.disjoint_left.mpr fun x hxF hxcl ↦ ?_
    have h1 : f (CompleteErdosInfinity.ofErdos x) = CompleteErdosInfinity.point := hxF
    have h2 : f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := hcl_eq x hxcl
    exact hq (h2.symm.trans h1)
  exact no_closed_bounded_avoiding_prefix hFclosed hFne hR havoid

/-- `CompleteErdosInfinity` is not path-preconnected. -/
theorem completeErdosInfinity_not_pathPreconnected :
    ¬ PathPreconnectedSpace CompleteErdosInfinity := by
  intro hpath
  let p := CompleteErdosInfinity.point
  let q := CompleteErdosInfinity.ofErdos 0
  have hpq : q ≠ p := CompleteErdosInfinity.ofErdos_ne_point 0
  obtain ⟨γ⟩ := hpath.joined p q
  let K : Set ℝ := {t : ℝ | ∃ ht : t ∈ Icc (0 : ℝ) 1, γ ⟨t, ht⟩ = p}
  have hK_ne : K.Nonempty := ⟨0, ⟨le_rfl, zero_le_one⟩, γ.source⟩
  have hK_bdd : BddAbove K := ⟨1, fun _ ⟨ht, _⟩ ↦ ht.2⟩
  let t₀ : ℝ := sSup K
  have ht₀_ge : 0 ≤ t₀ := le_csSup hK_bdd ⟨⟨le_rfl, zero_le_one⟩, γ.source⟩
  have ht₀_le : t₀ ≤ 1 := csSup_le hK_ne fun _ ⟨ht, _⟩ ↦ ht.2
  have hK_closed : IsClosed K := by
    have hsub : K = ((↑) : unitInterval → ℝ) '' (γ ⁻¹' {p}) := by
      ext t
      simp only [K, mem_ofPred_eq, mem_image, mem_preimage, mem_singleton_iff, Subtype.exists]
      exact ⟨fun ⟨ht, h⟩ ↦ ⟨t, ht, h, rfl⟩, fun ⟨s, hs, h, hst⟩ ↦ hst ▸ ⟨hs, h⟩⟩
    rw [hsub]
    exact ((isClosed_singleton.preimage γ.continuous).isCompact).image continuous_subtypeVal
      |>.isClosed
  have ht₀_K : t₀ ∈ K := hK_closed.csSup_mem hK_ne hK_bdd
  have hγt₀ : γ ⟨t₀, ⟨ht₀_ge, ht₀_le⟩⟩ = p := ht₀_K.2
  have ht₀_lt : t₀ < 1 := lt_of_le_of_ne ht₀_le fun h1 ↦ by
    have : γ ⟨1, ⟨zero_le_one, le_rfl⟩⟩ = p := by
      have heq : (⟨t₀, ⟨ht₀_ge, ht₀_le⟩⟩ : unitInterval) = ⟨1, ⟨zero_le_one, le_rfl⟩⟩ :=
        Subtype.ext h1
      rwa [heq] at hγt₀
    exact hpq (γ.target.symm.trans this)
  let S : Set unitInterval := {u : unitInterval | t₀ < (u : ℝ)}
  have hS_pre : IsPreconnected S := by
    have himg : ((↑) : unitInterval → ℝ) '' S = Ioc t₀ 1 := by
      ext x
      simp only [S, mem_image, mem_ofPred_eq, Subtype.exists, mem_Ioc]
      exact ⟨fun ⟨a, ha, hgt, hax⟩ ↦ hax ▸ ⟨hgt, ha.2⟩,
        fun ⟨hgt, hle⟩ ↦ ⟨x, ⟨by linarith, hle⟩, hgt, rfl⟩⟩
    exact (IsInducing.subtypeVal.isPreconnected_image (s := S)).mp (himg ▸ isPreconnected_Ioc)
  have hγS_sub : γ '' S ⊆ ({p}ᶜ : Set CompleteErdosInfinity) := by
    rintro _ ⟨u, hu, rfl⟩ hup
    have huK : (u : ℝ) ∈ K := ⟨u.property, hup⟩
    exact not_lt_of_ge (le_csSup hK_bdd huK) hu
  have hsing : (γ '' S).Subsingleton :=
    CompleteErdosInfinity.isTotallyDisconnected_compl_point _ hγS_sub
      (hS_pre.image γ γ.continuous.continuousOn)
  have hconst : ∀ u ∈ S, γ u = q := fun u hu ↦ by
    have h1 : γ ⟨1, ⟨zero_le_one, le_rfl⟩⟩ ∈ γ '' S := ⟨⟨1, ⟨zero_le_one, le_rfl⟩⟩, ht₀_lt, rfl⟩
    have h2 : γ u ∈ γ '' S := ⟨u, hu, rfl⟩
    exact (hsing h2 h1).trans γ.target
  have hcl : (⟨t₀, ⟨ht₀_ge, ht₀_le⟩⟩ : unitInterval) ∈ closure S := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    let t' := min 1 (t₀ + ε / 2)
    have ht'_gt : t₀ < t' := lt_min ht₀_lt (by linarith)
    have ht'_mem : t' ∈ Icc (0 : ℝ) 1 := ⟨by linarith, min_le_left _ _⟩
    refine ⟨⟨t', ht'_mem⟩, ht'_gt, ?_⟩
    change |t₀ - t'| < ε
    rw [abs_of_neg (by linarith)]
    have : t' ≤ t₀ + ε / 2 := min_le_right _ _
    linarith
  have hcl_sub : closure S ⊆ γ ⁻¹' {q} :=
    closure_minimal hconst (isClosed_singleton.preimage γ.continuous)
  exact hpq ((hcl_sub hcl).symm.trans hγt₀)

/-- Solution to `TBE-OP-5431`: `CompleteErdosInfinity` is a non-path-connected, biconnected Polish
space with the fixed-point property. -/
theorem solution :
    FrontierMined.PolishSpacesRowMUA3x079NotPathConnectedAndBiconnectedAndFixedPointProperty :=
  ⟨CompleteErdosInfinity, inferInstance, inferInstance, inferInstance,
    completeErdosInfinity_fixedPointProperty, completeErdosInfinity_not_pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5431
