/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1835.Hyper
public import TopologyByExample.OpenProblems.Solutions.TbeOp1835.Setup

/-!
# A compatible metric with a non-Baire Wijsman hyperspace

Let `(X, d₀)` be a metric space which is not Baire. We build a metric `d` on `X` inducing the same
topology whose Wijsman hyperspace is not Baire (`exists_bad_metric`).

Some nonempty open set `M ⊆ B(c, 1/2)` is covered by closed sets `H n` with empty interior. It has
a second point `v`; for small `ρ` the balls `B(c, ρ)` and `B(v, ρ)` lie in `M` and are far apart.
The closure of `B(v, ρ)` is not compact, so it contains an injective sequence `q j` with no
accumulation point. Around `q j` we take a ball of radius `r j ≤ 2⁻ʲ` containing no other `q i`
and missing `B(c, ρ)`; these balls form a locally finite family. Put
`F n = (H n ∩ closedBall c (1/2)) \ ⋃ j, B(q j, r j)`, which covers `B(c, ρ)`. For each `j`, with
`n = (Nat.unpair j).1`, let `τ j` be the function equal to `1` at `q j` and to
`-min(1/4, d₀(·, F n))` off the ball `B(q j, r j)`. The new metric is
`d(x, y) = max (d₀(x, y)) (sup j, |τ j x - τ j y|)`, the metric pulled back along the embedding
`x ↦ (x, (τ j x)ⱼ)` into `X × (ℕ →ᵇ ℝ)`. The points `p n k = q (Nat.pair n k)` then satisfy the
hypotheses of `not_baireSpace_wijsman`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

variable {X : Type*}

