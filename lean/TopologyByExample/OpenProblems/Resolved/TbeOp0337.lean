/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.ChartWalks
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesPseudoArcBase
public import TopologyByExample.Theorems.PseudoArcExtensionSwaps
public import TopologyByExample.Theorems.FibreInterpolation.Matching
public import TopologyByExample.Theorems.EndpointCharts
public import TopologyByExample.Theorems.PolishPathOpen
public import TopologyByExample.Theorems.Banach.HomeomorphismGroup
public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.CompleteBiconnectedPart01
public import TopologyByExample.OpenProblems.Resolved.Hyperspaces
public import TopologyByExample.OpenProblems.Resolved.WhitneyLevels
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Tactic

/-!
# Weak chainability is a Whitney property (TBE-OP-0337)

Every positive Whitney level of a continuum which is a continuous image of a chainable continuum,
below the value of the whole space, is again such an image.

The argument has four steps.

* Every chainable continuum is a continuous image of the pseudo-arc. Maps of a hereditarily
  indecomposable continuum lift approximately through walks on an interval.
* Through each point of the pseudo-arc there are subcontinua whose images have the given Whitney
  value, and these images do not depend on the choice. This gives a continuous map of the pseudo-arc
  into the level.
* Every point of the level is joined to the image of that map by a path obtained from two order
  arcs.
* Bing's homogeneity theorem for pairs of points in different composants and Effros' theorem give
  continuous families of homeomorphisms of the pseudo-arc. An inverse limit of three-fold
  concatenations of blocks then maps onto the level.

The ingredients are classical: R. H. Bing, *Concerning hereditarily indecomposable continua*,
Pacific J. Math. 1 (1951); E. G. Effros, *Transformation groups and C*-algebras*, Ann. of Math. 81
(1965). We also prove here the theorem of Mioduszewski that the pseudo-arc maps continuously
onto every chainable continuum.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0337

open TopologyByExample TopologyByExample.OpenProblems

/-! ### Continuous choice over the Cantor set -/

/-- A family of neighbourhoods on the Cantor set contains all cylinders of one length. -/
private theorem exists_cylinders (U : (ℕ → Bool) → Set (ℕ → Bool)) (hU : ∀ d, U d ∈ 𝓝 d) :
    ∃ N : ℕ, ∀ d : ℕ → Bool, ∃ e, ∀ d' : ℕ → Bool, (∀ i < N, d' i = d i) → d' ∈ U e := by
  have h : ∀ d, ∃ k : ℕ, ∀ d' : ℕ → Bool, (∀ i < k, d' i = d i) → d' ∈ U d := by
    intro d
    obtain ⟨s, ⟨x, n, rfl⟩, hds, hsU⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ Bool)).mem_nhds_iff.1 (hU d)
    exact ⟨n, fun d' hd' ↦ hsU fun i hi ↦ (hd' i hi).trans (hds i hi)⟩
  choose k hk using h
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun d ↦ PiNat.cylinder (E := fun _ : ℕ ↦ Bool) d (k d))
    (fun d ↦ PiNat.isOpen_cylinder _ d (k d))
    (fun d _ ↦ mem_iUnion.2 ⟨d, PiNat.self_mem_cylinder d (k d)⟩)
  refine ⟨F.sup k, fun d ↦ ?_⟩
  obtain ⟨e, he⟩ := mem_iUnion.1 (hF (mem_univ d))
  obtain ⟨heF, hde⟩ := mem_iUnion.1 he
  refine ⟨e, fun d' hd' ↦ hk e d' fun i hi ↦ ?_⟩
  exact (hd' i (hi.trans_le (Finset.le_sup heF))).trans (hde i hi)

/-- Successive approximation with balls gives continuous choices on the Cantor set. -/
private theorem exists_select {M : Type*} [MetricSpace M] [CompleteSpace M]
    (Good : ℕ → (ℕ → Bool) → M → ℝ → Prop)
    (h0 : ∀ d, ∃ x r, 0 < r ∧ r ≤ 1 ∧ Good 0 d x r)
    (hstep : ∀ n d x r, 0 < r → Good n d x r →
      ∃ x' r', 0 < r' ∧ dist x x' + r' ≤ r ∧ r' ≤ r / 2 ∧ Good (n + 1) d x' r')
    (hopen : ∀ n d x r, Good n d x r → ∀ᶠ d' in 𝓝 d, Good n d' x r) :
    ∃ b : (ℕ → Bool) → M, Continuous b ∧
      ∀ d n, ∃ x r, r ≤ (1 / 2) ^ n ∧ Good n d x r ∧ dist x (b d) ≤ r := by
  classical
  let P (n : ℕ) (S : (ℕ → Bool) → M × ℝ) : Prop :=
    (∃ k : ℕ, ∀ d d' : ℕ → Bool, (∀ i < k, d i = d' i) → S d = S d') ∧
      ∀ d, 0 < (S d).2 ∧ (S d).2 ≤ (1 / 2) ^ n ∧ Good n d (S d).1 (S d).2
  have start : ∃ S, P 0 S := by
    choose x r hr hr1 hG using h0
    have hU : ∀ d, {d' | Good 0 d' (x d) (r d)} ∈ 𝓝 d := fun d ↦ hopen 0 d _ _ (hG d)
    obtain ⟨N, hN⟩ := exists_cylinders _ hU
    choose e he using hN
    let can (d : ℕ → Bool) : ℕ → Bool := fun i ↦ if i < N then d i else false
    have hcan : ∀ d, ∀ i < N, d i = can d i := fun d i hi ↦ (ite_eq_left hi).symm
    refine ⟨fun d ↦ (x (e (can d)), r (e (can d))), ⟨N, fun d d' h ↦ ?_⟩, fun d ↦ ?_⟩
    · have : can d = can d' := funext fun i ↦ by
        by_cases hi : i < N
        · simp [can, hi, h i hi]
        · simp [can, hi]
      simp only [this]
    · exact ⟨hr _, by simpa using hr1 _, he (can d) d (hcan d)⟩
  have next : ∀ n S, P n S → ∃ S', P (n + 1) S' ∧
      ∀ d, dist (S d).1 (S' d).1 + (S' d).2 ≤ (S d).2 := by
    rintro n S ⟨⟨k, hk⟩, hS⟩
    choose x r hr hdist hhalf hG using fun d ↦ hstep n d _ _ (hS d).1 (hS d).2.2
    have hU : ∀ d, {d' | S d' = S d ∧ Good (n + 1) d' (x d) (r d)} ∈ 𝓝 d := by
      intro d
      refine Filter.Eventually.and ?_ (hopen _ d _ _ (hG d))
      refine Filter.mem_of_superset
        ((PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) d k).mem_nhds (PiNat.self_mem_cylinder d k))
        fun d' hd' ↦ hk d' d hd'
    obtain ⟨N, hN⟩ := exists_cylinders _ hU
    choose e he using hN
    let can (d : ℕ → Bool) : ℕ → Bool := fun i ↦ if i < N then d i else false
    have hcan : ∀ d, ∀ i < N, d i = can d i := fun d i hi ↦ (ite_eq_left hi).symm
    have hmem := fun d ↦ he (can d) d (hcan d)
    refine ⟨fun d ↦ (x (e (can d)), r (e (can d))), ⟨⟨N, fun d d' h ↦ ?_⟩, fun d ↦ ?_⟩, fun d ↦ ?_⟩
    · have : can d = can d' := funext fun i ↦ by
        by_cases hi : i < N
        · simp [can, hi, h i hi]
        · simp [can, hi]
      simp only [this]
    · refine ⟨hr _, ?_, (hmem d).2⟩
      have h1 := hhalf (e (can d))
      have h2 := (hS (e (can d))).2.1
      rw [pow_succ]
      linarith
    · rw [(hmem d).1]
      exact hdist _
  choose S0 hS0 using start
  choose nxt hnxt hnd using next
  let T : ∀ n, {S // P n S} := fun n ↦
    Nat.rec (motive := fun n ↦ {S // P n S}) ⟨S0, hS0⟩
      (fun n S ↦ ⟨nxt n S.val S.property, hnxt n S.val S.property⟩) n
  let x (n : ℕ) (d : ℕ → Bool) : M := ((T n).val d).1
  let r (n : ℕ) (d : ℕ → Bool) : ℝ := ((T n).val d).2
  have hr : ∀ n d, 0 < r n d ∧ r n d ≤ (1 / 2) ^ n ∧ Good n d (x n d) (r n d) :=
    fun n d ↦ (T n).property.2 d
  have hxr : ∀ n d, dist (x n d) (x (n + 1) d) + r (n + 1) d ≤ r n d := fun n d ↦
    hnd n (T n).val (T n).property d
  have hchain : ∀ d n m, n ≤ m → dist (x n d) (x m d) + r m d ≤ r n d := by
    intro d n m hnm
    induction m, hnm using Nat.le_induction with
    | base => simp
    | succ m _ ih => linarith [dist_triangle (x n d) (x m d) (x (m + 1) d), hxr m d]
  have hcau : ∀ d, CauchySeq fun n ↦ x n d := fun d ↦ by
    refine cauchySeq_of_le_geometric (1 / 2) 1 (by norm_num) fun n ↦ ?_
    rw [one_mul]
    linarith [hxr n d, (hr (n + 1) d).1, (hr n d).2.1]
  choose b hb using fun d ↦ cauchySeq_tendsto_of_complete (hcau d)
  have hbx : ∀ d n, dist (x n d) (b d) ≤ r n d := fun d n ↦ by
    refine le_of_tendsto (tendsto_const_nhds.dist (hb d)) ?_
    filter_upwards [eventually_ge_atTop n] with m hm
    linarith [hchain d n m hm, (hr m d).1]
  refine ⟨b, ?_, fun d n ↦ ⟨x n d, r n d, (hr n d).2.1, (hr n d).2.2, hbx d n⟩⟩
  have huni : TendstoUniformly x b atTop := by
    refine Metric.tendstoUniformly_iff.2 fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
    filter_upwards [eventually_ge_atTop n] with m hm d
    rw [dist_comm]
    refine (hbx d m).trans_lt ((hr m d).2.1.trans_lt (lt_of_le_of_lt ?_ hn))
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) hm
  refine huni.continuous (Frequently.of_forall fun n ↦ ?_)
  obtain ⟨k, hk⟩ := (T n).property.1
  refine continuous_iff_continuousAt.2 fun d ↦ ?_
  refine ContinuousAt.congr (f := fun _ ↦ x n d) continuousAt_const ?_
  filter_upwards [(PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) d k).mem_nhds
    (PiNat.self_mem_cylinder d k)] with d' hd'
  exact congrArg Prod.fst (hk d d' fun i hi ↦ (hd' i hi).symm)

/-! ### Chainable continua are images of the pseudo-arc -/

open OpenProblems.Resolved.Walks in
/-- A stage of the walk representation of a chainable continuum. -/
private structure Level (Y : Type) [TopologicalSpace Y] where
  u : Y → ℝ
  cont : Continuous u
  mem : ∀ y, u y ∈ Icc (0 : ℝ) 1
  surj : ∀ t ∈ Icc (0 : ℝ) 1, ∃ y, u y = t
  N : ℕ
  a : ℕ
  c : ℕ
  ha : 1 ≤ a
  hc : 1 ≤ c
  hN : a + c + 1 ≤ N

private def Level.Fine {Y : Type} [MetricSpace Y] (L : Level Y) (ε : ℝ) : Prop :=
  ∀ y y', |L.u y - L.u y'| ≤ 4 / L.c → dist y y' ≤ ε

/-- Clamp a real number to the unit interval. -/
private def clamp (t : ℝ) : ℝ := max 0 (min 1 t)

private theorem clamp_mem (t : ℝ) : clamp t ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_clamp : Continuous clamp := by
  unfold clamp
  fun_prop

private theorem clamp_of_mem {t : ℝ} (h : t ∈ Icc (0 : ℝ) 1) : clamp t = t := by
  rw [clamp, min_eq_right h.2, max_eq_right h.1]

private theorem abs_clamp_sub (s t : ℝ) : |clamp s - clamp t| ≤ |s - t| := by
  unfold clamp
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le (by simp) ?_)
  refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le (by simp) le_rfl)

open OpenProblems.Resolved.Walks

variable {Y : Type} [MetricSpace Y] [CompactSpace Y]

