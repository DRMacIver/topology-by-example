/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Topology.ContinuousMap.Bounded.ArzelaAscoli
import Mathlib.Tactic

/-!
# An open map from a space of paths which can be moved

Let `X` be a nondegenerate compact metric space in which any two points `x` and `y` are joined by
a path of speed at most one in the time `C * dist x y`, for a fixed number `C`. Let `Z` be the
compact space of the paths `[0, 1] → X` of speed at most one. The evaluation map `(γ, s) ↦ γ s`
from `Z × [0, 1]` onto `X` is open, and it is moved by the homotopy `(γ, s, t) ↦ γ ((1 - t) s)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.PathEvaluation

open unitInterval

/-- Any two points are joined by a path of speed at most one in a time which is at most a
constant times their distance. -/
@[expose] public def FastPaths (X : Type*) [MetricSpace X] : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ x y : X, ∃ c : ℝ → X, LipschitzWith 1 c ∧ c 0 = x ∧ c (C * dist x y) = y

variable {X : Type*} [MetricSpace X]

private theorem dist_le {Y : Type*} [PseudoMetricSpace Y] {c : Y → X} (hc : LipschitzWith 1 c)
    (s t : Y) : dist (c s) (c t) ≤ dist s t := by simpa using hc.dist_le_mul s t

/-- A path can be changed near the time `s` so that it passes through a point near `g s`. -/
private theorem exists_detour {g c : ℝ → X} (hg : LipschitzWith 1 g) (hc : LipschitzWith 1 c)
    {s η : ℝ} (hη : 0 ≤ η) (h : c η = g s) :
    ∃ d : ℝ → X, LipschitzWith 1 d ∧ d s = c 0 ∧ ∀ u, dist (d u) (g u) ≤ 2 * η := by
  classical
  let τ (u : ℝ) : ℝ := u - max (-η) (min η (u - s))
  let d (u : ℝ) : X := if |u - s| ≤ η then c |u - s| else g (τ u)
  have hin {u : ℝ} (hu : |u - s| ≤ η) : d u = c |u - s| := ite_eq_left hu
  have hout {u : ℝ} (hu : ¬ |u - s| ≤ η) : d u = g (τ u) := ite_eq_right hu
  have hτ (u v : ℝ) (huv : u ≤ v) : |τ u - τ v| ≤ |u - v| := by
    rw [abs_sub_comm, abs_sub_comm u v, abs_of_nonneg (sub_nonneg.2 huv), abs_le]
    simp only [τ]
    constructor <;> rcases max_cases (-η) (min η (u - s)) with h1 | h1 <;>
      rcases max_cases (-η) (min η (v - s)) with h2 | h2 <;>
      rcases min_cases η (u - s) with h3 | h3 <;> rcases min_cases η (v - s) with h4 | h4 <;>
      linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2, h4.1, h4.2]
  have hτ' {v : ℝ} (hv : ¬ |v - s| ≤ η) : |s - τ v| = |v - s| - η := by
    simp only [τ]
    rcases le_total 0 (v - s) with h1 | h1
    · rw [abs_of_nonneg h1] at hv ⊢
      rw [min_eq_left (by linarith), max_eq_right (by linarith), abs_of_nonpos (by linarith)]
      ring
    · rw [abs_of_nonpos h1] at hv ⊢
      rw [min_eq_right (by linarith), max_eq_left (by linarith), abs_of_nonneg (by linarith)]
      ring
  have hmix {u v : ℝ} (hu : |u - s| ≤ η) (hv : ¬ |v - s| ≤ η) : dist (d u) (d v) ≤ |u - v| := by
    rw [hin hu, hout hv]
    refine (dist_triangle _ (c η) _).trans ?_
    have h1 := dist_le hc |u - s| η
    have h2 := dist_le hg s (τ v)
    rw [Real.dist_eq, abs_sub_comm |u - s| η, abs_of_nonneg (sub_nonneg.2 hu)] at h1
    rw [Real.dist_eq, hτ' hv, ← h] at h2
    have h3 : |v - s| ≤ |v - u| + |u - s| := by
      have := abs_add_le (v - u) (u - s); rwa [sub_add_sub_cancel] at this
    rw [abs_sub_comm u v]
    linarith
  refine ⟨d, LipschitzWith.of_dist_le_mul fun u v ↦ ?_, ?_, fun u ↦ ?_⟩
  · rw [NNReal.coe_one, one_mul, Real.dist_eq]
    by_cases hu : |u - s| ≤ η <;> by_cases hv : |v - s| ≤ η
    · rw [hin hu, hin hv]
      refine (dist_le hc _ _).trans ?_
      have := abs_abs_sub_abs_le (u - s) (v - s)
      rwa [sub_sub_sub_cancel_right] at this
    · exact hmix hu hv
    · rw [dist_comm, abs_sub_comm]; exact hmix hv hu
    · rw [hout hu, hout hv]
      refine (dist_le hg _ _).trans ?_
      rcases le_total u v with huv | huv
      · exact hτ u v huv
      · rw [dist_comm, abs_sub_comm]; exact hτ v u huv
  · rw [hin (by simpa using hη)]; simp
  · by_cases hu : |u - s| ≤ η
    · rw [hin hu]
      refine (dist_triangle _ (c η) _).trans ?_
      have h1 := dist_le hc |u - s| η
      have h2 := dist_le hg s u
      rw [Real.dist_eq, abs_sub_comm |u - s| η, abs_of_nonneg (sub_nonneg.2 hu)] at h1
      rw [Real.dist_eq, abs_sub_comm, ← h] at h2
      linarith [abs_nonneg (u - s)]
    · rw [hout hu]
      refine (dist_le hg _ _).trans ?_
      rw [Real.dist_eq]
      have h1 : |max (-η) (min η (u - s))| ≤ η :=
        abs_le.2 ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
      simp only [τ]
      rw [abs_sub_comm, sub_sub_cancel]
      linarith

/-- The paths of speed at most one. -/
private def Paths (X : Type*) [MetricSpace X] : Set (I →ᵇ X) := {γ | LipschitzWith 1 γ}

private theorem isCompact_paths [CompactSpace X] : IsCompact (Paths X) := by
  refine arzela_ascoli₁ _ ?_ ?_
  · have : Paths X = ⋂ (s : I) (t : I), {γ : I →ᵇ X | dist (γ s) (γ t) ≤ dist s t} := by
      ext γ
      simp only [Paths, mem_iInter, mem_ofPred_eq]
      exact ⟨fun h s t ↦ dist_le h s t, fun h ↦ LipschitzWith.of_dist_le_mul fun s t ↦ by
        simpa using h s t⟩
    rw [this]
    exact isClosed_iInter fun s ↦ isClosed_iInter fun t ↦
      isClosed_le (by fun_prop) continuous_const
  · intro s
    rw [Metric.equicontinuousAt_iff_pair]
    intro ε hε
    refine ⟨Metric.ball s (ε / 2), Metric.ball_mem_nhds _ (half_pos hε), fun x hx y hy γ ↦ ?_⟩
    refine (dist_le γ.property x y).trans_lt ((dist_triangle_right _ _ s).trans_lt ?_)
    linarith [Metric.mem_ball.1 hx, Metric.mem_ball.1 hy]

/-- A path on the line gives a path on the unit interval. -/
private def restrict (c : ℝ → X) (hc : LipschitzWith 1 c) : Paths X :=
  ⟨mkOfCompact ⟨fun s : I ↦ c s, hc.continuous.comp continuous_subtypeVal⟩,
    (hc.comp (LipschitzWith.subtypeVal _)).weaken (by simp)⟩

/-- A path on the unit interval extends to the line. -/
private theorem exists_extension (γ : Paths X) :
    ∃ g : ℝ → X, LipschitzWith 1 g ∧ ∀ s : I, g s = γ.val s := by
  refine ⟨fun t ↦ γ.val (projIcc 0 1 zero_le_one t),
    (γ.property.comp (LipschitzWith.projIcc zero_le_one)).weaken (by simp), fun s ↦ ?_⟩
  change γ.val (projIcc _ _ _ _) = _
  rw [projIcc_val]

private theorem dist_eval_le (γ δ : Paths X) (s t : I) :
    dist (γ.val s) (δ.val t) ≤ dist γ δ + dist s t :=
  (dist_triangle _ (δ.val s) _).trans
    (add_le_add (BoundedContinuousFunction.dist_coe_le_dist s) (dist_le δ.property s t))

private theorem continuous_eval : Continuous fun p : Paths X × I ↦ p.1.val p.2 := by
  refine continuous_iff_continuousAt.2 fun p ↦ tendsto_iff_dist_tendsto_zero.2 ?_
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun q ↦ dist_eval_le q.1 p.1 q.2 p.2) ?_
  have h : Continuous fun q : Paths X × I ↦ dist q.1 p.1 + dist q.2 p.2 := by fun_prop
  simpa using h.tendsto p

private theorem connectedSpace_paths [ConnectedSpace X] :
    ConnectedSpace (Paths X) := by
  have hconst (x : X) : LipschitzWith 1 fun _ : ℝ ↦ x := (LipschitzWith.const x).weaken zero_le
  let k (x : X) : Paths X := restrict (fun _ ↦ x) (hconst x)
  have hk : Continuous k := by
    refine Metric.continuous_iff.2 fun x ε hε ↦ ⟨ε / 2, half_pos hε, fun y hy ↦ ?_⟩
    refine lt_of_le_of_lt ((BoundedContinuousFunction.dist_le (half_pos hε).le).2 fun s ↦ ?_)
      (half_lt_self hε)
    exact hy.le
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  refine { toNonempty := ⟨k x₀⟩, isPreconnected_univ := isPreconnected_of_forall (k x₀) ?_ }
  intro γ _
  have hs (t : I) : LipschitzWith 1 fun s : I ↦ γ.val (t * s) := by
    refine LipschitzWith.of_dist_le_mul fun s u ↦ (dist_le γ.property _ _).trans ?_
    rw [NNReal.coe_one, one_mul, Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq]
    change |(t : ℝ) * s - t * u| ≤ _
    rw [← mul_sub, abs_mul, abs_of_nonneg t.property.1]
    exact mul_le_of_le_one_left (abs_nonneg _) t.property.2
  let m (t : I) : Paths X := ⟨mkOfCompact ⟨_, (hs t).continuous⟩, hs t⟩
  have hm : Continuous m := by
    refine Metric.continuous_iff.2 fun t ε hε ↦ ⟨ε / 2, half_pos hε, fun u hu ↦ ?_⟩
    refine lt_of_le_of_lt ((BoundedContinuousFunction.dist_le (half_pos hε).le).2 fun s ↦ ?_)
      (half_lt_self hε)
    refine (dist_le γ.property (u * s) (t * s)).trans (le_trans ?_ hu.le)
    rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq]
    change |(u : ℝ) * s - t * s| ≤ _
    rw [← sub_mul, abs_mul, abs_of_nonneg s.property.1]
    exact mul_le_of_le_one_right (abs_nonneg _) s.property.2
  refine ⟨range k ∪ range m, subset_univ _, Or.inl ⟨x₀, rfl⟩, Or.inr ⟨1, Subtype.ext ?_⟩,
    (isPreconnected_range hk).union (k (γ.val 0)) ⟨_, rfl⟩ ⟨0, Subtype.ext ?_⟩
      (isPreconnected_range hm)⟩
  · ext s; change γ.val (1 * s) = _; rw [one_mul]
  · ext s; change γ.val (0 * s) = _; rw [zero_mul]; rfl

/-- Every nondegenerate compact connected metric space with fast paths is the image of a metric
continuum under an open map which is moved by a homotopy. -/
public theorem exists_open_map (X : Type) [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    [Nontrivial X] (hX : FastPaths X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X), IsMetricContinuum Y ∧ Continuous f ∧
      IsOpenMap f ∧ Function.Surjective f ∧
      ∃ y : Y, ¬ HoustonAndNadlerContinua.IsStronglyHomotopicallyStableAt f y := by
  obtain ⟨C, hC, hpath⟩ := hX
  have : CompactSpace (Paths X) := isCompact_iff_compactSpace.1 isCompact_paths
  have := connectedSpace_paths (X := X)
  let f : Paths X × I → X := fun p ↦ p.1.val p.2
  have hconst (x : X) : LipschitzWith 1 fun _ : ℝ ↦ x := (LipschitzWith.const x).weaken zero_le
  refine ⟨Paths X × I, inferInstance, f, ⟨⟨inferInstance, inferInstance, inferInstance,
    inferInstance⟩, inferInstance⟩, continuous_eval, IsOpenMap.of_nhds_le ?_, fun x ↦
      ⟨(restrict _ (hconst x), 0), rfl⟩, ?_⟩
  · rintro ⟨γ, s⟩ S hS
    obtain ⟨ε, hε, hSε⟩ := Metric.mem_nhds_iff.1 (Filter.mem_map.1 hS)
    refine Metric.mem_nhds_iff.2 ⟨ε / (2 * C + 1) / 2, by positivity, fun p hp ↦ ?_⟩
    obtain ⟨c, hc, hc0, hcη⟩ := hpath p (γ.val s)
    obtain ⟨g, hg, hgγ⟩ := exists_extension γ
    have hη : 0 ≤ C * dist p (γ.val s) := mul_nonneg hC dist_nonneg
    obtain ⟨d, hd, hds, hdg⟩ := exists_detour hg hc hη (s := s) (by rw [hcη, hgγ])
    have hmem : ((restrict d hd, s) : Paths X × I) ∈ Metric.ball (γ, s) ε := by
      rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
      have h1 : 2 * (C * dist p (γ.val s)) ≤ ε / 2 := by
        have h2 : dist p (γ.val s) < ε / (2 * C + 1) / 2 := hp
        have h3 : (2 * C + 1) * (ε / (2 * C + 1) / 2) = ε / 2 := by field_simp
        nlinarith [dist_nonneg (x := p) (y := γ.val s)]
      refine lt_of_le_of_lt ((BoundedContinuousFunction.dist_le (half_pos hε).le).2 fun u ↦ ?_)
        (half_lt_self hε)
      rw [← hgγ]; exact (hdg u).trans h1
    have h4 : f (restrict d hd, s) ∈ S := hSε hmem
    have h5 : f (restrict d hd, s) = p := hds.trans hc0
    rwa [h5] at h4
  · obtain ⟨x⟩ : Nonempty X := inferInstance
    have hx : ∀ᶠ y in 𝓝[≠] x, C * dist x y < 1 := by
      have h1 : Continuous fun y ↦ C * dist x y := by fun_prop
      have h2 := h1.tendsto x
      rw [dist_self, mul_zero] at h2
      exact (h2.eventually (gt_mem_nhds one_pos)).filter_mono nhdsWithin_le_nhds
    obtain ⟨y, hy, hyx⟩ := (hx.and self_mem_nhdsWithin).exists
    obtain ⟨c, hc, hc0, hcη⟩ := hpath x y
    have hη : 0 ≤ C * dist x y := mul_nonneg hC dist_nonneg
    have hd : LipschitzWith 1 fun u : ℝ ↦ c (u * (C * dist x y)) := by
      refine LipschitzWith.of_dist_le_mul fun u v ↦ (dist_le hc _ _).trans ?_
      rw [NNReal.coe_one, one_mul, Real.dist_eq, Real.dist_eq, ← sub_mul, abs_mul,
        abs_of_nonneg hη]
      exact mul_le_of_le_one_right (abs_nonneg _) hy.le
    refine ⟨(restrict _ hd, 1), fun ⟨_, h⟩ ↦ hyx ?_⟩
    have h1 := h (fun p ↦ f (p.1.1, σ p.2 * p.1.2)) (continuous_eval.comp (by fun_prop))
      (fun p ↦ by simp [f]) 1
    have h2 : c (((σ 1 * 1 : I) : ℝ) * (C * dist x y)) = c (((1 : I) : ℝ) * (C * dist x y)) := h1
    rw [symm_one, zero_mul] at h2
    simp only [Icc.coe_zero, Icc.coe_one, zero_mul, one_mul] at h2
    rw [hc0, hcη] at h2
    exact h2.symm

end TopologyByExample.OpenProblems.Resolved.PathEvaluation
