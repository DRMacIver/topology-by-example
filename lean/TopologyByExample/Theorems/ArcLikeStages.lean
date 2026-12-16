/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SparseTwin003

/-!
# `TopologyByExample.Theorems.ArcLikeStages`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.InverseApproximationMaps
section _Consolidated_001

/-!
# Approximate coordinate maps for interval inverse sequences

Finite bonding compositions turn maps to later intervals into maps to earlier
ones. Extending each row constantly before its starting index gives ordinary
sequences of continuous maps, ready for uniform convergence arguments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.InverseApproximation

/-- Compose bonding maps from a later index down to an earlier one. -/
def transition (f : ℕ → C(I, I)) (i : ℕ) : ℕ → C(I, I)
  | 0 => ContinuousMap.id I
  | n + 1 => if i ≤ n then (transition f i n).comp (f n) else ContinuousMap.id I

/-- A transition through no later coordinate is the identity. -/
theorem transition_eq_id (f : ℕ → C(I, I)) (i n : ℕ) (hn : n ≤ i) :
    transition f i n = ContinuousMap.id I := by
  cases n with
  | zero => rfl
  | succ n => simp only [transition, ite_eq_right (show ¬i ≤ n by omega)]

/-- A later transition is obtained by adjoining the final bonding map. -/
theorem transition_succ (f : ℕ → C(I, I)) (i n : ℕ) (hin : i ≤ n) :
    transition f i (n + 1) = (transition f i n).comp (f n) := by
  simp only [transition, ite_eq_left hin]

/-- Transitions to successive earlier coordinates satisfy their bonding equation. -/
theorem bonding_transition (f : ℕ → C(I, I)) (i n : ℕ) (hin : i + 1 ≤ n) :
    (f i).comp (transition f (i + 1) n) = transition f i n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : n = i
    · subst n
      rw [transition_eq_id f (i + 1) (i + 1) le_rfl, transition_succ f i i le_rfl,
        transition_eq_id f i i le_rfl]
      rfl
    · have hn : i + 1 ≤ n := by omega
      rw [transition_succ f (i + 1) n hn, transition_succ f i n (by omega)]
      apply ContinuousMap.ext
      intro x
      exact congrArg (fun g : C(I, I) ↦ g (f n x)) (ih hn)

/-- Bonding transitions recover earlier coordinates of a limit point. -/
theorem transition_projection (f : ℕ → C(I, I)) (i n : ℕ) (hin : i ≤ n)
    (x : SequentialInverseLimit.Limit (X := fun _ ↦ I) f) :
    transition f i n (SequentialInverseLimit.projection (X := fun _ ↦ I) f n x) =
      SequentialInverseLimit.projection (X := fun _ ↦ I) f i x := by
  induction n with
  | zero =>
    have hi : i = 0 := by omega
    subst i
    rfl
  | succ n ih =>
    by_cases he : i = n + 1
    · subst i
      rw [transition_eq_id f (n + 1) (n + 1) le_rfl]
      rfl
    · have hn : i ≤ n := by omega
      rw [transition_succ f i n hn]
      change transition f i n
        (f n (SequentialInverseLimit.projection (X := fun _ ↦ I) f (n + 1) x)) = _
      rw [SequentialInverseLimit.bonding_projection (X := fun _ ↦ I) f n x]
      exact ih hn

/-- Approximate the ith coordinate using the nth map; indices before i keep the ith map. -/
def coordinateApproximation {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) : C(X, I) :=
  (transition f i n).comp (g (max i n))

/-- The initial part of each row is constant. -/
theorem coordinateApproximation_eq_initial {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) (hn : n ≤ i) :
    coordinateApproximation f g i n = g i := by
  rw [coordinateApproximation, transition_eq_id f i n hn, max_eq_left hn]
  rfl

/-- Later approximations use the map to the corresponding later interval. -/
theorem coordinateApproximation_eq_transition {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) (hin : i ≤ n) :
    coordinateApproximation f g i n = (transition f i n).comp (g n) := by
  rw [coordinateApproximation, max_eq_right hin]