private theorem exists_chart_radius
    (hY : ∀ ε : ℝ, 0 < ε → ∃ u : Y → ℝ, Continuous u ∧ (∀ y, u y ∈ Icc (0 : ℝ) 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, ∃ y, u y = t) ∧ ∀ y y', u y = u y' → dist y y' < ε)
    {ε : ℝ} (hε : 0 < ε) : ∃ u : Y → ℝ, Continuous u ∧ (∀ y, u y ∈ Icc (0 : ℝ) 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, ∃ y, u y = t) ∧ ∃ S : ℕ, 4 ≤ S ∧
        ∀ y y', |u y - u y'| ≤ 4 / S → dist y y' < ε := by
  obtain ⟨u, hu, hI, hs, hf⟩ := hY ε hε
  obtain ⟨ρ, hρ, h⟩ := exists_radius hu hf
  obtain ⟨S, hS⟩ := exists_nat_gt (max 4 (4 / ρ))
  have hS4 : 4 ≤ S := by exact_mod_cast ((le_max_left _ _).trans_lt hS).le
  have hS0 : (0 : ℝ) < S := by exact_mod_cast (by omega : 0 < S)
  refine ⟨u, hu, hI, hs, S, hS4, fun y y' hy ↦ h y y' (hy.trans ?_)⟩
  rw [div_le_iff₀ hS0, mul_comm, ← div_le_iff₀ hρ]
  exact ((le_max_right _ _).trans_lt hS).le

/-- The walk through a sample sequence, with constant margins and two ramps. -/
private theorem exists_sample_walk {N a c S : ℕ} (v : ℕ → ℕ) (ha : 1 ≤ a) (hv1 : ∀ i, a ≤ v i)
    (hv2 : ∀ i, v i ≤ a + c) (hvstep : ∀ i < S, v (i + 1) ≤ v i + 1 ∧ v i ≤ v (i + 1) + 1)
    (hN : a + c + 1 ≤ N) :
    ∃ g : ℝ → ℝ, Walk (2 * (v 0 + S + 16 + (N - v S))) (2 * N) g ∧
      (∀ j < v 0 + S + 16 + (N - v S), ∀ t : ℝ, t = 2 * j → g t ≤ 2 * N - 2) ∧
      ∀ j : ℕ, v 0 ≤ j → j ≤ v 0 + S + 16 → g (2 * j) = 2 * v (min (j - (v 0 + 8)) S) := by
  have hw0 : a ≤ v 0 ∧ v 0 ≤ a + c := ⟨hv1 0, hv2 0⟩
  have hwS : a ≤ v S ∧ v S ≤ a + c := ⟨hv1 S, hv2 S⟩
  let w0 := v 0
  let wS := v S
  let m := w0 + S + 16 + (N - wS)
  let w : ℕ → ℕ := fun j ↦ if j < w0 then j else
    if j ≤ w0 + S + 16 then v (min (j - (w0 + 8)) S) else wS + (j - (w0 + S + 16))
  have hw_lo : ∀ j < w0, w j = j := fun j hj ↦ ite_eq_left hj
  have hw_mid : ∀ j, w0 ≤ j → j ≤ w0 + S + 16 → w j = v (min (j - (w0 + 8)) S) := by
    intro j h1 h2
    simp only [w, ite_eq_right (not_lt.2 h1), ite_eq_left h2]
  have hw_hi : ∀ j, w0 + S + 16 ≤ j → w j = wS + (j - (w0 + S + 16)) := by
    intro j h1
    rcases h1.eq_or_lt with h | h
    · rw [hw_mid j (by omega) h.ge, ← h, show w0 + S + 16 - (w0 + 8) = S + 8 by omega,
        min_eq_right (by omega), Nat.sub_self]
      rfl
    · simp only [w, ite_eq_right (show ¬ j < w0 by omega),
        ite_eq_right (show ¬ j ≤ w0 + S + 16 by omega)]
  have hstep : ∀ j < m, w (j + 1) ≤ w j + 1 ∧ w j ≤ w (j + 1) + 1 := by
    intro j hj
    by_cases h1 : j + 1 < w0
    · rw [hw_lo _ h1, hw_lo _ (by omega)]
      omega
    by_cases h2 : j + 1 = w0
    · rw [hw_lo j (by omega), hw_mid (j + 1) (by omega) (by omega),
        show j + 1 - (w0 + 8) = 0 by omega, Nat.zero_min]
      change w0 ≤ j + 1 ∧ j ≤ w0 + 1
      omega
    by_cases h3 : j + 1 ≤ w0 + S + 16
    · rw [hw_mid j (by omega) (by omega), hw_mid (j + 1) (by omega) h3]
      by_cases h4 : w0 + 8 ≤ j ∧ j < w0 + 8 + S
      · rw [min_eq_left (show j - (w0 + 8) ≤ S by omega),
          min_eq_left (show j + 1 - (w0 + 8) ≤ S by omega),
          show j + 1 - (w0 + 8) = j - (w0 + 8) + 1 by omega]
        exact hvstep _ (by omega)
      · have : min (j + 1 - (w0 + 8)) S = min (j - (w0 + 8)) S := by omega
        rw [this]
        omega
    · rw [hw_hi j (by omega), hw_hi (j + 1) (by omega)]
      omega
  have hm2 : 2 ≤ m := by omega
  have hw00 : w 0 = 0 := hw_lo 0 (by omega)
  have hwm : w m = N := by
    rw [hw_hi m (by omega)]
    omega
  have hpos : ∀ j, 0 < j → j < m → 1 ≤ w j ∧ w j + 1 ≤ N := by
    intro j h1 h2
    by_cases h3 : j < w0
    · rw [hw_lo _ h3]
      omega
    by_cases h4 : j ≤ w0 + S + 16
    · rw [hw_mid j (by omega) h4]
      have := hv1 (min (j - (w0 + 8)) S)
      have := hv2 (min (j - (w0 + 8)) S)
      omega
    · rw [hw_hi j (by omega)]
      omega
  obtain ⟨g, hg, hgw⟩ := exists_walk_double (n := N) hm2 (fun j ↦ (w j : ℤ))
    (by simp [hw00]) (by simp [hwm])
    (fun j hj ↦ by
      have := hstep j hj
      rw [abs_le]
      omega)
    (fun j h1 h2 ↦ by
      have := hpos j h1 h2
      omega)
  have hgw' : ∀ j : ℕ, g (2 * j) = 2 * (w j : ℝ) := fun j ↦ by
    have := hgw j
    exact_mod_cast this
  refine ⟨g, hg, fun j hj t ht ↦ ?_, fun j h1 h2 ↦ ?_⟩
  · rw [ht, hgw']
    have hwj : w j + 1 ≤ N := by
      rcases Nat.eq_zero_or_pos j with rfl | h
      · rw [hw00]
        omega
      · exact (hpos j h hj).2
    have : (w j : ℝ) + 1 ≤ N := by exact_mod_cast hwj
    linarith
  · rw [hgw', hw_mid j h1 h2]

/-- The next chart, and the walk relating it to the previous one. -/
private theorem Level.exists_next
    (hY : ∀ ε : ℝ, 0 < ε → ∃ u : Y → ℝ, Continuous u ∧ (∀ y, u y ∈ Icc (0 : ℝ) 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, ∃ y, u y = t) ∧ ∀ y y', u y = u y' → dist y y' < ε)
    (L : Level Y) {ε : ℝ} (hε : 0 < ε) :
    ∃ (L' : Level Y) (g : ℝ → ℝ), L'.Fine ε ∧ Walk (2 * L'.N) (2 * L.N) g ∧
      (∀ j < L'.N, ∀ t : ℝ, t = 2 * j → g t ≤ 2 * L.N - 2) ∧
      ∀ t y, 2 * (L'.a : ℝ) - 8 ≤ t → t ≤ 2 * L'.a + 2 * L'.c + 8 →
        L'.u y = clamp ((t - 2 * L'.a) / (2 * L'.c)) → |g t - (2 * L.a + 2 * L.c * L.u y)| ≤ 6 := by
  have hc0 : (0 : ℝ) < L.c := by exact_mod_cast L.hc
  obtain ⟨δ, hδ, hδu⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous L.cont) (1 / L.c) (by positivity)
  obtain ⟨u, hu, hI, hs, S, hS4, hS⟩ := exists_chart_radius hY (lt_min hδ hε)
  have hS0 : (0 : ℝ) < S := by exact_mod_cast (by omega : 0 < S)
  have hpts : ∀ i : ℕ, ∃ y, i ≤ S → u y = i / S := by
    intro i
    by_cases hi : i ≤ S
    · obtain ⟨y, hy⟩ := hs (i / S) ⟨by positivity, (div_le_one hS0).2 (by exact_mod_cast hi)⟩
      exact ⟨y, fun _ ↦ hy⟩
    · obtain ⟨y, -⟩ := hs 0 ⟨le_rfl, zero_le_one⟩
      exact ⟨y, fun h ↦ (hi h).elim⟩
  choose yp hyp using hpts
  have hstepu : ∀ y y', |u y - u y'| ≤ 1 / S → |L.c * L.u y - L.c * L.u y'| ≤ 1 := by
    intro y y' h
    have h1 : dist y y' < δ := by
      refine (hS y y' (h.trans ?_)).trans_le (min_le_left _ _)
      gcongr
      norm_num
    have h2 := hδu h1
    rw [Real.dist_eq] at h2
    rw [← mul_sub, abs_mul, abs_of_pos hc0]
    calc (L.c : ℝ) * |L.u y - L.u y'| ≤ L.c * (1 / L.c) := by gcongr
      _ = 1 := by field_simp
  let v : ℕ → ℕ := fun i ↦ L.a + ⌊(L.c : ℝ) * L.u (yp i)⌋₊
  have hcu : ∀ y, 0 ≤ (L.c : ℝ) * L.u y := fun y ↦ mul_nonneg hc0.le (L.mem y).1
  have hv1 : ∀ i, L.a ≤ v i := fun i ↦ Nat.le_add_right _ _
  have hv2 : ∀ i, v i ≤ L.a + L.c := by
    intro i
    have : ⌊(L.c : ℝ) * L.u (yp i)⌋₊ ≤ L.c :=
      Nat.floor_le_of_le (mul_le_of_le_one_right hc0.le (L.mem _).2)
    simp only [v]
    omega
  have hvstep : ∀ i < S, v (i + 1) ≤ v i + 1 ∧ v i ≤ v (i + 1) + 1 := by
    intro i hi
    have h1 : |u (yp (i + 1)) - u (yp i)| ≤ 1 / S := by
      rw [hyp _ hi, hyp _ hi.le, ← sub_div, Nat.cast_add_one, add_sub_cancel_left,
        abs_of_pos (by positivity)]
    have h2 := abs_le.1 (hstepu _ _ h1)
    have key : ∀ p q : ℝ, 0 ≤ q → p ≤ q + 1 → ⌊p⌋₊ ≤ ⌊q⌋₊ + 1 := by
      intro p q hq hpq
      rw [← Nat.floor_add_one hq]
      exact Nat.floor_le_floor hpq
    have h3 := key _ _ (hcu (yp i)) (by linarith [h2.2] :
      (L.c : ℝ) * L.u (yp (i + 1)) ≤ L.c * L.u (yp i) + 1)
    have h4 := key _ _ (hcu (yp (i + 1))) (by linarith [h2.1] :
      (L.c : ℝ) * L.u (yp i) ≤ L.c * L.u (yp (i + 1)) + 1)
    simp only [v]
    omega
  have hLN := L.hN
  have hLa := L.ha
  obtain ⟨g, hg, hglow, hgmid⟩ := exists_sample_walk v hLa hv1 hv2 hvstep hLN
  have hw0 : L.a ≤ v 0 ∧ v 0 ≤ L.a + L.c := ⟨hv1 0, hv2 0⟩
  have hwS : L.a ≤ v S ∧ v S ≤ L.a + L.c := ⟨hv1 S, hv2 S⟩
  let w0 := v 0
  let m := v 0 + S + 16 + (L.N - v S)
  let L' : Level Y :=
    { u := u, cont := hu, mem := hI, surj := hs, N := m, a := w0 + 8, c := S
      ha := by omega
      hc := by omega
      hN := by omega }
  refine ⟨L', g, fun y y' h ↦ ?_, hg, hglow, fun t y ht1 ht2 hy ↦ ?_⟩
  · exact ((hS y y' h).trans_le (min_le_right _ _)).le
  · change 2 * ((w0 + 8 : ℕ) : ℝ) - 8 ≤ t at ht1
    change t ≤ 2 * ((w0 + 8 : ℕ) : ℝ) + 2 * (S : ℝ) + 8 at ht2
    change u y = clamp ((t - 2 * ((w0 + 8 : ℕ) : ℝ)) / (2 * (S : ℝ))) at hy
    push_cast at ht1 ht2 hy
    have hw0' : (0 : ℝ) ≤ w0 := Nat.cast_nonneg _
    have ht0 : 0 ≤ t / 2 := by linarith
    let j := ⌊t / 2⌋₊
    have hj1 : (j : ℝ) ≤ t / 2 := Nat.floor_le ht0
    have hj2 : t / 2 < j + 1 := Nat.lt_floor_add_one _
    have hjlo : w0 + 4 ≤ j := Nat.le_floor (by push_cast; linarith)
    have hjhi : j ≤ w0 + S + 12 := Nat.floor_le_of_le (by push_cast; linarith)
    let i := min (j - (w0 + 8)) S
    have hgj : g (2 * (j : ℝ)) = 2 * (v i : ℝ) := hgmid j (by omega) (by omega)
    have hi : u (yp i) = i / S := hyp i (min_le_right _ _)
    have htm : t ∈ Icc (0 : ℝ) (2 * m : ℕ) := by
      refine ⟨by linarith, ?_⟩
      have : w0 + 8 + S + 8 ≤ m := by omega
      have : (w0 : ℝ) + 8 + S + 8 ≤ m := by exact_mod_cast this
      push_cast
      linarith
    have hjm : ((2 * j : ℕ) : ℝ) ∈ Icc (0 : ℝ) (2 * m : ℕ) := by
      refine ⟨Nat.cast_nonneg _, Nat.cast_le.2 (by omega)⟩
    have h1 := hg.abs_le htm hjm
    push_cast at h1
    rw [hgj] at h1
    have h2 : |t - 2 * (j : ℝ)| ≤ 2 := abs_le.2 ⟨by linarith, by linarith⟩
    have h3 : |u (yp i) - u y| ≤ 1 / S := by
      have hic : (i : ℝ) / S = clamp (((j : ℝ) - (w0 + 8)) / S) := by
        rcases le_total j (w0 + 8) with h | h
        · have hi0 : i = 0 := by
            simp only [i, Nat.sub_eq_zero_of_le h, Nat.zero_min]
          have : (j : ℝ) ≤ w0 + 8 := by exact_mod_cast h
          have hle : ((j : ℝ) - (w0 + 8)) / S ≤ 0 :=
            div_nonpos_of_nonpos_of_nonneg (by linarith) hS0.le
          rw [hi0, clamp, min_eq_right (hle.trans zero_le_one), max_eq_left hle]
          simp
        · have hcast : ((j - (w0 + 8) : ℕ) : ℝ) = (j : ℝ) - (w0 + 8) := by
            rw [Nat.cast_sub h]
            push_cast
            ring
          have h0 : 0 ≤ ((j : ℝ) - (w0 + 8)) / S := by
            rw [← hcast]
            positivity
          rcases le_total (j - (w0 + 8)) S with h' | h'
          · have hle : ((j : ℝ) - (w0 + 8)) / S ≤ 1 := by
              rw [← hcast, div_le_one hS0]
              exact_mod_cast h'
            rw [clamp_of_mem ⟨h0, hle⟩, ← hcast]
            simp only [i, min_eq_left h']
          · have hge : 1 ≤ ((j : ℝ) - (w0 + 8)) / S := by
              rw [← hcast, one_le_div hS0]
              exact_mod_cast h'
            rw [clamp, min_eq_left hge, max_eq_right zero_le_one]
            simp only [i, min_eq_right h', div_self hS0.ne']
      rw [hi, hic, hy]
      refine (abs_clamp_sub _ _).trans ?_
      have : ((j : ℝ) - (w0 + 8)) / S - (t - 2 * (w0 + 8)) / (2 * S) =
          (j - t / 2) / S := by
        field_simp
        ring
      rw [this, abs_div, abs_of_pos hS0]
      gcongr
      exact abs_le.2 ⟨by linarith, by linarith⟩
    have h4 := abs_le.1 (hstepu _ _ h3)
    have h5 : (⌊(L.c : ℝ) * L.u (yp i)⌋₊ : ℝ) ≤ L.c * L.u (yp i) := Nat.floor_le (hcu _)
    have h6 : (L.c : ℝ) * L.u (yp i) < ⌊(L.c : ℝ) * L.u (yp i)⌋₊ + 1 := Nat.lt_floor_add_one _
    have h7 : (v i : ℝ) = L.a + ⌊(L.c : ℝ) * L.u (yp i)⌋₊ := by simp [v]
    have h8 := abs_le.1 (h1.trans h2)
    rw [abs_le]
    constructor <;> linarith [h4.1, h4.2, h8.1, h8.2]

/-- A map of a continuum takes every closed interval between two values onto the image of a
subcontinuum. -/
private theorem exists_subcontinuum_image {Z : Type*} [TopologicalSpace Z] [CompactSpace Z]
    [T2Space Z] [PreconnectedSpace Z] {f : Z → ℝ} (hf : Continuous f) {α β : ℝ} (hαβ : α < β)
    {x y : Z} (hx : f x ≤ α) (hy : β ≤ f y) :
    ∃ K : Set Z, IsCompact K ∧ IsConnected K ∧ f '' K = Icc α β := by
  let A : Set Z := f ⁻¹' Icc α β
  have hA : IsClosed A := isClosed_Icc.preimage hf
  have hex : ∃ K ⊆ A, IsCompact K ∧ IsPreconnected K ∧ (K ∩ f ⁻¹' {α}).Nonempty ∧
      (K ∩ f ⁻¹' {β}).Nonempty := by
    by_contra hno
    obtain ⟨G, hGA, hG, hG', hPG, hGQ⟩ := OpenProblems.Resolved.CrookedCover.exists_isClosed hA
      (isClosed_singleton.preimage hf) (isClosed_singleton.preimage hf)
      (show f ⁻¹' {α} ⊆ A from fun z (hz : f z = α) ↦ ⟨hz.ge, hz.le.trans hαβ.le⟩)
      (fun K hK hc hp h1 h2 ↦ hno ⟨K, hK, hc, hp, h1, h2⟩)
    let F₁ := f ⁻¹' Iic α ∪ G
    let F₂ := f ⁻¹' Ici β ∪ (A \ G)
    have h1 : IsClosed F₁ := (isClosed_Iic.preimage hf).union hG
    have h2 : IsClosed F₂ := (isClosed_Ici.preimage hf).union hG'
    have hcov : F₁ ∪ F₂ = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      by_cases ha : f z ≤ α
      · exact .inl (.inl ha)
      by_cases hb : β ≤ f z
      · exact .inr (.inl hb)
      have hz : z ∈ A := ⟨(not_le.1 ha).le, (not_le.1 hb).le⟩
      by_cases hzG : z ∈ G
      · exact .inl (.inr hzG)
      · exact .inr (.inr ⟨hz, hzG⟩)
    have hd : Disjoint F₁ F₂ := by
      refine disjoint_left.2 fun z h1 h2 ↦ ?_
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
      · exact (lt_of_le_of_lt (show f z ≤ α from h1) hαβ).not_ge h2
      · have : f z = α := le_antisymm h1 h2.1.1
        exact h2.2 (hPG this)
      · have : f z = β := le_antisymm (hGA h1).2 h2
        exact disjoint_left.1 hGQ h1 this
      · exact h2.2 h1
    have hclopen : IsClopen F₁ := by
      have : F₁ = F₂ᶜ := by
        refine Subset.antisymm (fun z hz ↦ disjoint_left.1 hd hz) fun z hz ↦ ?_
        exact (hcov.symm ▸ mem_univ z : z ∈ F₁ ∪ F₂).resolve_right hz
      exact ⟨h1, this ▸ h2.isOpen_compl⟩
    rcases isClopen_iff.1 hclopen with h | h
    · exact (h ▸ (.inl hx : x ∈ F₁) : x ∈ (∅ : Set Z))
    · exact disjoint_left.1 hd (h.symm ▸ mem_univ y) (.inl hy)
  obtain ⟨K, hKA, hKc, hKp, ⟨a, haK, ha⟩, ⟨b, hbK, hb⟩⟩ := hex
  refine ⟨K, hKc, ⟨⟨a, haK⟩, hKp⟩, Subset.antisymm (image_subset_iff.2 hKA) ?_⟩
  have h := (hKp.image f hf.continuousOn).Icc_subset (mem_image_of_mem f haK)
    (mem_image_of_mem f hbK)
  rwa [show f a = α from ha, show f b = β from hb] at h

/-- The pseudo-arc. -/
private abbrev P : Type := PseudoArcConstruction.Space

/-- A tower of charts of a chainable continuum, related by walks. -/
private theorem exists_tower
    (hY : ∀ ε : ℝ, 0 < ε → ∃ u : Y → ℝ, Continuous u ∧ (∀ y, u y ∈ Icc (0 : ℝ) 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, ∃ y, u y = t) ∧ ∀ y y', u y = u y' → dist y y' < ε) :
    ∃ (ℒ : ℕ → Level Y) (G : ℕ → ℝ → ℝ), (∀ n, (ℒ n).Fine ((1 / 2) ^ (n + 1))) ∧
      (∀ n, Walk (2 * (ℒ (n + 1)).N) (2 * (ℒ n).N) (G n)) ∧
      (∀ n, ∀ j < (ℒ (n + 1)).N, ∀ t : ℝ, t = 2 * j → G n t ≤ 2 * (ℒ n).N - 2) ∧
      ∀ n t y, 2 * ((ℒ (n + 1)).a : ℝ) - 8 ≤ t →
        t ≤ 2 * (ℒ (n + 1)).a + 2 * (ℒ (n + 1)).c + 8 →
        (ℒ (n + 1)).u y = clamp ((t - 2 * (ℒ (n + 1)).a) / (2 * (ℒ (n + 1)).c)) →
        |G n t - (2 * (ℒ n).a + 2 * (ℒ n).c * (ℒ n).u y)| ≤ 6 := by
  have hstart : ∃ L : Level Y, L.Fine ((1 / 2) ^ (0 + 1)) := by
    obtain ⟨u, hu, hI, hs, S, hS4, hS⟩ := exists_chart_radius hY
      (show (0 : ℝ) < (1 / 2) ^ (0 + 1) by positivity)
    exact ⟨{ u := u, cont := hu, mem := hI, surj := hs, N := S + 2, a := 1, c := S
             ha := le_rfl, hc := by omega, hN := by omega }, fun y y' h ↦ (hS y y' h).le⟩
  obtain ⟨L0, hL0⟩ := hstart
  have hnext : ∀ (n : ℕ) (L : Level Y), ∃ (L' : Level Y) (g : ℝ → ℝ),
      L'.Fine ((1 / 2) ^ (n + 2)) ∧ Walk (2 * L'.N) (2 * L.N) g ∧
      (∀ j < L'.N, ∀ t : ℝ, t = 2 * j → g t ≤ 2 * L.N - 2) ∧
      ∀ t y, 2 * (L'.a : ℝ) - 8 ≤ t → t ≤ 2 * L'.a + 2 * L'.c + 8 →
        L'.u y = clamp ((t - 2 * L'.a) / (2 * L'.c)) → |g t - (2 * L.a + 2 * L.c * L.u y)| ≤ 6 :=
    fun n L ↦ L.exists_next hY (by positivity)
  choose nx g hfine hwalk hlow hrel using hnext
  let ℒ : ℕ → Level Y := fun n ↦ Nat.rec L0 (fun n L ↦ nx n L) n
  have hℒ : ∀ n, (ℒ n).Fine ((1 / 2) ^ (n + 1)) := by
    intro n
    cases n with
    | zero => exact hL0
    | succ n => exact hfine n (ℒ n)
  let G : ℕ → ℝ → ℝ := fun n ↦ g n (ℒ n)
  exact ⟨ℒ, G, hℒ, fun n ↦ hwalk n (ℒ n), fun n ↦ hlow n (ℒ n), fun n ↦ hrel n (ℒ n)⟩

/-- Near the top, a walk whose sample values stay below the top is its final straight segment. -/
private theorem walk_top {M N : ℕ} {g : ℝ → ℝ} (hg : Walk (2 * M) (2 * N) g)
    (hlow : ∀ j < M, ∀ t : ℝ, t = 2 * j → g t ≤ 2 * N - 2) {s : ℝ} (hs0 : 0 ≤ s)
    (hsM : s ≤ 2 * M) (htop : 2 * (N : ℝ) - 1 < g s) : g s ≤ 2 * N - (2 * M - s) := by
  have hs : s ∈ Icc (0 : ℝ) (2 * M : ℕ) := ⟨hs0, by push_cast; exact hsM⟩
  have ht0 : 0 ≤ s / 2 := div_nonneg hs0 zero_le_two
  let j := ⌊s / 2⌋₊
  have hj1 : (j : ℝ) ≤ s / 2 := Nat.floor_le ht0
  have hj2 : s / 2 < j + 1 := Nat.lt_floor_add_one _
  have hjM : j ≤ M := Nat.floor_le_of_le (by linarith)
  have hmem : ∀ i ≤ M, (2 * (i : ℝ)) ∈ Icc (0 : ℝ) (2 * M : ℕ) := by
    intro i hi
    refine ⟨by positivity, ?_⟩
    push_cast
    exact mul_le_mul_of_nonneg_left (Nat.cast_le.2 hi) zero_le_two
  have hlast : g (2 * (M : ℝ)) = 2 * N := by
    have := hg.last
    push_cast at this
    exact this
  rcases hjM.eq_or_lt with hj | hj
  · have : s = 2 * M := by
      refine le_antisymm hsM ?_
      rw [← hj]
      linarith
    rw [this, hlast]
    linarith
  have hlo := hlow j hj _ rfl
  have hd := abs_le.1 (hg.abs_le hs (hmem j hj.le))
  rw [abs_of_nonneg (by linarith : 0 ≤ s - 2 * (j : ℝ))] at hd
  rcases (show j + 1 ≤ M from hj).eq_or_lt with hj' | hj'
  · have : (M : ℝ) = j + 1 := by exact_mod_cast hj'.symm
    linarith [hd.2]
  have hlo' := hlow (j + 1) hj' _ rfl
  have hd' := abs_le.1 (hg.abs_le hs (hmem (j + 1) hj'.le))
  rw [abs_of_nonpos (by push_cast; linarith : s - 2 * ((j + 1 : ℕ) : ℝ) ≤ 0)] at hd'
  push_cast at hd' hlo'
  linarith [hd.2, hd'.2]

/-- Maps of the pseudo-arc compatible with a tower of walks. -/
private theorem exists_maps (N : ℕ → ℕ) (hNpos : ∀ n, 0 < N n) (G : ℕ → ℝ → ℝ)
    (hG : ∀ n, Walk (2 * N (n + 1)) (2 * N n) (G n))
    (hlow : ∀ n, ∀ j < N (n + 1), ∀ t : ℝ, t = 2 * j → G n t ≤ 2 * N n - 2) :
    ∃ (x₀ : P) (p : ℕ → P → ℝ), (∀ n, Continuous (p n) ∧ p n x₀ = 0 ∧
      ∃ x, 2 * (N n : ℝ) - 1 / 4 ≤ p n x) ∧ ∀ n x, |G n (p (n + 1) x) - p n x| ≤ 1 / 2 := by
  obtain ⟨φ, hφs, -⟩ := PseudoArcConstruction.arc_like 1 one_pos
  obtain ⟨x₀, hx₀⟩ := hφs 0
  obtain ⟨x₁, hx₁⟩ := hφs 1
  let Good (n : ℕ) (p : P → ℝ) : Prop := Continuous p ∧
    (∀ x, p x ∈ Icc (0 : ℝ) (2 * N n)) ∧ p x₀ = 0 ∧
      ∃ x, 2 * (N n : ℝ) - (1 / 4 - (1 / 2) ^ (n + 2)) ≤ p x
  have hp0 : Good 0 fun x ↦ 2 * (N 0 : ℝ) * φ x := by
    have hN : (0 : ℝ) ≤ 2 * (N 0 : ℝ) := by positivity
    refine ⟨continuous_const.mul (continuous_subtypeVal.comp φ.continuous), fun x ↦
      ⟨mul_nonneg hN (φ x).property.1, mul_le_of_le_one_right hN (φ x).property.2⟩, ?_, x₁, ?_⟩
    · simp [hx₀]
    · norm_num [hx₁]
  have hpstep : ∀ n p, Good n p → ∃ p', Good (n + 1) p' ∧ ∀ x, |G n (p' x) - p x| ≤ 1 / 2 := by
    rintro n p ⟨hpc, hpI, hp0, x₂, hx₂⟩
    have hε : (0 : ℝ) < (1 / 2) ^ (n + 3) := by positivity
    have hε2 : (1 / 2 : ℝ) ^ (n + 3) ≤ 1 / 2 :=
      pow_le_of_le_one (by norm_num) (by norm_num) (by omega)
    have hN : 0 < 2 * N n := by
      have := hNpos n
      omega
    obtain ⟨h, hh, hhI, hhC, hha⟩ := exists_lift PseudoArcConstruction.hasNestedSubcontinua
      (C := {x₀}) isClosed_singleton isPreconnected_singleton (mem_singleton x₀) hN _ (G n) (hG n)
      _ hε p (fun _ ↦ 0) hpc (fun x ↦ by simpa using hpI x) continuousOn_const
      (fun x _ ↦ ⟨le_rfl, Nat.cast_nonneg _⟩)
      (fun x hx ↦ by rw [mem_singleton_iff.1 hx, hp0, (hG n).zero]) rfl
    refine ⟨h, ⟨hh, fun x ↦ by simpa using hhI x, hhC x₀ rfl, x₂, ?_⟩,
      fun x ↦ (hha x).trans hε2⟩
    have h1 := abs_le.1 (hha x₂)
    have h2 : (1 / 2 : ℝ) ^ (n + 2) = 2 * (1 / 2) ^ (n + 3) := by
      rw [show n + 3 = n + 2 + 1 from rfl, pow_succ _ (n + 2)]
      ring
    have h3 : (1 / 2 : ℝ) ^ (n + 1 + 2) = (1 / 2) ^ (n + 3) := rfl
    have h4 : 2 * (N n : ℝ) - 1 < G n (h x₂) := by
      have : (1 / 2 : ℝ) ^ (n + 3) ≤ 1 / 4 := by
        have h5 : (1 / 2 : ℝ) ^ (n + 3) ≤ (1 / 2) ^ 2 :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
        norm_num at h5 ⊢
        exact h5
      linarith [h1.1]
    have hhm := hhI x₂
    push_cast at hhm
    have htop := walk_top (hG n) (hlow n) hhm.1 hhm.2 h4
    linarith [h1.1]
  choose! pn hpn hpr using hpstep
  let p : ℕ → P → ℝ := fun n ↦ Nat.rec (fun x ↦ 2 * (N 0 : ℝ) * φ x) (fun n q ↦ pn n q) n
  have hp : ∀ n, Good n (p n) := by
    intro n
    induction n with
    | zero => exact hp0
    | succ n ih => exact hpn n _ ih
  refine ⟨x₀, p, fun n ↦ ?_, fun n ↦ hpr n _ (hp n)⟩
  obtain ⟨h1, -, h2, x, hx⟩ := hp n
  have : (0 : ℝ) ≤ (1 / 2) ^ (n + 2) := by positivity
  exact ⟨h1, h2, x, by linarith⟩

/-- A subcontinuum of the pseudo-arc maps onto any chainable continuum. -/
private theorem exists_subcontinuum_surjection
    (hY : ∀ ε : ℝ, 0 < ε → ∃ u : Y → ℝ, Continuous u ∧ (∀ y, u y ∈ Icc (0 : ℝ) 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, ∃ y, u y = t) ∧ ∀ y y', u y = u y' → dist y y' < ε) :
    ∃ (K : NonemptyCompacts P) (q : K → Y), IsConnected (K : Set P) ∧ Continuous q ∧
      Function.Surjective q := by
  classical
  obtain ⟨ℒ, G, hℒ, hG, hlow, hrel⟩ := exists_tower hY
  obtain ⟨x₀, p, hp, hpG⟩ := exists_maps (fun n ↦ (ℒ n).N) (fun n ↦ by
    have := (ℒ n).hN
    omega) G hG hlow
  have hc0 : ∀ n, (0 : ℝ) < (ℒ n).c := fun n ↦ by exact_mod_cast (ℒ n).hc
  -- the continua
  have hcore : ∀ n, ∃ K : NonemptyCompacts P, IsConnected (K : Set P) ∧
      p n '' K = Icc (2 * ((ℒ n).a : ℝ)) (2 * (ℒ n).a + 2 * (ℒ n).c) := by
    intro n
    obtain ⟨hpc, hp0, x₂, hx₂⟩ := hp n
    have ha : (0 : ℝ) ≤ (ℒ n).a := Nat.cast_nonneg _
    have hN : ((ℒ n).a : ℝ) + (ℒ n).c + 1 ≤ (ℒ n).N := by exact_mod_cast (ℒ n).hN
    obtain ⟨K, hKc, hK, himg⟩ := exists_subcontinuum_image hpc
      (show 2 * ((ℒ n).a : ℝ) < 2 * (ℒ n).a + 2 * (ℒ n).c by linarith [hc0 n])
      (x := x₀) (y := x₂) (by rw [hp0]; linarith) (by linarith)
    exact ⟨⟨⟨K, hKc⟩, hK.nonempty⟩, hK, himg⟩
  choose Kn hKc hKi using hcore
  obtain ⟨K, -, σ, hσ, hlim⟩ := isCompact_univ.tendsto_subseq fun n ↦ mem_univ (Kn n)
  have hK : IsConnected (K : Set P) :=
    OpenProblems.Solutions.TbeOp0932.isClosed_connected_compacts.mem_of_tendsto hlim
      (Eventually.of_forall fun n ↦ hKc (σ n))
  let B (n : ℕ) : Set P :=
    p n ⁻¹' Icc (2 * ((ℒ n).a : ℝ) - 8) (2 * (ℒ n).a + 2 * (ℒ n).c + 8)
  have hrel' : ∀ n x, x ∈ B (n + 1) → ∀ y, (ℒ (n + 1)).u y =
      clamp ((p (n + 1) x - 2 * (ℒ (n + 1)).a) / (2 * (ℒ (n + 1)).c)) →
      |p n x - (2 * (ℒ n).a + 2 * (ℒ n).c * (ℒ n).u y)| ≤ 13 / 2 := by
    intro n x hx y hy
    have h1 := abs_le.1 (hrel n _ y hx.1 hx.2 hy)
    have h2 := abs_le.1 (hpG n x)
    change -6 ≤ G n _ - _ ∧ G n _ - _ ≤ 6 at h1
    rw [abs_le]
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  have hu : ∀ n x, ∃ y, (ℒ n).u y = clamp ((p n x - 2 * (ℒ n).a) / (2 * (ℒ n).c)) :=
    fun n x ↦ (ℒ n).surj _ (clamp_mem _)
  have hdown : ∀ n x, x ∈ B (n + 1) → x ∈ B n := by
    intro n x hx
    obtain ⟨y, hy⟩ := hu (n + 1) x
    have h1 := abs_le.1 (hrel' n x hx y hy)
    have h2 := (ℒ n).mem y
    have h3 : 0 ≤ 2 * ((ℒ n).c : ℝ) * (ℒ n).u y := mul_nonneg (by positivity) h2.1
    have h4 : 2 * ((ℒ n).c : ℝ) * (ℒ n).u y ≤ 2 * (ℒ n).c :=
      mul_le_of_le_one_right (by positivity) h2.2
    exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
  have hKn : ∀ N n, n ≤ N → (Kn N : Set P) ⊆ B n := by
    intro N n hn x hx
    have hN : x ∈ B N := by
      have h : p N x ∈ p N '' (Kn N : Set P) := mem_image_of_mem _ hx
      rw [hKi] at h
      exact ⟨by linarith [h.1], by linarith [h.2]⟩
    exact Nat.decreasingInduction (motive := fun m _ ↦ x ∈ B m)
      (fun m _ ih ↦ hdown m x ih) hN hn
  have hKB : ∀ n, (K : Set P) ⊆ B n := by
    intro n
    refine (NonemptyCompacts.isClosed_subsets_of_isClosed
      (isClosed_Icc.preimage (hp n).1 : IsClosed (B n))).mem_of_tendsto hlim ?_
    filter_upwards [eventually_ge_atTop n] with m hm
    exact hKn (σ m) n (hm.trans (hσ.id_le m))
  -- the limit map
  choose z hz using hu
  have hdist : ∀ n x, x ∈ B (n + 1) → dist (z n x) (z (n + 1) x) ≤ (1 / 2) ^ (n + 1) := by
    intro n x hx
    refine hℒ n _ _ ?_
    have h1 := hrel' n x hx _ (hz (n + 1) x)
    have hc := hc0 n
    rw [hz n x]
    conv_lhs => rw [← clamp_of_mem ((ℒ n).mem (z (n + 1) x))]
    refine (abs_clamp_sub _ _).trans ?_
    have h2 : (p n x - 2 * (ℒ n).a) / (2 * (ℒ n).c) - (ℒ n).u (z (n + 1) x) =
        (p n x - (2 * (ℒ n).a + 2 * (ℒ n).c * (ℒ n).u (z (n + 1) x))) / (2 * (ℒ n).c) := by
      field_simp
      ring
    rw [h2, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 * (ℒ n).c),
      div_le_div_iff₀ (by positivity) hc]
    have := mul_le_mul_of_nonneg_right h1 hc.le
    linarith
  have hnear : ∀ n x x', |p n x - p n x'| < 1 → dist (z n x) (z n x') ≤ (1 / 2) ^ (n + 1) := by
    intro n x x' h
    have hc := hc0 n
    refine hℒ n _ _ ?_
    rw [hz n x, hz n x']
    refine (abs_clamp_sub _ _).trans ?_
    rw [← sub_div, sub_sub_sub_cancel_right, abs_div,
      abs_of_pos (by positivity : (0 : ℝ) < 2 * (ℒ n).c), div_le_div_iff₀ (by positivity) hc]
    have := mul_le_mul_of_nonneg_right h.le hc.le
    linarith
  have hgeo : ∀ n : ℕ, (1 / 2 : ℝ) ^ (n + 1) = 1 / 2 / 2 ^ n := fun n ↦ by
    rw [pow_succ, one_div_pow]
    ring
  have hcau : ∀ x : K, ∀ n, dist (z n x) (z (n + 1) x) ≤ 1 / 2 / 2 ^ n := fun x n ↦
    (hdist n x (hKB _ x.property)).trans_eq (hgeo n)
  choose q hq using fun x : K ↦ cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric_two (hcau x))
  have hzq : ∀ (x : K) n, dist (z n x) (q x) ≤ (1 / 2) ^ n := fun x n ↦ by
    refine (dist_le_of_le_geometric_two_of_tendsto (hcau x) (hq x) n).trans_eq ?_
    rw [one_div_pow]
  have hhalf : Tendsto (fun n : ℕ ↦ 3 * (1 / 2 : ℝ) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num)).const_mul 3
  have hle : ∀ n : ℕ, (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2) ^ n := fun n ↦
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  refine ⟨K, q, hK, ?_, fun y ↦ ?_⟩
  · refine continuous_iff_continuousAt.2 fun x ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := (hhalf.eventually_lt_const hε).exists
    have hnhds : ∀ᶠ x' : K in 𝓝 x, |p n x' - p n x| < 1 := by
      refine (isOpen_lt (((hp n).1.comp continuous_subtypeVal).sub continuous_const).abs
        continuous_const).mem_nhds ?_
      change |p n x - p n x| < 1
      rw [sub_self, abs_zero]
      exact one_pos
    filter_upwards [hnhds] with x' hx'
    refine lt_of_le_of_lt ?_ hn
    have h1 := hzq x' n
    have h2 := hzq x n
    have h3 := (hnear n _ _ hx').trans (hle n)
    have h4 := dist_triangle4 (q x') (z n x') (z n x) (q x)
    rw [dist_comm (q x') (z n x')] at h4
    linarith
  · have hxN : ∀ N, ∃ x ∈ Kn N, p N x = 2 * (ℒ N).a + 2 * (ℒ N).c * (ℒ N).u y := by
      intro N
      have h : 2 * ((ℒ N).a : ℝ) + 2 * (ℒ N).c * (ℒ N).u y ∈ p N '' (Kn N : Set P) := by
        rw [hKi]
        have h2 := (ℒ N).mem y
        have h3 : 0 ≤ 2 * ((ℒ N).c : ℝ) * (ℒ N).u y := mul_nonneg (by positivity) h2.1
        have h4 : 2 * ((ℒ N).c : ℝ) * (ℒ N).u y ≤ 2 * (ℒ N).c :=
          mul_le_of_le_one_right (by positivity) h2.2
        exact ⟨by linarith, by linarith⟩
      exact h
    choose xs hxs hxp using hxN
    have htele : ∀ N n, n ≤ N → dist (z n (xs N)) (z N (xs N)) ≤ (1 / 2) ^ n - (1 / 2) ^ N := by
      intro N n hn
      induction hn using Nat.decreasingInduction with
      | self => simp
      | of_succ m hm ih =>
        have h1 := hdist m (xs N) (hKn N (m + 1) hm (hxs N))
        have h2 := dist_triangle (z m (xs N)) (z (m + 1) (xs N)) (z N (xs N))
        have h3 : (1 / 2 : ℝ) ^ m = 2 * (1 / 2) ^ (m + 1) := by
          rw [pow_succ]
          ring
        linarith
    have hzy : ∀ N n, n ≤ N → dist (z n (xs N)) y ≤ (1 / 2) ^ n := by
      intro N n hn
      have h1 : dist (z N (xs N)) y ≤ (1 / 2) ^ (N + 1) := by
        refine hℒ N _ _ ?_
        have h2 : (p N (xs N) - 2 * (ℒ N).a) / (2 * (ℒ N).c) = (ℒ N).u y := by
          have := (hc0 N).ne'
          rw [hxp N]
          field_simp
          ring
        rw [hz N, h2, clamp_of_mem ((ℒ N).mem y), sub_self, abs_zero]
        positivity
      have h3 := dist_triangle (z n (xs N)) (z N (xs N)) y
      linarith [htele N n hn, hle N]
    obtain ⟨x, -, τ, hτ, hxlim⟩ := isCompact_univ.tendsto_subseq fun n ↦ mem_univ (xs (σ n))
    have hxK : x ∈ K := by
      have h : IsClosed {w : P × NonemptyCompacts P | w.1 ∈ w.2} :=
        NonemptyCompacts.isClosed_setOfPred_mem
      exact h.mem_of_tendsto (hxlim.prodMk_nhds (hlim.comp hτ.tendsto_atTop))
        (Eventually.of_forall fun n ↦ hxs (σ (τ n)))
    refine ⟨⟨x, hxK⟩, dist_le_zero.1 (ge_of_tendsto' hhalf fun n ↦ ?_)⟩
    have hev : ∀ᶠ m in atTop, |p n (xs (σ (τ m))) - p n x| < 1 ∧ n ≤ σ (τ m) := by
      refine Filter.Eventually.and ?_ ?_
      · have := (((hp n).1.tendsto x).comp hxlim).sub_const (p n x)
        rw [sub_self] at this
        have h := this.abs
        rw [abs_zero] at h
        exact h.eventually_lt_const one_pos
      · filter_upwards [eventually_ge_atTop n] with m hm
        exact (hm.trans (hτ.id_le m)).trans (hσ.id_le _)
    obtain ⟨m, hm, hnm⟩ := hev.exists
    have h1 := hzq ⟨x, hxK⟩ n
    have h2 := (hnear n _ _ hm).trans (hle n)
    have h3 := hzy _ n hnm
    have h4 := dist_triangle4 (q ⟨x, hxK⟩) (z n x) (z n (xs (σ (τ m)))) y
    rw [dist_comm (q ⟨x, hxK⟩) (z n x), dist_comm (z n x) (z n (xs (σ (τ m))))] at h4
    change dist (z n x) (q ⟨x, hxK⟩) ≤ _ at h1
    linarith

/-! ### The surjection from the pseudo-arc -/

private theorem indecomposable_of_nested {Z : Type*} [TopologicalSpace Z] [T2Space Z]
    [PreconnectedSpace Z] (h : HasNestedSubcontinua Z) : IndecomposableSpace Z := by
  intro A B hAc hA hBc hB hAB
  rcases A.eq_empty_or_nonempty with rfl | hAne
  · exact .inr (by simpa using hAB)
  rcases B.eq_empty_or_nonempty with rfl | hBne
  · exact .inl (by simpa using hAB)
  have hi : (A ∩ B).Nonempty := by
    have := isPreconnected_closed_iff.1 (isPreconnected_univ (α := Z)) A B hAc.isClosed
      hBc.isClosed hAB.ge (by simpa using hAne) (by simpa using hBne)
    simpa using this
  rcases h A B hAc hA hBc hB hi with h | h
  · exact .inr (by rwa [union_eq_self_of_subset_left h] at hAB)
  · exact .inl (by rwa [union_eq_self_of_subset_right h] at hAB)

private theorem exists_distinct_composants {Z : Type*} [MetricSpace Z] [CompactSpace Z]
    [PreconnectedSpace Z] [Nonempty Z] (h : IndecomposableSpace Z) :
    ∃ p q : Z, q ∉ composant p := by
  obtain ⟨p⟩ := ‹Nonempty Z›
  obtain ⟨q, hq⟩ := (h.dense_compl_composants (countable_singleton p)).nonempty
  exact ⟨p, q, fun hc ↦ hq (by simpa using hc)⟩

/-- Every chainable continuum is a continuous image of the pseudo-arc. -/
private theorem exists_pseudoArc_surjection (Z : Type) [MetricSpace Z]
    (hZ : IsChainableContinuum Z) : ∃ s : P → Z, Continuous s ∧ Function.Surjective s := by
  obtain ⟨⟨⟨hnt, hcpt, hcon, -⟩, -⟩, hch⟩ := hZ
  obtain ⟨K, q, hK, hq, hqs⟩ := exists_subcontinuum_surjection (Y := Z) fun ε hε ↦ by
    obtain ⟨f, hf, hfs, hff⟩ := hch ε hε
    exact ⟨fun y ↦ f y, continuous_subtypeVal.comp hf, fun y ↦ (f y).property,
      fun t ht ↦ (hfs ⟨t, ht⟩).imp fun y hy ↦ congrArg Subtype.val hy,
      fun y y' h ↦ hff (f y) y y' rfl (Subtype.ext h).symm⟩
  have : CompactSpace K := isCompact_iff_compactSpace.1 K.isCompact
  have : ConnectedSpace K := isConnected_iff_connectedSpace.1 hK
  have : Nontrivial K := hqs.nontrivial
  have hnK : HasNestedSubcontinua K :=
    PseudoArcConstruction.hasNestedSubcontinua.of_injective continuous_subtypeVal
      Subtype.val_injective
  have hfK : OpenProblems.Solutions.PseudoArcExtension.FineChains K :=
    OpenProblems.Solutions.PseudoArcExtension.fineChains_pseudoArc.restrict hK
  obtain ⟨p₁, p₂, hp⟩ := exists_distinct_composants
    PolishSpaces.pseudoArc_indecomposable
  obtain ⟨k₁, k₂, hk⟩ := exists_distinct_composants (indecomposable_of_nested hnK)
  obtain ⟨h, -, -⟩ := PolishSpaces.homeomorph_of_nested
    PseudoArcConstruction.hasNestedSubcontinua
    (fun _ h ↦ PolishSpaces.exists_stageChain_hasMesh h) hnK
    (FibreInterpolation.taut_chains hfK) hp hk
  exact ⟨q ∘ h, hq.comp h.continuous, hqs.comp h.surjective⟩

/-! ### Subcontinua as compact sets -/

/-- The subcontinua of a space, with the Vietoris topology on compact sets. -/
private abbrev Cont (Z : Type) [TopologicalSpace Z] : Type :=
  {A : NonemptyCompacts Z // IsConnected (A : Set Z)}

private instance {Z : Type} [MetricSpace Z] [CompactSpace Z] : CompactSpace (Cont Z) :=
  isCompact_iff_compactSpace.1
    (OpenProblems.Solutions.TbeOp0932.isClosed_connected_compacts.isCompact)

/-- The two descriptions of the hyperspace of subcontinua agree. -/
private noncomputable def contEquiv (Z : Type) [TopologicalSpace Z] [T2Space Z]
    [CompactSpace Z] : SubcontinuumHyperspace Z ≃ₜ Cont Z :=
  Homeomorph.subtype (p := fun K : VietorisHyperspace Z ↦ IsConnected K.val)
    (q := fun A : NonemptyCompacts Z ↦ IsConnected (A : Set Z))
    (OpenProblems.Solutions.TbeOp0508.vietoris Z) fun _ ↦ Iff.rfl

/-- The intermediate value theorem for subcontinua between two subcontinua. -/
private theorem exists_between {Z : Type} [MetricSpace Z] [CompactSpace Z] {f : Cont Z → ℝ}
    (hf : Continuous f) {A B : Cont Z} (hAB : (A.val : Set Z) ⊆ B.val) {r : ℝ} (hA : f A ≤ r)
    (hB : r ≤ f B) : ∃ M : Cont Z, (A.val : Set Z) ⊆ M.val ∧ (M.val : Set Z) ⊆ B.val ∧
      f M = r := by
  let e := contEquiv Z
  have h := OpenProblems.Resolved.Hyperspaces.isConnected_between (K := e.symm A)
    (D := e.symm B) hAB
  obtain ⟨M, hM, hfM⟩ := h.isPreconnected.intermediate_value (a := e.symm A) (b := e.symm B)
    ⟨subset_rfl, hAB⟩ ⟨hAB, subset_rfl⟩ (hf.comp e.continuous).continuousOn
    (show r ∈ Icc (f (e (e.symm A))) (f (e (e.symm B))) by
      rw [e.apply_symm_apply, e.apply_symm_apply]
      exact ⟨hA, hB⟩)
  exact ⟨e M, hM.1, hM.2, hfM⟩

/-- The singleton as a subcontinuum. -/
private def point {Z : Type} [TopologicalSpace Z] (x : Z) : Cont Z :=
  ⟨{x}, by simp [isConnected_singleton]⟩

/-- A Whitney map on compact subcontinua. -/
private structure Whitney (X : Type) [MetricSpace X] where
  μ : Cont X → ℝ
  cont : Continuous μ
  zero : ∀ x, μ (point x) = 0
  strict : ∀ A B : Cont X, (A.val : Set X) ⊂ B.val → μ A < μ B

private theorem eq_of_le {X : Type} [MetricSpace X] (w : Whitney X) {A B : Cont X}
    (h : (A.val : Set X) ⊆ B.val) (hμ : w.μ B ≤ w.μ A) : A = B := by
  rcases h.eq_or_ssubset with h | h
  · exact Subtype.ext (SetLike.coe_injective h)
  · exact absurd (w.strict A B h) (not_lt.2 hμ)

/-! ### Order arcs -/

/-- A family of subcontinua is totally ordered by inclusion. -/
private def Nested {X : Type} [TopologicalSpace X] (U : Set (Cont X)) : Prop :=
  ∀ M ∈ U, ∀ N ∈ U, (M.val : Set X) ⊆ N.val ∨ (N.val : Set X) ⊆ M.val

private theorem isClosed_subset_rel {X : Type} [TopologicalSpace X] [T2Space X]
    [CompactSpace X] :
    IsClosed {q : Cont X × Cont X | (q.1.val : Set X) ⊆ q.2.val} := by
  have h := OpenProblems.Resolved.Hyperspaces.isClosed_mem (X := X)
  have h' := TopologyByExample.WhitneyLevels.isClosed_le (X := X)
  let e := contEquiv X
  exact h'.preimage ((e.symm.continuous.comp continuous_fst).prodMk
    (e.symm.continuous.comp continuous_snd))

/-- A closed chain of subcontinua from a point to a subcontinuum of size `t`, taking all
intermediate sizes. -/
private structure IsOrderArc {X : Type} [MetricSpace X] (w : Whitney X) (t : ℝ) (x : X)
    (U : Set (Cont X)) : Prop where
  nested : Nested U
  point_mem : point x ∈ U
  size : ∀ r ∈ Icc 0 t, ∃ M ∈ U, w.μ M = r

private theorem exists_orderArc {X : Type} [MetricSpace X] [CompactSpace X] (w : Whitney X)
    {t : ℝ} {x : X} {G : Cont X} (hx : x ∈ G.val) (hG : w.μ G = t) :
    ∃ U : NonemptyCompacts (Cont X), IsOrderArc w t x U ∧ G ∈ U := by
  let I := {M : Cont X // x ∈ M.val ∧ (M.val : Set X) ⊆ G.val}
  let r (M N : I) : Prop := (M.val.val : Set X) ⊆ N.val.val ∨ (N.val.val : Set X) ⊆ M.val.val
  let bot : I := ⟨point x, by simp [point], by simpa [point] using hx⟩
  let top : I := ⟨G, hx, subset_rfl⟩
  have h0 : IsChain r {bot, top} := by
    refine IsChain.pair (r := r) (Or.inl ?_)
    change ((point x).val : Set X) ⊆ G.val
    simpa [point] using hx
  obtain ⟨C, hC, h0C⟩ := h0.exists_maxChain
  let U : Set (Cont X) := Subtype.val '' C
  have hbot : point x ∈ U := ⟨bot, h0C (mem_insert _ _), rfl⟩
  have htop : G ∈ U := ⟨top, h0C (mem_insert_of_mem _ rfl), rfl⟩
  have hUn : Nested U := by
    rintro _ ⟨M, hM, rfl⟩ _ ⟨N, hN, rfl⟩
    by_cases h : M = N
    · exact .inl (h ▸ subset_rfl)
    · exact (hC.1 hM hN h).elim id Or.symm
  -- inserting a comparable element
  have hins : ∀ M : Cont X, x ∈ M.val → (M.val : Set X) ⊆ G.val →
      (∀ N ∈ U, (M.val : Set X) ⊆ N.val ∨ (N.val : Set X) ⊆ M.val) → M ∈ U := by
    intro M h1 h2 h3
    let m : I := ⟨M, h1, h2⟩
    have hch : IsChain r (insert m C) := by
      refine hC.1.insert fun N hN _ ↦ .inl (h3 _ ⟨N, hN, rfl⟩)
    have h := hC.2 hch (subset_insert _ _)
    exact ⟨m, h ▸ mem_insert _ _, rfl⟩
  have hUc : IsClosed U := by
    refine closure_subset_iff_isClosed.1 fun M hM ↦ ?_
    have hGc : IsClosed {M : Cont X | x ∈ M.val ∧ (M.val : Set X) ⊆ G.val} :=
      (NonemptyCompacts.isClosed_setOfPred_mem.preimage
        (continuous_const.prodMk continuous_subtypeVal)).inter
        ((NonemptyCompacts.isClosed_subsets_of_isClosed G.val.isCompact.isClosed).preimage
          continuous_subtypeVal)
    have hUG : U ⊆ {M : Cont X | x ∈ M.val ∧ (M.val : Set X) ⊆ G.val} := by
      rintro _ ⟨N, -, rfl⟩
      exact N.property
    have hMG := closure_minimal hUG hGc hM
    refine hins M hMG.1 hMG.2 fun N hN ↦ ?_
    have hcl : IsClosed {M : Cont X | (M.val : Set X) ⊆ N.val ∨ (N.val : Set X) ⊆ M.val} :=
      (isClosed_subset_rel.preimage (continuous_id.prodMk continuous_const)).union
        (isClosed_subset_rel.preimage (continuous_const.prodMk continuous_id))
    exact closure_minimal (fun M' hM' ↦ hUn M' hM' N hN) hcl hM
  refine ⟨⟨⟨U, hUc.isCompact⟩, ⟨_, hbot⟩⟩, ⟨hUn, hbot, fun s hs ↦ ?_⟩, htop⟩
  change ∃ M ∈ U, w.μ M = s
  by_contra hno
  have h1 : (U ∩ {M | w.μ M ≤ s}).Nonempty := ⟨_, hbot, by
    change w.μ (point x) ≤ s
    rw [w.zero]
    exact hs.1⟩
  have h2 : (U ∩ {M | s ≤ w.μ M}).Nonempty := ⟨G, htop, by
    change s ≤ w.μ G
    rw [hG]
    exact hs.2⟩
  obtain ⟨L, ⟨hLU, hLs⟩, hL⟩ := (hUc.inter (isClosed_le w.cont continuous_const)).isCompact
    |>.exists_isMaxOn h1 w.cont.continuousOn
  obtain ⟨R, ⟨hRU, hRs⟩, hR⟩ := (hUc.inter (isClosed_le continuous_const w.cont)).isCompact
    |>.exists_isMinOn h2 w.cont.continuousOn
  have hLs' : w.μ L < s := lt_of_le_of_ne hLs fun h ↦ hno ⟨L, hLU, h⟩
  have hRs' : s < w.μ R := lt_of_le_of_ne hRs fun h ↦ hno ⟨R, hRU, h.symm⟩
  have hLR : (L.val : Set X) ⊆ R.val := by
    refine (hUn L hLU R hRU).elim id fun h ↦ ?_
    have := eq_of_le w h (hLs'.trans hRs').le
    exact this ▸ subset_rfl
  obtain ⟨M, hLM, hMR, hMs⟩ := exists_between w.cont hLR hLs'.le hRs'.le
  have hbelow : ∀ N : Cont X, N ∈ U → x ∈ N.val := by
    rintro _ ⟨N, -, rfl⟩
    exact N.property.1
  have hRG : (R.val : Set X) ⊆ G.val := by
    obtain ⟨N, -, rfl⟩ := hRU
    exact N.property.2
  refine hno ⟨M, hins M (hLM (hbelow L hLU)) (hMR.trans hRG) fun N hN ↦ ?_, hMs⟩
  by_cases hNs : w.μ N ≤ s
  · refine .inr (Subset.trans ?_ hLM)
    refine (hUn N hN L hLU).elim id fun h ↦ ?_
    have := eq_of_le w h (hL ⟨hN, hNs⟩)
    exact this ▸ subset_rfl
  · refine .inl (hMR.trans ?_)
    refine (hUn R hRU N hN).elim id fun h ↦ ?_
    have := eq_of_le w h (hR ⟨hN, (not_le.1 hNs).le⟩)
    exact this ▸ subset_rfl

/-! ### Paths in a Whitney level -/

/-- The union of two subcontinua which have a common point. -/
private def join {X : Type} [TopologicalSpace X] (M N : Cont X) {x : X} (hM : x ∈ M.val)
    (hN : x ∈ N.val) : Cont X :=
  ⟨M.val ⊔ N.val, by
    rw [NonemptyCompacts.coe_sup]
    exact M.property.union ⟨x, hM, hN⟩ N.property⟩

/-- The image of a subcontinuum of the pseudo-arc. -/
private def imC {X : Type} [TopologicalSpace X] {s : P → X} (hs : Continuous s) (H : Cont P) :
    Cont X :=
  ⟨H.val.map s hs, by
    rw [NonemptyCompacts.coe_map]
    exact H.property.image s hs.continuousOn⟩

private theorem continuous_imC {X : Type} [MetricSpace X] {s : P → X} (hs : Continuous s) :
    Continuous (imC hs) :=
  (hs.nonemptyCompacts_map.comp continuous_subtypeVal).subtype_mk _

private theorem continuous_point {X : Type} [MetricSpace X] :
    Continuous (point : X → Cont X) :=
  NonemptyCompacts.continuous_singleton.subtype_mk _

private theorem continuous_of_closed_graph' {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [CompactSpace B] (f : A → B)
    (h : IsClosed {p : A × B | p.2 = f p.1}) : Continuous f := by
  refine continuous_of_isClosed_graph ?_
  convert h using 1
  ext p
  exact eq_comm

/-- A relation which is the projection of a closed set along a compact space is closed. -/
private theorem isClosed_of_exists {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [CompactSpace B] {R : Set (A × B)} (hR : IsClosed R) :
    IsClosed {a : A | ∃ b, (a, b) ∈ R} := by
  have := isClosedMap_fst_of_compactSpace (X := A) (Y := B) R hR
  convert this using 1
  ext a
  simp

private theorem exists_levelMap {X : Type} [MetricSpace X] [CompactSpace X] (w : Whitney X)
    {t : ℝ} (ht : 0 ≤ t) {s : P → X} (hs : Continuous s) (hsurj : Function.Surjective s)
    {G₀ : Cont X} (hG₀ : (G₀.val : Set X) = univ) (htG : t < w.μ G₀) :
    ∃ g : P → Cont X, Continuous g ∧ (∀ a, s a ∈ (g a).val) ∧ ∀ a, w.μ (g a) = t := by
  let T : Cont P := ⟨⊤, by
    rw [NonemptyCompacts.coe_top]
    exact isConnected_univ⟩
  have hT : imC hs T = G₀ := by
    refine Subtype.ext (SetLike.coe_injective ?_)
    change (((⊤ : NonemptyCompacts P).map s hs : NonemptyCompacts X) : Set X) = G₀.val
    rw [NonemptyCompacts.coe_map, NonemptyCompacts.coe_top, image_univ, hsurj.range_eq, hG₀]
  have hex (a : P) : ∃ H : Cont P, a ∈ H.val ∧ w.μ (imC hs H) = t := by
    have h0 : imC hs (point a) = point (s a) := by
      refine Subtype.ext (SetLike.coe_injective ?_)
      change ((({a} : NonemptyCompacts P).map s hs : NonemptyCompacts X) : Set X) = {s a}
      rw [NonemptyCompacts.coe_map, NonemptyCompacts.coe_singleton, image_singleton]
    obtain ⟨M, haM, -, hM⟩ := exists_between (f := fun H ↦ w.μ (imC hs H))
      (w.cont.comp (continuous_imC hs)) (A := point a) (B := T) (r := t)
      (fun y _ ↦ by simp [T])
      (by rw [h0, w.zero]; exact ht) (by rw [hT]; exact htG.le)
    exact ⟨M, haM (by simp [point]), hM⟩
  choose H haH hH using hex
  refine ⟨fun a ↦ imC hs (H a), ?_, fun a ↦ ?_, hH⟩
  swap
  · change s a ∈ (((H a).val.map s hs : NonemptyCompacts X) : Set X)
    rw [NonemptyCompacts.coe_map]
    exact mem_image_of_mem s (haH a)
  refine continuous_of_closed_graph' _ ?_
  have huniq (a : P) (K : Cont P) (ha : a ∈ K.val) (hK : w.μ (imC hs K) = t) :
      imC hs K = imC hs (H a) := by
    have hsub (A B : Cont P) (h : (A.val : Set P) ⊆ B.val) :
        ((imC hs A).val : Set X) ⊆ (imC hs B).val := by
      change ((A.val.map s hs : NonemptyCompacts X) : Set X) ⊆
        (B.val.map s hs : NonemptyCompacts X)
      rw [NonemptyCompacts.coe_map, NonemptyCompacts.coe_map]
      exact image_mono h
    rcases PseudoArcConstruction.hasNestedSubcontinua K.val (H a).val K.val.isCompact
      K.property.isPreconnected (H a).val.isCompact (H a).property.isPreconnected
      ⟨a, ha, haH a⟩ with h | h
    · exact eq_of_le w (hsub _ _ h) (by rw [hK, hH a])
    · exact (eq_of_le w (hsub _ _ h) (by rw [hK, hH a])).symm
  have hR : IsClosed {p : (P × Cont X) × Cont P |
      p.1.1 ∈ p.2.val ∧ imC hs p.2 = p.1.2 ∧ w.μ p.1.2 = t} := by
    refine (NonemptyCompacts.isClosed_setOfPred_mem.preimage
      ((continuous_fst.comp continuous_fst).prodMk
        (continuous_subtypeVal.comp continuous_snd))).inter ((isClosed_eq
      ((continuous_imC hs).comp continuous_snd) (continuous_snd.comp continuous_fst)).inter
      (isClosed_eq (w.cont.comp (continuous_snd.comp continuous_fst)) continuous_const))
  convert isClosed_of_exists hR using 1
  ext ⟨a, M⟩
  constructor
  · rintro (rfl : M = imC hs (H a))
    exact ⟨H a, haH a, rfl, hH a⟩
  · rintro ⟨K, ha, (h : imC hs K = M), (hK : w.μ M = t)⟩
    subst h
    exact huniq a K ha hK

private theorem mem_of_nested_point {X : Type} [TopologicalSpace X] {U : Set (Cont X)}
    (hU : Nested U) {x : X} (hx : point x ∈ U) {M : Cont X} (hM : M ∈ U) : x ∈ M.val := by
  rcases hU _ hx M hM with h | h
  · exact h (by simp [point])
  · obtain ⟨y, hy⟩ := M.val.nonempty
    have : y = x := by simpa [point] using h hy
    exact this ▸ hy

private theorem eq_of_nested {X : Type} [MetricSpace X] (w : Whitney X) {U : Set (Cont X)}
    (hU : Nested U) {M N : Cont X} (hM : M ∈ U) (hN : N ∈ U) (h : w.μ M = w.μ N) : M = N := by
  rcases hU M hM N hN with h' | h'
  · exact eq_of_le w h' h.ge
  · exact (eq_of_le w h' h.le).symm

private theorem isClosed_orderArc {X : Type} [MetricSpace X] [CompactSpace X] (w : Whitney X)
    (t : ℝ) {Y : Type*} [TopologicalSpace Y] {x : Y → X} (hx : Continuous x) :
    IsClosed {p : Y × NonemptyCompacts (Cont X) | IsOrderArc w t (x p.1) p.2} := by
  have h1 : IsClosed {U : NonemptyCompacts (Cont X) | Nested (U : Set (Cont X))} := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro U hU
    simp only [mem_compl_iff, mem_ofPred_eq, Nested, not_forall] at hU
    obtain ⟨M, hM, N, hN, h⟩ := hU
    let R : Set (Cont X × Cont X) :=
      {q | (q.1.val : Set X) ⊆ q.2.val ∨ (q.2.val : Set X) ⊆ q.1.val}
    have hR : IsClosed R := isClosed_subset_rel.union
      (isClosed_subset_rel.preimage (continuous_snd.prodMk continuous_fst))
    obtain ⟨V₁, V₂, hV₁, hV₂, hM₁, hN₂, hsub⟩ :=
      isOpen_prod_iff.1 hR.isOpen_compl M N h
    refine Filter.mem_of_superset (Filter.inter_mem
      ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hV₁).mem_nhds ⟨M, hM, hM₁⟩)
      ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hV₂).mem_nhds ⟨N, hN, hN₂⟩)) ?_
    rintro W ⟨⟨M', hM', hM₁'⟩, N', hN', hN₂'⟩ hW
    exact hsub (mk_mem_prod hM₁' hN₂') (hW M' hM' N' hN')
  have h2 : IsClosed {p : Y × NonemptyCompacts (Cont X) | point (x p.1) ∈ p.2} :=
    NonemptyCompacts.isClosed_setOfPred_mem.preimage
      ((continuous_point.comp (hx.comp continuous_fst)).prodMk continuous_snd)
  have h3 : IsClosed {U : NonemptyCompacts (Cont X) | ∀ r ∈ Icc 0 t, ∃ M ∈ U, w.μ M = r} := by
    simp only [ofPred_forall]
    exact isClosed_biInter fun r _ ↦ NonemptyCompacts.isClosed_inter_nonempty_of_isClosed
      (isClosed_eq w.cont continuous_const)
  convert (h1.preimage continuous_snd).inter (h2.inter (h3.preimage continuous_snd)) using 1
  ext p
  exact ⟨fun h ↦ ⟨h.nested, h.point_mem, h.size⟩, fun h ↦ ⟨h.1, h.2.1, h.2.2⟩⟩

private theorem exists_paths {X : Type} [MetricSpace X] [CompactSpace X] (w : Whitney X)
    {t : ℝ} (ht : 0 ≤ t) {s : P → X} (hs : Continuous s) (hsurj : Function.Surjective s)
    {g : P → Cont X} (hg : Continuous g) (hsg : ∀ a, s a ∈ (g a).val)
    (hgt : ∀ a, w.μ (g a) = t) :
    ∃ (E : Type) (_ : MetricSpace E) (_ : CompactSpace E) (_ : Nonempty E) (a : E → P)
      (Γ : E × unitInterval → Cont X), Continuous a ∧ Continuous Γ ∧ (∀ p, w.μ (Γ p) = t) ∧
      (∀ e, Γ (e, 0) = g (a e)) ∧ ∀ A, w.μ A = t → ∃ e, Γ (e, 1) = A := by
  let S : Set (P × NonemptyCompacts (Cont X) × NonemptyCompacts (Cont X)) :=
    {e | IsOrderArc w t (s e.1) e.2.1 ∧ IsOrderArc w t (s e.1) e.2.2 ∧ g e.1 ∈ e.2.1}
  have hS : IsClosed S := by
    refine ((isClosed_orderArc w t hs).preimage (continuous_fst.prodMk
      (continuous_fst.comp continuous_snd))).and (((isClosed_orderArc w t hs).preimage
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd))).and ?_)
    exact NonemptyCompacts.isClosed_setOfPred_mem.preimage
      ((hg.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  have hxA (A : Cont X) (hA : w.μ A = t) (a : P) (hx : s a ∈ A.val) :
      ∃ V : NonemptyCompacts (Cont X), IsOrderArc w t (s a) V ∧ A ∈ V :=
    exists_orderArc w hx hA
  have hne : Nonempty S := by
    obtain ⟨a⟩ : Nonempty P := inferInstance
    obtain ⟨U, hU, hgU⟩ := hxA (g a) (hgt a) a (hsg a)
    exact ⟨⟨(a, U, U), hU, hU, hgU⟩⟩
  -- the defining relation of the paths
  let Rel (p : S × unitInterval) (L : Cont X) : Prop := w.μ L = t ∧ ∃ M ∈ p.1.val.2.1,
    ∃ N ∈ p.1.val.2.2, w.μ M = t - p.2 * t ∧ L.val = M.val ⊔ N.val
  have hex (p : S × unitInterval) : ∃ L, Rel p L := by
    obtain ⟨⟨⟨a, U, V⟩, hU, hV, -⟩, σ⟩ := p
    have hσ : t - σ * t ∈ Icc 0 t :=
      ⟨sub_nonneg.2 (mul_le_of_le_one_left ht σ.property.2),
        sub_le_self _ (mul_nonneg σ.property.1 ht)⟩
    obtain ⟨M, hM, hMμ⟩ := hU.size _ hσ
    choose V' hV' hV'μ using fun r : Icc 0 t ↦ hV.size r r.property
    have hcV : Continuous V' := by
      refine continuous_of_closed_graph' _ ?_
      have : {q : Icc 0 t × Cont X | q.2 = V' q.1} =
          {q | q.2 ∈ V ∧ w.μ q.2 = q.1} := by
        ext q
        refine ⟨fun (h : q.2 = V' q.1) ↦ ?_, fun h ↦ ?_⟩
        · change q.2 ∈ V ∧ w.μ q.2 = q.1
          rw [h]
          exact ⟨hV' _, hV'μ _⟩
        · exact eq_of_nested w hV.nested h.1 (hV' _) (h.2.trans (hV'μ _).symm)
      rw [this]
      exact (V.isCompact.isClosed.preimage continuous_snd).inter
        (isClosed_eq (w.cont.comp continuous_snd) (continuous_subtypeVal.comp continuous_fst))
    have hMx : s a ∈ M.val := mem_of_nested_point hU.nested hU.point_mem hM
    have hVx (r) : s a ∈ (V' r).val := mem_of_nested_point hV.nested hV.point_mem (hV' r)
    let J (r : Icc 0 t) : Cont X := join M (V' r) hMx (hVx r)
    have hcJ : Continuous J := (Continuous.sup continuous_const
      (continuous_subtypeVal.comp hcV)).subtype_mk _
    have h0 : (0 : ℝ) ∈ Icc 0 t := ⟨le_rfl, ht⟩
    have ht' : t ∈ Icc 0 t := ⟨ht, le_rfl⟩
    have hJ0 : J ⟨0, h0⟩ = M := by
      have hpt : V' ⟨0, h0⟩ = point (s a) :=
        eq_of_nested w hV.nested (hV' _) hV.point_mem (by rw [hV'μ, w.zero])
      refine Subtype.ext (sup_eq_left.2 ?_)
      rw [hpt]
      exact SetLike.coe_subset_coe.1 (by simpa [point] using hMx)
    have hJt : t ≤ w.μ (J ⟨t, ht'⟩) := by
      have hsub : ((V' ⟨t, ht'⟩).val : Set X) ⊆ (J ⟨t, ht'⟩).val :=
        SetLike.coe_subset_coe.2 (le_sup_right (α := NonemptyCompacts X))
      rcases hsub.eq_or_ssubset with h | h
      · have : V' ⟨t, ht'⟩ = J ⟨t, ht'⟩ := Subtype.ext (SetLike.coe_injective h)
        rw [← this, hV'μ]
      · exact (hV'μ ⟨t, ht'⟩).symm.le.trans (w.strict _ _ h).le
    have : PreconnectedSpace (Icc 0 t) := Subtype.preconnectedSpace isPreconnected_Icc
    obtain ⟨r, hr⟩ := intermediate_value_univ (⟨0, h0⟩ : Icc 0 t) ⟨t, ht'⟩ (w.cont.comp hcJ)
      (show t ∈ Icc (w.μ (J ⟨0, h0⟩)) (w.μ (J ⟨t, ht'⟩)) by
        rw [hJ0, hMμ]
        exact ⟨hσ.2, hJt⟩)
    exact ⟨J r, hr, M, hM, V' r, hV' r, hMμ, rfl⟩
  have huniq (p : S × unitInterval) (L L' : Cont X) (h : Rel p L) (h' : Rel p L') : L = L' := by
    have hU := p.1.property.1
    have hV := p.1.property.2.1
    obtain ⟨hL, M, hM, N, hN, hMμ, hLMN⟩ := h
    obtain ⟨hL', M', hM', N', hN', hMμ', hLMN'⟩ := h'
    obtain rfl : M = M' := eq_of_nested w hU.nested hM hM' (hMμ.trans hMμ'.symm)
    rcases hV.nested N hN N' hN' with hNN | hNN
    · refine eq_of_le w ?_ (by rw [hL, hL'])
      rw [hLMN, hLMN']
      exact SetLike.coe_subset_coe.2 (sup_le_sup_left (SetLike.coe_subset_coe.1 hNN) _)
    · refine (eq_of_le w ?_ (by rw [hL, hL'])).symm
      rw [hLMN, hLMN']
      exact SetLike.coe_subset_coe.2 (sup_le_sup_left (SetLike.coe_subset_coe.1 hNN) _)
  choose Γ hΓ using hex
  have hcΓ : Continuous Γ := by
    refine continuous_of_closed_graph' _ ?_
    let R : Set (((S × unitInterval) × Cont X) × (Cont X × Cont X)) :=
      {q | w.μ q.1.2 = t ∧ q.2.1 ∈ q.1.1.1.val.2.1 ∧ q.2.2 ∈ q.1.1.1.val.2.2 ∧
        w.μ q.2.1 = t - q.1.1.2 * t ∧ q.1.2.val = q.2.1.val ⊔ q.2.2.val}
    have hR : IsClosed R := by
      have hL : Continuous fun q : ((S × unitInterval) × Cont X) × (Cont X × Cont X) ↦
          q.1.2 := continuous_snd.comp continuous_fst
      have hM : Continuous fun q : ((S × unitInterval) × Cont X) × (Cont X × Cont X) ↦
          q.2.1 := continuous_fst.comp continuous_snd
      have hN : Continuous fun q : ((S × unitInterval) × Cont X) × (Cont X × Cont X) ↦
          q.2.2 := continuous_snd.comp continuous_snd
      have he : Continuous fun q : ((S × unitInterval) × Cont X) × (Cont X × Cont X) ↦
          q.1.1.1.val.2 := continuous_snd.comp (continuous_subtypeVal.comp
        (continuous_fst.comp (continuous_fst.comp continuous_fst)))
      have hσ : Continuous fun q : ((S × unitInterval) × Cont X) × (Cont X × Cont X) ↦
          (q.1.1.2 : ℝ) := continuous_subtypeVal.comp
        (continuous_snd.comp (continuous_fst.comp continuous_fst))
      refine (isClosed_eq (w.cont.comp hL) continuous_const).inter
        ((NonemptyCompacts.isClosed_setOfPred_mem.preimage
          (hM.prodMk (continuous_fst.comp he))).inter
        ((NonemptyCompacts.isClosed_setOfPred_mem.preimage
          (hN.prodMk (continuous_snd.comp he))).inter
        ((isClosed_eq (w.cont.comp hM) (continuous_const.sub (hσ.mul continuous_const))).inter
        (isClosed_eq (continuous_subtypeVal.comp hL)
          ((continuous_subtypeVal.comp hM).sup (continuous_subtypeVal.comp hN))))))
    convert isClosed_of_exists hR using 1
    ext ⟨p, L⟩
    constructor
    · rintro (rfl : L = Γ p)
      obtain ⟨h, M, hM, N, hN, h1, h2⟩ := hΓ p
      exact ⟨(M, N), h, hM, hN, h1, h2⟩
    · rintro ⟨⟨M, N⟩, h, hM, hN, h1, h2⟩
      exact huniq p _ _ ⟨h, M, hM, N, hN, h1, h2⟩ (hΓ p)
  refine ⟨S, inferInstance, inferInstance, hne, fun e ↦ e.val.1, Γ,
    continuous_fst.comp continuous_subtypeVal, hcΓ, fun p ↦ (hΓ p).1, fun e ↦ ?_, fun A hA ↦ ?_⟩
  · refine huniq (e, 0) _ _ (hΓ _) ?_
    obtain ⟨⟨a, U, V⟩, hU, hV, hgU⟩ := e
    refine ⟨hgt a, g a, hgU, point (s a), hV.point_mem, by simp [hgt], ?_⟩
    refine (sup_eq_left.2 (SetLike.coe_subset_coe.1 ?_)).symm
    simpa [point] using hsg a
  · obtain ⟨x, hx⟩ := A.val.nonempty
    obtain ⟨a, rfl⟩ := hsurj x
    obtain ⟨U, hU, hgU⟩ := hxA (g a) (hgt a) a (hsg a)
    obtain ⟨V, hV, hAV⟩ := hxA A hA a hx
    refine ⟨⟨(a, U, V), hU, hV, hgU⟩, huniq (⟨(a, U, V), hU, hV, hgU⟩, 1) _ _ (hΓ _) ?_⟩
    refine ⟨hA, point (s a), hU.point_mem, A, hAV, by simp [w.zero], ?_⟩
    refine (sup_eq_right.2 (SetLike.coe_subset_coe.1 ?_)).symm
    simpa [point] using hx

/-! ### Choosing homeomorphisms of the pseudo-arc continuously -/

attribute [local instance] TopologyByExample.Banach.homeomorphTopology

/-- Continuous maps from the Cantor set lift through open surjections defined on a completely
metrizable space. -/
private theorem exists_lift {G Y : Type*} [TopologicalSpace G] [IsCompletelyMetrizableSpace G]
    [TopologicalSpace Y] [T1Space Y] (φ : G → Y) (hφ : Continuous φ) (ho : IsOpenMap φ)
    (hs : Function.Surjective φ) (c : (ℕ → Bool) → Y) (hc : Continuous c) :
    ∃ h : (ℕ → Bool) → G, Continuous h ∧ ∀ d, φ (h d) = c d := by
  let := upgradeIsCompletelyMetrizable G
  obtain ⟨h, hh, hspec⟩ := exists_select (M := G) (fun _ d x r ↦ c d ∈ φ '' Metric.ball x r)
    (fun d ↦ by
      obtain ⟨g, hg⟩ := hs (c d)
      exact ⟨g, 1, one_pos, le_rfl, g, Metric.mem_ball_self one_pos, hg⟩)
    (fun n d x r hr hG ↦ by
      obtain ⟨g, hg, hgc⟩ := hG
      rw [Metric.mem_ball, dist_comm] at hg
      have h1 : 0 < min (r / 2) (r - dist x g) := lt_min (half_pos hr) (sub_pos.2 hg)
      refine ⟨g, _, h1, ?_, min_le_left _ _, g, Metric.mem_ball_self h1, hgc⟩
      linarith [min_le_right (r / 2) (r - dist x g)])
    (fun n d x r hG ↦ (ho _ Metric.isOpen_ball).preimage hc |>.mem_nhds hG)
  refine ⟨h, hh, fun d ↦ ?_⟩
  have : h d ∈ closure (φ ⁻¹' {c d}) := by
    refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hε) (show (1 / 2 : ℝ) < 1 by norm_num)
    obtain ⟨x, r, hr, ⟨g, hg, hgc⟩, hx⟩ := hspec d n
    refine ⟨g, hgc, ?_⟩
    rw [Metric.mem_ball] at hg
    have := dist_triangle (h d) x g
    rw [dist_comm (h d) x, dist_comm x g] at this
    linarith
  exact ((isClosed_singleton.preimage hφ).closure_eq ▸ this :)

/-- The pairs in the same composant, piece by piece. -/
private theorem exists_composant_pieces :
    ∃ C : ℕ → Set (P × P), (∀ k, IsClosed (C k)) ∧ ∀ x y, y ∈ composant x ↔ ∃ k, (x, y) ∈ C k := by
  have hne : (countableBasis P).Nonempty := by
    obtain ⟨x⟩ : Nonempty P := inferInstance
    obtain ⟨U, hU, -, -⟩ :=
      (isBasis_countableBasis P).exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨U, hU⟩
  obtain ⟨U, hU⟩ := (countable_countableBasis P).exists_eq_range hne
  refine ⟨fun k ↦ Conj5Cantor.componentRelation (U k)ᶜ, fun k ↦ ?_, fun x y ↦ ?_⟩
  · exact Conj5Cantor.isClosed_componentRelation
      (isOpen_of_mem_countableBasis (hU ▸ mem_range_self k)).isClosed_compl
  · rw [composant_eq_iUnion, mem_iUnion]
    constructor
    · rintro ⟨V, hV⟩
      obtain ⟨k, hk⟩ : V.val ∈ range U := hU ▸ V.property
      refine ⟨k, ?_⟩
      change y ∈ connectedComponentIn (U k)ᶜ x
      rw [hk]
      exact hV
    · rintro ⟨k, hk⟩
      exact ⟨⟨U k, hU ▸ mem_range_self k⟩, hk⟩

/-- A point chosen continuously outside two composants. -/
private theorem exists_outside (a : (ℕ → Bool) → P) (ha : Continuous a) (p : P) :
    ∃ b : (ℕ → Bool) → P, Continuous b ∧ ∀ d, b d ∉ composant p ∧ b d ∉ composant (a d) := by
  obtain ⟨C, hC, hmem⟩ := exists_composant_pieces
  obtain ⟨b, hb, hspec⟩ := exists_select (M := P)
    (fun n d x r ↦ ∀ y ∈ Metric.closedBall x r, ∀ k < n, (p, y) ∉ C k ∧ (a d, y) ∉ C k)
    (fun d ↦ ⟨p, 1, one_pos, le_rfl, fun y _ k hk ↦ absurd hk (Nat.not_lt_zero k)⟩)
    (fun n d x r hr hG ↦ by
      have hD : ({p, a d} : Set P).Countable := (Set.toFinite _).countable
      obtain ⟨y, hyD, hy⟩ := (PolishSpaces.pseudoArc_indecomposable.dense_compl_composants
        hD).exists_mem_open Metric.isOpen_ball ⟨x, Metric.mem_ball_self (half_pos hr)⟩
      have hout (z : P) (hz : z ∈ ({p, a d} : Set P)) : (z, y) ∉ C n := fun h ↦
        hyD (mem_biUnion hz ((hmem z y).2 ⟨n, h⟩))
      let B : Set P := {w | (p, w) ∈ C n} ∪ {w | (a d, w) ∈ C n}
      have hB : IsClosed B := ((hC n).preimage (Continuous.prodMk_right p)).union
        ((hC n).preimage (Continuous.prodMk_right (a d)))
      have hyB : y ∈ Bᶜ := by
        rintro (h | h)
        · exact hout p (mem_insert _ _) h
        · exact hout (a d) (mem_insert_of_mem _ rfl) h
      obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.1 hB.isOpen_compl y hyB
      rw [Metric.mem_ball, dist_comm] at hy
      have h1 : 0 < min (r / 2) (δ / 2) := lt_min (half_pos hr) (half_pos hδ)
      have h2 := min_le_left (r / 2) (δ / 2)
      refine ⟨y, _, h1, by linarith, h2, fun w hw k hk ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
      · refine hG w (Metric.mem_closedBall.2 ?_) k hk
        rw [Metric.mem_closedBall] at hw
        linarith [dist_triangle w y x, dist_comm x y]
      · have : w ∈ Bᶜ := hsub <| by
          rw [Metric.mem_closedBall] at hw
          rw [Metric.mem_ball]
          linarith [min_le_right (r / 2) (δ / 2)]
        exact ⟨fun h ↦ this (.inl h), fun h ↦ this (.inr h)⟩)
    (fun n d x r hG ↦ by
      have hopen (k : ℕ) : IsOpen
          {d' : ℕ → Bool | ∀ y ∈ Metric.closedBall x r, (a d', y) ∉ C k} := by
        have hR : IsClosed {z : (ℕ → Bool) × P |
            z.2 ∈ Metric.closedBall x r ∧ (a z.1, z.2) ∈ C k} :=
          (Metric.isClosed_closedBall.preimage continuous_snd).inter
            ((hC k).preimage ((ha.comp continuous_fst).prodMk continuous_snd))
        have := (isClosed_of_exists hR).isOpen_compl
        convert this using 1
        ext d'
        simp
      have : ∀ᶠ d' in 𝓝 d, ∀ k ∈ Iio n, ∀ y ∈ Metric.closedBall x r, (a d', y) ∉ C k :=
        (eventually_all_finite (finite_Iio n)).2 fun k hk ↦
          (hopen k).mem_nhds fun y hy ↦ (hG y hy k hk).2
      filter_upwards [this] with d' hd' y hy k hk
      exact ⟨(hG y hy k hk).1, hd' k hk y hy⟩)
  have h (d : ℕ → Bool) (k : ℕ) : (p, b d) ∉ C k ∧ (a d, b d) ∉ C k := by
    obtain ⟨x, r, -, hG, hx⟩ := hspec d (k + 1)
    exact hG (b d) (by rwa [Metric.mem_closedBall, dist_comm]) k k.lt_succ_self
  refine ⟨b, hb, fun d ↦ ⟨fun hc ↦ ?_, fun hc ↦ ?_⟩⟩
  · obtain ⟨k, hk⟩ := (hmem _ _).1 hc
    exact (h d k).1 hk
  · obtain ⟨k, hk⟩ := (hmem _ _).1 hc
    exact (h d k).2 hk

private theorem mem_composant_map (h : P ≃ₜ P) {x y : P} (hxy : y ∈ composant x) :
    h y ∈ composant (h x) := by
  obtain ⟨K, hKc, hK, hne, hx, hy⟩ := hxy
  refine ⟨h '' K, hKc.image h.continuous, hK.image h h.continuous.continuousOn, fun hu ↦ hne ?_,
    mem_image_of_mem h hx, mem_image_of_mem h hy⟩
  exact h.injective.image_injective (hu.trans (image_univ_of_surjective h.surjective).symm)

/-- Two continuous families of self-maps of the pseudo-arc: the first moves `q` to a chosen
point `b`, the second moves `p` to `b` and `q` to the prescribed point. -/
private theorem exists_families (a : (ℕ → Bool) → P) (ha : Continuous a) (p q : P)
    (hpq : q ∉ composant p) :
    ∃ (b : (ℕ → Bool) → P) (H K : (ℕ → Bool) × P → P), Continuous b ∧ Continuous H ∧
      Continuous K ∧ ∀ d, H (d, p) = p ∧ H (d, q) = b d ∧ K (d, p) = b d ∧ K (d, q) = a d := by
  obtain ⟨b, hb, hbs⟩ := exists_outside a ha p
  have := TopologyByExample.Banach.isTopologicalGroup_homeomorph P
  have := TopologyByExample.Banach.polishSpace_homeomorph P
  let R : Set (P × P) := {z | z.2 ∉ composant z.1}
  have hR : IsGδ R := by
    obtain ⟨C, hC, hmem⟩ := exists_composant_pieces
    have : R = ⋂ k, (C k)ᶜ := by
      ext z
      simp [R, hmem]
    rw [this]
    exact IsGδ.iInter_of_isOpen fun k ↦ (hC k).isOpen_compl
  have : PolishSpace R := hR.polishSpace
  let act (h : P ≃ₜ P) (z : R) : R := ⟨(h z.val.1, h z.val.2), fun hc ↦ z.property (by
    have := mem_composant_map h.symm hc
    rwa [h.symm_apply_apply, h.symm_apply_apply] at this)⟩
  have heval : Continuous fun v : (P ≃ₜ P) × P ↦ v.1 v.2 := by
    have h1 : Continuous fun h : P ≃ₜ P ↦ h.toContinuousMap :=
      TopologyByExample.Banach.isEmbedding_toContinuousMap.continuous
    exact (continuous_eval (F := C(P, P))).comp ((h1.comp continuous_fst).prodMk continuous_snd)
  have hact : Continuous fun v : (P ≃ₜ P) × R ↦ act v.1 v.2 := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · exact heval.comp (continuous_fst.prodMk
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)))
    · exact heval.comp (continuous_fst.prodMk
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)))
  have htr (x y : R) : ∃ h, act h x = y := by
    obtain ⟨h, h1, h2⟩ := PolishSpaces.pseudoArc_homeomorph_of_not_mem_composant
      x.property y.property
    exact ⟨h, Subtype.ext (Prod.ext h1 h2)⟩
  let z₀ : R := ⟨(p, q), hpq⟩
  have ho : IsOpenMap fun h ↦ act h z₀ :=
    TopologyByExample.PolishGroup.isOpenMap_orbit act hact (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) htr z₀
  have hc : Continuous fun h ↦ act h z₀ := hact.comp (continuous_id.prodMk continuous_const)
  have hlift (c : (ℕ → Bool) → R) (hcc : Continuous c) :=
    exists_lift (fun h ↦ act h z₀) hc ho (htr z₀) c hcc
  obtain ⟨h, hh, hhs⟩ := hlift (fun d ↦ ⟨(p, b d), (hbs d).1⟩)
    ((continuous_const.prodMk hb).subtype_mk _)
  obtain ⟨k, hk, hks⟩ := hlift (fun d ↦ ⟨(b d, a d), fun hc ↦ (hbs d).2 (mem_composant_symm hc)⟩)
    ((hb.prodMk ha).subtype_mk _)
  refine ⟨b, fun v ↦ h v.1 v.2, fun v ↦ k v.1 v.2, hb,
    heval.comp ((hh.comp continuous_fst).prodMk continuous_snd),
    heval.comp ((hk.comp continuous_fst).prodMk continuous_snd), fun d ↦ ?_⟩
  exact ⟨congrArg (fun z : R ↦ z.val.1) (hhs d), congrArg (fun z : R ↦ z.val.2) (hhs d),
    congrArg (fun z : R ↦ z.val.1) (hks d), congrArg (fun z : R ↦ z.val.2) (hks d)⟩

/-! ### Arc-like pieces with two ends -/

/-- A continuum with two ends, admitting fine maps onto the interval which send the ends to the
ends. -/
private structure Seg where
  Q : Type
  [met : MetricSpace Q]
  [cpt : CompactSpace Q]
  [con : ConnectedSpace Q]
  l : Q
  r : Q
  charts : HasEndpointCharts l r

attribute [instance] Seg.met Seg.cpt Seg.con

private def intervalSeg : Seg where
  Q := unitInterval
  l := 0
  r := 1
  charts ε hε := ⟨Subtype.val, continuous_subtypeVal, fun x ↦ x.property,
    fun t ht ↦ ⟨⟨t, ht⟩, rfl⟩, rfl, rfl, fun x y h ↦ by rwa [Subtype.ext h, dist_self]⟩

/-- Reverse the two ends. -/
private def Seg.rev (A : Seg) : Seg where
  Q := A.Q
  l := A.r
  r := A.l
  charts ε hε := by
    obtain ⟨u, hu, hu01, hs, ha, hb, hf⟩ := A.charts ε hε
    refine ⟨fun x ↦ 1 - u x, continuous_const.sub hu, fun x ↦ ?_, fun t ht ↦ ?_,
      by simp [hb], by simp [ha], fun x y h ↦ hf x y (by linarith)⟩
    · exact ⟨sub_nonneg.2 (hu01 x).2, sub_le_self _ (hu01 x).1⟩
    · obtain ⟨x, hx⟩ := hs (1 - t) ⟨sub_nonneg.2 ht.2, sub_le_self _ ht.1⟩
      exact ⟨x, by simp [hx]⟩

/-- The points of the one-point union of two pieces. -/
private abbrev Pts (A B : Seg) : Type := {z : A.Q × B.Q // z.2 = B.l ∨ z.1 = A.r}

private def inl (A B : Seg) (x : A.Q) : Pts A B := ⟨(x, B.l), .inl rfl⟩

private def inr (A B : Seg) (y : B.Q) : Pts A B := ⟨(A.r, y), .inr rfl⟩

private theorem cases_pts {A B : Seg} (z : Pts A B) :
    (∃ x, z = inl A B x) ∨ ∃ y, z = inr A B y := by
  obtain ⟨⟨x, y⟩, h | h⟩ := z
  · exact .inl ⟨x, Subtype.ext (Prod.ext rfl h)⟩
  · exact .inr ⟨y, Subtype.ext (Prod.ext h rfl)⟩

private theorem isClosed_pts (A B : Seg) :
    IsClosed {z : A.Q × B.Q | z.2 = B.l ∨ z.1 = A.r} :=
  (isClosed_eq continuous_snd continuous_const).union
    (isClosed_eq continuous_fst continuous_const)

private theorem continuous_inl (A B : Seg) : Continuous (inl A B) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem continuous_inr (A B : Seg) : Continuous (inr A B) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

private instance (A B : Seg) : CompactSpace (Pts A B) :=
  isCompact_iff_compactSpace.1 (isClosed_pts A B).isCompact

private instance (A B : Seg) : ConnectedSpace (Pts A B) := by
  have h : range (inl A B) ∪ range (inr A B) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    rcases cases_pts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    exacts [.inl (mem_range_self x), .inr (mem_range_self y)]
  refine connectedSpace_iff_univ.2 (h ▸ ?_)
  exact (isConnected_range (continuous_inl A B)).union
    ⟨inl A B A.r, mem_range_self _, B.l, rfl⟩ (isConnected_range (continuous_inr A B))

/-- The one-point union, joining the right end of `A` to the left end of `B`. -/
private def Seg.concat (A B : Seg) : Seg where
  Q := Pts A B
  l := inl A B A.l
  r := inr A B B.r
  charts ε hε := by
    obtain ⟨u, hu, hu01, hus, hua, hub, huf⟩ := A.charts (ε / 2) (half_pos hε)
    obtain ⟨v, hv, hv01, hvs, hva, hvb, hvf⟩ := B.charts (ε / 2) (half_pos hε)
    let f (z : Pts A B) : ℝ := (u z.val.1 + v z.val.2) / 2
    have hl (x) : f (inl A B x) = u x / 2 := by simp [f, inl, hva]
    have hr (y) : f (inr A B y) = (1 + v y) / 2 := by simp [f, inr, hub]
    have hmix (x y) (h : f (inl A B x) = f (inr A B y)) :
        dist (inl A B x) (inr A B y) < ε := by
      rw [hl, hr] at h
      have h1 := (hu01 x).2
      have h2 := (hv01 y).1
      have hx : dist x A.r < ε / 2 := huf _ _ (by linarith)
      have hy : dist B.l y < ε / 2 := hvf _ _ (by linarith)
      change max (dist x A.r) (dist B.l y) < ε
      exact max_lt (by linarith) (by linarith)
    refine ⟨f, ?_, fun z ↦ ?_, fun t ht ↦ ?_, by rw [hl, hua, zero_div],
      by rw [hr, hvb]; norm_num, fun z z' h ↦ ?_⟩
    · exact ((hu.comp (continuous_fst.comp continuous_subtypeVal)).add
        (hv.comp (continuous_snd.comp continuous_subtypeVal))).div_const _
    · have h1 := hu01 z.val.1
      have h2 := hv01 z.val.2
      exact ⟨div_nonneg (add_nonneg h1.1 h2.1) two_pos.le,
        (div_le_one two_pos).2 (by linarith [h1.2, h2.2])⟩
    · rcases le_total t (1 / 2) with h | h
      · obtain ⟨x, hx⟩ := hus (2 * t) ⟨by linarith [ht.1], by linarith⟩
        exact ⟨inl A B x, by rw [hl, hx]; ring⟩
      · obtain ⟨y, hy⟩ := hvs (2 * t - 1) ⟨by linarith, by linarith [ht.2]⟩
        exact ⟨inr A B y, by rw [hr, hy]; ring⟩
    · rcases cases_pts z with ⟨x, rfl⟩ | ⟨y, rfl⟩ <;>
        rcases cases_pts z' with ⟨x', rfl⟩ | ⟨y', rfl⟩
      · rw [hl, hl] at h
        have := huf x x' (by linarith)
        change max (dist x x') (dist B.l B.l) < ε
        rw [dist_self]
        exact max_lt (by linarith) hε
      · exact hmix _ _ h
      · rw [dist_comm]
        exact hmix _ _ h.symm
      · rw [hr, hr] at h
        have := hvf y y' (by linarith)
        change max (dist A.r A.r) (dist y y') < ε
        rw [dist_self]
        exact max_lt hε (by linarith)

open Classical in
/-- Glue two functions on the pieces. -/
private noncomputable def glue {A B : Seg} {Y : Type*} (f : A.Q → Y) (g : B.Q → Y)
    (z : Pts A B) : Y :=
  if z.val.2 = B.l then f z.val.1 else g z.val.2

private theorem glue_inl {A B : Seg} {Y : Type*} (f : A.Q → Y) (g : B.Q → Y) (x : A.Q) :
    glue f g (inl A B x) = f x := ite_eq_left rfl

private theorem glue_inr {A B : Seg} {Y : Type*} (f : A.Q → Y) (g : B.Q → Y)
    (h : f A.r = g B.l) (y : B.Q) : glue f g (inr A B y) = g y := by
  unfold glue inr
  split_ifs with hy
  · exact h.trans (congrArg g hy.symm)
  · rfl

private theorem continuous_glue {A B : Seg} {D Y : Type*} [TopologicalSpace D]
    [TopologicalSpace Y] (f : D × A.Q → Y) (g : D × B.Q → Y) (hf : Continuous f)
    (hg : Continuous g) (h : ∀ d, f (d, A.r) = g (d, B.l)) :
    Continuous fun v : D × Pts A B ↦ glue (fun x ↦ f (v.1, x)) (fun y ↦ g (v.1, y)) v.2 := by
  have hz : Continuous fun v : D × Pts A B ↦ v.2.val :=
    continuous_subtypeVal.comp continuous_snd
  let S : Set (D × Pts A B) := {v | v.2.val.2 = B.l}
  let T : Set (D × Pts A B) := {v | v.2.val.1 = A.r}
  have hS : IsClosed S := isClosed_eq (continuous_snd.comp hz) continuous_const
  have hT : IsClosed T := isClosed_eq (continuous_fst.comp hz) continuous_const
  have hcov : S ∪ T = univ := eq_univ_of_forall fun v ↦ v.2.property
  rw [← continuousOn_univ, ← hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hS hT
  · refine (hf.comp (continuous_fst.prodMk (continuous_fst.comp hz))).continuousOn.congr
      fun v (hv : v.2.val.2 = B.l) ↦ ?_
    exact ite_eq_left hv
  · refine (hg.comp (continuous_fst.prodMk (continuous_snd.comp hz))).continuousOn.congr
      fun v (hv : v.2.val.1 = A.r) ↦ ?_
    have : v.2 = inr A B v.2.val.2 := Subtype.ext (Prod.ext hv rfl)
    conv_lhs => rw [this]
    exact glue_inr _ _ (h _) _

/-- Apply maps to the two pieces. -/
private def pmap {A B A' B' : Seg} (f : A.Q → A'.Q) (g : B.Q → B'.Q) (hf : f A.r = A'.r)
    (hg : g B.l = B'.l) (z : Pts A B) : Pts A' B' :=
  ⟨(f z.val.1, g z.val.2), z.property.imp (fun h ↦ (congrArg g h).trans hg)
    fun h ↦ (congrArg f h).trans hf⟩

/-! ### The inverse limit of threefold pieces -/

/-- Three copies of a piece, end to end. -/
private def Seg.triple (B : Seg) : Seg := (B.concat B).concat B

private def child (B : Seg) (c : Fin 3) (x : B.Q) : B.triple.Q :=
  ![inl (B.concat B) B (inl B B x), inl (B.concat B) B (inr B B x), inr (B.concat B) B x] c

private theorem exists_child {B : Seg} (z : B.triple.Q) : ∃ c x, z = child B c x := by
  rcases cases_pts (A := B.concat B) (B := B) z with ⟨w, rfl⟩ | ⟨x, rfl⟩
  · rcases cases_pts (A := B) (B := B) w with ⟨x, rfl⟩ | ⟨x, rfl⟩
    exacts [⟨0, x, rfl⟩, ⟨1, x, rfl⟩]
  · exact ⟨2, x, rfl⟩

private theorem child_injective (B : Seg) (c : Fin 3) : Function.Injective (child B c) := by
  intro x y h
  fin_cases c
  · exact congrArg (fun z : Pts (B.concat B) B ↦ (show Pts B B from z.val.1).val.1) h
  · exact congrArg (fun z : Pts (B.concat B) B ↦ (show Pts B B from z.val.1).val.2) h
  · exact congrArg (fun z : Pts (B.concat B) B ↦ z.val.2) h

/-- A map between pieces preserving the ends. -/
private structure Hom (A B : Seg) where
  f : A.Q → B.Q
  cont : Continuous f
  surj : Function.Surjective f
  l : f A.l = B.l
  r : f A.r = B.r

private def Hom.double {A B : Seg} (φ : Hom A B) : Hom (A.concat A) (B.concat B) where
  f := pmap (A := A) (B := A) (A' := B) (B' := B) φ.f φ.f φ.r φ.l
  cont := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · exact φ.cont.comp (continuous_fst.comp continuous_subtypeVal)
    · exact φ.cont.comp (continuous_snd.comp continuous_subtypeVal)
  surj z := by
    rcases cases_pts (A := B) (B := B) z with ⟨y, rfl⟩ | ⟨y, rfl⟩
    · obtain ⟨x, rfl⟩ := φ.surj y
      exact ⟨inl A A x, Subtype.ext (Prod.ext rfl φ.l)⟩
    · obtain ⟨x, rfl⟩ := φ.surj y
      exact ⟨inr A A x, Subtype.ext (Prod.ext φ.r rfl)⟩
  l := Subtype.ext (Prod.ext φ.l φ.l)
  r := Subtype.ext (Prod.ext φ.r φ.r)

private def Hom.triple {A B : Seg} (φ : Hom A B) : Hom A.triple B.triple where
  f := pmap (A := A.concat A) (B := A) (A' := B.concat B) (B' := B) φ.double.f φ.f φ.double.r φ.l
  cont := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · exact φ.double.cont.comp (continuous_fst.comp continuous_subtypeVal)
    · exact φ.cont.comp (continuous_snd.comp continuous_subtypeVal)
  surj z := by
    rcases cases_pts (A := B.concat B) (B := B) z with ⟨y, rfl⟩ | ⟨y, rfl⟩
    · obtain ⟨x, rfl⟩ := φ.double.surj y
      exact ⟨inl (A.concat A) A x, Subtype.ext (Prod.ext rfl φ.l)⟩
    · obtain ⟨x, rfl⟩ := φ.surj y
      exact ⟨inr (A.concat A) A x, Subtype.ext (Prod.ext φ.double.r rfl)⟩
  l := Subtype.ext (Prod.ext φ.double.l φ.l)
  r := Subtype.ext (Prod.ext φ.double.r φ.r)

private theorem Hom.triple_child {A B : Seg} (φ : Hom A B) (c : Fin 3) (x : A.Q) :
    φ.triple.f (child A c x) = child B c (φ.f x) := by
  fin_cases c
  · exact Subtype.ext (Prod.ext (Subtype.ext (Prod.ext rfl φ.l)) φ.l)
  · exact Subtype.ext (Prod.ext (Subtype.ext (Prod.ext φ.r rfl)) φ.l)
  · exact Subtype.ext (Prod.ext φ.double.r rfl)

private def tower (L : Seg) : ℕ → Seg
  | 0 => L
  | n + 1 => (tower L n).triple

/-- The bonding maps: the middle copy is turned around by `J` at the first level. -/
private noncomputable def bond (L : Seg) (J : L.Q → L.Q) (hJ : Continuous J) (hl : J L.l = L.r)
    (hr : J L.r = L.l) : (n : ℕ) → Hom (tower L (n + 1)) (tower L n)
  | 0 =>
    { f := glue (A := L.concat L) (B := L) (glue (A := L) (B := L) id J) id
      cont := by
        have h1 : Continuous (glue (A := L) (B := L) id J) :=
          (continuous_glue (A := L) (B := L) (D := Unit) (fun v ↦ v.2) (fun v ↦ J v.2)
            continuous_snd (hJ.comp continuous_snd) fun _ ↦ hl.symm).comp
            (continuous_const.prodMk continuous_id : Continuous fun z : Pts L L ↦ ((), z))
        have h2 : glue (A := L) (B := L) id J (inr L L L.r) = L.l := by
          rw [glue_inr (A := L) (B := L) id J hl.symm]
          exact hr
        exact (continuous_glue (A := L.concat L) (B := L) (D := Unit)
          (fun v ↦ glue (A := L) (B := L) id J v.2) (fun v ↦ v.2)
          (h1.comp continuous_snd) continuous_snd fun _ ↦ h2).comp
          (continuous_const.prodMk continuous_id :
            Continuous fun z : Pts (L.concat L) L ↦ ((), z))
      surj := fun x ↦ ⟨inl (L.concat L) L (inl L L x), by
        refine (glue_inl (A := L.concat L) (B := L) _ _ _).trans ?_
        exact glue_inl (A := L) (B := L) _ _ _⟩
      l := (glue_inl (A := L.concat L) (B := L) _ _ _).trans (glue_inl (A := L) (B := L) _ _ _)
      r := by
        refine glue_inr (A := L.concat L) (B := L) _ _ ?_ L.r
        change glue (A := L) (B := L) id J (inr L L L.r) = L.l
        rw [glue_inr (A := L) (B := L) id J hl.symm]
        exact hr }
  | n + 1 => (bond L J hJ hl hr n).triple

private theorem bond_zero_child (L : Seg) (J : L.Q → L.Q) (hJ : Continuous J) (hl : J L.l = L.r)
    (hr : J L.r = L.l) (c : Fin 3) (x : L.Q) :
    (bond L J hJ hl hr 0).f (child L c x) = if c = 1 then J x else x := by
  have h2 : glue (A := L) (B := L) id J (inr L L L.r) = L.l := by
    rw [glue_inr (A := L) (B := L) id J hl.symm]
    exact hr
  fin_cases c
  · exact (glue_inl (A := L.concat L) (B := L) _ _ _).trans (glue_inl (A := L) (B := L) _ _ _)
  · exact (glue_inl (A := L.concat L) (B := L) _ _ _).trans
      (glue_inr (A := L) (B := L) id J hl.symm x)
  · exact glue_inr (A := L.concat L) (B := L) _ _ h2 x

/-- A map on a piece sending both ends to the base point. -/
private structure Based (A : Seg) {W : Type} [TopologicalSpace W] (w₀ : W) where
  f : A.Q → W
  cont : Continuous f
  l : f A.l = w₀
  r : f A.r = w₀

private noncomputable def Based.join {A : Seg} {W : Type} [TopologicalSpace W] {w₀ : W}
    (φ ψ χ : Based A w₀) : Based A.triple w₀ where
  f := glue (A := A.concat A) (B := A) (glue (A := A) (B := A) φ.f ψ.f) χ.f
  cont := by
    have h1 : Continuous (glue (A := A) (B := A) φ.f ψ.f) :=
      (continuous_glue (A := A) (B := A) (D := Unit) (fun v ↦ φ.f v.2) (fun v ↦ ψ.f v.2)
        (φ.cont.comp continuous_snd) (ψ.cont.comp continuous_snd)
        fun _ ↦ φ.r.trans ψ.l.symm).comp
        (continuous_const.prodMk continuous_id : Continuous fun z : Pts A A ↦ ((), z))
    have h2 : glue (A := A) (B := A) φ.f ψ.f (inr A A A.r) = χ.f A.l := by
      rw [glue_inr (A := A) (B := A) φ.f ψ.f (φ.r.trans ψ.l.symm), ψ.r, χ.l]
    exact (continuous_glue (A := A.concat A) (B := A) (D := Unit)
      (fun v ↦ glue (A := A) (B := A) φ.f ψ.f v.2) (fun v ↦ χ.f v.2)
      (h1.comp continuous_snd) (χ.cont.comp continuous_snd) fun _ ↦ h2).comp
      (continuous_const.prodMk continuous_id : Continuous fun z : Pts (A.concat A) A ↦ ((), z))
  l := (glue_inl (A := A.concat A) (B := A) _ _ _).trans
    ((glue_inl (A := A) (B := A) _ _ _).trans φ.l)
  r := by
    refine (glue_inr (A := A.concat A) (B := A) _ _ ?_ A.r).trans χ.r
    change glue (A := A) (B := A) φ.f ψ.f (inr A A A.r) = χ.f A.l
    rw [glue_inr (A := A) (B := A) φ.f ψ.f (φ.r.trans ψ.l.symm), ψ.r, χ.l]

private theorem Based.join_child {A : Seg} {W : Type} [TopologicalSpace W] {w₀ : W}
    (φ ψ χ : Based A w₀) (c : Fin 3) (x : A.Q) :
    (φ.join ψ χ).f (child A c x) = (![φ, ψ, χ] c).f x := by
  have h2 : glue (A := A) (B := A) φ.f ψ.f (inr A A A.r) = χ.f A.l := by
    rw [glue_inr (A := A) (B := A) φ.f ψ.f (φ.r.trans ψ.l.symm), ψ.r, χ.l]
  fin_cases c
  · exact (glue_inl (A := A.concat A) (B := A) _ _ _).trans (glue_inl (A := A) (B := A) _ _ _)
  · exact (glue_inl (A := A.concat A) (B := A) _ _ _).trans
      (glue_inr (A := A) (B := A) φ.f ψ.f (φ.r.trans ψ.l.symm) x)
  · exact glue_inr (A := A.concat A) (B := A) _ _ h2 x

private theorem exists_forall_of_antitone {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    (A : ℕ → Set Y) (hA : ∀ n, IsClosed (A n)) (hmono : ∀ n, A (n + 1) ⊆ A n)
    (hne : ∀ n, (A n).Nonempty) : ∃ y, ∀ n, y ∈ A n := by
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed A hmono
    hne (hA 0).isCompact hA
  exact ⟨y, mem_iInter.1 hy⟩

/-- Small changes of the parameter move a family of maps on a compact space only a little. -/
private theorem exists_agree {Y W : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [MetricSpace W] (F : (ℕ → Bool) × Y → W) (hF : Continuous F) {δ : ℝ} (hδ : 0 < δ) :
    ∃ k, ∀ d d' : ℕ → Bool, (∀ i < k, d i = d' i) → ∀ y, dist (F (d, y)) (F (d', y)) ≤ δ := by
  by_contra h
  push Not at h
  let A (k : ℕ) : Set ((ℕ → Bool) × (ℕ → Bool) × Y) :=
    {v | (∀ i < k, v.1 i = v.2.1 i) ∧ δ ≤ dist (F (v.1, v.2.2)) (F (v.2.1, v.2.2))}
  have hA (k : ℕ) : IsClosed (A k) := by
    refine IsClosed.and ?_ (isClosed_le continuous_const
      ((hF.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))).dist
        (hF.comp ((continuous_fst.comp continuous_snd).prodMk
          (continuous_snd.comp continuous_snd)))))
    have : {v : (ℕ → Bool) × (ℕ → Bool) × Y | ∀ i < k, v.1 i = v.2.1 i} =
        ⋂ i ∈ Iio k, {v | v.1 i = v.2.1 i} := by
      ext v
      simp
    rw [this]
    exact isClosed_biInter fun i _ ↦ isClosed_eq ((continuous_apply i).comp continuous_fst)
      ((continuous_apply i).comp (continuous_fst.comp continuous_snd))
  obtain ⟨⟨d, d', y⟩, hv⟩ := exists_forall_of_antitone A hA
    (fun k v hv ↦ ⟨fun i hi ↦ hv.1 i (Nat.lt_succ_of_lt hi), hv.2⟩)
    fun k ↦ by
      obtain ⟨d, d', hdd, y, hy⟩ := h k
      exact ⟨(d, d', y), hdd, hy.le⟩
  have : d = d' := funext fun i ↦ (hv (i + 1)).1 i i.lt_succ_self
  have := (hv 0).2
  subst d'
  rw [dist_self] at this
  exact absurd this (not_le.2 hδ)

/-- Extend a finite binary word by zeros. -/
private def extend (s : List Bool) (i : ℕ) : Bool := s.getD i false

section Limit

variable (L : Seg) (J : L.Q → L.Q) (hJ : Continuous J) (hl : J L.l = L.r) (hr : J L.r = L.l)
  {W : Type} [MetricSpace W] [CompactSpace W] (F : (ℕ → Bool) × L.Q → W) (hF : Continuous F)
  (w₀ : W) (hFl : ∀ d, F (d, L.l) = w₀) (hFr : ∀ d, F (d, L.r) = w₀)

/-- The thread through `y` which follows the binary sequence `d`. -/
private def follow (y : L.Q) : (n : ℕ) → (ℕ → Bool) → (tower L n).Q
  | 0, _ => y
  | n + 1, d => child (tower L n) (if d 0 then 2 else 0) (follow y n fun i ↦ d (i + 1))

/-- The maps of the pieces to `W`, one for each finite binary word. -/
private noncomputable def level : (n : ℕ) → List Bool → Based (tower L n) w₀
  | 0, s =>
    { f := fun z ↦ F (extend s, z)
      cont := hF.comp (continuous_const.prodMk continuous_id)
      l := hFl _
      r := hFr _ }
  | n + 1, s => (level n (s ++ [false])).join (level n (s ++ [false])) (level n (s ++ [true]))

omit [CompactSpace W] in
private theorem level_child (n : ℕ) (s : List Bool) (c : Fin 3) (x : (tower L n).Q) :
    (level L F hF w₀ hFl hFr (n + 1) s).f (child (tower L n) c x) =
      (level L F hF w₀ hFl hFr n (s ++ [decide (c = 2)])).f x := by
  refine (Based.join_child _ _ _ c x).trans ?_
  fin_cases c <;> rfl

omit [CompactSpace W] in
private theorem level_follow (y : L.Q) (n : ℕ) (d : ℕ → Bool) (s : List Bool) :
    (level L F hF w₀ hFl hFr n s).f (follow L y n d) =
      F (extend (s ++ List.ofFn fun i : Fin n ↦ d i), y) := by
  induction n generalizing d s with
  | zero =>
    rw [List.ofFn_zero, List.append_nil]
    rfl
  | succ n ih =>
    have hd : decide ((if d 0 then 2 else 0 : Fin 3) = 2) = d 0 := by cases d 0 <;> rfl
    refine (level_child L F hF w₀ hFl hFr n s _ _).trans ?_
    rw [ih, hd, List.ofFn_succ, List.append_assoc, List.singleton_append]
    rfl

/-- The threads of the inverse system. -/
private abbrev Threads (L : Seg) (J : L.Q → L.Q) (hJ : Continuous J) (hl : J L.l = L.r)
    (hr : J L.r = L.l) : Type :=
  {x : Π n, (tower L n).Q // ∀ n, (bond L J hJ hl hr n).f (x (n + 1)) = x n}

private theorem isClosed_threads :
    IsClosed {x : Π n, (tower L n).Q | ∀ n, (bond L J hJ hl hr n).f (x (n + 1)) = x n} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦
    isClosed_eq ((bond L J hJ hl hr n).cont.comp (continuous_apply (n + 1))) (continuous_apply n)

private instance : CompactSpace (Threads L J hJ hl hr) :=
  isCompact_iff_compactSpace.1 (isClosed_threads L J hJ hl hr).isCompact

private theorem exists_thread (n : ℕ) (z : (tower L n).Q) :
    ∃ x : Threads L J hJ hl hr, x.val n = z := by
  induction n with
  | zero =>
    let x : Π n, (tower L n).Q := fun n ↦
      Nat.rec (motive := fun n ↦ (tower L n).Q) z
        (fun m y ↦ Function.surjInv (bond L J hJ hl hr m).surj y) n
    exact ⟨⟨x, fun m ↦ Function.surjInv_eq (bond L J hJ hl hr m).surj (x m)⟩, rfl⟩
  | succ n ih =>
    obtain ⟨c, w, rfl⟩ := exists_child (B := tower L n) z
    obtain ⟨y, hy⟩ := ih w
    let x : Π m, (tower L m).Q := fun
      | 0 => (bond L J hJ hl hr 0).f (child L c (y.val 0))
      | m + 1 => child (tower L m) c (y.val m)
    refine ⟨⟨x, fun m ↦ ?_⟩, congrArg (child (tower L n) c) hy⟩
    cases m with
    | zero => rfl
    | succ m =>
      exact (Hom.triple_child (bond L J hJ hl hr m) c (y.val (m + 1))).trans
        (congrArg (child (tower L m) c) (y.property m))

/-- Every thread lies in one of the three copies. -/
private theorem exists_thread_child (x : Threads L J hJ hl hr) :
    ∃ (c : Fin 3) (y : Threads L J hJ hl hr),
      ∀ n, x.val (n + 1) = child (tower L n) c (y.val n) := by
  let S (n : ℕ) (c : Fin 3) : Prop := ∃ y, x.val (n + 1) = child (tower L n) c y
  have hS (n : ℕ) (c : Fin 3) (h : S (n + 1) c) : S n c := by
    obtain ⟨y, hy⟩ := h
    refine ⟨(bond L J hJ hl hr n).f y, ?_⟩
    rw [← x.property (n + 1), hy]
    exact Hom.triple_child (bond L J hJ hl hr n) c y
  have hmono {n m : ℕ} (h : n ≤ m) (c : Fin 3) (hc : S m c) : S n c := by
    induction h with
    | refl => exact hc
    | step _ ih => exact ih (hS _ _ hc)
  have : ∃ c, ∀ n, S n c := by
    by_contra h
    push Not at h
    choose N hN using h
    obtain ⟨c, y, hy⟩ := exists_child (B := tower L (N 0 + N 1 + N 2))
      (x.val (N 0 + N 1 + N 2 + 1))
    refine hN c (hmono ?_ c ⟨y, hy⟩)
    fin_cases c <;> dsimp <;> omega
  obtain ⟨c, hc⟩ := this
  choose y hy using hc
  refine ⟨c, ⟨y, fun n ↦ child_injective (tower L n) c ?_⟩, hy⟩
  refine (Hom.triple_child (bond L J hJ hl hr n) c (y (n + 1))).symm.trans ?_
  rw [← hy (n + 1), ← hy n]
  exact x.property (n + 1)

/-- The projection of the `n`-th piece to the first one. -/
private noncomputable def down : (n : ℕ) → (tower L n).Q → L.Q
  | 0 => id
  | n + 1 => fun z ↦ down n ((bond L J hJ hl hr n).f z)

private theorem down_thread (x : Threads L J hJ hl hr) (n : ℕ) :
    down L J hJ hl hr n (x.val n) = x.val 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change down L J hJ hl hr n ((bond L J hJ hl hr n).f (x.val (n + 1))) = _
    rw [x.property n, ih]

private theorem down_child (n : ℕ) (c : Fin 3) (x : (tower L n).Q) :
    down L J hJ hl hr (n + 1) (child (tower L n) c x) =
      if c = 1 then J (down L J hJ hl hr n x) else down L J hJ hl hr n x := by
  induction n with
  | zero => exact bond_zero_child L J hJ hl hr c x
  | succ n ih =>
    change down L J hJ hl hr (n + 1)
      ((bond L J hJ hl hr n).triple.f (child (tower L (n + 1)) c x)) = _
    rw [Hom.triple_child]
    exact ih _

omit [CompactSpace W] in
private theorem level_eq (hFJ : ∀ d y, F (d, J y) = F (d, y)) (n : ℕ) (s : List Bool)
    (z : (tower L n).Q) : ∃ u, (level L F hF w₀ hFl hFr n s).f z =
      F (extend (s ++ u), down L J hJ hl hr n z) := by
  induction n generalizing s with
  | zero => exact ⟨[], by rw [List.append_nil]; rfl⟩
  | succ n ih =>
    obtain ⟨c, x, rfl⟩ := exists_child (B := tower L n) z
    obtain ⟨u, hu⟩ := ih (s ++ [decide (c = 2)]) x
    refine ⟨decide (c = 2) :: u, ?_⟩
    rw [level_child, hu, down_child, List.append_assoc, List.singleton_append]
    split_ifs
    · rw [hFJ]
    · rfl

omit [CompactSpace W] in
private theorem dist_level (hFJ : ∀ d y, F (d, J y) = F (d, y)) {δ : ℝ} {k : ℕ}
    (hk : ∀ d d' : ℕ → Bool, (∀ i < k, d i = d' i) → ∀ y, dist (F (d, y)) (F (d', y)) ≤ δ)
    (n m : ℕ) (hnm : n ≤ m) (s : List Bool) (hs : k ≤ s.length + n)
    (x : Threads L J hJ hl hr) : dist ((level L F hF w₀ hFl hFr m s).f (x.val m))
      ((level L F hF w₀ hFl hFr n s).f (x.val n)) ≤ δ := by
  induction n generalizing m s x with
  | zero =>
    obtain ⟨u, hu⟩ := level_eq L J hJ hl hr F hF w₀ hFl hFr hFJ m s (x.val m)
    rw [hu, down_thread]
    refine hk _ _ (fun i hi ↦ ?_) _
    have hi' : i < s.length := by omega
    simp [extend, List.getElem?_append_left hi']
  | succ n ih =>
    obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
    obtain ⟨c, y, hy⟩ := exists_thread_child L J hJ hl hr x
    rw [hy m, hy n, level_child, level_child]
    refine ih m (by omega) _ ?_ y
    rw [List.length_append, List.length_singleton]
    omega

private theorem bond_follow (y : L.Q) (n : ℕ) (d : ℕ → Bool) :
    (bond L J hJ hl hr n).f (follow L y (n + 1) d) = follow L y n d := by
  induction n generalizing d with
  | zero =>
    refine (bond_zero_child L J hJ hl hr _ _).trans (ite_eq_right ?_)
    split_ifs <;> decide
  | succ n ih =>
    exact (Hom.triple_child (bond L J hJ hl hr n) _ _).trans
      (congrArg (child (tower L n) _) (ih _))

private noncomputable instance : MetricSpace (Threads L J hJ hl hr) :=
  letI : MetricSpace (Π n, (tower L n).Q) := PiCountable.metricSpace
  Subtype.metricSpace

/-- The inverse limit is a chainable continuum. -/
private theorem isChainable_threads :
    IsChainableContinuum (Threads L J hJ hl hr) := by
  let proj (n : ℕ) (x : Threads L J hJ hl hr) : (tower L n).Q := x.val n
  have hproj (n) : Continuous (proj n) := (continuous_apply n).comp continuous_subtypeVal
  have hps (n) : Function.Surjective (proj n) := exists_thread L J hJ hl hr n
  have hdet {n i : ℕ} (hin : i ≤ n) (x y : Threads L J hJ hl hr) (h : x.val n = y.val n) :
      x.val i = y.val i := by
    induction hin using Nat.decreasingInduction with
    | self => exact h
    | of_succ k _ ih => rw [← x.property k, ← y.property k, ih]
  have hsep (C : Set (Threads L J hJ hl hr × Threads L J hJ hl hr)) (hC : IsClosed C)
      (hne : ∀ p ∈ C, p.1 ≠ p.2) : ∃ n, ∀ p ∈ C, p.1.val n ≠ p.2.val n := by
    by_contra h
    push Not at h
    obtain ⟨p, hp⟩ := exists_forall_of_antitone (fun n ↦ C ∩ {p | proj n p.1 = proj n p.2})
      (fun n ↦ hC.inter (isClosed_eq ((hproj n).comp continuous_fst)
        ((hproj n).comp continuous_snd)))
      (fun n p hp ↦ ⟨hp.1, hdet n.le_succ p.1 p.2 hp.2⟩) fun n ↦ by
        obtain ⟨p, hp, h'⟩ := h n
        exact ⟨p, hp, h'⟩
    exact hne p (hp 0).1 (Subtype.ext (funext fun n ↦ (hp n).2))
  have hnt : Nontrivial L.Q := by
    obtain ⟨u, -, -, -, ha, hb, -⟩ := L.charts 1 one_pos
    exact ⟨L.l, L.r, fun h ↦ zero_ne_one (α := ℝ) (ha.symm.trans ((congrArg u h).trans hb))⟩
  have : Nontrivial (tower L 0).Q := hnt
  have : Nontrivial (Threads L J hJ hl hr) := (hps 0).nontrivial
  have : PreconnectedSpace (Threads L J hJ hl hr) := by
    refine preconnectedSpace_iff_clopen.2 fun U hU ↦ ?_
    by_contra h
    push Not at h
    obtain ⟨hU0, hU1⟩ := h
    obtain ⟨n, hn⟩ := hsep (U ×ˢ Uᶜ) (hU.isClosed.prod hU.isOpen.isClosed_compl)
      fun p hp heq ↦ hp.2 (heq ▸ hp.1)
    have hA : IsClosed (proj n '' U) := (hU.isClosed.isCompact.image (hproj n)).isClosed
    have hB : IsClosed (proj n '' Uᶜ) :=
      (hU.isOpen.isClosed_compl.isCompact.image (hproj n)).isClosed
    have hAB : (proj n '' U)ᶜ = proj n '' Uᶜ := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, rfl⟩ := hps n z
        exact ⟨x, fun hx ↦ hz (mem_image_of_mem _ hx), rfl⟩
      · rintro ⟨x, hx, rfl⟩ ⟨y, hy, h⟩
        exact hn (y, x) ⟨hy, hx⟩ h
    have hAo : IsOpen (proj n '' U) := by
      rw [← compl_compl (proj n '' U), hAB]
      exact hB.isOpen_compl
    have huniv := IsClopen.eq_univ ⟨hA, hAo⟩ (hU0.image (proj n))
    obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem U).1 hU1
    have hx' : proj n x ∈ (proj n '' U)ᶜ := hAB ▸ mem_image_of_mem _ hx
    exact hx' (huniv ▸ mem_univ _)
  have : ConnectedSpace (Threads L J hJ hl hr) :=
    { toNonempty := inferInstance }
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := hsep {p | ε ≤ dist p.1 p.2} (isClosed_le continuous_const continuous_dist)
    fun p hp h ↦ by
      change ε ≤ dist p.1 p.2 at hp
      rw [h, dist_self] at hp
      exact absurd hp (not_le.2 hε)
  have hη : ∃ η > 0, ∀ x y : Threads L J hJ hl hr, ε ≤ dist x y →
      η ≤ dist (x.val n) (y.val n) := by
    rcases {p : Threads L J hJ hl hr × Threads L J hJ hl hr |
        ε ≤ dist p.1 p.2}.eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, fun x y hxy ↦ absurd (show (x, y) ∈ (∅ : Set _) from h ▸ hxy) id⟩
    obtain ⟨p, hp, hmin⟩ := (isClosed_le continuous_const continuous_dist).isCompact
      |>.exists_isMinOn h (((hproj n).comp continuous_fst).dist
        ((hproj n).comp continuous_snd)).continuousOn
    exact ⟨_, dist_pos.2 (hn p hp), fun x y hxy ↦ hmin (a := (x, y)) hxy⟩
  obtain ⟨η, hη, hη'⟩ := hη
  obtain ⟨u, hu, hu01, hus, -, -, huf⟩ := (tower L n).charts η hη
  refine ⟨fun x ↦ ⟨u (proj n x), hu01 _⟩, (hu.comp (hproj n)).subtype_mk _, fun t ↦ ?_,
    fun t x y hx hy ↦ ?_⟩
  · obtain ⟨z, hz⟩ := hus t.val t.property
    obtain ⟨x, rfl⟩ := hps n z
    exact ⟨x, Subtype.ext hz⟩
  · by_contra h
    exact absurd (huf _ _ (congrArg Subtype.val (hx.trans hy.symm)))
      (not_lt.2 (hη' x y (not_lt.1 h)))

include L J hJ hl hr hF hFl hFr in
/-- A compactum swept out by a suitable family of maps on a piece is weakly chainable. -/
private theorem exists_chainable_surjection (hFJ : ∀ d y, F (d, J y) = F (d, y))
    (hFs : Function.Surjective F) : ∃ (Z : Type) (_ : MetricSpace Z) (f : Z → W),
      IsChainableContinuum Z ∧ Continuous f ∧ Function.Surjective f := by
  let G (n : ℕ) (x : Threads L J hJ hl hr) : W := (level L F hF w₀ hFl hFr n []).f (x.val n)
  have hG (n) : Continuous (G n) :=
    (level L F hF w₀ hFl hFr n []).cont.comp ((continuous_apply n).comp continuous_subtypeVal)
  have hcau (δ : ℝ) (hδ : 0 < δ) : ∃ k, ∀ n ≥ k, ∀ m ≥ n, ∀ x, dist (G m x) (G n x) ≤ δ := by
    obtain ⟨k, hk⟩ := exists_agree F hF hδ
    exact ⟨k, fun n hn m hm x ↦ dist_level L J hJ hl hr F hF w₀ hFl hFr hFJ hk n m hm []
      (by simpa using hn) x⟩
  have hlim (x : Threads L J hJ hl hr) : ∃ w, Tendsto (fun n ↦ G n x) atTop (𝓝 w) := by
    refine cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff'.2 fun ε hε ↦ ?_)
    obtain ⟨k, hk⟩ := hcau (ε / 2) (half_pos hε)
    exact ⟨k, fun m hm ↦ (hk k le_rfl m hm x).trans_lt (half_lt_self hε)⟩
  choose Φ hΦ using hlim
  have hΦc : Continuous Φ := by
    have : TendstoUniformly G Φ atTop := by
      refine Metric.tendstoUniformly_iff.2 fun ε hε ↦ ?_
      obtain ⟨k, hk⟩ := hcau (ε / 2) (half_pos hε)
      refine eventually_atTop.2 ⟨k, fun n hn x ↦ ?_⟩
      refine (le_of_tendsto ((hΦ x).dist tendsto_const_nhds) ?_).trans_lt (half_lt_self hε)
      exact eventually_atTop.2 ⟨n, fun m hm ↦ hk n hn m hm x⟩
    exact this.continuous (Frequently.of_forall hG)
  have hΦs : Function.Surjective Φ := by
    intro w
    obtain ⟨⟨d, y⟩, rfl⟩ := hFs w
    let x : Threads L J hJ hl hr :=
      ⟨fun n ↦ follow L y n d, fun n ↦ bond_follow L J hJ hl hr y n d⟩
    refine ⟨x, tendsto_nhds_unique (hΦ x) (Metric.tendsto_atTop.2 fun ε hε ↦ ?_)⟩
    obtain ⟨k, hk⟩ := exists_agree F hF (half_pos hε)
    refine ⟨k, fun n hn ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
    change dist ((level L F hF w₀ hFl hFr n []).f (follow L y n d)) (F (d, y)) ≤ _
    rw [level_follow]
    refine hk _ _ (fun i hi ↦ ?_) _
    have hin : i < n := hi.trans_le hn
    simp [extend, hin]
  exact ⟨_, inferInstance, Φ, isChainable_threads L J hJ hl hr, hΦc, hΦs⟩

end Limit

/-! ### Assembly -/

/-- Two copies of a piece, the second one reversed. -/
private def Seg.double (A : Seg) : Seg := A.concat A.rev

/-- The exchange of the two copies. -/
private def Seg.swap (A : Seg) (z : A.double.Q) : A.double.Q :=
  ⟨((show A.Q from z.val.2), (show A.rev.Q from z.val.1)), z.property.symm⟩

private theorem Seg.continuous_swap (A : Seg) : Continuous A.swap := by
  refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
  · exact continuous_snd.comp continuous_subtypeVal
  · exact continuous_fst.comp continuous_subtypeVal

private theorem glue_forall {A B : Seg} {Y : Type*} {Q : Y → Prop} {f : A.Q → Y} {g : B.Q → Y}
    (hf : ∀ x, Q (f x)) (hg : ∀ y, Q (g y)) (z : Pts A B) : Q (glue f g z) := by
  unfold glue
  split_ifs
  exacts [hf _, hg _]

/-- A Whitney level of a continuum which is an image of the pseudo-arc is an image of a
chainable continuum. -/
private theorem exists_level_surjection {X : Type} [MetricSpace X] [CompactSpace X]
    (w : Whitney X) {t : ℝ} (ht : 0 ≤ t) {s : P → X} (hs : Continuous s)
    (hsurj : Function.Surjective s) {G₀ : Cont X} (hG₀ : (G₀.val : Set X) = univ)
    (htG : t < w.μ G₀) : Nontrivial {A : Cont X // w.μ A = t} ∧
      ∃ (Z : Type) (_ : MetricSpace Z) (f : Z → {A : Cont X // w.μ A = t}),
        IsChainableContinuum Z ∧ Continuous f ∧ Function.Surjective f := by
  obtain ⟨g, hg, hsg, hgt⟩ := exists_levelMap w ht hs hsurj hG₀ htG
  have hnt : Nontrivial {A : Cont X // w.μ A = t} := by
    obtain ⟨a₀⟩ : Nonempty P := inferInstance
    by_cases h : ∀ a, g a = g a₀
    · have huniv : (g a₀).val = G₀.val := by
        refine SetLike.coe_injective ?_
        rw [hG₀]
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨a, rfl⟩ := hsurj x
        have := hsg a
        rwa [h a] at this
      have := hgt a₀
      rw [show g a₀ = G₀ from Subtype.ext huniv] at this
      exact absurd this htG.ne'
    · obtain ⟨a, ha⟩ := not_forall.1 h
      exact ⟨⟨g a, hgt a⟩, ⟨g a₀, hgt a₀⟩, fun h ↦ ha (congrArg Subtype.val h)⟩
  refine ⟨hnt, ?_⟩
  obtain ⟨E, _, _, _, a, Γ, ha, hΓ, hΓt, hΓ0, hΓ1⟩ := exists_paths w ht hs hsurj hg hsg hgt
  obtain ⟨e, he, hes⟩ := exists_nat_bool_continuous_surjective_of_compact E
  obtain ⟨p, q, hpq⟩ := exists_distinct_composants PolishSpaces.pseudoArc_indecomposable
  obtain ⟨b, H, K, -, hH, hK, hfam⟩ := exists_families (a ∘ e) (ha.comp he) p q hpq
  -- the block: two pseudo-arcs and an interval
  let A : Seg :=
    { Q := P
      l := p
      r := q
      charts := endpoint_charts PseudoArcConstruction.hasNestedSubcontinua
        OpenProblems.Solutions.PseudoArcExtension.fineChains_pseudoArc hpq }
  let M : Seg := (A.concat A).concat intervalSeg
  let F₁ (v : (ℕ → Bool) × (A.concat A).Q) : Cont X :=
    glue (A := A) (B := A) (fun y ↦ g (H (v.1, y))) (fun y ↦ g (K (v.1, y))) v.2
  have hj₁ (d : ℕ → Bool) : g (H (d, A.r)) = g (K (d, A.l)) := by
    change g (H (d, q)) = g (K (d, p))
    rw [(hfam d).2.1, (hfam d).2.2.1]
  have hF₁ : Continuous F₁ := continuous_glue (A := A) (B := A) (fun v ↦ g (H v))
    (fun v ↦ g (K v)) (hg.comp hH) (hg.comp hK) hj₁
  have hj₂ (d : ℕ → Bool) : F₁ (d, (A.concat A).r) = Γ (e d, intervalSeg.l) := by
    refine (glue_inr (A := A) (B := A) _ _ (hj₁ d) A.r).trans ?_
    change g (K (d, q)) = Γ (e d, 0)
    rw [(hfam d).2.2.2, hΓ0]
    rfl
  let F₂ (v : (ℕ → Bool) × M.Q) : Cont X :=
    glue (A := A.concat A) (B := intervalSeg) (fun x ↦ F₁ (v.1, x))
      (fun σ ↦ Γ (e v.1, σ)) v.2
  have hF₂ : Continuous F₂ := continuous_glue (A := A.concat A) (B := intervalSeg) F₁
    (fun v ↦ Γ (e v.1, v.2)) hF₁
    (hΓ.comp ((he.comp continuous_fst).prodMk continuous_snd)) hj₂
  have hF₂l (d : ℕ → Bool) : F₂ (d, M.l) = g p := by
    refine (glue_inl (A := A.concat A) (B := intervalSeg) _ _ _).trans ?_
    refine (glue_inl (A := A) (B := A) _ _ _).trans ?_
    exact congrArg g (hfam d).1
  have hF₂r (d : ℕ → Bool) : F₂ (d, M.r) = Γ (e d, 1) :=
    glue_inr (A := A.concat A) (B := intervalSeg) _ _ (hj₂ d) _
  -- the block doubled
  let F₃ (v : (ℕ → Bool) × M.double.Q) : Cont X :=
    glue (A := M) (B := M.rev) (fun x ↦ F₂ (v.1, x)) (fun x ↦ F₂ (v.1, x)) v.2
  have hF₃ : Continuous F₃ := continuous_glue (A := M) (B := M.rev) F₂ F₂ hF₂ hF₂ fun _ ↦ rfl
  have hF₃t (v) : w.μ (F₃ v) = t :=
    glue_forall (A := M) (B := M.rev) (Q := fun B ↦ w.μ B = t)
      (f := fun x ↦ F₂ (v.1, x)) (g := fun x ↦ F₂ (v.1, x))
      (fun x ↦ glue_forall (Q := fun B ↦ w.μ B = t)
        (fun y ↦ glue_forall (Q := fun B ↦ w.μ B = t) (fun _ ↦ hgt _) (fun _ ↦ hgt _) y)
        (fun _ ↦ hΓt _) x)
      (fun x ↦ glue_forall (Q := fun B ↦ w.μ B = t)
        (fun y ↦ glue_forall (Q := fun B ↦ w.μ B = t) (fun _ ↦ hgt _) (fun _ ↦ hgt _) y)
        (fun _ ↦ hΓt _) x) v.2
  let F (v : (ℕ → Bool) × M.double.Q) : {A : Cont X // w.μ A = t} := ⟨F₃ v, hF₃t v⟩
  have hswap (d : ℕ → Bool) (z : M.double.Q) : F (d, M.swap z) = F (d, z) := by
    refine Subtype.ext ?_
    rcases cases_pts (A := M) (B := M.rev) z with ⟨x, rfl⟩ | ⟨x, rfl⟩
    · have : M.swap (inl M M.rev x) = inr M M.rev x := Subtype.ext rfl
      change F₃ (d, M.swap (inl M M.rev x)) = F₃ (d, inl M M.rev x)
      rw [this]
      exact (glue_inr (A := M) (B := M.rev) (fun y ↦ F₂ (d, y)) (fun y ↦ F₂ (d, y)) rfl x).trans
        (glue_inl (A := M) (B := M.rev) (fun y ↦ F₂ (d, y)) (fun y ↦ F₂ (d, y)) x).symm
    · have : M.swap (inr M M.rev x) = inl M M.rev x := Subtype.ext rfl
      change F₃ (d, M.swap (inr M M.rev x)) = F₃ (d, inr M M.rev x)
      rw [this]
      exact (glue_inl (A := M) (B := M.rev) (fun y ↦ F₂ (d, y)) (fun y ↦ F₂ (d, y)) x).trans
        (glue_inr (A := M) (B := M.rev) (fun y ↦ F₂ (d, y)) (fun y ↦ F₂ (d, y)) rfl x).symm
  have hl : M.swap M.double.l = M.double.r := Subtype.ext rfl
  have hr : M.swap M.double.r = M.double.l := Subtype.ext rfl
  have hFl (d : ℕ → Bool) : F (d, M.double.l) = ⟨g p, hgt p⟩ :=
    Subtype.ext ((glue_inl (A := M) (B := M.rev) (fun y ↦ F₂ (d, y)) (fun y ↦ F₂ (d, y))
      M.l).trans (hF₂l d))
  have hFr (d : ℕ → Bool) : F (d, M.double.r) = ⟨g p, hgt p⟩ := by
    rw [← hl, hswap, hFl]
  have hFs : Function.Surjective F := by
    rintro ⟨B, hB⟩
    obtain ⟨c, hc⟩ := hΓ1 B hB
    obtain ⟨d, rfl⟩ := hes c
    refine ⟨(d, inl M M.rev M.r), Subtype.ext ?_⟩
    exact (glue_inl (A := M) (B := M.rev) (fun y ↦ F₂ (d, y)) (fun y ↦ F₂ (d, y))
      M.r).trans ((hF₂r d).trans hc)
  have : CompactSpace {A : Cont X // w.μ A = t} :=
    isCompact_iff_compactSpace.1 (isClosed_eq w.cont continuous_const).isCompact
  exact exists_chainable_surjection M.double M.swap M.continuous_swap hl hr F
    (hF₃.subtype_mk _) ⟨g p, hgt p⟩ hFl hFr hswap hFs

/-- Weak chainability of a continuum passes to its positive Whitney levels. -/
public theorem proved :
    OpenProblems.HoustonAndNadlerContinua.KatoWeakChainabilityIsWhitneyProperty := by
  intro X _ μ hX hμ t ht ⟨K₀, hK₀, htK⟩
  obtain ⟨⟨⟨-, hXc, -, hXt⟩, hXm⟩, Y, _, f, hY, hf, hfs⟩ := hX
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨s, hs, hss⟩ := exists_pseudoArc_surjection Y hY
  let e := contEquiv X
  let w : Whitney X :=
    { μ := fun A ↦ μ (e.symm A)
      cont := hμ.1.comp e.symm.continuous
      zero := fun x ↦ hμ.2.1 x _ rfl
      strict := fun A B h ↦ hμ.2.2 _ _ h }
  have hw (K : SubcontinuumHyperspace X) : w.μ (e K) = μ K :=
    congrArg μ (e.symm_apply_apply K)
  obtain ⟨hnt, Z, mZ, φ, hZ, hφ, hφs⟩ := exists_level_surjection w ht.le (hf.comp hs)
    (hfs.comp hss) (G₀ := e K₀) hK₀ (by rwa [hw])
  let h : ↥(μ ⁻¹' {t}) ≃ₜ {A : Cont X // w.μ A = t} :=
    Homeomorph.subtype e fun K ↦ by rw [hw]; rfl
  have hcont : Continuous (h.symm ∘ φ) := h.symm.continuous.comp hφ
  have hsur : Function.Surjective (h.symm ∘ φ) := h.symm.surjective.comp hφs
  have : CompactSpace {A : Cont X // w.μ A = t} :=
    isCompact_iff_compactSpace.1 (isClosed_eq w.cont continuous_const).isCompact
  have : ConnectedSpace Z := hZ.1.1.2.2.1
  have : Nontrivial ↥(μ ⁻¹' {t}) := h.toEquiv.nontrivial
  have : CompactSpace ↥(μ ⁻¹' {t}) := h.symm.compactSpace
  have : ConnectedSpace ↥(μ ⁻¹' {t}) := hsur.connectedSpace hcont
  have : T2Space ↥(μ ⁻¹' {t}) := h.symm.t2Space
  have : TopologicalSpace.MetrizableSpace ↥(μ ⁻¹' {t}) := h.isEmbedding.metrizableSpace
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    Z, mZ, h.symm ∘ φ, hZ, hcont, hsur⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0337