/-- A metric space which is not Baire carries a compatible metric whose Wijsman hyperspace is not
Baire. -/
theorem exists_bad_metric [m₀ : MetricSpace X] (hX : ¬ BaireSpace X) :
    ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace =
        m₀.toUniformSpace.toTopologicalSpace ∧
      ¬ @BaireSpace (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@wijsmanTopology X m) := by
  obtain ⟨M₀, hM₀o, ⟨c, hc⟩, H, hHc, hH, hM₀H⟩ := exists_meagre_open hX
  set M := M₀ ∩ ball c (1 / 2) with hMdef
  have hMo : IsOpen M := hM₀o.inter isOpen_ball
  have hcM : c ∈ M := ⟨hc, mem_ball_self (by norm_num)⟩
  have hMH : M ⊆ ⋃ n, H n := inter_subset_left.trans hM₀H
  obtain ⟨v, hvM, hvc⟩ := exists_ne_of_meagre hMo hH hMH hcM
  obtain ⟨ρ₁, hρ₁, hρ₁M⟩ := Metric.isOpen_iff.1 hMo c hcM
  obtain ⟨ρ₂, hρ₂, hρ₂M⟩ := Metric.isOpen_iff.1 hMo v hvM
  have hcv : 0 < dist c v := dist_pos.2 hvc.symm
  set ρ := min (min ρ₁ ρ₂) (dist c v / 3) with hρdef
  have hρ : 0 < ρ := lt_min (lt_min hρ₁ hρ₂) (by positivity)
  have hρc : ball c ρ ⊆ M :=
    (ball_subset_ball ((min_le_left _ _).trans (min_le_left _ _))).trans hρ₁M
  have hρv : ball v ρ ⊆ M :=
    (ball_subset_ball ((min_le_left _ _).trans (min_le_right _ _))).trans hρ₂M
  have hρ3 : 3 * ρ ≤ dist c v := by
    have := min_le_right (min ρ₁ ρ₂) (dist c v / 3)
    linarith
  have hK := not_isCompact_closure isOpen_ball ⟨v, mem_ball_self hρ⟩ hHc hH (hρv.trans hMH)
  obtain ⟨q, hqinj, hqK, hqloc⟩ := exists_discrete_seq isClosed_closure hK
  have hqv : ∀ j, dist (q j) v ≤ ρ := fun j => closure_ball_subset_closedBall (hqK j)
  have hqc : ∀ j, dist (q j) c ≤ 1 / 2 := fun j => by
    have : closure (ball v ρ) ⊆ closedBall c (1 / 2) :=
      (closure_mono (hρv.trans inter_subset_right)).trans closure_ball_subset_closedBall
    exact this (hqK j)
  -- radii: small, below `ρ`, and isolating `q j` from the other terms
  have hrad : ∀ j, ∃ r > 0, r ≤ (1 / 2) ^ j ∧ r ≤ ρ ∧ ∀ i, i ≠ j → r ≤ dist (q i) (q j) := by
    intro j
    obtain ⟨ε, hε, hεq⟩ := exists_isolating_radius hqinj hqloc j
    refine ⟨min (min ε ((1 / 2) ^ j)) ρ, lt_min (lt_min hε (by positivity)) hρ,
      (min_le_left _ _).trans (min_le_right _ _), min_le_right _ _, fun i hij => ?_⟩
    by_contra hlt
    push Not at hlt
    exact hij (hεq i (mem_ball.2 (hlt.trans_le ((min_le_left _ _).trans (min_le_left _ _)))))
  choose r hr hrpow hrρ hrsep using hrad
  -- the balls `B(q j, r j)` form a locally finite family
  have hLF : ∀ x, ∃ δ > 0, {j | (ball x δ ∩ ball (q j) (r j)).Nonempty}.Finite := by
    intro x
    obtain ⟨δ₀, hδ₀, hfin⟩ := hqloc x
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hδ₀) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨δ₀ / 2, half_pos hδ₀, (hfin.union (finite_lt_nat N)).subset ?_⟩
    rintro j ⟨y, hy1, hy2⟩
    by_cases hjN : j < N
    · exact Or.inr hjN
    · left
      change dist (q j) x < δ₀
      have : r j ≤ (1 / 2) ^ N :=
        (hrpow j).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (not_lt.1 hjN))
      have := dist_triangle (q j) y x
      rw [mem_ball] at hy1 hy2
      rw [dist_comm] at hy2
      linarith
  set Bs : Set X := ⋃ j, ball (q j) (r j) with hBs
  set F : ℕ → Set X := fun n => (H n ∩ closedBall c (1 / 2)) \ Bs with hFdef
  have hFc : ∀ n, IsClosed (F n) := fun n =>
    ((hHc n).inter isClosed_closedBall).sdiff (isOpen_iUnion fun _ => isOpen_ball)
  have hFH : ∀ n, F n ⊆ H n := fun n => sdiff_subset.trans inter_subset_left
  -- the coordinate functions
  set τ : ℕ → X → ℝ := fun j => bump (q j) (r j) (cap (F (Nat.unpair j).1)) with hτdef
  have hτmem : ∀ j x, - (1 / 4) ≤ τ j x ∧ τ j x ≤ 1 := fun j x =>
    bump_mem _ (hr j) (cap_nonneg _ _) (cap_le _ _)
  have hτoff : ∀ j x, r j ≤ dist x (q j) → τ j x = - cap (F (Nat.unpair j).1) x :=
    fun j x h => bump_eq_of_le (hr j) (cap_le _ _) h
  have hτself : ∀ j, τ j (q j) = 1 := fun j => bump_self _ _ (cap_nonneg _ _)
  have hτc : ∀ j, Continuous (τ j) := fun j => continuous_bump _ _ (continuous_cap _)
  let T : X → (ℕ →ᵇ ℝ) := fun x => mkOfDiscrete (fun j => τ j x) (5 / 4) (fun i j => by
    rw [Real.dist_eq, abs_le]
    have := hτmem i x
    have := hτmem j x
    constructor <;> linarith)
  have hTapp : ∀ x j, T x j = τ j x := fun _ _ => rfl
  have hT : Continuous T := by
    rw [Metric.continuous_iff']
    intro x ε hε
    obtain ⟨δ, hδ, hfin⟩ := hLF x
    have h1 : ∀ᶠ y in 𝓝 x, ∀ j ∈ {j | (ball x δ ∩ ball (q j) (r j)).Nonempty},
        dist (τ j y) (τ j x) < ε / 2 :=
      (eventually_all_finite hfin).2 fun j _ =>
        (Metric.continuous_iff'.1 (hτc j)) x (ε / 2) (by positivity)
    have h2 : ∀ᶠ y in 𝓝 x, y ∈ ball x (min δ (ε / 2)) := ball_mem_nhds x (by positivity)
    filter_upwards [h1, h2] with y hy1 hy2
    rw [mem_ball] at hy2
    refine lt_of_le_of_lt ((dist_le (by positivity)).2 fun j => ?_) (half_lt_self hε)
    rw [hTapp, hTapp]
    by_cases hj : (ball x δ ∩ ball (q j) (r j)).Nonempty
    · exact (hy1 j hj).le
    · have hy : r j ≤ dist y (q j) := not_lt.1 fun h =>
        hj ⟨y, mem_ball.2 (hy2.trans_le (min_le_left _ _)), mem_ball.2 h⟩
      have hx : r j ≤ dist x (q j) := not_lt.1 fun h => hj ⟨x, mem_ball_self hδ, mem_ball.2 h⟩
      rw [hτoff j y hy, hτoff j x hx, dist_neg_neg]
      exact (dist_cap_le _ y x).trans (hy2.trans_le (min_le_right _ _)).le
  let Φ : X → X × (ℕ →ᵇ ℝ) := fun x => (x, T x)
  have hΦ : IsEmbedding Φ := isEmbedding_graph hT
  -- the new metric; not introduced with `let`, which would make it a local instance
  refine ⟨hΦ.comapMetricSpace Φ, rfl, @not_baireSpace_wijsman X (hΦ.comapMetricSpace Φ) c ρ hρ F
    ?_ ?_ (fun n k => q (Nat.pair n k)) ?_ ?_⟩
  · -- the ball `B(c, ρ)` is covered by the sets `F n`
    intro y hy
    change max (dist y c) (dist (T y) (T c)) < ρ at hy
    have hy' : dist y c < ρ := (le_max_left _ _).trans_lt hy
    have hyM := hρc (mem_ball.2 hy')
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hMH hyM)
    refine ⟨n, ⟨hn, mem_closedBall.2 (mem_ball.1 hyM.2).le⟩, ?_⟩
    simp only [hBs, mem_iUnion, not_exists]
    intro j hj
    rw [mem_ball] at hj
    have := dist_triangle c y (q j)
    have := dist_triangle c (q j) v
    have := hqv j
    have := hrρ j
    rw [dist_comm] at hy'
    linarith
  · -- each `F n` has dense complement
    intro n y ε hε
    by_contra hcon
    push Not at hcon
    have hev : ∀ᶠ e in 𝓝 y, dist (Φ e) (Φ y) < ε :=
      (Metric.continuous_iff'.1 hΦ.continuous) y ε hε
    have hmem : F n ∈ 𝓝 y := hev.mono fun e he => by
      by_contra hne
      have h := hcon e hne
      change ε ≤ dist (Φ y) (Φ e) at h
      rw [dist_comm] at h
      linarith
    have := interior_mono (hFH n) (mem_interior_iff_mem_nhds.2 hmem)
    rw [hH n] at this
    exact this
  · -- the points `p n k` are within `1` of `F n`
    intro n k z hz
    change max (dist (q (Nat.pair n k)) z) (dist (T (q (Nat.pair n k))) (T z)) ≤ 1
    have hzB : ∀ j, r j ≤ dist z (q j) := fun j =>
      not_lt.1 fun h => hz.2 (mem_iUnion.2 ⟨j, mem_ball.2 h⟩)
    refine max_le ?_ ((dist_le zero_le_one).2 fun j => ?_)
    · have := dist_triangle (q (Nat.pair n k)) c z
      have := hqc (Nat.pair n k)
      have := mem_closedBall.1 hz.1.2
      rw [dist_comm z c] at this
      linarith
    · rw [hTapp, hTapp, hτoff j z (hzB j)]
      by_cases hj : j = Nat.pair n k
      · subst hj
        rw [hτself]
        simp only [Nat.unpair_pair]
        rw [cap_eq_zero hz]
        norm_num [Real.dist_eq]
      · rw [hτoff j _ (hrsep j _ (Ne.symm hj)), Real.dist_eq, abs_le]
        have := cap_nonneg (F (Nat.unpair j).1) (q (Nat.pair n k))
        have := cap_le (F (Nat.unpair j).1) (q (Nat.pair n k))
        have := cap_nonneg (F (Nat.unpair j).1) z
        have := cap_le (F (Nat.unpair j).1) z
        constructor <;> linarith
  · -- every finite set missing `F n` is farther than `1` from some `p n k`
    intro n E hE hEF
    have hJ : (⋃ e ∈ E, {j | e ∈ ball (q j) (r j)}).Finite := hE.biUnion fun e _ => by
      obtain ⟨δ, hδ, hfin⟩ := hLF e
      exact hfin.subset fun j hj => ⟨e, mem_ball_self hδ, hj⟩
    obtain ⟨k, hk⟩ :=
      (hJ.preimage (f := Nat.pair n) fun a _ b _ h => (Nat.pair_eq_pair.1 h).2).exists_notMem
    refine ⟨k, fun e he => ?_⟩
    have hout : r (Nat.pair n k) ≤ dist e (q (Nat.pair n k)) :=
      not_lt.1 fun h => hk (mem_iUnion₂.2 ⟨e, he, mem_ball.2 h⟩)
    have hpos := cap_pos (hFc n) (hEF e he)
    change 1 < max (dist (q (Nat.pair n k)) e) (dist (T (q (Nat.pair n k))) (T e))
    refine lt_of_lt_of_le ?_ ((dist_coe_le_dist (Nat.pair n k)).trans (le_max_right _ _))
    rw [hTapp, hTapp, hτself, hτoff _ _ hout, Real.dist_eq]
    simp only [Nat.unpair_pair]
    rw [abs_of_pos] <;> linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1835