/-- Every sufficiently late approximation satisfies the specified coordinate bonding equation. -/
theorem bonding_coordinateApproximation {X : Type*} [TopologicalSpace X]
    (f : ℕ → C(I, I)) (g : ℕ → C(X, I)) (i n : ℕ) (hin : i + 1 ≤ n) :
    (f i).comp (coordinateApproximation f g (i + 1) n) = coordinateApproximation f g i n := by
  rw [coordinateApproximation_eq_transition f g (i + 1) n hin,
    coordinateApproximation_eq_transition f g i n (by omega)]
  apply ContinuousMap.ext
  intro x
  exact congrArg (fun h : C(I, I) ↦ h (g n x)) (bonding_transition f i n hin)

end TopologyByExample.InverseApproximation

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.InverseApproximationLimit
section _Consolidated_002

/-!
# Homeomorphisms from approximately commuting interval maps

Geometrically controlled changes of all earlier coordinates give uniform
limits of continuous maps. Their limits satisfy the bonding equations.
Surjectivity of the original interval maps makes the resulting limit map
onto, and quantitative point separation makes it injective.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter unitInterval

namespace TopologyByExample.InverseApproximation

/-- Quantitative data for an approximately commuting sequence of interval maps. -/
structure ApproximateSystem (X : Type*) [TopologicalSpace X] where
  /-- The interval bonding maps. -/
  bonding : ℕ → C(I, I)
  /-- Surjective coordinate approximations. -/
  coordinate : ℕ → C(X, I)
  /-- A positive separation scale for each coordinate. -/
  radius : ℕ → ℝ
  /-- Every separation scale is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Every original coordinate map is onto. -/
  onto : ∀ i, Function.Surjective (coordinate i)
  /-- Each new coordinate changes earlier approximations by a summable amount. -/
  step_bound : ∀ i n, i ≤ n → ∀ x,
    dist (coordinateApproximation bonding coordinate i n x)
      (coordinateApproximation bonding coordinate i (n + 1) x) ≤ radius i / 2 / 2 ^ n
  /-- Some coordinate separates each distinct pair by more than twice its error bound. -/
  separates : ∀ x y, x ≠ y → ∃ i, 2 * radius i < dist (coordinate i x) (coordinate i y)

namespace ApproximateSystem

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] (D : ApproximateSystem X)

/-- The coordinate sequences satisfy their geometric increment bounds uniformly. -/
theorem dist_step_le (i n : ℕ) :
    dist (coordinateApproximation D.bonding D.coordinate i n)
      (coordinateApproximation D.bonding D.coordinate i (n + 1)) ≤ D.radius i / 2 / 2 ^ n := by
  have hr := D.radius_pos i
  by_cases hin : i ≤ n
  · exact (ContinuousMap.dist_le (by positivity)).mpr (D.step_bound i n hin)
  · rw [coordinateApproximation_eq_initial _ _ i n (by omega),
      coordinateApproximation_eq_initial _ _ i (n + 1) (by omega), dist_self]
    positivity

/-- Each coordinate row is a Cauchy sequence in the uniform metric. -/
theorem cauchy_coordinate (i : ℕ) :
    CauchySeq (coordinateApproximation D.bonding D.coordinate i) :=
  cauchySeq_of_le_geometric_two (C := D.radius i) (D.dist_step_le i)

/-- The continuous uniform limit of one coordinate row. -/
def limitCoordinate (i : ℕ) : C(X, I) :=
  (cauchySeq_tendsto_of_complete (D.cauchy_coordinate i)).choose

/-- Coordinate approximations converge uniformly to their chosen continuous limits. -/
theorem tendsto_limitCoordinate (i : ℕ) :
    Tendsto (coordinateApproximation D.bonding D.coordinate i) atTop (𝓝 (D.limitCoordinate i)) :=
  (cauchySeq_tendsto_of_complete (D.cauchy_coordinate i)).choose_spec

/-- The geometric tail controls the uniform approximation error. -/
theorem dist_limitCoordinate_le (i n : ℕ) :
    dist (coordinateApproximation D.bonding D.coordinate i n) (D.limitCoordinate i) ≤
      D.radius i / 2 ^ n :=
  dist_le_of_le_geometric_two_of_tendsto (C := D.radius i) (D.dist_step_le i)
    (D.tendsto_limitCoordinate i) n

/-- Original coordinate maps are uniformly within their specified separation error. -/
theorem dist_coordinate_limit_le (i : ℕ) (x : X) :
    dist (D.coordinate i x) (D.limitCoordinate i x) ≤ D.radius i := by
  have h := (ContinuousMap.dist_apply_le_dist x).trans (D.dist_limitCoordinate_le i 0)
  simpa only [coordinateApproximation_eq_initial _ _ i 0 (Nat.zero_le i), pow_zero,
    div_one] using h

/-- Uniform coordinate limits satisfy the actual bonding equations. -/
theorem bonding_limitCoordinate (i : ℕ) (x : X) :
    D.bonding i (D.limitCoordinate (i + 1) x) = D.limitCoordinate i x := by
  have hleft := (D.bonding i).continuous.continuousAt.tendsto.comp
    ((continuous_eval_const x).tendsto _ |>.comp (D.tendsto_limitCoordinate (i + 1)))
  have hright := (continuous_eval_const x).tendsto _ |>.comp (D.tendsto_limitCoordinate i)
  have he : (fun n ↦ D.bonding i (coordinateApproximation D.bonding D.coordinate (i + 1) n x))
      =ᶠ[atTop] (fun n ↦ coordinateApproximation D.bonding D.coordinate i n x) := by
    filter_upwards [eventually_ge_atTop (i + 1)] with n hn
    exact congrArg (fun h : C(X, I) ↦ h x)
      (bonding_coordinateApproximation D.bonding D.coordinate i n hn)
  exact tendsto_nhds_unique (hleft.congr' he) hright

/-- The limiting continuous map into the actual inverse limit. -/
def limitMap : C(X, SequentialInverseLimit.Limit (X := fun _ ↦ I) D.bonding) :=
  SequentialInverseLimit.lift D.bonding D.limitCoordinate D.bonding_limitCoordinate

/-- The coordinate separation bounds make the limiting map injective. -/
theorem injective_limitMap : Function.Injective D.limitMap := by
  intro x y he
  by_contra hxy
  obtain ⟨i, hi⟩ := D.separates x y hxy
  have he' : D.limitCoordinate i x = D.limitCoordinate i y :=
    congrArg (fun z : SequentialInverseLimit.Limit (X := fun _ ↦ I) D.bonding ↦ z.val i) he
  have hbound := dist_triangle (D.coordinate i x) (D.limitCoordinate i x) (D.coordinate i y)
  rw [he', dist_comm (D.limitCoordinate i y)] at hbound
  have hxerr := D.dist_coordinate_limit_le i x
  rw [he'] at hxerr
  linarith [D.dist_coordinate_limit_le i y]

/-- Surjectivity of every approximate coordinate makes the actual limit map onto. -/
theorem surjective_limitMap : Function.Surjective D.limitMap := by
  intro y
  apply (SequentialInverseLimit.mem_compact_iff_projections (X := fun _ ↦ I) D.bonding
    (isCompact_range D.limitMap.continuous) y).mpr
  intro i
  have hclosed : IsClosed (range (D.limitCoordinate i)) :=
    (isCompact_range (D.limitCoordinate i).continuous).isClosed
  have hy : y.val i ∈ range (D.limitCoordinate i) := by
    rw [← hclosed.closure_eq, Metric.mem_closure_iff]
    intro ε hε
    have ht : Tendsto (fun n : ℕ ↦ D.radius i / (2 : ℝ) ^ n) atTop (𝓝 0) := by
      simpa [div_eq_mul_inv, inv_pow] using
        (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
          (by norm_num : (1 : ℝ) / 2 < 1)).const_mul (D.radius i)
    obtain ⟨n, hn, hsmall⟩ := (eventually_ge_atTop i |>.and (ht.eventually (gt_mem_nhds hε))).exists
    obtain ⟨x, hx⟩ := D.onto n (y.val n)
    have hval : coordinateApproximation D.bonding D.coordinate i n x = y.val i := by
      rw [coordinateApproximation_eq_transition _ _ i n hn]
      change transition D.bonding i n (D.coordinate n x) = y.val i
      rw [hx]
      exact transition_projection D.bonding i n hn y
    refine ⟨D.limitCoordinate i x, mem_range_self x, ?_⟩
    have he := (ContinuousMap.dist_apply_le_dist x).trans (D.dist_limitCoordinate_le i n)
    rw [hval] at he
    exact he.trans_lt hsmall
  obtain ⟨x, hx⟩ := hy
  exact ⟨D.limitMap x, mem_range_self x, hx⟩

/-- Quantitatively controlled approximate interval systems produce an actual homeomorphism. -/
def homeomorph : X ≃ₜ SequentialInverseLimit.Limit (X := fun _ ↦ I) D.bonding :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective D.limitMap
    ⟨D.injective_limitMap, D.surjective_limitMap⟩) D.limitMap.continuous

end ApproximateSystem
end TopologyByExample.InverseApproximation

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ArcLikeStages
section _Consolidated_003

/-!
# Constructing the finite stages of an arc-like inverse sequence

At each stage, a sufficiently fine interval map approximates the previous
one after a newly constructed bonding map. Uniform continuity controls all
finitely many earlier coordinate compositions. New separation radii are
chosen using compactness and the shrinking fibers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation

namespace TopologyByExample.ArcLike

/-- Onto interval maps exist with arbitrarily small fibers. -/
def HasIntervalMaps (X : Type*) [PseudoMetricSpace X] : Prop :=
  ∀ ε > 0, ∃ g : C(X, I), Function.Surjective g ∧ HasSmallFibers g ε

/-- Compact small fibers give a strict positive separation radius for far apart points. -/
theorem HasSmallFibers.exists_separation_radius {X Y : Type*} [MetricSpace X]
    [CompactSpace X] [MetricSpace Y] {g : C(X, Y)} {ε : ℝ} (hsmall : HasSmallFibers g ε) :
    ∃ r > 0, r ≤ 1 / 8 ∧ ∀ x y, ε ≤ dist x y → 2 * r < dist (g x) (g y) := by
  obtain ⟨δ, hδ, hcontrol⟩ := hsmall.exists_uniform_control g.continuous
  refine ⟨min (δ / 4) (1 / 8), by positivity, min_le_right _ _, fun x y hxy ↦ ?_⟩
  have hbound : δ ≤ dist (g x) (g y) := by
    by_contra h
    exact not_lt_of_ge hxy (hcontrol x y (lt_of_not_ge h))
  linarith [min_le_left (δ / 4) ((1 : ℝ) / 8)]

/-- A finite stage stores its current interval map and all earlier coordinate compositions. -/
structure Stage (X : Type*) [MetricSpace X] (n : ℕ) where
  /-- The current onto interval map. -/
  map : C(X, I)
  /-- The current map is onto. -/
  onto : Function.Surjective map
  /-- The fibers shrink with the stage index. -/
  small : HasSmallFibers map (1 / ((n : ℝ) + 1))
  /-- Earlier coordinate compositions, with irrelevant entries after n. -/
  earlier : ℕ → C(I, I)
  /-- The current coordinate composition is the identity. -/
  earlier_self : earlier n = ContinuousMap.id I
  /-- Stored separation radii, with irrelevant entries after n. -/
  radius : ℕ → ℝ
  /-- All stored radii are positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Uniformly small errors keep every eventual coordinate image nondegenerate. -/
  radius_small : ∀ i, radius i ≤ 1 / 8
  /-- The current radius separates points at the current fiber scale. -/
  separates : ∀ x y, 1 / ((n : ℝ) + 1) ≤ dist x y →
    2 * radius n < dist (map x) (map y)

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Arc-like interval maps supply an initial finite stage. -/
theorem exists_initial_stage (hX : HasIntervalMaps X) : Nonempty (Stage X 0) := by
  obtain ⟨g, hg, hsmall⟩ := hX 1 zero_lt_one
  obtain ⟨r, hr, hrsmall, hsep⟩ := hsmall.exists_separation_radius
  exact ⟨{ map := g
           onto := hg
           small := by simpa using hsmall
           earlier := fun _ ↦ ContinuousMap.id I
           earlier_self := rfl
           radius := fun _ ↦ r
           radius_pos := fun _ ↦ hr
           radius_small := fun _ ↦ hrsmall
           separates := by simpa using hsep }⟩

/-- One sufficiently fine interval map simultaneously approximates finitely many compositions. -/
theorem exists_controlled_step (hX : HasIntervalMaps X) (n : ℕ) (P : Stage X n) :
    ∃ (g : C(X, I)) (b : C(I, I)), Function.Surjective g ∧
      HasSmallFibers g (1 / (((n + 1 : ℕ) : ℝ) + 1)) ∧
      ∀ i, i ≤ n → ∀ x, dist (P.earlier i (P.map x)) (P.earlier i (b (g x))) ≤
        P.radius i / 2 / 2 ^ n := by
  classical
  have hpos (i : Fin (n + 1)) : 0 < P.radius i / 2 / 2 ^ n := by
    have := P.radius_pos i
    positivity
  have huc (i : Fin (n + 1)) := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (P.earlier i).continuous)
      (P.radius i / 2 / 2 ^ n) (hpos i)
  choose δ hδ hδcontrol using huc
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  have hηδ (i : Fin (n + 1)) : η ≤ δ i := Finset.inf'_le δ (Finset.mem_univ i)
  obtain ⟨ε, hε, hfactor⟩ := exists_approximate_interval_factor P.map hη
  let scale : ℝ := 1 / (((n + 1 : ℕ) : ℝ) + 1)
  have hscale : 0 < scale := by dsimp [scale]; positivity
  obtain ⟨g, hg, hsmall⟩ := hX (min ε scale) (lt_min hε hscale)
  obtain ⟨b, hb⟩ := hfactor g hg (fun x y he ↦ (hsmall x y he).trans_le (min_le_left _ _))
  refine ⟨g, b, hg, (fun x y he ↦ (hsmall x y he).trans_le (min_le_right _ _)), ?_⟩
  intro i hi x
  exact (hδcontrol ⟨i, by omega⟩ ((hb x).trans_le (hηδ ⟨i, by omega⟩))).le

/-- Every finite stage extends by an actual bonding map while retaining all earlier coordinates. -/
theorem exists_next_stage (hX : HasIntervalMaps X) (n : ℕ) (P : Stage X n) :
    ∃ (Q : Stage X (n + 1)) (b : C(I, I)),
      (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      (∀ i, i ≤ n → Q.earlier i = (P.earlier i).comp b) ∧
      (∀ i, i ≤ n → ∀ x, dist (P.earlier i (P.map x)) (Q.earlier i (Q.map x)) ≤
        P.radius i / 2 / 2 ^ n) := by
  classical
  obtain ⟨g, b, hg, hsmall, hstep⟩ := exists_controlled_step hX n P
  obtain ⟨r, hr, hrsmall, hsep⟩ := hsmall.exists_separation_radius
  let Q : Stage X (n + 1) :=
    { map := g, onto := hg, small := hsmall
      earlier := fun i ↦ if i ≤ n then (P.earlier i).comp b else ContinuousMap.id I
      earlier_self := by simp
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      radius_small := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hrsmall
        · simpa only [Function.update_of_ne hi] using P.radius_small i
      separates := by simpa only [Function.update_self] using hsep }
  refine ⟨Q, b, ?_, ?_, ?_⟩
  · intro i hi
    exact Function.update_of_ne (by omega) _ _
  · intro i hi
    exact ite_eq_left hi
  · intro i hi x
    simpa only [Q, ite_eq_left hi, ContinuousMap.comp_apply] using hstep i hi x

end TopologyByExample.ArcLike

end
end
end _Consolidated_003
