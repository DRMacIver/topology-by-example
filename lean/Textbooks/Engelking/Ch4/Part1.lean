/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.Data.Finsupp.Encodable
import Engelking.Glossary.Ch4
import Engelking.Ch1.Part1

/-!
# `Engelking.Ch4.Part1` (part 1 of 3)

This module consolidates 55 items of the library, each in its own section, in dependency order:

* `Engelking.Ch4.S4_1.I4_1_1`
* `Engelking.Ch4.S4_1.I4_1_9`
* `Engelking.Ch4.S4_1.I4_1_10`
* `Engelking.Ch4.S4_1.I4_1_11`
* `Engelking.Ch4.S4_1.I4_1_12`
* `Engelking.Ch4.S4_1.I4_1_2`
* `Engelking.Ch4.S4_1.I4_1_3`
* `Engelking.Ch4.S4_1.I4_1_4a`
* `Engelking.Ch4.S4_1.I4_1_4b`
* `Engelking.Ch4.S4_1.I4_1_P_first_countable`
* `Engelking.Ch4.S4_1.I4_1_4c`
* `Engelking.Ch4.S4_1.I4_1_5`
* `Engelking.Ch4.S4_1.I4_1_6`
* `Engelking.Ch4.S4_1.I4_1_7`
* `Engelking.Ch4.S4_1.I4_1_8`
* `Engelking.Ch4.S4_1.I4_1_P_ball_families_BP`
* `Engelking.Ch4.S4_1.I4_1_P_ball_inclusion`
* `Engelking.Ch4.S4_1.I4_1_P_cauchy_inequality`
* `Engelking.Ch4.S4_1.I4_1_P_diameter_closure`
* `Engelking.Ch4.S4_1.I4_1_P_equivalence_is_relation`
* `Engelking.Ch4.S4_1.I4_1_P_hilbert_separable`
* `Engelking.Ch4.S4_1.I4_1_P_isometry_homeomorphism`
* `Engelking.Ch4.S4_1.I4_1_P_isometry_uniformly_continuous_injective`
* `Engelking.Ch4.S4_1.I4_1_P_members_are_unions_of_balls`
* `Engelking.Ch4.S4_1.I4_1_P_metric_hausdorff`
* `Engelking.Ch4.S4_1.I4_1_P_open_balls_base`
* `Engelking.Ch4.S4_1.I4_1_P_pseudometric_T0`
* `Engelking.Ch4.S4_1.I4_1_P_uniform_implies_continuous`
* `Engelking.Ch4.S4_1.I4_1_P_unique_limit`
* `Engelking.Ch4.S4_1.I4_1_P_zero_pseudometric_antidiscrete`
* `Engelking.Ch4.S4_1.I4_1_R_H_remark_regular_space`
* `Engelking.Ch4.S4_1.I4_1_R_normality_from_distance_function`
* `Engelking.Ch4.S4_1.I4_1_R_uniform_continuity_not_topological`
* `Engelking.Ch4.S4_2.I4_2_3`
* `Engelking.Ch4.S4_2.I4_2_10`
* `Engelking.Ch4.S4_2.I4_2_2`
* `Engelking.Ch4.S4_2.I4_2_12`
* `Engelking.Ch4.S4_2.I4_2_14`
* `Engelking.Ch4.S4_2.I4_2_17`
* `Engelking.Ch4.S4_2.I4_2_20`
* `Engelking.Ch4.S4_2.I4_2_5`
* `Engelking.Ch4.S4_2.I4_2_6`
* `Engelking.Ch4.S4_2.I4_2_D_baire_space`
* `Engelking.Ch4.S4_2.I4_2_D_metric_on_Y_X`
* `Engelking.Ch4.S4_2.I4_2_D_product_metric`
* `Engelking.Ch4.S4_2.I4_2_D_subspace`
* `Engelking.Ch4.S4_2.I4_2_D_sup_metric`
* `Engelking.Ch4.S4_2.I4_2_D_uniform_iff_rho1`
* `Engelking.Ch4.S4_3.I4_3_1`
* `Engelking.Ch4.S4_3.I4_3_10`
* `Engelking.Ch4.S4_3.I4_3_11`
* `Engelking.Ch4.S4_3.I4_3_14`
* `Engelking.Ch4.S4_3.I4_3_15`
* `Engelking.Ch4.S4_3.I4_3_16`
* `Engelking.Ch4.S4_3.I4_3_17`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I4_1_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.1. In a metric space `(X, ρ)`, a point `x` lies in the closure of `A` (with
respect to the topology induced by `ρ`) if and only if some sequence of points of `A`
converges to `x`. -/
theorem mem_closure_metricTopology_iff_exists_seq {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (A : Set X) (x : X) :
    x ∈ @closure X (metricTopology ρ) A ↔
      ∃ s : ℕ → X, (∀ n, s n ∈ A) ∧ ConvergesTo ρ s x := by
  constructor
  · intro hx
    -- Every ball of radius `r > 0` about `x` meets `A`.
    have hball : ∀ r : ℝ, 0 < r → ∃ a ∈ A, ρ x a < r := by
      intro r hr
      -- The open ball `{y | ρ x y < r}` is open in the metric topology: use the triangle
      -- inequality to shrink the radius around each of its points.
      have hO : @IsOpen X (metricTopology ρ) {y | ρ x y < r} := by
        intro y hy
        refine ⟨r - ρ x y, by linarith [show ρ x y < r from hy], fun z hz => ?_⟩
        show ρ x z < r
        have htri := hρ.1.2.2.2 x y z
        linarith [show ρ y z < r - ρ x y from hz]
      have hxO : x ∈ {y | ρ x y < r} := by
        show ρ x x < r
        rw [hρ.1.1 x]
        exact hr
      obtain ⟨a, haO, haA⟩ := (@mem_closure_iff X (metricTopology ρ) x A).1 hx _ hO hxO
      exact ⟨a, haA, haO⟩
    have hsel : ∀ n : ℕ, ∃ a ∈ A, ρ x a < 1 / ((n : ℝ) + 1) := fun n =>
      hball _ (by positivity)
    choose s hsA hs using hsel
    refine ⟨s, hsA, ?_⟩
    unfold ConvergesTo
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (fun n => hρ.1.2.1 x (s n)) (fun n => (hs n).le)
  · rintro ⟨s, hsA, hs⟩
    rw [@mem_closure_iff X (metricTopology ρ) x A]
    intro o hoO hxo
    obtain ⟨r, hr, hball⟩ := hoO x hxo
    obtain ⟨n, hn⟩ := (hs.eventually (gt_mem_nhds hr)).exists
    exact ⟨s n, hball (s n) hn, hsA n⟩

end Engelking

end I4_1_1

section I4_1_9

open Set Topology

namespace Engelking

universe u

/-- Helper: the distance from `x` to `A` is at most `ρ x y` plus the distance from `y` to `A`,
for nonempty `A`. The infimum on the left is below `ρ x a ≤ ρ x y + ρ y a` for every `a ∈ A`. -/
private theorem distPtSet_le_add_of_nonempty {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (x y : X) {A : Set X} (hA : A.Nonempty) :
    distPtSet ρ x A ≤ ρ x y + distPtSet ρ y A := by
  have hnn : ∀ a b : X, 0 ≤ ρ a b := hρ.1.2.1
  have hbdd : ∀ (p : X), BddBelow (ρ p '' A) := fun p =>
    ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hnn p a⟩
  simp only [distPtSet, hA, ↓reduceIte]
  have key : sInf (ρ x '' A) - ρ x y ≤ sInf (ρ y '' A) := by
    apply le_csInf (hA.image _)
    rintro _ ⟨a, ha, rfl⟩
    have h1 : sInf (ρ x '' A) ≤ ρ x a := csInf_le (hbdd x) ⟨a, ha, rfl⟩
    have h2 : ρ x a ≤ ρ x y + ρ y a := hρ.1.2.2.2 x y a
    linarith
  linarith

/-- Engelking 4.1.9. In a metric space, the distance from a point to a set is a 1-Lipschitz
function of the point: for points `x, y` and a set `A`, the difference of the distances from `x`
and from `y` to `A` is at most the distance from `x` to `y`. -/
theorem abs_distPtSet_sub_distPtSet_le_of_isMetric {X : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) (x y : X) (A : Set X) :
    |distPtSet ρ x A - distPtSet ρ y A| ≤ ρ x y := by
  rcases A.eq_empty_or_nonempty with rfl | hA
  · have h0 : 0 ≤ ρ x y := hρ.1.2.1 x y
    simp only [distPtSet, Set.not_nonempty_empty, ite_false, sub_self, abs_zero]
    exact h0
  · have hsymm : ρ y x = ρ x y := (hρ.1.2.2.1 y x)
    rw [abs_sub_le_iff]
    constructor
    · linarith [distPtSet_le_add_of_nonempty ρ hρ x y hA]
    · linarith [distPtSet_le_add_of_nonempty ρ hρ y x hA]

end Engelking

end I4_1_9

section I4_1_10

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.10. Let `ρ` be a metric on `X`, with the topology it induces. For every set
`A ⊆ X`, the map `x ↦ ρ(x, A)` (the distance from `x` to `A`, in the glossary's convention) is
continuous from `X` to `ℝ`. -/
theorem continuous_distPtSet_of_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (A : Set X) :
    @Continuous X ℝ (metricTopology ρ) _ (fun x => distPtSet ρ x A) := by
  -- The distance to `A` is 1-Lipschitz (4.1.9): `|f x - f y| ≤ ρ x y`. So for an open `V ⊆ ℝ`
  -- and a point `x` with `f x ∈ V`, a ball of radius `ε` about `f x` inside `V` pulls back to a
  -- `ρ`-ball of radius `ε` about `x`.
  refine continuous_def.2 fun V hV => ?_
  refine isOpen_metricTopology_iff.2 ?_
  intro x hx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (distPtSet ρ x A) hx
  refine ⟨ε, hε, fun y hy => ?_⟩
  show distPtSet ρ y A ∈ V
  refine hball (Metric.mem_ball.2 ?_)
  show dist (distPtSet ρ y A) (distPtSet ρ x A) < ε
  rw [Real.dist_eq, abs_sub_comm]
  exact lt_of_le_of_lt (abs_distPtSet_sub_distPtSet_le_of_isMetric ρ hρ x y A) hy

end Engelking

end I4_1_10

section I4_1_11

open Set Topology
namespace Engelking

universe u

/-- Helper: a point is in the closure of `A` iff every `ρ`-ball of positive radius about it meets
`A`. The ball `{y | ρ x y < r}` is open in the metric topology by the triangle inequality. -/
private theorem mem_closure_iff_forall_ball_lt {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (A : Set X) (x : X) :
    x ∈ @closure X (metricTopology ρ) A ↔ ∀ r : ℝ, 0 < r → ∃ a ∈ A, ρ x a < r := by
  constructor
  · intro hx r hr
    have hO : @IsOpen X (metricTopology ρ) {y | ρ x y < r} := by
      intro y hy
      refine ⟨r - ρ x y, by linarith [show ρ x y < r from hy], fun z hz => ?_⟩
      show ρ x z < r
      have htri := hρ.1.2.2.2 x y z
      linarith [show ρ y z < r - ρ x y from hz]
    have hxO : x ∈ {y | ρ x y < r} := by
      show ρ x x < r
      rw [hρ.1.1 x]
      exact hr
    obtain ⟨a, haO, haA⟩ := (@mem_closure_iff X (metricTopology ρ) x A).1 hx _ hO hxO
    exact ⟨a, haA, haO⟩
  · intro h
    rw [@mem_closure_iff X (metricTopology ρ) x A]
    intro o hoO hxo
    obtain ⟨r, hr, hball⟩ := hoO x hxo
    obtain ⟨a, haA, hlt⟩ := h r hr
    exact ⟨a, hball a hlt, haA⟩

/-- Engelking 4.1.11. In a metric space `(X, ρ)`, the closure of a set `A` (in the topology
induced by `ρ`) is exactly the set of points whose distance from `A` is zero. -/
theorem closure_metricTopology_eq_setOf_distPtSet_eq_zero {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (A : Set X) :
    @closure X (metricTopology ρ) A = {x : X | distPtSet ρ x A = 0} := by
  ext x
  show x ∈ @closure X (metricTopology ρ) A ↔ distPtSet ρ x A = 0
  rw [mem_closure_iff_forall_ball_lt ρ hρ A x]
  by_cases hA : A.Nonempty
  · simp only [distPtSet, hA, ↓reduceIte]
    have hbdd : BddBelow (ρ x '' A) := ⟨0, by rintro _ ⟨y, _, rfl⟩; exact hρ.1.2.1 x y⟩
    have hne : (ρ x '' A).Nonempty := hA.image _
    constructor
    · intro h
      have hle : sInf (ρ x '' A) ≤ 0 := by
        by_contra hc
        push Not at hc
        obtain ⟨a, ha, hlt⟩ := h _ hc
        exact (not_le.2 hlt) (csInf_le hbdd ⟨a, ha, rfl⟩)
      exact le_antisymm hle (le_csInf hne fun y hy => by
        obtain ⟨a, _, rfl⟩ := hy
        exact hρ.1.2.1 x a)
    · intro h r hr
      have hlt : sInf (ρ x '' A) < r := by rw [h]; exact hr
      obtain ⟨y, ⟨a, ha, rfl⟩, hy⟩ := exists_lt_of_csInf_lt hne hlt
      exact ⟨a, ha, hy⟩
  · simp only [distPtSet, hA, ↓reduceIte]
    constructor
    · intro h
      obtain ⟨a, ha, _⟩ := h 1 one_pos
      exact absurd ⟨a, ha⟩ hA
    · intro h
      norm_num at h

end Engelking

end I4_1_11

section I4_1_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.12. In a metrizable space, every closed set is functionally closed. -/
theorem isFunctionallyClosed_of_isClosed_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {A : Set X} (hA : IsClosed A) :
    IsFunctionallyClosed A := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  have hnn : ∀ a b : X, 0 ≤ ρ a b := hρ.1.2.1
  have hself : ∀ a : X, ρ a a = 0 := hρ.1.1
  -- `f(x) = ρ(x, A)` is continuous and `A = f⁻¹(0)` since `A` is closed.
  have hcont : Continuous (fun x => distPtSet ρ x A) := by
    rw [← hτ]
    exact continuous_distPtSet_of_isMetric ρ hρ A
  have hopen : @IsOpen X (metricTopology ρ) Aᶜ := by
    rw [hτ]
    exact hA.isOpen_compl
  refine isFunctionallyClosed_iff_exists_real.2 ⟨fun x => distPtSet ρ x A, hcont, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff]
  rcases A.eq_empty_or_nonempty with rfl | hne
  · simp [distPtSet]
  · have hd : ∀ y : X, distPtSet ρ y A = sInf (ρ y '' A) := fun y => by
      simp only [distPtSet, hne, ↓reduceIte]
    rw [hd x]
    constructor
    · intro hxA
      have hbdd : BddBelow (ρ x '' A) := ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hnn x a⟩
      apply le_antisymm
      · exact csInf_le hbdd (show (0 : ℝ) ∈ ρ x '' A from ⟨x, hxA, hself x⟩)
      · exact le_csInf (hne.image _) (by rintro _ ⟨a, _, rfl⟩; exact hnn x a)
    · intro h0
      by_contra hxA
      obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hopen x hxA
      have hle : r ≤ sInf (ρ x '' A) := le_csInf (hne.image _) (by
        rintro _ ⟨a, ha, rfl⟩
        by_contra hlt
        exact hball a (not_le.1 hlt) ha)
      linarith

/-- Engelking 4.1.12. The corollary's second claim: in a metrizable space, every closed set is
a `G_δ`-set. -/
theorem isGδ_of_isClosed_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {A : Set X} (hA : IsClosed A) :
    IsGδ A := by
  obtain ⟨g, hg, hAg⟩ := isFunctionallyClosed_iff_exists_real.1
    (isFunctionallyClosed_of_isClosed_of_isMetrizable hX hA)
  refine isGδ_iff_exists_seq.2 ⟨fun n => {x | |g x| < 1 / ((n : ℝ) + 1)}, fun n => ?_, ?_⟩
  · exact isOpen_lt hg.abs continuous_const
  · ext x
    simp only [mem_iInter, mem_ofPred_eq]
    rw [hAg]
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro h n
      rw [h, abs_zero]
      positivity
    · intro h
      by_contra hne0
      have hpos : 0 < |g x| := abs_pos.2 hne0
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      exact absurd (h n) (not_lt.2 hn.le)

end Engelking

end I4_1_12

section I4_1_2

open Set Topology
namespace Engelking

universe u

/-- A sequence converges in a metric `ρ` exactly when it converges in the topology that `ρ`
induces. -/
private theorem convergesTo_iff_tendsto_metricTopology_I4_1_2 {X : Type u} {ρ : X → X → ℝ}
    (h : IsMetric ρ) (s : ℕ → X) (x : X) :
    ConvergesTo ρ s x ↔ @Filter.Tendsto ℕ X s Filter.atTop (@nhds X (metricTopology ρ) x) := by
  let _m := h.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology h]
  exact convergesTo_dist_iff

/-- Engelking 4.1.2. Two metrics on a set are equivalent (induce the same topology) exactly when
they have the same convergent sequences. Sequential convergence determines closures (4.1.1), and
closures determine the topology via closed sets. -/
theorem equivalentMetrics_iff_same_convergence {X : Type u} {ρ₁ ρ₂ : X → X → ℝ}
    (h₁ : IsMetric ρ₁) (h₂ : IsMetric ρ₂) :
    EquivalentMetrics ρ₁ ρ₂ ↔
      ∀ (x : X) (s : ℕ → X), ConvergesTo ρ₁ s x ↔ ConvergesTo ρ₂ s x := by
  constructor
  · intro hE x s
    have hτ : metricTopology ρ₁ = metricTopology ρ₂ := hE
    rw [convergesTo_iff_tendsto_metricTopology_I4_1_2 h₁, convergesTo_iff_tendsto_metricTopology_I4_1_2 h₂, hτ]
  · intro h
    have hcl : ∀ A : Set X,
        @closure X (metricTopology ρ₁) A = @closure X (metricTopology ρ₂) A := by
      intro A
      ext x
      rw [mem_closure_metricTopology_iff_exists_seq ρ₁ h₁ A x,
        mem_closure_metricTopology_iff_exists_seq ρ₂ h₂ A x]
      exact exists_congr fun s => and_congr Iff.rfl (h x s)
    have hτ : metricTopology ρ₁ = metricTopology ρ₂ := by
      rw [TopologicalSpace.ext_iff_isClosed]
      intro A
      rw [← @closure_eq_iff_isClosed X (metricTopology ρ₁), ← @closure_eq_iff_isClosed X (metricTopology ρ₂),
        hcl A]
    exact hτ

end Engelking

end I4_1_2

section I4_1_3

open Set Topology

namespace Engelking

universe u

/-- Truncated triangle inequality: `min (1/2) (a + b) ≤ min (1/2) a + min (1/2) b` for `a, b ≥ 0`. -/
private theorem min_half_tri (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    min (1 / 2 : ℝ) (a + b) ≤ min (1 / 2 : ℝ) a + min (1 / 2 : ℝ) b := by
  simp only [min_def]
  split_ifs <;> linarith

/-- Engelking 4.1.3. Every metric on a set `X` is equivalent to some metric on `X` that is bounded
by `1`. (Bounded by `1` is read strictly, as `δ(X) < 1`; see the glossary's `IsBoundedByReal`.) -/
theorem exists_isMetric_equivalent_isBoundedByReal_one {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) :
    ∃ ρ₁ : X → X → ℝ, IsMetric ρ₁ ∧ EquivalentMetrics ρ ρ₁ ∧ IsBoundedByReal ρ₁ 1 := by
  -- The book truncates at `1`, but for `δ(X) < 1` (strict) the truncation level must be below `1`
  -- (e.g. on `ℝ` the truncation at `1` has diameter exactly `1`). We truncate at `1/2`; the
  -- argument is the same.
  have hρ0 := hρ
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hρ
  have hM : IsMetric (fun x y => min (1 / 2 : ℝ) (ρ x y)) := by
    refine ⟨⟨fun x => ?_, fun x y => le_min (by norm_num) (h2 x y), fun x y => ?_,
      fun x y z => ?_⟩, fun x y hxy => ?_⟩
    · show min (1 / 2 : ℝ) (ρ x x) = 0
      rw [h1 x]
      exact min_eq_right (by norm_num)
    · show min (1 / 2 : ℝ) (ρ x y) = min (1 / 2 : ℝ) (ρ y x)
      rw [h3 x y]
    · show min (1 / 2 : ℝ) (ρ x z) ≤ min (1 / 2 : ℝ) (ρ x y) + min (1 / 2 : ℝ) (ρ y z)
      exact (min_le_min_left _ (h4 x y z)).trans (min_half_tri _ _ (h2 x y) (h2 y z))
    · apply h5 x y
      by_contra hne
      have hpos : 0 < ρ x y := lt_of_le_of_ne (h2 x y) (Ne.symm hne)
      have hm : 0 < min (1 / 2 : ℝ) (ρ x y) := lt_min (by norm_num) hpos
      exact absurd hxy hm.ne'
  refine ⟨fun x y => min (1 / 2 : ℝ) (ρ x y), hM, ?_, ?_⟩
  · -- Equivalence through convergent sequences (4.1.2): both metrics have the same convergent
    -- sequences, since `min (1/2, t) → 0` iff `t → 0` for `t ≥ 0`.
    refine (equivalentMetrics_iff_same_convergence hρ0 hM).2 ?_
    intro x s
    unfold ConvergesTo
    constructor
    · intro hf
      have h : Filter.Tendsto (fun i => min (1 / 2 : ℝ) (ρ x (s i))) Filter.atTop
          (nhds (min (1 / 2 : ℝ) 0)) :=
        Filter.Tendsto.min tendsto_const_nhds hf
      rw [min_eq_right (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h
      exact h
    · intro hg
      rw [tendsto_order] at hg ⊢
      refine ⟨fun a ha => Filter.Eventually.of_forall fun i =>
        lt_of_lt_of_le ha (h2 x (s i)), fun a ha => ?_⟩
      have hm : 0 < min a (1 / 2 : ℝ) := lt_min ha (by norm_num)
      filter_upwards [hg.2 _ hm] with i hi
      have hi' : min (1 / 2 : ℝ) (ρ x (s i)) < min a (1 / 2 : ℝ) := hi
      rcases le_total (1 / 2 : ℝ) (ρ x (s i)) with h' | h'
      · rw [min_eq_left h'] at hi'
        linarith [min_le_right a (1 / 2 : ℝ)]
      · rw [min_eq_right h'] at hi'
        linarith [min_le_left a (1 / 2 : ℝ)]
  · -- Boundedness: every value is at most `1/2 < 1`.
    show diam (fun x y => min (1 / 2 : ℝ) (ρ x y)) univ < ENNReal.ofReal 1
    refine lt_of_le_of_lt (b := ENNReal.ofReal (1 / 2)) ?_ ?_
    · exact iSup₂_le fun x _ => iSup₂_le fun y _ =>
        ENNReal.ofReal_le_ofReal (min_le_left _ _)
    · rw [ENNReal.ofReal_lt_ofReal_iff one_pos]
      norm_num

end Engelking

end I4_1_3

section I4_1_4a

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.4a. For any set `X`, the discrete metric (distance `1` between distinct
points, `0` between a point and itself) is a metric on `X`. -/
theorem discreteMetric_isMetric (X : Type u) : IsMetric (discreteMetric X) := by
  exact isMetric_discreteMetric X

/-- Engelking 4.1.4a. For the discrete metric on a set `X`, the open ball of radius `1` about
any point `x` is the singleton `{x}`. -/
theorem openBall_discreteMetric_one (X : Type u) (x : X) :
    openBall (discreteMetric X) x 1 = {x} := by
  ext y
  by_cases h : y = x
  · subst h
    simp [openBall, discreteMetric]
  · simp [openBall, discreteMetric, h, Ne.symm h]

/-- Engelking 4.1.4a. The topology induced by the discrete metric on a set `X` is the discrete
topology. -/
theorem discreteMetric_induces_discreteTopology (X : Type u) :
    @DiscreteTopology X (metricTopology (discreteMetric X)) := by
  rw [metricTopology_discreteMetric]
  exact discreteTopology_bot X

/-- Engelking 4.1.4a. Every discrete space is metrizable. -/
theorem isMetrizable_of_discreteTopology (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] : IsMetrizable X := by
  refine ⟨discreteMetric X, isMetric_discreteMetric X, ?_⟩
  rw [metricTopology_discreteMetric]
  exact (DiscreteTopology.eq_bot).symm

end Engelking

end I4_1_4a

section I4_1_4b

open Set Topology

namespace Engelking

universe u

/-- A set in a pseudometric space is open iff it is a union of open balls with positive radii
(the book's "union of balls" description, here in Mathlib's `dist`). -/
private theorem isOpen_iff_exists_union_openBall_dist {X : Type u} [PseudoMetricSpace X] :
    ∀ U : Set X, IsOpen U ↔
      ∃ (B : Set X) (r : X → ℝ), (∀ x ∈ B, 0 < r x) ∧
        U = ⋃ x ∈ B, openBall (dist : X → X → ℝ) x (r x) := by
  intro U
  constructor
  · intro hU
    have key : ∀ x ∈ U, ∃ ε > 0, Metric.ball x ε ⊆ U := fun x hx => Metric.isOpen_iff.1 hU x hx
    choose! r hr hsub using key
    refine ⟨U, r, hr, ?_⟩
    ext y
    simp only [mem_iUnion, openBall, Set.mem_ofPred_eq, exists_prop]
    constructor
    · intro hy
      exact ⟨y, hy, by simp [hr y hy]⟩
    · rintro ⟨x, hx, hxy⟩
      apply hsub x hx
      rw [Metric.mem_ball, dist_comm]
      exact hxy
  · rintro ⟨B, r, _, rfl⟩
    refine isOpen_biUnion fun x _ => ?_
    have hball : openBall (dist : X → X → ℝ) x (r x) = Metric.ball x (r x) := by
      ext y
      simp [openBall, Metric.mem_ball, dist_comm]
    rw [hball]
    exact Metric.isOpen_ball

/-- Engelking 4.1.4b. The real line with the distance `|x - y|` is a metric on the set `ℝ`
that induces its topology. -/
theorem isMetricOn_real_abs : IsMetricOn (fun x y : ℝ => |x - y|) := by
  have hρ : (fun x y : ℝ => |x - y|) = (dist : ℝ → ℝ → ℝ) :=
    funext fun x => funext fun y => (Real.dist_eq x y).symm
  rw [hρ]
  exact ⟨isMetric_dist, metricTopology_dist⟩

/-- Engelking 4.1.4b. The real line is metrizable. -/
theorem isMetrizable_real : IsMetrizable ℝ := ⟨_, isMetricOn_real_abs⟩

/-- Engelking 4.1.4b. The closed unit interval with the distance `|x - y|` is a metric on the
set `I` that induces its topology. -/
theorem isMetricOn_unitInterval_abs :
    IsMetricOn (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) := by
  have hρ : (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) = (dist : unitInterval → unitInterval → ℝ) :=
    funext fun x => funext fun y => by rw [Subtype.dist_eq, Real.dist_eq]
  rw [hρ]
  exact ⟨isMetric_dist, metricTopology_dist⟩

/-- Engelking 4.1.4b. The closed unit interval is metrizable. -/
theorem isMetrizable_unitInterval : IsMetrizable unitInterval :=
  ⟨_, isMetricOn_unitInterval_abs⟩

/-- Engelking 4.1.4b. In the real line, a set is open exactly when it is a union of open balls
(for the distance `|x - y|`) with positive radii. -/
theorem isOpen_real_iff_exists_union_openBall :
    ∀ U : Set ℝ, IsOpen U ↔
      ∃ (B : Set ℝ) (r : ℝ → ℝ), (∀ x ∈ B, 0 < r x) ∧
        U = ⋃ x ∈ B, openBall (fun x y : ℝ => |x - y|) x (r x) := by
  have hρ : (fun x y : ℝ => |x - y|) = (dist : ℝ → ℝ → ℝ) :=
    funext fun x => funext fun y => (Real.dist_eq x y).symm
  rw [hρ]
  exact isOpen_iff_exists_union_openBall_dist

/-- Engelking 4.1.4b. In the closed unit interval, a set is open exactly when it is a union of
open balls (for the distance `|x - y|`) with positive radii. -/
theorem isOpen_unitInterval_iff_exists_union_openBall :
    ∀ U : Set unitInterval, IsOpen U ↔
      ∃ (B : Set unitInterval) (r : unitInterval → ℝ), (∀ x ∈ B, 0 < r x) ∧
        U = ⋃ x ∈ B, openBall (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) x (r x) := by
  have hρ : (fun x y : unitInterval => |(x : ℝ) - (y : ℝ)|) = (dist : unitInterval → unitInterval → ℝ) :=
    funext fun x => funext fun y => by rw [Subtype.dist_eq, Real.dist_eq]
  rw [hρ]
  exact isOpen_iff_exists_union_openBall_dist

end Engelking

end I4_1_4b

section I4_1_P_first_countable

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.first-countable. In a metric space `(X, ρ)`, the open balls of radii `1/i`
(for `i = 1, 2, …`) about a point `x₀` form a base at `x₀` for the topology induced by `ρ`. -/
theorem isBaseAt_range_one_div_openBall {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) (x₀ : X) :
    @IsBaseAt X (metricTopology ρ) x₀
      (Set.range fun i : ℕ+ => openBall ρ x₀ (1 / (i : ℝ))) := by
  refine ⟨?_, fun V hV => ?_⟩
  · -- Each ball is open (triangle inequality) and contains `x₀`.
    rintro _ ⟨i, rfl⟩
    have hpos : (0 : ℝ) < 1 / (i : ℝ) := by
      have : (0 : ℝ) < (i : ℝ) := by exact_mod_cast i.pos
      positivity
    refine ⟨?_, ?_⟩
    · refine isOpen_metricTopology_iff.2 fun y hy => ?_
      have hy' : ρ x₀ y < 1 / (i : ℝ) := hy
      refine ⟨1 / (i : ℝ) - ρ x₀ y, by linarith, fun z hz => ?_⟩
      show ρ x₀ z < 1 / (i : ℝ)
      have htri := hρ.1.2.2.2 x₀ y z
      linarith
    · show ρ x₀ x₀ < 1 / (i : ℝ)
      rw [hρ.1.1 x₀]
      exact hpos
  · -- Every neighbourhood `V` of `x₀` contains a ball of radius `1/i`.
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hVo x₀ hxV
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    set i : ℕ+ := Nat.succPNat n with hi
    have hcoe : ((i : ℕ) : ℝ) = (n : ℝ) + 1 := by
      simp [hi]
    have hlt : 1 / (i : ℝ) < r := by
      rw [show (i : ℝ) = ((i : ℕ) : ℝ) from rfl, hcoe]
      exact hn
    refine ⟨openBall ρ x₀ (1 / (i : ℝ)), ⟨i, rfl⟩, ?_, ?_⟩
    · show ρ x₀ x₀ < 1 / (i : ℝ)
      rw [hρ.1.1 x₀]
      have : (0 : ℝ) < (i : ℝ) := by exact_mod_cast i.pos
      positivity
    · intro y hy
      exact hball y (lt_trans hy hlt)

/-- Engelking 4.1.P.first-countable. The topology induced by a metric is first-countable,
being the consequence of the existence of the balls of radii `1/i` as a base at each point. -/
theorem firstCountable_metricTopology {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    @FirstCountable X (metricTopology ρ) := by
  let _inst : TopologicalSpace X := metricTopology ρ
  show character X ≤ Cardinal.aleph0
  refine character_le_iff.2 fun x => ?_
  refine charAt_le_iff.2
    ⟨Set.range fun i : ℕ+ => openBall ρ x (1 / (i : ℝ)),
      isBaseAt_range_one_div_openBall ρ hρ x, ?_⟩
  exact Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (Set.countable_range _))

end Engelking

end I4_1_P_first_countable

section I4_1_4c

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.4c. For an uncountable cardinal `𝔪`, the space `A(𝔪)` is not first-countable at
its distinguished point. -/
theorem not_firstCountable_aSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    ¬ FirstCountable (ASpace m) := by
  intro h
  -- A countable base at the distinguished point `none` would give a countable family of
  -- open sets containing `none`.
  have hc : charAt (X := ASpace m) none ≤ Cardinal.aleph0 := (charAt_le_character (X := ASpace m) none).trans h
  obtain ⟨B, hB, hcard⟩ := charAt_le_iff.1 hc
  have hBc : B.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hcard)
  -- Every member of the base is open and contains `none`, so its complement is finite.
  have hfin : ∀ U ∈ B, Uᶜ.Countable := by
    intro U hU
    have hUo : IsOpen U := (hB.1 U hU).1
    have hn : (none : ASpace m) ∈ U := (hB.1 U hU).2
    exact ((isOpen_aSpace_iff m U).1 hUo).resolve_left (fun h' => h' hn) |>.countable
  -- Hence the union `T` of all these complements is countable.
  set T : Set (ASpace m) := ⋃ U ∈ B, Uᶜ with hTdef
  have hT : T.Countable := hBc.biUnion hfin
  -- Some discrete point `d` has `some d ∉ T`, since the discrete part is uncountable.
  have hex : ∃ d : DiscreteSpace m, (some d : ASpace m) ∉ T := by
    by_contra hall
    have hall' : ∀ d : DiscreteSpace m, (some d : ASpace m) ∈ T := fun d =>
      by_contra fun hd => hall ⟨d, hd⟩
    have hsub : (Set.univ : Set (DiscreteSpace m)) ⊆ (Option.some : DiscreteSpace m → ASpace m) ⁻¹' T :=
      fun d _ => hall' d
    have hcount : (Set.univ : Set (DiscreteSpace m)).Countable :=
      Set.Countable.mono hsub (hT.preimage (Option.some_injective _))
    have hC : Countable (DiscreteSpace m) := Set.countable_univ_iff.1 hcount
    have hle : Cardinal.mk (DiscreteSpace m) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hC
    rw [mk_discreteSpace] at hle
    exact absurd hle (not_le.2 hm)
  obtain ⟨d, hd⟩ := hex
  -- The complement of the single point `some d` is an open neighbourhood of `none`; a base
  -- member inside it would miss `some d`, which forces `some d ∈ T`.
  have hnbhd : IsNbhd (X := ASpace m) none ({(some d : ASpace m)}ᶜ) := by
    refine ⟨(isOpen_aSpace_iff m _).2 (Or.inr ?_), ?_⟩
    · rw [compl_compl]
      exact Set.finite_singleton _
    · exact fun hmem => by cases Set.mem_singleton_iff.1 hmem
  obtain ⟨V, hV, hnV, hVsub⟩ := hB.2 _ hnbhd
  have hdV : (some d : ASpace m) ∈ Vᶜ := fun hmem => hVsub hmem (Set.mem_singleton _)
  exact hd (mem_iUnion₂.2 ⟨V, hV, hdV⟩)

/-- Engelking 4.1.4c. For an uncountable cardinal `𝔪`, the space `A(𝔪)` is not metrizable, since
every metrizable space is first-countable. -/
theorem not_isMetrizable_aSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    ¬ IsMetrizable (ASpace m) := by
  intro h
  have hM : TopologicalSpace.MetrizableSpace (ASpace m) := isMetrizable_iff_metrizableSpace.1 h
  exact not_firstCountable_aSpace m hm (firstCountable_iff.2 inferInstance)

end Engelking

end I4_1_4c

section I4_1_5

open Set Topology
namespace Engelking

universe u

/-- A ball about any point is open in the topology induced by a metric. -/
private theorem hedgehog_ball_isOpen {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x : X) (r : ℝ) : @IsOpen X (metricTopology ρ) (openBall ρ x r) := by
  rw [isOpen_metricTopology_iff]
  intro y hy
  have hxy : ρ x y < r := hy
  refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
  show ρ x z < r
  have htri := hρ.1.2.2.2 x y z
  linarith

/-- Distance between two points on the same spine of the hedgehog. -/
private theorem hedgehogMetricJ_same (m : Cardinal.{u}) (s : m.out) (x y : unitInterval) :
    hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m s y) = |(x : ℝ) - (y : ℝ)| :=
  (hedgehogMetric_mk (s, x) (s, y)).trans (hedgehogDist_of_eq (a := (s, x)) (b := (s, y)) rfl)

/-- Distance between two points on different spines of the hedgehog. -/
private theorem hedgehogMetricJ_diff (m : Cardinal.{u}) {s t : m.out} (hst : s ≠ t)
    (x y : unitInterval) :
    hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m t y) = (x : ℝ) + (y : ℝ) :=
  (hedgehogMetric_mk (s, x) (t, y)).trans (hedgehogDist_of_ne (a := (s, x)) (b := (t, y)) hst)

/-- Two height-one points on different spines are at distance `2`. -/
private theorem hedgehogMetricJ_one_diff (m : Cardinal.{u}) {s t : m.out} (hst : s ≠ t) :
    hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m t 1) = 2 := by
  rw [hedgehogMetricJ_diff m hst]
  show (1 : ℝ) + 1 = 2
  norm_num

/-- A map that is an isometry into a space whose metric topology is the given one is an embedding. -/
private theorem isEmbedding_of_isometry_metric {X : Type*} [MetricSpace X] {Y : Type u}
    {ρ : Y → Y → ℝ} (hρ : IsMetric ρ) (f : X → Y) (hf : ∀ x x', ρ (f x) (f x') = dist x x') :
    @Topology.IsEmbedding X Y _ (metricTopology ρ) f := by
  let _inst : MetricSpace Y := hρ.toMetricSpace
  have hiso : Isometry f := isometry_iff_dist_eq.2 hf
  rw [← IsMetric.toMetricSpace_topology hρ]
  exact hiso.isEmbedding

/-- Engelking 4.1.5. The relation `E` on `S × I` (identify all points at height `0`, and otherwise
identify only equal points) is an equivalence relation, for an infinite cardinal `𝔪` and a set `S`
of cardinality `𝔪`. -/
theorem hedgehogRelation_equivalence (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) :
    Equivalence (fun a b : S × unitInterval => (a.2 = 0 ∧ b.2 = 0) ∨ (a.1 = b.1 ∧ a.2 = b.2)) := by
  have _ := hm
  have _ := hS
  refine ⟨fun a => Or.inr ⟨rfl, rfl⟩, fun {a b} h => ?_, fun {a b c} h₁ h₂ => ?_⟩
  · rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨h2, h1⟩
    · exact Or.inr ⟨h1.symm, h2.symm⟩
  · rcases h₁ with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases h₂ with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact Or.inl ⟨h1, h4⟩
    · exact Or.inl ⟨h1, h4.symm.trans h2⟩
    · exact Or.inl ⟨h2.trans h3, h4⟩
    · exact Or.inr ⟨h1.trans h3, h2.trans h4⟩

/-- Engelking 4.1.5. The hedgehog formula defines a metric on the set of `E`-classes, for an infinite
cardinal `𝔪` and a set `S` of cardinality `𝔪`. -/
theorem isMetric_hedgehogMetric_classes (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) : IsMetric (hedgehogMetric S) := by
  have _ := hm
  have _ := hS
  exact isMetric_hedgehogMetric S

/-- Engelking 4.1.5. The hedgehog metric between two points on the same spine is the distance
between their heights, for an infinite cardinal `𝔪` and a set `S` of cardinality `𝔪`. -/
theorem hedgehogMetric_same_spine (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) (s : S) (x y : unitInterval) :
    hedgehogMetric S (hedgehogPoint s x) (hedgehogPoint s y) = |(x : ℝ) - (y : ℝ)| := by
  have _ := hm
  have _ := hS
  exact (hedgehogMetric_mk (s, x) (s, y)).trans (hedgehogDist_of_eq (a := (s, x)) (b := (s, y)) rfl)

/-- Engelking 4.1.5. The hedgehog metric between points on different spines is the sum of
their heights, for an infinite cardinal `𝔪` and a set `S` of cardinality `𝔪`. -/
theorem hedgehogMetric_different_spines (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S = m) {s t : S} (hst : s ≠ t) (x y : unitInterval) :
    hedgehogMetric S (hedgehogPoint s x) (hedgehogPoint t y) = (x : ℝ) + (y : ℝ) := by
  have _ := hm
  have _ := hS
  exact (hedgehogMetric_mk (s, x) (t, y)).trans (hedgehogDist_of_ne (a := (s, x)) (b := (t, y)) hst)

/-- Engelking 4.1.5. For each spine `s`, the map sending a height `x` to the class of `(x, s)`
is a homeomorphic embedding of the unit interval into the hedgehog, for infinite `𝔪`. -/
theorem hedgehogPoint_isEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (s : m.out) :
    Topology.IsEmbedding (fun x : unitInterval => (hedgehogPointJ m s x)) := by
  have _ := hm
  have h := isEmbedding_of_isometry_metric (X := unitInterval) (Y := Hedgehog m)
    (ρ := hedgehogMetricJ m) (isMetric_hedgehogMetric m.out) (fun x => hedgehogPointJ m s x) (by
      intro x x'
      rw [Subtype.dist_eq, Real.dist_eq]
      exact hedgehogMetricJ_same m s x x')
  exact h

/-- Engelking 4.1.5. The balls of rational radii around the points `[(r, s)]` with rational height
`r` form a base of the hedgehog `J(𝔪)`, for infinite `𝔪`. -/
theorem hedgehog_rationalBalls_isBase (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsBase {U : Set (Hedgehog m) | ∃ (s : m.out) (r : ℚ) (hr : (r : ℝ) ∈ Set.Icc (0 : ℝ) 1) (q : ℚ),
      0 < q ∧ U = openBall (hedgehogMetricJ m) (hedgehogPointJ m s ⟨(r : ℝ), hr⟩) (q : ℝ)} := by
  have _ := hm
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro U ⟨s, r, hr, q, -, rfl⟩
    exact hedgehog_ball_isOpen (isMetric_hedgehogMetric m.out) _ _
  · rintro p V ⟨hV, hpV⟩
    obtain ⟨ε, hε, hball⟩ := (isOpen_metricTopology_iff (ρ := hedgehogMetricJ m)).1 hV p hpV
    obtain ⟨⟨s, x⟩, hpx⟩ := Quotient.exists_rep (p : HedgehogSet m.out)
    have hp : hedgehogPointJ m s x = p := hpx
    subst hp
    have hx0 : (0 : ℝ) ≤ (x : ℝ) := x.2.1
    have hx1 : (x : ℝ) ≤ 1 := x.2.2
    have hδ : (0 : ℝ) < ε / 4 := by positivity
    obtain ⟨r, hr_lo, hr_hi⟩ := exists_rat_btwn
      (show max (0 : ℝ) ((x : ℝ) - ε / 4) < min (1 : ℝ) ((x : ℝ) + ε / 4) from
        max_lt (lt_min zero_lt_one (by linarith)) (lt_min (by linarith) (by linarith)))
    have hr0 : (0 : ℝ) ≤ (r : ℝ) := le_trans (le_max_left _ _) hr_lo.le
    have hr1 : (r : ℝ) ≤ 1 := le_trans hr_hi.le (min_le_left _ _)
    have hrt : |(x : ℝ) - (r : ℝ)| < ε / 4 := by
      rw [abs_sub_lt_iff]
      constructor <;> linarith [le_max_right (0 : ℝ) ((x : ℝ) - ε / 4),
        min_le_right (1 : ℝ) ((x : ℝ) + ε / 4)]
    obtain ⟨q, hq_lo, hq_hi⟩ := exists_rat_btwn (show |(x : ℝ) - (r : ℝ)| < ε / 2 by linarith)
    have hq0 : (0 : ℝ) < (q : ℝ) := lt_of_le_of_lt (abs_nonneg _) hq_lo
    have hq : (0 : ℚ) < q := by exact_mod_cast hq0
    refine ⟨openBall (hedgehogMetricJ m) (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) (q : ℝ),
      ⟨s, r, ⟨hr0, hr1⟩, q, hq, rfl⟩, ?_, ?_⟩
    · show hedgehogMetricJ m (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) (hedgehogPointJ m s x) < (q : ℝ)
      rw [hedgehogMetricJ_same]
      show |(r : ℝ) - (x : ℝ)| < (q : ℝ)
      rw [abs_sub_comm]
      exact hq_lo
    · intro y hy
      apply hball y
      have hy' : hedgehogMetricJ m (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) y < (q : ℝ) := hy
      have htri : hedgehogMetricJ m (hedgehogPointJ m s x) y ≤
          hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) +
          hedgehogMetricJ m (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩) y :=
        (isMetric_hedgehogMetric m.out).1.2.2.2 _ _ _
      have hpp : hedgehogMetricJ m (hedgehogPointJ m s x) (hedgehogPointJ m s ⟨(r : ℝ), ⟨hr0, hr1⟩⟩)
          = |(x : ℝ) - (r : ℝ)| := hedgehogMetricJ_same m s x ⟨(r : ℝ), ⟨hr0, hr1⟩⟩
      linarith

/-- The hedgehog ball of indexed data: spine, rational height, rational radius. -/
private noncomputable def hedgehogBallIndexed (m : Cardinal.{u}) (i : m.out × ℚ × ℚ) :
    Set (Hedgehog m) :=
  openBall (hedgehogMetricJ m) (hedgehogPointJ m i.1 (Set.projIcc (0 : ℝ) 1 zero_le_one (i.2.1 : ℝ)))
    (i.2.2 : ℝ)

/-- Engelking 4.1.5. The weight of the hedgehog `J(𝔪)` is at most `𝔪`, for infinite `𝔪`. -/
theorem weight_hedgehog_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (Hedgehog m) ≤ m := by
  rw [weight_le_iff]
  refine ⟨_, hedgehog_rationalBalls_isBase m hm, ?_⟩
  refine (Cardinal.mk_le_mk_of_subset (s := _) (t := Set.range (hedgehogBallIndexed m)) ?_).trans ?_
  · rintro U ⟨s, r, hr, q, -, rfl⟩
    refine ⟨(s, r, q), ?_⟩
    have hp : Set.projIcc (0 : ℝ) 1 zero_le_one (r : ℝ) = ⟨(r : ℝ), hr⟩ :=
      Set.projIcc_of_mem zero_le_one hr
    show openBall (hedgehogMetricJ m)
      (hedgehogPointJ m s (Set.projIcc (0 : ℝ) 1 zero_le_one (r : ℝ))) (q : ℝ) = _
    rw [hp]
  · refine Cardinal.mk_range_le.trans ?_
    have hQ : Cardinal.mk (ℚ × ℚ) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    have hQ' : Cardinal.lift.{u} (Cardinal.mk (ℚ × ℚ)) ≤ Cardinal.aleph0 :=
      (Cardinal.lift_le.2 hQ).trans_eq Cardinal.lift_aleph0
    rw [Cardinal.mk_prod, Cardinal.mk_out, Cardinal.lift_uzero]
    calc m * Cardinal.lift.{u} (Cardinal.mk (ℚ × ℚ)) ≤ m * Cardinal.aleph0 :=
          mul_le_mul_of_nonneg_left hQ' (zero_le : (0 : Cardinal.{u}) ≤ m)
      _ ≤ m * m := mul_le_mul_of_nonneg_left hm (zero_le : (0 : Cardinal.{u}) ≤ m)
      _ = m := Cardinal.mul_eq_self hm

/-- Engelking 4.1.5. The points `[(1, s)]` of the hedgehog `J(𝔪)`, for `s` ranging over the spines,
form a discrete subspace, for infinite `𝔪`. -/
theorem hedgehog_one_points_discrete (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    DiscreteTopology (Set.range fun s : m.out => (hedgehogPointJ m s 1)) := by
  have _ := hm
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨y, s, rfl⟩
  have hO : IsOpen (openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1) :=
    hedgehog_ball_isOpen (isMetric_hedgehogMetric m.out) _ _
  refine isOpen_induced_iff.2 ⟨openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1, hO, ?_⟩
  ext ⟨q, s', rfl⟩
  simp only [Set.mem_preimage, Set.mem_singleton_iff]
  constructor
  · intro h
    have hs : s' = s := by
      by_contra hne
      have h2 : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s' 1) = 2 :=
        hedgehogMetricJ_one_diff m (Ne.symm hne)
      have h3 : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s' 1) < 1 := h
      linarith
    rw [hs]
  · intro h
    have hz : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s 1) = 0 :=
      (isMetric_hedgehogMetric m.out).1.1 _
    have h' : hedgehogPointJ m s' 1 = hedgehogPointJ m s 1 := congrArg Subtype.val h
    show hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s' 1) < 1
    rw [h', hz]
    norm_num

/-- Engelking 4.1.5. The set of points `[(1, s)]` of the hedgehog `J(𝔪)`, for `s` ranging over the
spines, has cardinality `𝔪`, for infinite `𝔪`. -/
theorem hedgehog_one_points_card (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Cardinal.mk (Set.range fun s : m.out => (hedgehogPointJ m s 1)) = m := by
  have _ := hm
  have hinj : Function.Injective (fun s : m.out => hedgehogPointJ m s 1) := by
    intro s t h
    have h' : hedgehogPointJ m s 1 = hedgehogPointJ m t 1 := h
    by_contra hne
    have h0 : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m t 1) = 0 := by
      rw [h']
      exact (isMetric_hedgehogMetric m.out).1.1 _
    have h2 := hedgehogMetricJ_one_diff m hne
    rw [h0] at h2
    norm_num at h2
  have h := Cardinal.mk_range_eq_of_injective hinj
  simp only [Cardinal.lift_id, Cardinal.mk_out] at h
  exact h

/-- Engelking 4.1.5. The weight of the hedgehog `J(𝔪)` equals `𝔪`, for infinite `𝔪`. -/
theorem weight_hedgehog_eq (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (Hedgehog m) = m := by
  refine le_antisymm (weight_hedgehog_le m hm) ?_
  obtain ⟨B, hB, e⟩ := exists_isBase_mk_eq_weight (X := Hedgehog m)
  rw [← e]
  have hU : ∀ s : m.out, ∃ U ∈ B, hedgehogPointJ m s 1 ∈ U ∧
      U ⊆ openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1 := by
    intro s
    have hO : IsOpen (openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1) :=
      hedgehog_ball_isOpen (isMetric_hedgehogMetric m.out) _ _
    have hz : hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s 1) = 0 :=
      (isMetric_hedgehogMetric m.out).1.1 _
    have hmem : hedgehogPointJ m s 1 ∈ openBall (hedgehogMetricJ m) (hedgehogPointJ m s 1) 1 := by
      show hedgehogMetricJ m (hedgehogPointJ m s 1) (hedgehogPointJ m s 1) < 1
      rw [hz]
      norm_num
    exact ((isBase_iff_forall_isNbhd.1 hB).2 _ _ ⟨hO, hmem⟩)
  choose U hUB hsU hUsub using hU
  have hinj : Function.Injective (fun s : m.out => (⟨U s, hUB s⟩ : B)) := by
    intro s t h
    have h' : U s = U t := congrArg Subtype.val h
    by_contra hne
    have hsU' : hedgehogPointJ m s 1 ∈ U t := h' ▸ hsU s
    have hlt : hedgehogMetricJ m (hedgehogPointJ m t 1) (hedgehogPointJ m s 1) < 1 :=
      hUsub t hsU'
    have h2 := hedgehogMetricJ_one_diff m (Ne.symm hne)
    linarith
  calc m = Cardinal.mk m.out := (Cardinal.mk_out m).symm
    _ ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinj

end Engelking

end I4_1_5

section I4_1_6

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 4.1.6. The river metric on the plane `ℝ × ℝ`: two points on the same vertical line
are at the distance of their heights, and two points on different vertical lines are at the sum of
their distances to the horizontal axis plus the horizontal separation. -/
noncomputable def riverMetric : ℝ × ℝ → ℝ × ℝ → ℝ := fun z₁ z₂ =>
  if z₁.1 = z₂.1 then |z₁.2 - z₂.2| else |z₁.2| + |z₂.2| + |z₁.1 - z₂.1|

/-- Helper: the distance from a point to itself is zero. -/
private lemma riverMetric_self (z : ℝ × ℝ) : riverMetric z z = 0 := by
  simp [riverMetric]

/-- Helper: `|p - q| ≤ |p| + |q|`. -/
private lemma abs_sub_le_abs_add_abs (p q : ℝ) : |p - q| ≤ |p| + |q| := by
  rw [abs_le]
  constructor <;> linarith [neg_abs_le p, le_abs_self p, neg_abs_le q, le_abs_self q,
    abs_nonneg p, abs_nonneg q]

/-- Engelking 4.1.6. The river metric is a metric on the plane. -/
theorem isMetric_riverMetric : IsMetric riverMetric := by
  refine ⟨⟨riverMetric_self, fun z w => ?_, fun z w => ?_, fun z w u => ?_⟩, fun z w h => ?_⟩
  · unfold riverMetric
    split_ifs <;> positivity
  · unfold riverMetric
    by_cases h : z.1 = w.1
    · simp [h, abs_sub_comm]
    · simp only [h, Ne.symm h, ↓reduceIte]
      rw [abs_sub_comm z.1 w.1]
      ring
  · rcases z with ⟨a1, a2⟩
    rcases w with ⟨b1, b2⟩
    rcases u with ⟨c1, c2⟩
    dsimp only [riverMetric]
    have t1 : |a1 - c1| ≤ |a1 - b1| + |b1 - c1| := abs_sub_le _ _ _
    have t2 : |a2 - c2| ≤ |a2 - b2| + |b2 - c2| := abs_sub_le _ _ _
    have t3 : |a2| ≤ |a2 - b2| + |b2| := by
      have := abs_sub_le a2 b2 0
      simpa using this
    have t4 : |c2| ≤ |b2 - c2| + |b2| := by
      have := abs_sub_le c2 b2 0
      rw [abs_sub_comm c2 b2] at this
      simpa using this
    have t5 := abs_sub_le_abs_add_abs a2 b2
    have t6 := abs_sub_le_abs_add_abs b2 c2
    have t7 := abs_nonneg a2
    have t8 := abs_nonneg b2
    have t9 := abs_nonneg c2
    have t10 := abs_nonneg (a1 - b1)
    have t11 := abs_nonneg (b1 - c1)
    have t12 := abs_nonneg (a1 - c1)
    split_ifs with h1 h2 h3 <;> (try subst_vars) <;>
      (try simp only [sub_self, abs_zero] at *) <;>
      first
      | linarith
      | (exfalso; simp_all)
  · rcases z with ⟨a1, a2⟩
    rcases w with ⟨b1, b2⟩
    unfold riverMetric at h
    dsimp only at h
    split_ifs at h with h1
    · have h2 : a2 - b2 = 0 := abs_eq_zero.1 h
      exact Prod.ext h1 (sub_eq_zero.1 h2)
    · exfalso
      have : 0 < |a1 - b1| := abs_pos.2 (sub_ne_zero.2 h1)
      have := abs_nonneg a2
      have := abs_nonneg b2
      linarith

/-- Engelking 4.1.6. The topology induced by the river metric on the plane is not equivalent to
that of the discrete metric on the plane from the first part of 4.1.4. -/
theorem not_equivalentMetrics_riverMetric_discreteMetric :
    ¬ EquivalentMetrics riverMetric (discreteMetric (ℝ × ℝ)) := by
  intro h
  unfold EquivalentMetrics at h
  rw [metricTopology_discreteMetric] at h
  have hdisc : @DiscreteTopology (ℝ × ℝ) (metricTopology riverMetric) :=
    @DiscreteTopology.mk (ℝ × ℝ) (metricTopology riverMetric) h
  have hopen : @IsOpen (ℝ × ℝ) (metricTopology riverMetric) {((0:ℝ), (0:ℝ))} :=
    @isOpen_discrete (ℝ × ℝ) (metricTopology riverMetric) hdisc _
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hopen) (0, 0) rfl
  have hd : riverMetric (0, 0) (0, r / 2) = r / 2 := by
    simp [riverMetric, abs_of_pos (half_pos hr)]
  have hy : ((0:ℝ), r / 2) ∈ ({((0:ℝ), (0:ℝ))} : Set (ℝ × ℝ)) :=
    hball _ (by rw [hd]; linarith)
  rw [Set.mem_singleton_iff, Prod.mk.injEq] at hy
  linarith [hy.2]

end Engelking

end I4_1_6

section I4_1_7

open Set Topology

namespace Engelking

-- LOCAL DEF: the book's metric on `H`, written as a bare function. The glossary records the
-- metric of `HilbertSpace` only as `dist` (`hilbert_dist_eq`), so the formula is spelled out here.
/-- Engelking 4.1.7. The candidate metric on the Hilbert space `H`: the square root of the sum of the
squared coordinate differences, `ρ(x, y) = (∑ᵢ (xᵢ - yᵢ)²)^{1/2}`. -/
noncomputable def hilbertRho (x y : HilbertSpace) : ℝ :=
  Real.sqrt (∑' i, (x i - y i) ^ 2)

-- The squares of the coordinates of a point of `H` are summable: this is the defining condition
-- of `H`, read off from the `ℓ²` membership of `x`.
private lemma summable_sq_of_hilbert (x : HilbertSpace) : Summable (fun i : ℕ => x i ^ 2) := by
  have h := Memℓp.summable (p := (2 : ENNReal)) (by norm_num) (lp.memℓp x)
  simpa [Real.rpow_two, Real.norm_eq_abs, sq_abs] using h

/-- Engelking 4.1.7. For points `x, y` of `H`, the series defining the distance converges. -/
theorem summable_hilbert_sq_sub (x y : HilbertSpace) :
    Summable (fun i : ℕ => (x i - y i) ^ 2) := by
  refine Summable.of_nonneg_of_le (fun i => sq_nonneg _) (fun i => ?_)
    (((summable_sq_of_hilbert x).mul_left 2).add ((summable_sq_of_hilbert y).mul_left 2))
  nlinarith [sq_nonneg (x i + y i)]

/-- Engelking 4.1.7. Cauchy's inequality for finitely many real numbers: the absolute value of
`∑ aᵢ bᵢ` is at most `(∑ aᵢ²)^{1/2} (∑ bᵢ²)^{1/2}`. -/
theorem abs_sum_mul_le_sqrt_sum_sq_mul_sqrt_sum_sq (k : ℕ) (a b : Fin k → ℝ) :
    |∑ i, a i * b i| ≤ Real.sqrt (∑ i, a i ^ 2) * Real.sqrt (∑ i, b i ^ 2) := by
  rw [← Real.sqrt_mul (Finset.sum_nonneg fun i _ => sq_nonneg (a i))]
  apply Real.abs_le_sqrt
  exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _

-- The series in `hilbertRho` is the `ℓ²`-norm formula for `dist` on `H`, so `hilbertRho` is
-- the Mathlib distance of `H` (bridge `hilbert_dist_eq`).
private lemma hilbertRho_eq_dist (x y : HilbertSpace) : hilbertRho x y = dist x y := by
  rw [hilbertRho, hilbert_dist_eq]

/-- Engelking 4.1.7, condition (M1). The Hilbert-space distance vanishes exactly on the diagonal. -/
theorem hilbertRho_eq_zero_iff (x y : HilbertSpace) : hilbertRho x y = 0 ↔ x = y := by
  rw [hilbertRho_eq_dist, dist_eq_zero]

/-- Engelking 4.1.7, condition (M2). The Hilbert-space distance is symmetric. -/
theorem hilbertRho_comm (x y : HilbertSpace) : hilbertRho x y = hilbertRho y x := by
  rw [hilbertRho_eq_dist, hilbertRho_eq_dist, dist_comm]

/-- Engelking 4.1.7, condition (M3). The Hilbert-space distance satisfies the triangle inequality. -/
theorem hilbertRho_triangle (x y z : HilbertSpace) :
    hilbertRho x z ≤ hilbertRho x y + hilbertRho y z := by
  rw [hilbertRho_eq_dist, hilbertRho_eq_dist, hilbertRho_eq_dist]
  exact dist_triangle x y z

/-- Engelking 4.1.7. The Hilbert-space formula is a metric on `H`. -/
theorem isMetric_hilbertRho : IsMetric hilbertRho := by
  have h : hilbertRho = (dist : HilbertSpace → HilbertSpace → ℝ) :=
    funext fun x => funext fun y => hilbertRho_eq_dist x y
  rw [h]
  exact isMetric_dist

end Engelking

end I4_1_7

section I4_1_8

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.8. Let `X` carry the topology induced by a metric `ρ` and `Y` the topology
induced by a metric `σ`. A map `f : X → Y` is continuous exactly when, at every point `x`, the
`ε`-`δ` condition holds: for each `ε > 0` there is `δ > 0` such that `σ(f x, f x') < ε` whenever
`ρ(x, x') < δ`. -/
theorem continuous_iff_forall_exists_dist_lt_of_isMetric {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) f ↔
      ∀ x : X, ∀ ε > 0, ∃ δ > 0, ∀ x' : X, ρ x x' < δ → σ (f x) (f x') < ε := by
  -- The argument only needs the metric axioms for `σ`; `hρ` is part of the statement but unused.
  have _hρused := hρ
  obtain ⟨hσ0, -, -, hσtri⟩ := hσ.1
  constructor
  · intro hf x ε hε
    -- The open ball about `f x` of radius `ε` is open in the target.
    have hB : @IsOpen Y (metricTopology σ) {y | σ (f x) y < ε} := by
      refine (isOpen_metricTopology_iff (ρ := σ)).2 ?_
      intro y hy
      have hy' : σ (f x) y < ε := hy
      refine ⟨ε - σ (f x) y, sub_pos.2 hy', fun z hz => ?_⟩
      show σ (f x) z < ε
      have := hσtri (f x) y z
      linarith
    have hpre := (@continuous_def X Y (metricTopology ρ) (metricTopology σ) f).1 hf _ hB
    have hpre' := (isOpen_metricTopology_iff (ρ := ρ)).1 hpre
    have hxmem : f x ∈ ({y | σ (f x) y < ε} : Set Y) := by
      show σ (f x) (f x) < ε
      rw [hσ0]
      exact hε
    obtain ⟨δ, hδ, hball⟩ := hpre' x hxmem
    exact ⟨δ, hδ, fun x' hx' => hball x' hx'⟩
  · intro h
    refine (@continuous_def X Y (metricTopology ρ) (metricTopology σ) f).2 fun V hV => ?_
    have hV' := (isOpen_metricTopology_iff (ρ := σ)).1 hV
    refine (isOpen_metricTopology_iff (ρ := ρ)).2 ?_
    intro x hx
    obtain ⟨r, hr, hrV⟩ := hV' (f x) hx
    obtain ⟨δ, hδ, hδ'⟩ := h x r hr
    exact ⟨δ, hδ, fun y hy => hrV _ (hδ' y hy)⟩

end Engelking

end I4_1_8

section I4_1_P_ball_families_BP

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 4.1.P.ball-families-BP. For a metric `ρ` on `X` and a point `x`, the family
`𝓑(x) = {B(x, r) : r > 0}` of open balls about `x`. -/
def ballNbhdFamily {X : Type u} (ρ : X → X → ℝ) (x : X) : Set (Set X) :=
  {U | ∃ r : ℝ, 0 < r ∧ U = openBall ρ x r}

/-- Membership in `𝓑(x)`, unfolded. -/
private lemma mem_ballNbhdFamily_iff {X : Type u} (ρ : X → X → ℝ) (x : X) (U : Set X) :
    U ∈ ballNbhdFamily ρ x ↔ ∃ r : ℝ, 0 < r ∧ U = openBall ρ x r :=
  Iff.rfl

/-- Membership in the union `⋃ x, 𝓑(x)`: the open balls of positive radius. -/
private lemma mem_iUnion_ballNbhdFamily_iff {X : Type u} (ρ : X → X → ℝ) (U : Set X) :
    U ∈ ⋃ x, ballNbhdFamily ρ x ↔ ∃ y : X, ∃ r : ℝ, 0 < r ∧ U = openBall ρ y r := by
  simp only [mem_iUnion, mem_ballNbhdFamily_iff]

/-- Engelking 4.1.P.ball-families-BP. For a metric `ρ` on `X`, the collection `x ↦ 𝓑(x)` of open
ball families has properties (BP1)-(BP3). -/
theorem ballNbhdFamily_nbhdSystemAxioms {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    NbhdSystemAxioms (ballNbhdFamily ρ) := by
  have hself : ∀ x : X, ρ x x = 0 := hρ.1.1
  have htri : ∀ x y z : X, ρ x z ≤ ρ x y + ρ y z := hρ.1.2.2.2
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (BP1): the ball of radius `1` is in the family.
    intro x
    exact ⟨openBall ρ x 1, 1, one_pos, rfl⟩
  · -- (BP1): every ball about `x` contains `x`, since `ρ(x, x) = 0 < r`.
    intro x U hU
    obtain ⟨r, hr, rfl⟩ := (mem_ballNbhdFamily_iff ρ x U).1 hU
    show ρ x x < r
    rw [hself x]
    exact hr
  · -- (BP2): if `x ∈ B(y, r)`, the ball `B(x, r - ρ(y, x))` lies in `B(y, r)`.
    intro x y U hxU hUy
    obtain ⟨r, hr, rfl⟩ := (mem_ballNbhdFamily_iff ρ y _).1 hUy
    have hxU' : ρ y x < r := hxU
    refine ⟨openBall ρ x (r - ρ y x), (mem_ballNbhdFamily_iff ρ x _).2 ⟨r - ρ y x, by linarith, rfl⟩, ?_⟩
    intro z hz
    have hz' : ρ x z < r - ρ y x := hz
    show ρ y z < r
    have := htri y x z
    linarith
  · -- (BP3): the ball of radius `min r₁ r₂` lies in both balls.
    intro x U₁ hU₁ U₂ hU₂
    obtain ⟨r₁, hr₁, rfl⟩ := (mem_ballNbhdFamily_iff ρ x _).1 hU₁
    obtain ⟨r₂, hr₂, rfl⟩ := (mem_ballNbhdFamily_iff ρ x _).1 hU₂
    refine ⟨openBall ρ x (min r₁ r₂), (mem_ballNbhdFamily_iff ρ x _).2 ⟨min r₁ r₂, lt_min hr₁ hr₂, rfl⟩, ?_⟩
    intro z hz
    have hz' : ρ x z < min r₁ r₂ := hz
    exact ⟨lt_of_lt_of_le hz' (min_le_left _ _), lt_of_lt_of_le hz' (min_le_right _ _)⟩

/-- Engelking 4.1.P.ball-families-BP. The topology generated by the collection `x ↦ 𝓑(x)` of open
ball families is the topology `𝒪` induced by the metric `ρ`. -/
theorem topologyOfNbhdSystem_ballNbhdFamily_eq_metricTopology {X : Type u} {ρ : X → X → ℝ}
    (hρ : IsMetric ρ) :
    topologyOfNbhdSystem (ballNbhdFamily ρ) = metricTopology ρ := by
  have hB := ballNbhdFamily_nbhdSystemAxioms hρ
  have htri : ∀ x y z : X, ρ x z ≤ ρ x y + ρ y z := hρ.1.2.2.2
  refine TopologicalSpace.ext_iff.2 fun U => ?_
  rw [hB.isOpen_topologyOfNbhdSystem_iff, isOpen_metricTopology_iff]
  constructor
  · -- Unions of subfamilies of balls are `𝒪`-open.
    rintro ⟨A, hA, rfl⟩ x hx
    obtain ⟨S, hSA, hxS⟩ := hx
    obtain ⟨y, r, hr, hS⟩ := (mem_iUnion_ballNbhdFamily_iff ρ S).1 (hA hSA)
    subst hS
    have hxS' : ρ y x < r := hxS
    refine ⟨r - ρ y x, by linarith, fun z hz => ⟨openBall ρ y r, hSA, ?_⟩⟩
    have hz' : ρ x z < r - ρ y x := hz
    show ρ y z < r
    have := htri y x z
    linarith
  · -- Conversely, `U` is the union of the balls contained in it.
    intro hU
    refine ⟨{S : Set X | S ∈ ⋃ x, ballNbhdFamily ρ x ∧ S ⊆ U}, fun S hS => hS.1, ?_⟩
    refine Subset.antisymm ?_ ?_
    · intro x hx
      obtain ⟨r, hr, hball⟩ := hU x hx
      refine ⟨openBall ρ x r, ⟨(mem_iUnion_ballNbhdFamily_iff ρ _).2 ⟨x, r, hr, rfl⟩, hball⟩, ?_⟩
      show ρ x x < r
      rw [hρ.1.1 x]
      exact hr
    · exact sUnion_subset fun S hS => hS.2

end Engelking

end I4_1_P_ball_families_BP

section I4_1_P_ball_inclusion

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.ball-inclusion. If a point `x₁` lies in the open ball `B(x₀, r)` of a metric
space, then the radius `r - ρ(x₀, x₁)` is positive. -/
theorem sub_dist_pos_of_mem_openBall {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (x₀ x₁ : X) (r : ℝ) (hr : 0 < r) (h : x₁ ∈ openBall ρ x₀ r) :
    0 < r - ρ x₀ x₁ := by
  -- The metric and radius hypotheses are not needed for this step; they are kept in the statement.
  have _ := hρ
  have _ := hr
  -- `x₁ ∈ B(x₀, r)` says exactly `ρ(x₀, x₁) < r`, so the gap `r - ρ(x₀, x₁)` is positive.
  have h' : ρ x₀ x₁ < r := h
  linarith

/-- Engelking 4.1.P.ball-inclusion. If `x₁` lies in the open ball `B(x₀, r)` of a metric space,
then the open ball about `x₁` of radius `r - ρ(x₀, x₁)` is contained in `B(x₀, r)`. -/
theorem openBall_sub_openBall_of_mem_openBall {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (x₀ x₁ : X) (r : ℝ) (hr : 0 < r) (h : x₁ ∈ openBall ρ x₀ r) :
    openBall ρ x₁ (r - ρ x₀ x₁) ⊆ openBall ρ x₀ r := by
  -- Triangle inequality through `x₁`: `ρ(x₀, x) ≤ ρ(x₀, x₁) + ρ(x₁, x) < ρ(x₀, x₁) + (r - ρ(x₀, x₁)) = r`.
  obtain ⟨⟨_, _, _, htri⟩, _⟩ := hρ
  have _ := hr
  have _ := h
  intro x hx
  have hx' : ρ x₁ x < r - ρ x₀ x₁ := hx
  have htri' : ρ x₀ x ≤ ρ x₀ x₁ + ρ x₁ x := htri x₀ x₁ x
  show ρ x₀ x < r
  linarith

end Engelking

end I4_1_P_ball_inclusion

section I4_1_P_cauchy_inequality

open Set Topology
namespace Engelking

-- `Engelking.abs_sum_mul_le_sqrt_sum_sq_mul_sqrt_sum_sq` is also declared, with the same statement, in `Engelking.Ch4.S4_1.I4_1_7`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

end Engelking

end I4_1_P_cauchy_inequality

section I4_1_P_diameter_closure

open Set Topology
namespace Engelking
universe u

/-- Engelking 4.1.P.diameter-closure. In a metric space, a set and its closure (taken in the
topology induced by the metric) have the same diameter. -/
theorem diam_closure_eq {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (A : Set X) :
    diam ρ A = diam ρ (@closure X (metricTopology ρ) A) := by
  -- The metric `ρ` gives a Mathlib metric space `m` whose topology is `metricTopology ρ`,
  -- and whose distance is `ρ`. Under these identifications the statement is Mathlib's
  -- `Metric.ediam_closure`.
  let m : MetricSpace X := hρ.toMetricSpace
  have htop : m.toUniformSpace.toTopologicalSpace = metricTopology ρ := hρ.toMetricSpace_topology
  have hd : ∀ B : Set X, diam ρ B = Metric.ediam B := fun B => diam_dist B
  rw [hd, hd, ← htop]
  exact (Metric.ediam_closure A).symm

end Engelking

end I4_1_P_diameter_closure

section I4_1_P_equivalence_is_relation

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.equivalence-is-relation. Equivalence of metrics is reflexive on metrics:
every metric is equivalent to itself. -/
theorem equivalentMetrics_refl_of_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    EquivalentMetrics ρ ρ := by
  -- Equivalence means equality of the induced topologies, which is reflexive;
  -- the metric hypothesis is not needed for this.
  have _ := hρ
  exact rfl

/-- Engelking 4.1.P.equivalence-is-relation. Equivalence of metrics is symmetric on metrics:
if `ρ₁` is equivalent to `ρ₂`, then `ρ₂` is equivalent to `ρ₁`. -/
theorem equivalentMetrics_symm_of_isMetric {X : Type u} (ρ₁ ρ₂ : X → X → ℝ)
    (h₁ : IsMetric ρ₁) (h₂ : IsMetric ρ₂) (h : EquivalentMetrics ρ₁ ρ₂) :
    EquivalentMetrics ρ₂ ρ₁ := by
  -- Equality of the induced topologies is symmetric; metric hypotheses are not needed.
  have _ := h₁
  have _ := h₂
  exact h.symm

/-- Engelking 4.1.P.equivalence-is-relation. Equivalence of metrics is transitive on metrics:
if `ρ₁` is equivalent to `ρ₂` and `ρ₂` is equivalent to `ρ₃`, then `ρ₁` is equivalent to `ρ₃`. -/
theorem equivalentMetrics_trans_of_isMetric {X : Type u} (ρ₁ ρ₂ ρ₃ : X → X → ℝ)
    (h₁ : IsMetric ρ₁) (h₂ : IsMetric ρ₂) (h₃ : IsMetric ρ₃)
    (h12 : EquivalentMetrics ρ₁ ρ₂) (h23 : EquivalentMetrics ρ₂ ρ₃) :
    EquivalentMetrics ρ₁ ρ₃ := by
  -- Equality of the induced topologies is transitive; metric hypotheses are not needed.
  have _ := h₁
  have _ := h₂
  have _ := h₃
  exact h12.trans h23

end Engelking

end I4_1_P_equivalence_is_relation

section I4_1_P_hilbert_separable

open Set Topology
namespace Engelking

/-- The element of `H` whose `n`-th coordinate is the rational `g n`. Its support is finite. -/
private noncomputable def ratSeq (g : ℕ →₀ ℚ) : HilbertSpace :=
  ⟨fun n => ((g n : ℚ) : ℝ), by
    refine memℓp_gen ?_
    refine summable_of_ne_finset_zero (s := g.support) ?_
    intro n hn
    have h0 : g n = 0 := Finsupp.notMem_support_iff.mp hn
    simp [h0]⟩

/-- For `w ∈ H`, the squares of its coordinates are summable with sum `‖w‖²`. -/
private lemma hasSum_sq_norm (w : HilbertSpace) :
    HasSum (fun n => ‖w n‖ ^ 2) (‖w‖ ^ 2) := by
  have h : HasSum (fun n => ‖w n‖ ^ (2 : ENNReal).toReal) (‖w‖ ^ (2 : ENNReal).toReal) :=
    lp.hasSum_norm (by norm_num) w
  simpa [Real.rpow_two] using h

/-- Engelking 4.1.P.hilbert-separable. The Hilbert space `H` is separable: it has a dense
countable subset. -/
theorem hilbertSpace_separable : Separable HilbertSpace := by
  refine separable_iff.2 ?_
  refine ⟨Set.range ratSeq, Set.countable_range ratSeq, ?_⟩
  intro x
  rw [Metric.mem_closure_iff]
  intro ε hε
  -- Tail of the squared coordinates of `x` is small beyond some index `N`.
  have htail := tendsto_sum_nat_add (fun n => ‖x n‖ ^ 2)
  obtain ⟨N, hN⟩ :=
    (htail.eventually (gt_mem_nhds (show (0 : ℝ) < ε ^ 2 / 2 by positivity))).exists
  have hT : ∑' i, ‖x (i + N)‖ ^ 2 < ε ^ 2 / 2 := hN
  -- Round the first `N` coordinates to rationals within `η`.
  set η : ℝ := ε / (2 * ((N : ℝ) + 1)) with hη_def
  have hηpos : 0 < η := by positivity
  have hηN : η * ((N : ℝ) + 1) = ε / 2 := by
    rw [hη_def]; field_simp
  have hη_le : η ≤ ε / 2 := by nlinarith
  have hc : ∀ n : ℕ, ∃ q : ℚ, |x n - (q : ℝ)| < η := by
    intro n
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x n - η < x n + η by linarith)
    exact ⟨q, abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩⟩
  choose c hc using hc
  have hgex : ∃ g : ℕ →₀ ℚ, (∀ i, i < N → g i = c i) ∧ (∀ i, N ≤ i → g i = 0) := by
    refine ⟨∑ m ∈ Finset.range N, Finsupp.single m (c m), ?_, ?_⟩
    · intro i hi
      simp [Finset.sum_apply', Finsupp.single_apply, hi]
    · intro i hi
      rw [Finset.sum_apply']
      apply Finset.sum_eq_zero
      intro m hm
      have hm' := Finset.mem_range.1 hm
      rw [Finsupp.single_apply]
      split_ifs with h
      · omega
      · rfl
  obtain ⟨g, hg1, hg2⟩ := hgex
  refine ⟨ratSeq g, ⟨g, rfl⟩, ?_⟩
  rw [dist_eq_norm]
  set w : HilbertSpace := x - ratSeq g with hw_def
  have hcoord : ∀ i, w i = x i - ((g i : ℚ) : ℝ) := fun i => rfl
  have hs := hasSum_sq_norm w
  have hsplit : ∑ i ∈ Finset.range N, ‖w i‖ ^ 2 + ∑' i, ‖w (i + N)‖ ^ 2 = ‖w‖ ^ 2 :=
    (Summable.sum_add_tsum_nat_add N hs.summable).trans hs.tsum_eq
  -- The first `N` coordinates contribute at most `N η²`.
  have h1 : ∑ i ∈ Finset.range N, ‖w i‖ ^ 2 ≤ ∑ i ∈ Finset.range N, η ^ 2 := by
    apply Finset.sum_le_sum
    intro i hi
    have hi' := Finset.mem_range.1 hi
    have e : w i = x i - (c i : ℝ) := by rw [hcoord i, hg1 i hi']
    rw [e, Real.norm_eq_abs]
    have := hc i
    nlinarith [abs_nonneg (x i - (c i : ℝ))]
  -- Beyond `N` the rounding is zero, so the tail is the tail of `x`.
  have h2 : ∑' i, ‖w (i + N)‖ ^ 2 = ∑' i, ‖x (i + N)‖ ^ 2 := by
    apply tsum_congr
    intro i
    rw [hcoord (i + N), hg2 (i + N) (by omega)]
    simp
  have hN_η : (N : ℝ) * η ^ 2 ≤ ε ^ 2 / 4 := by
    have A : (N : ℝ) * η ^ 2 ≤ ((N : ℝ) + 1) * η ^ 2 := by nlinarith [sq_nonneg η]
    have B : ((N : ℝ) + 1) * η ^ 2 = η * (ε / 2) := by rw [← hηN]; ring
    have C : η * (ε / 2) ≤ (ε / 2) * (ε / 2) := mul_le_mul_of_nonneg_right hη_le (by positivity)
    nlinarith
  have hsum_η : ∑ i ∈ Finset.range N, η ^ 2 = (N : ℝ) * η ^ 2 := by simp
  have hfin : ‖w‖ ^ 2 < ε ^ 2 := by
    have hε2 : 0 < ε ^ 2 := by positivity
    rw [hsum_η] at h1
    linarith [hsplit, h2, h1, hN_η, hT]
  nlinarith [norm_nonneg w]

end Engelking

end I4_1_P_hilbert_separable

section I4_1_P_isometry_homeomorphism

open Set Topology

namespace Engelking

universe u

/-- An isometry is continuous for the metric topologies: a ball around `x` of radius `r` is
mapped into a ball around `f x` of the same radius. -/
private theorem continuous_of_isometry_wrt {X : Type u} {Y : Type u} {ρ : X → X → ℝ}
    {σ : Y → Y → ℝ} {f : X → Y} (hiso : IsIsometryWrt ρ σ f) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) f := by
  refine (@continuous_def X Y (metricTopology ρ) (metricTopology σ) f).2 fun U hU => ?_
  refine (isOpen_metricTopology_iff (ρ := ρ)).2 fun x hx => ?_
  obtain ⟨r, hr, h⟩ := (isOpen_metricTopology_iff (ρ := σ)).1 hU (f x) hx
  refine ⟨r, hr, fun y hy => h (f y) ?_⟩
  rw [hiso x y]
  exact hy

/-- Engelking 4.1.P.isometry-homeomorphism. An isometry of a metric space onto another is a
homeomorphism for the topologies induced by the two metrics. -/
theorem homeomorph_of_isometry_onto {X : Type u} {Y : Type u} {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    (hρ : IsMetric ρ) (hσ : IsMetric σ) {f : X → Y} (hf : Function.Bijective f)
    (hiso : IsIsometryWrt ρ σ f) :
    ∃ h : @Homeomorph X Y (metricTopology ρ) (metricTopology σ), ⇑h = f := by
  -- The metric hypotheses are not needed: an isometry is automatically a homeomorphism.
  have _ := hρ
  have _ := hσ
  let e : X ≃ Y := Equiv.ofBijective f hf
  have he : ∀ x, e.symm (f x) = x := fun x => e.symm_apply_apply x
  -- The inverse of a surjective isometry is an isometry in the reverse direction.
  have hinv : IsIsometryWrt σ ρ e.symm := by
    intro a b
    obtain ⟨x, rfl⟩ := hf.2 a
    obtain ⟨y, rfl⟩ := hf.2 b
    rw [he x, he y, hiso x y]
  refine ⟨@Homeomorph.mk X Y (metricTopology ρ) (metricTopology σ) e
    (continuous_of_isometry_wrt hiso) (continuous_of_isometry_wrt hinv), rfl⟩

/-- Engelking 4.1.P.isometry-homeomorphism. Isometric metric spaces are homeomorphic, for the
topologies induced by their metrics. -/
theorem nonempty_homeomorph_of_areIsometric {X : Type u} {Y : Type u} {ρ : X → X → ℝ}
    {σ : Y → Y → ℝ} (hρ : IsMetric ρ) (hσ : IsMetric σ) (hiso : AreIsometric ρ σ) :
    Nonempty (@Homeomorph X Y (metricTopology ρ) (metricTopology σ)) := by
  obtain ⟨f, hf, hfiso⟩ := hiso
  obtain ⟨h, -⟩ := homeomorph_of_isometry_onto hρ hσ hf hfiso
  exact ⟨h⟩

end Engelking

end I4_1_P_isometry_homeomorphism

section I4_1_P_isometry_uniformly_continuous_injective

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.isometry-uniformly-continuous-injective, first claim. An isometry between
metric spaces is uniformly continuous with respect to the two metrics. -/
theorem uniformlyContinuousWrt_of_isIsometryWrt {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y)
    (hf : IsIsometryWrt ρ σ f) :
    UniformlyContinuousWrt ρ σ f := by
  -- The metric axioms are not needed here; the `have _` lines only mark them as used.
  have _ := hρ
  have _ := hσ
  -- Given `ε > 0`, the choice `δ = ε` works: an isometry preserves distances exactly.
  intro ε hε
  refine ⟨ε, hε, fun x x' h => ?_⟩
  rw [hf x x']
  exact h

/-- Engelking 4.1.P.isometry-uniformly-continuous-injective, second claim. An isometry between
metric spaces is one-to-one. -/
theorem injective_of_isIsometryWrt {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y)
    (hf : IsIsometryWrt ρ σ f) :
    Function.Injective f := by
  -- If `f x = f x'`, then `ρ x x' = σ (f x) (f x') = σ (f x) (f x) = 0`, so `x = x'` by (M1).
  intro x x' hxx'
  have h0 : ρ x x' = 0 := by
    rw [← hf x x', hxx']
    exact hσ.1.1 _
  exact hρ.2 x x' h0

end Engelking

end I4_1_P_isometry_uniformly_continuous_injective

section I4_1_P_members_are_unions_of_balls

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.members-are-unions-of-balls. For a metric `ρ` on `X`, the open sets of the
metric topology form a topology on `X`: the whole space is open, and open sets are closed under
finite intersections and arbitrary unions. -/
theorem metricTopology_isTopology {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    @IsOpen X (metricTopology ρ) univ ∧
    (∀ U V : Set X, @IsOpen X (metricTopology ρ) U → @IsOpen X (metricTopology ρ) V →
      @IsOpen X (metricTopology ρ) (U ∩ V)) ∧
    (∀ S : Set (Set X), (∀ U ∈ S, @IsOpen X (metricTopology ρ) U) →
      @IsOpen X (metricTopology ρ) (⋃₀ S)) := by
  -- The topology of `metricTopology ρ` is a `TopologicalSpace` structure, so the three
  -- axioms are exactly its fields. The metric axioms are not needed for this part.
  have _ := hρ
  exact ⟨(metricTopology ρ).isOpen_univ,
    fun U V hU hV => (metricTopology ρ).isOpen_inter U V hU hV,
    fun S hS => (metricTopology ρ).isOpen_sUnion S hS⟩

/-- Engelking 4.1.P.members-are-unions-of-balls. Every open set of the metric topology of a metric
`ρ` is a union of open balls of positive radius, one ball centred at each of its points. -/
theorem isUnionOfOpenBalls_of_isOpen_metricTopology {X : Type u} {ρ : X → X → ℝ}
    (hρ : IsMetric ρ) {U : Set X} (hU : @IsOpen X (metricTopology ρ) U) :
    ∃ r : X → ℝ, (∀ x ∈ U, 0 < r x) ∧ U = ⋃ x ∈ U, openBall ρ x (r x) := by
  classical
  -- Unpack openness: every point of `U` has a positive radius whose ball lies in `U`.
  have hU' := isOpen_metricTopology_iff.1 hU
  -- Choose such a radius at every point; points outside `U` get an arbitrary radius `1`.
  have hloc : ∀ x : X, ∃ s : ℝ, x ∈ U → 0 < s ∧ ∀ y, ρ x y < s → y ∈ U := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨s, hs, h⟩ := hU' x hx
      exact ⟨s, fun _ => ⟨hs, h⟩⟩
    · exact ⟨1, fun h => absurd h hx⟩
  choose r hr using hloc
  refine ⟨r, fun x hx => (hr x hx).1, ?_⟩
  ext y
  simp only [mem_iUnion, openBall, mem_ofPred_eq, exists_prop]
  constructor
  · intro hy
    -- A point of `U` lies in its own ball, since `ρ(y, y) = 0 < r y`.
    refine ⟨y, hy, ?_⟩
    rw [hρ.1.1 y]
    exact (hr y hy).1
  · rintro ⟨x, hx, hxy⟩
    exact (hr x hx).2 y hxy

end Engelking

end I4_1_P_members_are_unions_of_balls

section I4_1_P_metric_hausdorff

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.metric-hausdorff. A topological space whose topology is induced by a metric
on its underlying set is Hausdorff. -/
theorem t2Space_of_isMetricOn {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) : T2Space X := by
  obtain ⟨⟨⟨hrefl, hnn, hsymm, htri⟩, hsep⟩, htop⟩ := hρ
  subst htop
  -- Open balls `B(a, r)` are open in the metric topology: if `ρ(a, z) < r` then the ball
  -- of radius `r - ρ(a, z)` about `z` lies inside `B(a, r)` by the triangle inequality.
  have hball : ∀ (a : X) (r : ℝ), @IsOpen X (metricTopology ρ) {z | ρ a z < r} := by
    intro a r
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : ρ a z < r := hz
    refine ⟨r - ρ a z, sub_pos.mpr hz', fun w hw => ?_⟩
    show ρ a w < r
    linarith [htri a z w]
  refine @T2Space.mk X (metricTopology ρ) ?_
  intro x y hxy
  -- Distinct points are at positive distance `r`.
  have hpos : 0 < ρ x y := lt_of_le_of_ne (hnn x y) (fun h => hxy (hsep x y h.symm))
  refine ⟨{z | ρ x z < ρ x y / 2}, {z | ρ y z < ρ x y / 2}, hball x _, hball y _, ?_, ?_, ?_⟩
  · show ρ x x < ρ x y / 2
    rw [hrefl x]
    linarith
  · show ρ y y < ρ x y / 2
    rw [hrefl y]
    linarith
  · rw [Set.disjoint_left]
    intro w hw1 hw2
    have h1 : ρ x w < ρ x y / 2 := hw1
    have h2 : ρ y w < ρ x y / 2 := hw2
    have h3 := htri x w y
    rw [hsymm w y] at h3
    linarith

end Engelking

end I4_1_P_metric_hausdorff

section I4_1_P_open_balls_base

open Set Topology
namespace Engelking

universe u

/-- A ball is open in the metric topology: if `y` lies in `B(x, r)`, the ball of radius
`r - ρ(x, y)` about `y` stays inside `B(x, r)` by the triangle inequality. -/
private theorem openBall_isOpen_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x : X) (r : ℝ) : @IsOpen X (metricTopology ρ) (openBall ρ x r) := by
  rw [isOpen_metricTopology_iff]
  intro y hy
  have hxy : ρ x y < r := hy
  refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
  show ρ x z < r
  have htri := hρ.1.2.2.2 x y z
  linarith

/-- Engelking 4.1.P.open-balls-base: for a metric `ρ` on `X`, the family of all open balls
`B(x, r)` with `r > 0` is a base for the topology induced by `ρ`. -/
theorem isBase_openBall_family {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    @IsBase X (metricTopology ρ) {B | ∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r} := by
  refine ⟨?_, ?_⟩
  · rintro B ⟨x, r, -, rfl⟩
    exact openBall_isOpen_metric hρ x r
  · intro V hV _
    -- Take the balls of the family that lie inside `V`; their union is `V`.
    refine ⟨{B | (∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r) ∧ B ⊆ V},
      fun B (hB : (∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r) ∧ B ⊆ V) => hB.1, ?_⟩
    apply Subset.antisymm
    · intro y hy
      obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hV) y hy
      refine mem_sUnion.2 ⟨openBall ρ y r, ⟨⟨y, r, hr, rfl⟩, fun z hz => hball z hz⟩, ?_⟩
      show ρ y y < r
      rw [hρ.1.1 y]
      exact hr
    · exact sUnion_subset fun B (hB : (∃ x : X, ∃ r : ℝ, 0 < r ∧ B = openBall ρ x r) ∧ B ⊆ V) =>
        hB.2

end Engelking

end I4_1_P_open_balls_base

section I4_1_P_pseudometric_T0

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.pseudometric-T0. For a pseudometric `ρ` on `X`, the space `X` with the topology
induced by `ρ` is a `T₀`-space exactly when `ρ` is a metric. -/
theorem t0Space_metricTopology_iff_isMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) :
    @T0Space X (metricTopology ρ) ↔ IsMetric ρ := by
  constructor
  · intro h
    refine ⟨hρ, fun x y hxy => ?_⟩
    by_contra hne
    have hins : @Inseparable X (metricTopology ρ) x y := by
      refine (@inseparable_iff_forall_isOpen X (metricTopology ρ) x y).2 (fun s hs => ?_)
      have hs' := isOpen_metricTopology_iff.1 hs
      have hyx : ρ y x = 0 := by rw [← hρ.2.2.1]; exact hxy
      constructor
      · intro hx
        obtain ⟨r, hr, hball⟩ := hs' x hx
        exact hball y (by rw [hxy]; exact hr)
      · intro hy
        obtain ⟨r, hr, hball⟩ := hs' y hy
        exact hball x (by rw [hyx]; exact hr)
    exact hne (@T0Space.t0 X (metricTopology ρ) h x y hins)
  · rintro ⟨hρ', hm⟩
    refine @T0Space.mk X (metricTopology ρ) (fun {x y} hins => ?_)
    by_contra hne
    have hr : 0 < ρ x y :=
      lt_of_le_of_ne (hρ'.2.1 x y) (fun h0 => hne (hm x y h0.symm))
    have hopen : @IsOpen X (metricTopology ρ) {z | ρ x z < ρ x y} := by
      refine isOpen_metricTopology_iff.2 (fun z hz => ?_)
      have hz' : ρ x z < ρ x y := hz
      refine ⟨ρ x y - ρ x z, sub_pos.2 hz', fun w hw => ?_⟩
      have htri := hρ'.2.2.2 x z w
      show ρ x w < ρ x y
      linarith
    have hiff := (@inseparable_iff_forall_isOpen X (metricTopology ρ) x y).1 hins _ hopen
    have hxU : ρ x x < ρ x y := by rw [hρ'.1 x]; exact hr
    have hyU : ρ x y < ρ x y := hiff.1 hxU
    exact lt_irrefl _ hyU

end Engelking

end I4_1_P_pseudometric_T0

section I4_1_P_uniform_implies_continuous

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.uniform-implies-continuous. Every map between metric spaces that is uniformly
continuous with respect to the two metrics is continuous for the topologies they induce. -/
theorem continuous_of_uniformlyContinuousWrt {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y)
    (hf : UniformlyContinuousWrt ρ σ f) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) f := by
  -- Preimages of open sets: for each point, transport the ball around its image through
  -- the uniform continuity estimate.
  -- The metric axioms are not needed here; touching the hypotheses silences the unused-variable linter.
  have _ := hρ
  have _ := hσ
  refine @Continuous.mk X Y (metricTopology ρ) (metricTopology σ) f (fun U hU => ?_)
  rw [isOpen_metricTopology_iff] at hU ⊢
  intro x hx
  obtain ⟨r, hr, hball⟩ := hU (f x) hx
  obtain ⟨δ, hδ, hδf⟩ := hf r hr
  exact ⟨δ, hδ, fun x' hx' => hball (f x') (hδf x x' hx')⟩

/-- Engelking 4.1.P.uniform-implies-continuous. The converse fails: there are metric spaces and a
map between them that is continuous for the induced topologies but not uniformly continuous. -/
theorem exists_continuous_not_uniformlyContinuousWrt :
    ∃ (X Y : Type u) (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (f : X → Y),
      IsMetric ρ ∧ IsMetric σ ∧
        @Continuous X Y (metricTopology ρ) (metricTopology σ) f ∧
        ¬ UniformlyContinuousWrt ρ σ f := by
  -- Example: the real line with the squaring map, transported into `Type u` via `ULift`.
  refine ⟨ULift.{u} ℝ, ULift.{u} ℝ, dist, dist, fun x => ULift.up (x.down ^ 2),
    isMetric_dist, isMetric_dist, ?_, ?_⟩
  · rw [metricTopology_dist]
    fun_prop
  · intro h
    obtain ⟨δ, hδ, hδf⟩ := h 1 one_pos
    have hδ' : δ ≠ 0 := hδ.ne'
    have hd : dist (ULift.up (1 / δ)) (ULift.up (1 / δ + δ / 2)) < δ := by
      rw [ULift.dist_up_up, Real.dist_eq]
      have h1 : 1 / δ - (1 / δ + δ / 2) = -(δ / 2) := by ring
      rw [h1, abs_neg, abs_of_pos (half_pos hδ)]
      linarith
    have key := hδf _ _ hd
    rw [ULift.dist_up_up, Real.dist_eq] at key
    have h2 : (1 / δ) ^ 2 - (1 / δ + δ / 2) ^ 2 = -(1 + δ ^ 2 / 4) := by
      field_simp
      ring
    rw [h2, abs_lt] at key
    nlinarith [sq_nonneg δ, key.1]

end Engelking

end I4_1_P_uniform_implies_continuous

section I4_1_P_unique_limit

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.unique-limit. In a metric space, a sequence has at most one limit:
if the sequence converges to `p` and to `q`, then `p = q`. -/
theorem isMetric_sequence_limit_unique {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {s : ℕ → X} {p q : X} (hp : ConvergesTo ρ s p) (hq : ConvergesTo ρ s q) :
    p = q := by
  -- Both `ρ(p, s i)` and `ρ(q, s i)` tend to `0`, so by (M3) the distance `ρ(p, q)` is
  -- bounded above by a quantity tending to `0`; by (M1) it then vanishes, forcing `p = q`.
  have hpq : ρ p q ≤ 0 := by
    have hsum : Filter.Tendsto (fun i => ρ p (s i) + ρ q (s i)) Filter.atTop (𝓝 0) := by
      unfold ConvergesTo at hp hq
      have h := Filter.Tendsto.add hp hq
      rwa [add_zero] at h
    refine ge_of_tendsto hsum (Filter.Eventually.of_forall fun i => ?_)
    have h := hρ.1.2.2.2 p (s i) q
    rw [hρ.1.2.2.1 (s i) q] at h
    exact h
  have hnn : 0 ≤ ρ p q := hρ.1.2.1 p q
  exact hρ.2 p q (le_antisymm hpq hnn)

end Engelking

end I4_1_P_unique_limit

section I4_1_P_zero_pseudometric_antidiscrete

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.zero-pseudometric-antidiscrete. On a set with more than one point, the constant
zero function is a pseudometric. -/
theorem isPseudometric_const_zero (X : Type u) [Nontrivial X] :
    IsPseudometric (fun _ _ : X => (0 : ℝ)) := by
  refine ⟨fun _ => rfl, fun _ _ => le_rfl, fun _ _ => rfl, fun _ _ _ => ?_⟩
  norm_num

/-- Engelking 4.1.P.zero-pseudometric-antidiscrete. On a set with more than one point, the constant
zero pseudometric induces the anti-discrete topology. -/
theorem metricTopology_const_zero_eq_top (X : Type u) [Nontrivial X] :
    metricTopology (fun _ _ : X => (0 : ℝ)) = (⊤ : TopologicalSpace X) := by
  ext U
  rw [TopologicalSpace.isOpen_top_iff, isOpen_metricTopology_iff]
  constructor
  · intro hU
    by_cases hne : U.Nonempty
    · obtain ⟨x, hx⟩ := hne
      right
      apply Set.eq_univ_of_forall
      intro y
      obtain ⟨r, hr, h⟩ := hU x hx
      exact h y hr
    · left
      exact Set.not_nonempty_iff_eq_empty.mp hne
  · rintro (rfl | rfl)
    · intro x hx
      exact absurd hx (Set.notMem_empty x)
    · intro x _
      exact ⟨1, one_pos, fun y _ => trivial⟩

end Engelking

end I4_1_P_zero_pseudometric_antidiscrete

section I4_1_R_H_remark_regular_space

open Set Topology
namespace Engelking

/-!
Engelking 4.1.R.H-remark-regular-space: no declarations.

This remark makes no mathematical claim that Lean can state. It says that the existence problem for
a regular space with a given cardinality property is "of set-theoretic character" and refers to a
discussion in Comfort [1971]. "Of set-theoretic character" is a metamathematical judgement about the
problem, not a statement about topological spaces, and Mathlib has no way to express it. The
underlying existence question (Exercise 4.1.H(a)) is not stated here.
-/

end Engelking

end I4_1_R_H_remark_regular_space

section I4_1_R_normality_from_distance_function

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.R.normality-from-distance-function (local construction): for a metric `ρ` and
sets `A`, `B`, the real function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` of the remark, with `ρ(x, A)`
given by the glossary's `distPtSet`. It is not in the glossary. -/
-- LOCAL DEF
noncomputable def separatingFunction {X : Type u} (ρ : X → X → ℝ) (A B : Set X) (x : X) : ℝ :=
  distPtSet ρ x A / (distPtSet ρ x A + distPtSet ρ x B)

/-- The distance from a point to a set is nonnegative for a metric. -/
private lemma distPtSet_nonneg_of_isMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x : X) (A : Set X) : 0 ≤ distPtSet ρ x A := by
  unfold distPtSet
  split_ifs with hA
  · exact Real.sInf_nonneg (by rintro _ ⟨a, _, rfl⟩; exact hρ.1.2.1 x a)
  · exact zero_le_one

/-- A point of a set has distance zero from that set. -/
private lemma distPtSet_eq_zero_of_mem {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {x : X} {A : Set X} (hx : x ∈ A) : distPtSet ρ x A = 0 := by
  unfold distPtSet
  split_ifs with hne
  · apply le_antisymm
    · exact csInf_le ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hρ.1.2.1 x a⟩ ⟨x, hx, hρ.1.1 x⟩
    · exact Real.sInf_nonneg (by rintro _ ⟨a, _, rfl⟩; exact hρ.1.2.1 x a)
  · exact absurd ⟨x, hx⟩ hne

/-- A point outside a closed set has positive distance from it, for a metric on the space. -/
private lemma distPtSet_pos_of_not_mem {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {C : Set X} (hC : IsClosed C) {x : X} (hx : x ∉ C) :
    0 < distPtSet ρ x C := by
  have hopen : @IsOpen X (metricTopology ρ) Cᶜ := by
    rw [hρ.2]
    exact hC.isOpen_compl
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff).1 hopen x hx
  have key : ∀ a ∈ C, r ≤ ρ x a := by
    intro a ha
    by_contra hlt
    exact hball a (not_le.1 hlt) ha
  unfold distPtSet
  split_ifs with hne
  · obtain ⟨a, ha⟩ := hne
    exact lt_of_lt_of_le hr (le_csInf ⟨ρ x a, a, ha, rfl⟩ (by rintro _ ⟨b, hb, rfl⟩; exact key b hb))
  · exact one_pos

/-- The distance from a point to a set is continuous, for a metric on the space. -/
private lemma continuous_distPtSet_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (A : Set X) :
    Continuous (fun x => distPtSet ρ x A) := by
  have h := continuous_distPtSet_of_isMetric ρ hρ.1 A
  rw [hρ.2] at h
  exact h

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the denominator `ρ(x, A) + ρ(x, B)` is strictly positive at every point, so
the formula defines a function on all of `X`. -/
theorem distPtSet_add_distPtSet_pos_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) (x : X) :
    0 < distPtSet ρ x A + distPtSet ρ x B := by
  by_cases hxA : x ∈ A
  · have hxB : x ∉ B := fun hxB => by
      have h : x ∈ A ∩ B := ⟨hxA, hxB⟩
      simp [hAB] at h
    have h1 := distPtSet_pos_of_not_mem hρ hB hxB
    have h2 := distPtSet_nonneg_of_isMetric hρ.1 x A
    linarith
  · have h1 := distPtSet_pos_of_not_mem hρ hA hxA
    have h2 := distPtSet_nonneg_of_isMetric hρ.1 x B
    linarith

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` is continuous on `X`. -/
theorem continuous_separatingFunction_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    Continuous (separatingFunction ρ A B) := by
  unfold separatingFunction
  exact (continuous_distPtSet_of_isMetricOn hρ A).div
    ((continuous_distPtSet_of_isMetricOn hρ A).add (continuous_distPtSet_of_isMetricOn hρ B))
    (fun x => (distPtSet_add_distPtSet_pos_of_isMetricOn hρ hA hB hAB x).ne')

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` maps `A` into `{0}`. -/
theorem mapsTo_separatingFunction_zero_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    MapsTo (separatingFunction ρ A B) A {0} := by
  have _unusedA := hA
  have _unusedB := hB
  have _unusedAB := hAB
  intro x hx
  rw [mem_singleton_iff]
  unfold separatingFunction
  rw [distPtSet_eq_zero_of_mem hρ.1 hx, zero_div]

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` maps `B` into `{1}`. -/
theorem mapsTo_separatingFunction_one_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    MapsTo (separatingFunction ρ A B) B {1} := by
  have _unusedB := hB
  intro x hx
  have hxA : x ∉ A := fun hxA => by
    have h : x ∈ A ∩ B := ⟨hxA, hx⟩
    simp [hAB] at h
  rw [mem_singleton_iff]
  unfold separatingFunction
  rw [distPtSet_eq_zero_of_mem hρ.1 hx, add_zero]
  exact div_self (distPtSet_pos_of_not_mem hρ hA hxA).ne'

/-- Engelking 4.1.R.normality-from-distance-function: a metrizable space is normal. The proof
uses the distance-ratio function above for any metric inducing the topology. -/
theorem isNormalSpace_of_isMetrizable (X : Type u) [TopologicalSpace X] (h : IsMetrizable X) :
    Engelking.IsNormalSpace X := by
  obtain ⟨ρ, hρ⟩ := h
  unfold Engelking.IsNormalSpace
  refine ⟨?_, fun A B hA hB hAB => ?_⟩
  · -- points are closed: the complement of `{x}` is open in the metric topology
    refine ⟨fun x => ?_⟩
    have hopen : @IsOpen X (metricTopology ρ) {x}ᶜ := by
      refine (isOpen_metricTopology_iff).2 fun y hy => ⟨ρ y x, ?_, fun z hz => ?_⟩
      · refine lt_of_le_of_ne (hρ.1.1.2.1 y x) (fun h0 => hy ?_)
        exact Set.mem_singleton_iff.2 (hρ.1.2 y x h0.symm)
      · simp only [Set.mem_compl_iff, Set.mem_singleton_iff]
        intro hz1
        rw [hz1] at hz
        exact lt_irrefl _ hz
    rw [hρ.2] at hopen
    exact isOpen_compl_iff.1 hopen
  · -- the separating function `ρ(x, A) / (ρ(x, A) + ρ(x, B))` splits `A` from `B`
    have hf := continuous_separatingFunction_of_isMetricOn hρ hA hB hAB
    refine ⟨separatingFunction ρ A B ⁻¹' Set.Iio (1 / 2 : ℝ),
      separatingFunction ρ A B ⁻¹' Set.Ioi (1 / 2 : ℝ),
      hf.isOpen_preimage _ isOpen_Iio, hf.isOpen_preimage _ isOpen_Ioi, ?_, ?_, ?_⟩
    · intro x hx
      have h0 := mapsTo_separatingFunction_zero_of_isMetricOn hρ hA hB hAB hx
      rw [mem_singleton_iff] at h0
      show separatingFunction ρ A B x < 1 / 2
      rw [h0]
      norm_num
    · intro x hx
      have h1 := mapsTo_separatingFunction_one_of_isMetricOn hρ hA hB hAB hx
      rw [mem_singleton_iff] at h1
      show 1 / 2 < separatingFunction ρ A B x
      rw [h1]
      norm_num
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      have h1 : separatingFunction ρ A B x < 1 / 2 := hx.1
      have h2 : 1 / 2 < separatingFunction ρ A B x := hx.2
      exact lt_asymm h1 h2

end Engelking

end I4_1_R_normality_from_distance_function

section I4_1_R_uniform_continuity_not_topological

open Set Topology

/-!
Engelking 4.1.R.uniform-continuity-not-topological. The closing sentence of the remark places the
concept of uniform continuity in the theory of uniform spaces (Chapter 8; Exercise 8.1.A(a) and
Problem 8.5.19(a)). That sentence points to where the theory is developed and is not a
mathematical claim, so it is not formalized as a declaration here. The declarations below cover
the remark's mathematical content: uniform continuity depends on the chosen metrics.
-/

namespace Engelking

universe u

/-- Engelking 4.1.R.uniform-continuity-not-topological (local construction): the metric
`|arctan x − arctan y|` on `ℝ`. It is not in the glossary; the remark uses it to exhibit a second
metric on `ℝ` that induces the usual topology. -/
-- LOCAL DEF
noncomputable def arctanMetric (x y : ℝ) : ℝ := |Real.arctan x - Real.arctan y|

/-- Helper: `arctan` is 1-Lipschitz, on ordered pairs. -/
private theorem abs_arctan_sub_le_of_le {x y : ℝ} (hxy : x ≤ y) :
    |Real.arctan y - Real.arctan x| ≤ |y - x| := by
  have hd : ∀ t : ℝ, deriv Real.arctan t ≤ 1 := fun t => by
    rw [(Real.hasDerivAt_arctan t).deriv]
    exact (div_le_one (by positivity)).2 (by linarith [sq_nonneg t])
  have key := image_sub_le_mul_sub_of_deriv_le Real.differentiable_arctan hd hxy
  rw [abs_of_nonneg (sub_nonneg.2 (Real.arctan_mono hxy)), abs_of_nonneg (sub_nonneg.2 hxy)]
  linarith

/-- Helper: `arctan` is 1-Lipschitz. -/
private theorem abs_arctan_sub_le (x y : ℝ) :
    |Real.arctan x - Real.arctan y| ≤ |x - y| := by
  rcases le_total x y with h | h
  · rw [abs_sub_comm (Real.arctan x) (Real.arctan y), abs_sub_comm x y]
    exact abs_arctan_sub_le_of_le h
  · exact abs_arctan_sub_le_of_le h

/-- Helper: the topology of `dist ∘ g` equals the topology of `arctanMetric ∘ g`, for any map
`g` into `ℝ`. Both are characterised by the same open-ball condition, using that `arctan` and
`tan` are continuous and inverse to each other. -/
private theorem metricTopology_dist_comp_eq_arctan {α : Type*} (g : α → ℝ) :
    metricTopology (fun x y : α => dist (g x) (g y)) =
      metricTopology (fun x y : α => arctanMetric (g x) (g y)) := by
  ext U
  simp only [isOpen_metricTopology_iff, arctanMetric]
  constructor
  · intro h x hx
    obtain ⟨r, hr, hU⟩ := h x hx
    have hcont : ContinuousAt Real.tan (Real.arctan (g x)) :=
      Real.continuousAt_tan.2 (Real.cos_arctan_pos _).ne'
    obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.1 hcont r hr
    refine ⟨δ, hδ, fun y hy => hU y ?_⟩
    have hyx : dist (Real.arctan (g y)) (Real.arctan (g x)) < δ := by
      rw [Real.dist_eq, abs_sub_comm]
      exact hy
    have h1 := hδ' hyx
    rw [Real.tan_arctan, Real.tan_arctan, Real.dist_eq] at h1
    rw [Real.dist_eq, abs_sub_comm]
    exact h1
  · intro h x hx
    obtain ⟨s, hs, hU⟩ := h x hx
    have hcont : ContinuousAt Real.arctan (g x) := Real.continuous_arctan.continuousAt
    obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.1 hcont s hs
    refine ⟨δ, hδ, fun y hy => hU y ?_⟩
    have hyx : dist (g y) (g x) < δ := by
      rw [dist_comm]
      exact hy
    have h2 := hδ' hyx
    rw [Real.dist_eq] at h2
    rw [abs_sub_comm]
    exact h2

/-- Helper: a metric on `ℝ` pulled back along `ULift.down` is a metric on `ULift ℝ`. -/
private theorem isMetric_comp_down {ρ : ℝ → ℝ → ℝ} (h : IsMetric ρ) :
    IsMetric (fun x y : ULift.{u} ℝ => ρ x.down y.down) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := h
  exact ⟨⟨fun x => h1 x.down, fun x y => h2 x.down y.down, fun x y => h3 x.down y.down,
    fun x y z => h4 x.down y.down z.down⟩, fun x y hxy => ULift.ext (h5 x.down y.down hxy)⟩

/-- Engelking 4.1.R.uniform-continuity-not-topological: the arctangent metric is a metric on `ℝ`. -/
theorem isMetric_arctanMetric : IsMetric arctanMetric := by
  refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun x y h => ?_⟩
  · unfold arctanMetric
    simp
  · unfold arctanMetric
    exact abs_nonneg _
  · unfold arctanMetric
    exact abs_sub_comm _ _
  · unfold arctanMetric
    exact abs_sub_le _ _ _
  · unfold arctanMetric at h
    have h' : Real.arctan x - Real.arctan y = 0 := abs_eq_zero.1 h
    exact Real.arctan_injective (sub_eq_zero.1 h')

/-- Engelking 4.1.R.uniform-continuity-not-topological: the arctangent metric induces the same
topology on `ℝ` as the usual metric, so the two metrics are equivalent. -/
theorem equivalentMetrics_dist_arctanMetric :
    EquivalentMetrics (dist : ℝ → ℝ → ℝ) arctanMetric := by
  unfold EquivalentMetrics
  exact metricTopology_dist_comp_eq_arctan id

/-- Engelking 4.1.R.uniform-continuity-not-topological: the identity of `ℝ` is uniformly continuous
from the usual metric to the arctangent metric. -/
theorem uniformlyContinuousWrt_id_dist_arctanMetric :
    UniformlyContinuousWrt (dist : ℝ → ℝ → ℝ) arctanMetric id := by
  unfold UniformlyContinuousWrt
  intro ε hε
  refine ⟨ε, hε, fun x x' h => ?_⟩
  rw [Real.dist_eq] at h
  unfold arctanMetric
  exact lt_of_le_of_lt (abs_arctan_sub_le x x') h

/-- Engelking 4.1.R.uniform-continuity-not-topological: the identity of `ℝ` is not uniformly
continuous from the arctangent metric to the usual metric, although the two metrics induce the
same topology. -/
theorem not_uniformlyContinuousWrt_id_arctanMetric_dist :
    ¬ UniformlyContinuousWrt arctanMetric (dist : ℝ → ℝ → ℝ) id := by
  unfold UniformlyContinuousWrt
  intro h
  obtain ⟨δ, hδ, hh⟩ := h 1 one_pos
  have hlim : Filter.Tendsto Real.arctan Filter.atTop (nhds (Real.pi / 2)) :=
    Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (Metric.tendsto_nhds.1 hlim (δ / 2) (half_pos hδ))
  have h1 : |Real.arctan N - Real.pi / 2| < δ / 2 := by
    have := hN N le_rfl
    rwa [Real.dist_eq] at this
  have h2 : |Real.arctan (N + 1) - Real.pi / 2| < δ / 2 := by
    have := hN (N + 1) (by linarith)
    rwa [Real.dist_eq] at this
  rw [abs_lt] at h1 h2
  have hlt : arctanMetric N (N + 1) < δ := by
    unfold arctanMetric
    rw [abs_lt]
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  have hd := hh N (N + 1) hlt
  have hd1 : dist (id N) (id (N + 1)) = 1 := by
    show dist N (N + 1) = 1
    rw [Real.dist_eq, show N - (N + 1) = -1 by ring, abs_neg, abs_one]
  linarith

/-- Engelking 4.1.R.uniform-continuity-not-topological: uniform continuity of a map depends on the
metrics chosen, not only on the topology. There are spaces `X`, `Y` and metrics `ρ`, `σ` on `X`
that induce the same topology, and a metric `τ` on `Y`, such that a map `f : X → Y` is uniformly
continuous for `ρ` and `τ` but not for `σ` and `τ`. -/
theorem exists_uniformlyContinuous_depends_on_equivalent_metrics :
    ∃ (X : Type u) (ρ σ : X → X → ℝ) (Y : Type u) (τ : Y → Y → ℝ) (f : X → Y),
      IsMetric ρ ∧ IsMetric σ ∧ EquivalentMetrics ρ σ ∧ IsMetric τ ∧
        UniformlyContinuousWrt ρ τ f ∧ ¬ UniformlyContinuousWrt σ τ f := by
  refine ⟨ULift.{u} ℝ, fun x y => dist x.down y.down, fun x y => arctanMetric x.down y.down,
    ULift.{u} ℝ, fun x y => dist x.down y.down, id, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact isMetric_comp_down isMetric_dist
  · exact isMetric_comp_down isMetric_arctanMetric
  · exact metricTopology_dist_comp_eq_arctan ULift.down
  · exact isMetric_comp_down isMetric_dist
  · unfold UniformlyContinuousWrt
    intro ε hε
    exact ⟨ε, hε, fun x x' h => h⟩
  · intro h
    unfold UniformlyContinuousWrt at h
    refine not_uniformlyContinuousWrt_id_arctanMetric_dist ?_
    unfold UniformlyContinuousWrt
    intro ε hε
    obtain ⟨δ, hδ, hh⟩ := h ε hε
    exact ⟨δ, hδ, fun x x' hx => hh (ULift.up x) (ULift.up x') hx⟩

end Engelking

end I4_1_R_uniform_continuity_not_topological

section I4_2_3

open Set Topology
namespace Engelking

/-- Engelking 4.2.3. The Hilbert cube `I^{ℵ₀}` (the countable power of the unit interval,
with the product topology) is metrizable. -/
theorem isMetrizable_hilbertCube : IsMetrizable HilbertCube := by
  rw [isMetrizable_iff_metrizableSpace]
  infer_instance

end Engelking

end I4_2_3

section I4_2_10

open Set Topology
namespace Engelking

/-- A compact metrizable space is separable. Compactness and metrizability give second
countability, which gives a countable dense set. -/
private theorem separable_of_compact_metrizable (Y : Type) [TopologicalSpace Y]
    (hK : IsCompactSpace Y) (hM : IsMetrizable Y) : Separable Y := by
  have : CompactSpace Y := hK.2
  have : TopologicalSpace.MetrizableSpace Y := (Engelking.isMetrizable_iff_metrizableSpace).1 hM
  have : SecondCountableTopology Y := inferInstance
  exact (Engelking.separable_iff).2 inferInstance

/-- A separable metrizable space embeds in the Hilbert cube `ℕ → I`. We take the metric `ρ`
inducing the topology, and apply the embedding of a separable metric space into `ℕ → I` by
distances to a countable dense set. -/
private theorem isEmbeddable_hilbertCube_of_separable_metrizable (Y : Type) [TopologicalSpace Y]
    (hsep : Separable Y) (hmet : IsMetrizable Y) : IsEmbeddableIn Y HilbertCube := by
  obtain ⟨ρ, hρ, hτ⟩ := hmet
  let m : MetricSpace Y := hρ.toMetricSpace
  have key : m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace Y› :=
    (IsMetric.toMetricSpace_topology hρ).trans hτ
  have hsepm : @TopologicalSpace.SeparableSpace Y m.toUniformSpace.toTopologicalSpace := by
    rw [key]
    exact (Engelking.separable_iff).1 hsep
  obtain ⟨F, hF⟩ := @Metric.PiNatEmbed.exists_embedding_to_hilbert_cube Y m hsepm
  refine ⟨F, ?_⟩
  rw [← key]
  exact hF

/-- Engelking 4.2.10. The Hilbert cube `I^{ℵ₀}` is universal (in the sense of 2.3.D) for the class of
compact metrizable spaces: it is itself compact metrizable, and every compact metrizable space embeds
in it. Spaces are taken in universe `0`, as in the glossary's convention for `HilbertCube`. -/
theorem hilbertCube_isUniversalFor_compact_metrizable :
    IsUniversalFor.{0} (fun (Y : Type) [TopologicalSpace Y] => IsCompactSpace Y ∧ IsMetrizable Y)
      HilbertCube := by
  refine ⟨⟨Engelking.isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    Engelking.isMetrizable_hilbertCube⟩, fun Y _ hY => ?_⟩
  obtain ⟨hK, hM⟩ := hY
  exact isEmbeddable_hilbertCube_of_separable_metrizable Y
    (separable_of_compact_metrizable Y hK hM) hM

/-- Engelking 4.2.10. The Hilbert cube `I^{ℵ₀}` is universal (in the sense of 2.3.D) for the class of
separable metrizable spaces: it is itself separable metrizable, and every separable metrizable space
embeds in it. Spaces are taken in universe `0`, as in the glossary's convention for `HilbertCube`. -/
theorem hilbertCube_isUniversalFor_separable_metrizable :
    IsUniversalFor.{0} (fun (Y : Type) [TopologicalSpace Y] => Separable Y ∧ IsMetrizable Y)
      HilbertCube := by
  refine ⟨⟨Engelking.separable_iff.2 inferInstance, Engelking.isMetrizable_hilbertCube⟩,
    fun Y _ hY => ?_⟩
  obtain ⟨hS, hM⟩ := hY
  exact isEmbeddable_hilbertCube_of_separable_metrizable Y hS hM

end Engelking

end I4_2_10

section I4_2_2

open Set Topology
namespace Engelking

universe u

/-- The terms `2^{-(i+1)} ρ_i(x_i, y_i)` of formula (2) are summable when the metrics are nonnegative
and bounded by `1`. -/
private theorem summable_productTerm_422 {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- Open balls `{z | σ c z < s}` are open in the topology induced by a metric `σ` that induces the
given topology. -/
private theorem isOpen_ball_422 {Z : Type u} [TopologicalSpace Z] {σ : Z → Z → ℝ}
    (hσ : IsMetricOn σ) (c : Z) (s : ℝ) : IsOpen {z | σ c z < s} := by
  have h : @IsOpen Z (metricTopology σ) {z | σ c z < s} := by
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : σ c z < s := hz
    refine ⟨s - σ c z, sub_pos.2 hz', fun w hw => ?_⟩
    show σ c w < s
    have := hσ.1.1.2.2.2 c z w
    linarith
  rw [hσ.2] at h
  exact h

/-- Finite geometric sum `∑_{i<k} 2^{-(i+1)} = 1 - 2^{-k}`. -/
private theorem sum_half_pow_range_422 (k : ℕ) :
    ∑ i ∈ Finset.range k, (1 / 2 : ℝ) ^ (i + 1) = 1 - (1 / 2 : ℝ) ^ k := by
  induction k with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, ih]; ring

/-- The tail `∑_{i ≥ 0} 2^{-(i+n+1)}` equals `2^{-n}`. -/
private theorem tsum_half_pow_tail_422 (n : ℕ) :
    ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + n + 1) = (1 / 2 : ℝ) ^ n := by
  calc ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + n + 1)
      = ∑' i : ℕ, ((1 / 2 : ℝ) ^ n * (1 / 2)) * (1 / 2 : ℝ) ^ i :=
        tsum_congr (fun i => by ring)
    _ = (1 / 2 : ℝ) ^ n * (1 / 2) * ∑' i : ℕ, (1 / 2 : ℝ) ^ i := tsum_mul_left
    _ = (1 / 2 : ℝ) ^ n := by rw [tsum_geometric_two]; ring

private theorem summable_half_pow_tail_422 (n : ℕ) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + n + 1)) := by
  refine ((summable_geometric_two).mul_left ((1 / 2 : ℝ) ^ n * (1 / 2))).congr (fun i => ?_)
  ring

/-- Engelking 4.2.2 (presupposed in the statement). The weighted sum `ρ(x,y) = Σ 2^{-i} ρ_i(x_i,y_i)`
of metrics `ρ_i` bounded by `1` is a metric on the Cartesian product. The book calls `ρ` a metric
without proving it. -/
theorem isMetric_productMetric' {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) (hb : ∀ i x y, ρ i x y ≤ 1) :
    IsMetric (productMetric ρ) := by
  have hm : ∀ i, IsMetric (ρ i) := fun i => (hρ i).1
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hm i).1.2.1 a b
  have hle : ∀ i (a b : X i), ρ i a b ≤ 1 := fun i a b => hb i a b
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x
    have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hm i).1.1 (x i)
    unfold productMetric
    simp [h0]
  · intro x y
    exact tsum_nonneg fun i => mul_nonneg (by positivity) (hnn i _ _)
  · intro x y
    unfold productMetric
    exact tsum_congr fun i => by rw [(hm i).1.2.2.1 (x i) (y i)]
  · intro x y z
    unfold productMetric
    rw [← Summable.tsum_add (summable_productTerm_422 ρ hnn hle x y)
      (summable_productTerm_422 ρ hnn hle y z)]
    refine Summable.tsum_le_tsum (fun i => ?_) (summable_productTerm_422 ρ hnn hle x z)
      ((summable_productTerm_422 ρ hnn hle x y).add (summable_productTerm_422 ρ hnn hle y z))
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left ((hm i).1.2.2.2 (x i) (y i) (z i)) (by positivity)
  · intro x y h
    funext i
    have hle0 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 0 := by
      have := (summable_productTerm_422 ρ hnn hle x y).le_tsum i
        (fun j _ => mul_nonneg (by positivity) (hnn j _ _))
      unfold productMetric at h
      rw [h] at this
      exact this
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have hr : ρ i (x i) (y i) ≤ 0 := by
      by_contra hc
      have := mul_pos hpos (not_le.mp hc)
      linarith
    exact (hm i).2 (x i) (y i) (le_antisymm hr (hnn i _ _))

/-- Engelking 4.2.2. Let `X_i` be metrizable spaces with metrics `ρ_i` bounded by `1` that induce their
topologies. The topology induced on the product `∏ X_i` by the metric `ρ` of formula (2) is the product
topology. -/
theorem metricTopology_productMetric_eq_pi {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) (hb : ∀ i x y, ρ i x y ≤ 1) :
    metricTopology (productMetric ρ) = (inferInstance : TopologicalSpace (∀ i, X i)) := by
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hρ i).1.1.2.1 a b
  have hle : ∀ i (a b : X i), ρ i a b ≤ 1 := fun i a b => hb i a b
  have hM : IsMetric (productMetric ρ) := isMetric_productMetric' ρ hρ hb
  -- Each coordinate projection is continuous from the metric topology (Prop. 4.1.8).
  have hcoord : ∀ i, @Continuous (∀ j, X j) (X i) (metricTopology (productMetric ρ))
      (metricTopology (ρ i)) (fun x => x i) := by
    intro i
    refine (@continuous_iff_forall_exists_dist_lt_of_isMetric (∀ j, X j) (X i)
      (productMetric ρ) (ρ i) hM (hρ i).1 (fun x => x i)).2 ?_
    intro x ε hε
    refine ⟨ε * (1 / 2 : ℝ) ^ (i + 1), by positivity, fun x' hx' => ?_⟩
    have hp : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have hle1 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (x' i)
        ≤ ∑' j : ℕ, (1 / 2 : ℝ) ^ (j + 1) * ρ j (x j) (x' j) :=
      (summable_productTerm_422 ρ hnn hle x x').le_tsum i
        (fun j _ => mul_nonneg (by positivity) (hnn j _ _))
    have hx'' : ∑' j : ℕ, (1 / 2 : ℝ) ^ (j + 1) * ρ j (x j) (x' j) < ε * (1 / 2 : ℝ) ^ (i + 1) := hx'
    have h1 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (x' i) < (1 / 2 : ℝ) ^ (i + 1) * ε := by
      rw [mul_comm ((1 / 2 : ℝ) ^ (i + 1)) ε]
      exact lt_of_le_of_lt hle1 hx''
    exact lt_of_mul_lt_mul_left h1 hp.le
  have hcoord' : ∀ i, @Continuous (∀ j, X j) (X i) (metricTopology (productMetric ρ))
      (inferInstance : TopologicalSpace (X i)) (fun x => x i) := by
    intro i
    have h := hcoord i
    rw [(hρ i).2] at h
    exact h
  -- Hence the identity from the metric topology to the product topology is continuous.
  have hid : @Continuous (∀ j, X j) (∀ j, X j) (metricTopology (productMetric ρ))
      (inferInstance : TopologicalSpace (∀ j, X j)) id :=
    @continuous_pi (∀ j, X j) ℕ X (metricTopology (productMetric ρ)) _ _ (fun i => hcoord' i)
  -- Every product-open set is open for the metric topology (product topology is coarser).
  have easy : ∀ U : Set (∀ i, X i), IsOpen U → @IsOpen _ (metricTopology (productMetric ρ)) U := by
    intro U hU
    have h := (continuous_def.1 hid) U hU
    rwa [Set.preimage_id] at h
  -- Every metric-open set is open in the product topology: cylinders inside metric balls.
  have hard : ∀ U : Set (∀ i, X i), @IsOpen _ (metricTopology (productMetric ρ)) U → IsOpen U := by
    intro U hU
    rw [isOpen_pi_iff]
    intro x hxU
    obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff (ρ := productMetric ρ)).1 hU x hxU
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hr) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨Finset.range n, fun i => {z | ρ i (x i) z < r / 2},
      fun i _ => ⟨isOpen_ball_422 (hρ i) (x i) (r / 2),
        show ρ i (x i) (x i) < r / 2 by rw [(hρ i).1.1.1 (x i)]; exact half_pos hr⟩, ?_⟩
    intro y hy
    apply hball
    have hsum := summable_productTerm_422 ρ hnn hle x y
    have hsplit := hsum.sum_add_tsum_nat_add n
    have hyb : ∀ i ∈ Finset.range n,
        (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ (1 / 2 : ℝ) ^ (i + 1) * (r / 2) := by
      intro i hi
      have h : ρ i (x i) (y i) < r / 2 := Set.mem_pi.1 hy i (Finset.mem_coe.2 hi)
      exact mul_le_mul_of_nonneg_left h.le (by positivity)
    have hfin : ∑ i ∈ Finset.range n, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
        ≤ (1 - (1 / 2 : ℝ) ^ n) * (r / 2) := by
      rw [← sum_half_pow_range_422 n, Finset.sum_mul]
      exact Finset.sum_le_sum hyb
    have ht0 : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ n := by positivity
    have htail : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + n + 1) * ρ (i + n) (x (i + n)) (y (i + n))
        ≤ (1 / 2 : ℝ) ^ n := by
      rw [← tsum_half_pow_tail_422 n]
      refine Summable.tsum_le_tsum (fun i => ?_) ((summable_nat_add_iff n).2 hsum)
        (summable_half_pow_tail_422 n)
      exact mul_le_of_le_one_right (by positivity) (hle _ _ _)
    show ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) < r
    rw [← hsplit]
    nlinarith [mul_nonneg ht0 hr.le]
  ext U
  constructor
  · exact hard U
  · exact easy U

end Engelking

end I4_2_2

section I4_2_12

open Set Topology
namespace Engelking

universe u

/-- Sequential convergence in a metric is convergence in the topology the metric induces. -/
private theorem convergesTo_iff_nhds_4212 {X : Type u} {ρ : X → X → ℝ}
    (h : IsMetric ρ) (s : ℕ → X) (x : X) :
    ConvergesTo ρ s x ↔ @Filter.Tendsto ℕ X s Filter.atTop (@nhds X (metricTopology ρ) x) := by
  let _m := h.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology h]
  exact convergesTo_dist_iff

/-- In a discrete space, convergence of `xs` in the product topology means that each coordinate is
eventually constant equal to the coordinate of the limit. -/
private theorem tendsto_pi_iff_coord_4212 {M : Type u} [TopologicalSpace M] [DiscreteTopology M]
    (xs : ℕ → (ℕ → M)) (x : ℕ → M) :
    Filter.Tendsto xs Filter.atTop (𝓝 x) ↔ ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  constructor
  · intro h i
    have hi : Filter.Tendsto (fun j => xs j i) Filter.atTop (𝓝 (x i)) :=
      ((continuous_apply i).tendsto x).comp h
    rw [nhds_discrete, Filter.tendsto_pure] at hi
    exact Filter.eventually_atTop.1 hi
  · intro h
    rw [tendsto_pi_nhds]
    intro i
    obtain ⟨k, hk⟩ := h i
    rw [nhds_discrete, Filter.tendsto_pure]
    exact Filter.eventually_atTop.2 ⟨k, hk⟩

open Classical in
/-- If `x` and `y` agree at all indices `i ≤ n`, then `ρ(x,y) < 1/(n+1)`. -/
private theorem bpm_lt_of_agree_4212 {M : Type u} {x y : ℕ → M} {n : ℕ} (h : ∀ i ≤ n, x i = y i) :
    bairePointMetric x y < 1 / ((n : ℝ) + 1) := by
  unfold bairePointMetric
  split_ifs with hex
  · have hlt : n < Nat.find hex := by
      by_contra hc
      exact Nat.find_spec hex (h _ (not_lt.1 hc))
    have hlt' : (n : ℝ) < (Nat.find hex : ℝ) := by exact_mod_cast hlt
    exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
  · positivity

/-- Sequential convergence for formula (6) is coordinatewise eventual agreement. -/
private theorem convergesTo_bpm_iff_coord_4212 {M : Type u} (xs : ℕ → (ℕ → M)) (x : ℕ → M) :
    ConvergesTo (bairePointMetric : (ℕ → M) → (ℕ → M) → ℝ) xs x ↔
      ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  constructor
  · intro hT i
    have hpos : (0 : ℝ) < 1 / ((i : ℝ) + 1) := by positivity
    have hT' : Filter.Tendsto (fun j => bairePointMetric x (xs j)) Filter.atTop (𝓝 0) := hT
    have hev : ∀ᶠ j in Filter.atTop, bairePointMetric x (xs j) < 1 / ((i : ℝ) + 1) :=
      hT'.eventually (gt_mem_nhds hpos)
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 hev
    exact ⟨N, fun j hj => ((bairePointMetric_lt_imp (hN j hj)) i le_rfl).symm⟩
  · intro hc
    choose k hk using hc
    unfold ConvergesTo
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine Filter.eventually_atTop.2 ⟨(Finset.range (n + 1)).sup k, fun j hj => ?_⟩
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (bairePointMetric_nonneg _ _)]
    refine lt_of_lt_of_le (bpm_lt_of_agree_4212 (n := n) (fun i hi => ?_)) hn.le
    exact (hk i j (le_trans (Finset.le_sup (f := k) (Finset.mem_range.2 (Nat.lt_succ_of_le hi))) hj)).symm

/-- The discrete metric `ρ_i` on `D(𝔪)` induces the discrete topology, so it is a metric on `D(𝔪)`.
(The hypothesis `𝔪 ≥ ℵ₀` is not needed for this.) -/
theorem isMetricOn_discreteMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetricOn (discreteMetric (DiscreteSpace 𝔪)) := by
  have _hm := h𝔪
  exact ⟨isMetric_discreteMetric _, metricTopology_discreteMetric _⟩

/-- Engelking 4.2.12. The space `B(𝔪) = [D(𝔪)]^{ℵ₀}`, realised as the product `∏ X_i` of countably many
copies of `D(𝔪)`, is metrizable (the claim obtained from Theorem 4.2.2). -/
theorem isMetrizable_nat_pi_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetrizable (ℕ → DiscreteSpace 𝔪) := by
  have hρ : ∀ _ : ℕ, IsMetricOn (discreteMetric (DiscreteSpace 𝔪)) :=
    fun _ => isMetricOn_discreteMetric_discreteSpace 𝔪 h𝔪
  have hb : ∀ (_ : ℕ) (x y : DiscreteSpace 𝔪), discreteMetric (DiscreteSpace 𝔪) x y ≤ 1 :=
    fun _ x y => by unfold discreteMetric; split_ifs <;> norm_num
  exact ⟨_, isMetric_productMetric' (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb,
    metricTopology_productMetric_eq_pi (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb⟩

/-- Engelking 4.2.12. Every mapping of the discrete set `ℕ` into `D(𝔪)` is continuous, so the set of
continuous mappings `[D(𝔪)]^{ℵ₀}` is the whole set of functions `ℕ → D(𝔪)`, which is the product `∏ X_i`
as a set. -/
theorem continuous_nat_to_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪)
    (f : ℕ → DiscreteSpace 𝔪) :
    Continuous f := by
  have _hm := h𝔪
  exact continuous_of_discreteTopology

/-- Engelking 4.2.12, formula (2). The formula `σ(x, y) = Σ 2^{-i} ρ_i(x_i, y_i)` with each `ρ_i` the
discrete metric on `D(𝔪)` defines a metric on the product space `∏ X_i`, inducing its product topology. -/
theorem isMetricOn_productMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetricOn (productMetric (X := fun _ : ℕ => DiscreteSpace 𝔪)
      (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪))) := by
  have hρ : ∀ _ : ℕ, IsMetricOn (discreteMetric (DiscreteSpace 𝔪)) :=
    fun _ => isMetricOn_discreteMetric_discreteSpace 𝔪 h𝔪
  have hb : ∀ (_ : ℕ) (x y : DiscreteSpace 𝔪), discreteMetric (DiscreteSpace 𝔪) x y ≤ 1 :=
    fun _ x y => by unfold discreteMetric; split_ifs <;> norm_num
  exact ⟨isMetric_productMetric' (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb,
    metricTopology_productMetric_eq_pi (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb⟩

/-- Engelking 4.2.12, formula (6). The function `ρ(x, y) = 1/k` (where `k` is the first index at which
`x` and `y` differ) for `x ≠ y`, and `ρ(x, x) = 0`, is a metric on the set `B(𝔪)`. -/
theorem isMetric_bairePointMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetric (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) := by
  have _hm := h𝔪
  exact isMetric_bairePointMetric

/-- Engelking 4.2.12. The metric of formula (6) is a metric on the space `B(𝔪)`: it induces the
product topology of `∏ X_i`. -/
theorem isMetricOn_bairePointMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetricOn (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) := by
  have hP := isMetricOn_productMetric_discreteSpace 𝔪 h𝔪
  have h1 : IsMetric (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) :=
    isMetric_bairePointMetric_discreteSpace 𝔪 h𝔪
  have hE : metricTopology (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) =
      metricTopology (productMetric (X := fun _ : ℕ => DiscreteSpace 𝔪)
        (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪))) := by
    refine (equivalentMetrics_iff_same_convergence h1 hP.1).2 ?_
    intro x s
    have hR : ConvergesTo (productMetric (X := fun _ : ℕ => DiscreteSpace 𝔪)
        (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪))) s x ↔
        ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, s j i = x i :=
      (convergesTo_iff_nhds_4212 hP.1 s x).trans (by rw [hP.2]; exact tendsto_pi_iff_coord_4212 s x)
    exact (convergesTo_bpm_iff_coord_4212 s x).trans hR.symm
  exact ⟨h1, hE.trans hP.2⟩

/-- Engelking 4.2.12. A sequence `x^j` in `∏ X_i` converges to `x` in the product topology if and only if
for every coordinate `i` there is `k(i)` with `x^j_i = x_i` for all `j ≥ k(i)`. -/
theorem tendsto_nat_pi_discreteSpace_iff_coordinatewise (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪)
    (xs : ℕ → (ℕ → DiscreteSpace 𝔪)) (x : ℕ → DiscreteSpace 𝔪) :
    Filter.Tendsto xs Filter.atTop (𝓝 x) ↔
      ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  have _hm := h𝔪
  exact tendsto_pi_iff_coord_4212 xs x

/-- Engelking 4.2.12. The same coordinatewise condition is necessary and sufficient for convergence of
`x^j` to `x` in the metric topology of the metric of formula (6) on `B(𝔪)`. -/
theorem tendsto_bairePointMetric_iff_coordinatewise (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪)
    (xs : ℕ → (ℕ → DiscreteSpace 𝔪)) (x : ℕ → DiscreteSpace 𝔪) :
    Filter.Tendsto xs Filter.atTop
        (@nhds _ (metricTopology (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ)) x) ↔
      ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  have _hm := h𝔪
  exact (convergesTo_iff_nhds_4212 isMetric_bairePointMetric xs x).symm.trans
    (convergesTo_bpm_iff_coord_4212 xs x)

end Engelking

end I4_2_12

section I4_2_14

open Set Topology
namespace Engelking

-- LOCAL DEF: the Euclidean plane ℝ², with its natural metric `dist`.
abbrev Plane42 := EuclideanSpace ℝ (Fin 2)

-- LOCAL DEF: the punctured circle S¹ ∖ {(0,1)} inside ℝ² (the target of the homeomorphism `h` of 4.2.14).
noncomputable def punctCircle42 : Set Plane42 :=
  Metric.sphere (0 : Plane42) 1 \ {EuclideanSpace.single (1 : Fin 2) (1 : ℝ)}

-- LOCAL DEF: the metric `ρ₂(x,y) = ρ(h(x), h(y))` on ℝ, where `ρ` is the natural metric of ℝ² and `h` is a
-- homeomorphism of ℝ onto `punctCircle42`. The book leaves `h` arbitrary, so every statement below takes it as a hypothesis.
noncomputable def pullbackDist42 (h : ℝ ≃ₜ punctCircle42) : ℝ → ℝ → ℝ :=
  fun x y => dist (h x : Plane42) (h y : Plane42)

-- LOCAL DEF: the mapping `f(i) = i` of ℕ to ℝ (the book's `f` in the proof of 4.2.14).
def ident42 : ℕ → ℝ := fun n => (n : ℝ)

-- LOCAL DEF: the mapping `f_i` of ℕ to ℝ with `f_i(i) = -i` and `f_i(k) = k` for `k ≠ i`.
def perturbed42 (i : ℕ) : ℕ → ℝ := Function.update ident42 i (-(i : ℝ))

private theorem punct_mem_sphere (x : punctCircle42) : (x : Plane42) ∈ Metric.sphere (0 : Plane42) 1 := by
  have hx : (x : Plane42) ∈ Metric.sphere (0 : Plane42) 1 \ {EuclideanSpace.single (1 : Fin 2) (1 : ℝ)} := x.2
  exact hx.1

private theorem pullbackDist42_self (h : ℝ ≃ₜ punctCircle42) (x : ℝ) : pullbackDist42 h x x = 0 := by
  unfold pullbackDist42
  exact dist_self _

private theorem pullbackDist42_nonneg (h : ℝ ≃ₜ punctCircle42) (x y : ℝ) : 0 ≤ pullbackDist42 h x y := by
  unfold pullbackDist42
  exact dist_nonneg

private theorem pullbackDist42_comm (h : ℝ ≃ₜ punctCircle42) (x y : ℝ) :
    pullbackDist42 h x y = pullbackDist42 h y x := by
  unfold pullbackDist42
  exact dist_comm _ _

private theorem pullbackDist42_triangle (h : ℝ ≃ₜ punctCircle42) (x y z : ℝ) :
    pullbackDist42 h x z ≤ pullbackDist42 h x y + pullbackDist42 h y z := by
  unfold pullbackDist42
  exact dist_triangle _ _ _

private theorem pullbackDist42_le_two (h : ℝ ≃ₜ punctCircle42) (x y : ℝ) :
    pullbackDist42 h x y ≤ 2 := by
  have hx : dist (h x : Plane42) 0 = 1 := Metric.mem_sphere.mp (punct_mem_sphere (h x))
  have hy : dist (h y : Plane42) 0 = 1 := Metric.mem_sphere.mp (punct_mem_sphere (h y))
  have hy' : dist (0 : Plane42) (h y : Plane42) = 1 := by
    rw [dist_comm]
    exact hy
  have htri := dist_triangle (h x : Plane42) 0 (h y : Plane42)
  show dist (h x : Plane42) (h y : Plane42) ≤ 2
  linarith

/-- Engelking 4.2.14: the truncated distance `ρ₁(x,y) = min(1, |x - y|)` is a metric on `ℝ`. -/
theorem isMetric_minOneMetric_real :
    IsMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) :=
  isMetric_minOneMetric (isMetric_dist (X := ℝ))

/-- Engelking 4.2.14: the distance `ρ₂(x,y) = ρ(h(x), h(y))` is a metric on `ℝ` for any homeomorphism `h` of `ℝ`
onto the punctured circle. -/
theorem isMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    IsMetric (pullbackDist42 h) :=
  ⟨⟨pullbackDist42_self h, pullbackDist42_nonneg h, pullbackDist42_comm h, pullbackDist42_triangle h⟩,
    fun x y hxy => by
      unfold pullbackDist42 at hxy
      exact h.injective (Subtype.ext (dist_eq_zero.mp hxy))⟩

/-- Helper for 4.2.14: for each `ε > 0`, the points `h t` with `|t|` large lie within `ε` of `(0,1)`.
The complement of such a ball in the circle is compact and misses the removed point, so its preimage under `h`
is bounded. -/
private theorem near_p0 (h : ℝ ≃ₜ punctCircle42) (ε : ℝ) (hε : 0 < ε) :
    ∃ M : ℝ, ∀ t : ℝ, M < |t| → dist (h t : Plane42) (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) < ε := by
  have hC : IsCompact (Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε) :=
    (isCompact_sphere (0 : Plane42) 1).diff Metric.isOpen_ball
  have hCsub : Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε
      ⊆ punctCircle42 := by
    intro x hx
    have hne : x ≠ EuclideanSpace.single (1 : Fin 2) (1 : ℝ) :=
      fun e => hx.2 (e ▸ Metric.mem_ball_self hε)
    exact ⟨hx.1, fun hm => hne hm⟩
  have hK : IsCompact ((Subtype.val : punctCircle42 → Plane42) ⁻¹'
      (Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε)) := by
    apply Topology.IsEmbedding.subtypeVal.isCompact_iff.mpr
    rw [Subtype.image_preimage_coe, Set.inter_eq_right.mpr hCsub]
    exact hC
  have hK' := hK.image h.symm.continuous
  obtain ⟨M, hM⟩ := isBounded_iff_forall_norm_le.mp hK'.isBounded
  refine ⟨M, fun t ht => ?_⟩
  by_contra hnot
  have hmemC : (h t : Plane42) ∈ Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε :=
    ⟨punct_mem_sphere (h t), fun hb => hnot (Metric.mem_ball.mp hb)⟩
  have hmemI : t ∈ h.symm '' ((Subtype.val : punctCircle42 → Plane42) ⁻¹'
      (Metric.sphere (0 : Plane42) 1 \ Metric.ball (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) ε)) :=
    ⟨h t, hmemC, h.symm_apply_apply t⟩
  have hn := hM t hmemI
  rw [Real.norm_eq_abs] at hn
  linarith

theorem tendsto_pullbackDist42_neg_self (h : ℝ ≃ₜ punctCircle42) :
    Filter.Tendsto (fun i : ℕ => pullbackDist42 h (-(i : ℝ)) (i : ℝ)) Filter.atTop (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨M, hM⟩ := near_p0 h (ε / 2) (half_pos hε)
  rw [Filter.eventually_atTop]
  refine ⟨⌈M⌉₊ + 1, fun n hn => ?_⟩
  have hnM : M < (n : ℝ) := by
    have h1 : ((⌈M⌉₊ + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast hn
    have h2 := Nat.le_ceil M
    push_cast at h1
    linarith
  have habs : M < |(n : ℝ)| := by
    rw [abs_of_nonneg (Nat.cast_nonneg n)]
    exact hnM
  have habs' : M < |-(n : ℝ)| := by
    rw [abs_neg]
    exact habs
  have h1 := hM _ habs'
  have h2 := hM _ habs
  have htri := dist_triangle (h (-(n : ℝ)) : Plane42) (EuclideanSpace.single (1 : Fin 2) (1 : ℝ))
    (h (n : ℝ) : Plane42)
  have h3 : dist (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) (h (n : ℝ) : Plane42)
      = dist (h (n : ℝ) : Plane42) (EuclideanSpace.single (1 : Fin 2) (1 : ℝ)) := dist_comm _ _
  have hd : pullbackDist42 h (-(n : ℝ)) (n : ℝ) = dist (h (-(n : ℝ)) : Plane42) (h (n : ℝ) : Plane42) := rfl
  show dist (pullbackDist42 h (-(n : ℝ)) (n : ℝ)) 0 < ε
  rw [hd, Real.dist_eq, sub_zero, abs_of_nonneg dist_nonneg]
  linarith

/-- Helper: the truncated metric `min(1, |x - y|)` on `ℝ` induces the usual topology of `ℝ`. -/
private theorem metricTopology_minOne_eq :
    metricTopology (minOneMetric (dist : ℝ → ℝ → ℝ)) = (inferInstance : TopologicalSpace ℝ) := by
  ext U
  rw [isOpen_metricTopology_iff, Metric.isOpen_iff]
  constructor
  · intro hU x hx
    obtain ⟨r, hr, hr'⟩ := hU x hx
    refine ⟨min r 1, lt_min hr one_pos, fun y hy => hr' y ?_⟩
    rw [Metric.mem_ball, dist_comm] at hy
    show min 1 (dist x y) < r
    exact (min_le_right _ _).trans_lt (hy.trans_le (min_le_left _ _))
  · intro hU x hx
    obtain ⟨ε, hε, hball⟩ := hU x hx
    refine ⟨min ε 1, lt_min hε one_pos, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, dist_comm]
    have hy' : min 1 (dist x y) < min ε 1 := hy
    rcases le_total (dist x y) 1 with h1 | h1
    · rw [min_eq_right h1] at hy'
      exact lt_of_lt_of_le hy' (min_le_left _ _)
    · rw [min_eq_left h1] at hy'
      exact absurd hy' (not_lt.mpr (min_le_right _ _))

/-- Helper: the metric `ρ₂` on `ℝ` induces the usual topology of `ℝ`, since `h` is an embedding of `ℝ` into `ℝ²`. -/
private theorem metricTopology_pullback_eq (h : ℝ ≃ₜ punctCircle42) :
    metricTopology (pullbackDist42 h) = (inferInstance : TopologicalSpace ℝ) := by
  have hg : Topology.IsInducing (fun t : ℝ => (h t : Plane42)) :=
    (Topology.IsEmbedding.subtypeVal.comp h.isEmbedding).isInducing
  ext U
  rw [isOpen_metricTopology_iff, hg.isOpen_iff]
  constructor
  · intro hU
    have hex : ∀ x : ℝ, ∃ r : ℝ, x ∈ U → (0 < r ∧ ∀ y, pullbackDist42 h x y < r → y ∈ U) := by
      intro x
      by_cases hx : x ∈ U
      · obtain ⟨r, hr, hr'⟩ := hU x hx
        exact ⟨r, fun _ => ⟨hr, hr'⟩⟩
      · exact ⟨1, fun h' => absurd h' hx⟩
    choose r hr using hex
    refine ⟨⋃ x ∈ U, Metric.ball (h x : Plane42) (r x), isOpen_biUnion fun x _ => Metric.isOpen_ball, ?_⟩
    ext y
    constructor
    · intro hy
      obtain ⟨x, hxU, hxy⟩ := Set.mem_iUnion₂.mp hy
      have hd : dist (h x : Plane42) (h y : Plane42) < r x := by
        rw [dist_comm]
        exact Metric.mem_ball.mp hxy
      exact (hr x hxU).2 y hd
    · intro hy
      refine Set.mem_iUnion₂.mpr ⟨y, hy, ?_⟩
      exact Metric.mem_ball_self (hr y hy).1
  · rintro ⟨t, ht, rfl⟩ x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp ht _ hx
    refine ⟨ε, hε, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, dist_comm]
    exact hy

/-- Engelking 4.2.14: the metrics `ρ₁` and `ρ₂` on `ℝ` are equivalent, that is, induce the same topology. -/
theorem equivalentMetrics_minOneMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    EquivalentMetrics (minOneMetric (dist : ℝ → ℝ → ℝ)) (pullbackDist42 h) := by
  unfold EquivalentMetrics
  rw [metricTopology_minOne_eq, metricTopology_pullback_eq]

/-- Engelking 4.2.14: for each `i ≥ 1`, the points `-i` and `i` are at `ρ₁`-distance `1`. -/
theorem minOneMetric_neg_self_eq_one :
    ∀ i : ℕ, 1 ≤ i → minOneMetric (dist : ℝ → ℝ → ℝ) (-(i : ℝ)) (i : ℝ) = 1 := by
  intro i hi
  have hi' : (1 : ℝ) ≤ i := by exact_mod_cast hi
  show min 1 (dist (-(i : ℝ)) (i : ℝ)) = 1
  rw [Real.dist_eq, show -(i : ℝ) - i = -(2 * i) by ring, abs_neg,
    abs_of_nonneg (show (0 : ℝ) ≤ 2 * (i : ℝ) by linarith)]
  exact min_eq_left (show (1 : ℝ) ≤ 2 * (i : ℝ) by linarith)

/-- Helper: for a metric `ρ` on `ℝ`, the sup distance `ρ̂(f, f_i)` equals `ρ(i, -i)`. -/
private theorem supMetric_ident42_perturbed42 {ρ : ℝ → ℝ → ℝ} (h0 : ∀ x, ρ x x = 0)
    (hnn : ∀ x y, 0 ≤ ρ x y) (i : ℕ) :
    supMetric ρ ident42 (perturbed42 i) = ρ (i : ℝ) (-(i : ℝ)) := by
  have hF : ∀ k : ℕ, ρ (ident42 k) (perturbed42 i k) ≤ ρ (i : ℝ) (-(i : ℝ)) := by
    intro k
    by_cases hk : k = i
    · subst hk
      simp [perturbed42, ident42]
    · have e : perturbed42 i k = ident42 k := Function.update_of_ne hk _ _
      rw [e, h0]
      exact hnn _ _
  unfold supMetric
  apply le_antisymm
  · exact ciSup_le hF
  · exact le_ciSup_of_le ⟨ρ (i : ℝ) (-(i : ℝ)), by rintro _ ⟨k, rfl⟩; exact hF k⟩ i
      (le_of_eq (by simp [perturbed42, ident42]))

/-- Engelking 4.2.14: for each `i ≥ 1`, the sup distance `ρ̂₁(f, f_i)` equals `1`. -/
theorem supMetric_minOneMetric_ident42_perturbed42 :
    ∀ i : ℕ, 1 ≤ i →
      supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) ident42 (perturbed42 i) = 1 := by
  intro i hi
  have bdd : BddAbove (Set.range fun k : ℕ =>
      minOneMetric (dist : ℝ → ℝ → ℝ) (ident42 k) (perturbed42 i k)) :=
    ⟨1, by rintro _ ⟨k, rfl⟩; exact min_le_left _ _⟩
  have key : minOneMetric (dist : ℝ → ℝ → ℝ) (ident42 i) (perturbed42 i i) = 1 := by
    have e : perturbed42 i i = -(i : ℝ) := by simp [perturbed42]
    rw [e]
    show min 1 (dist (i : ℝ) (-(i : ℝ))) = 1
    rw [dist_comm]
    exact minOneMetric_neg_self_eq_one i hi
  unfold supMetric
  apply le_antisymm
  · exact ciSup_le fun k => show min 1 (dist (ident42 k) (perturbed42 i k)) ≤ 1 from min_le_left _ _
  · exact le_ciSup_of_le bdd i key.ge

/-- Engelking 4.2.14: as `i → ∞`, the sup distance `ρ̂₂(f, f_i)` tends to `0`, for any homeomorphism `h`
of `ℝ` onto the punctured circle. -/
theorem tendsto_supMetric_pullbackDist42_ident42_perturbed42 (h : ℝ ≃ₜ punctCircle42) :
    Filter.Tendsto (fun i : ℕ => supMetric (pullbackDist42 h) ident42 (perturbed42 i))
      Filter.atTop (𝓝 0) := by
  have e : ∀ i : ℕ, pullbackDist42 h (-(i : ℝ)) (i : ℝ) = supMetric (pullbackDist42 h) ident42 (perturbed42 i) :=
    fun i => by
      rw [supMetric_ident42_perturbed42 (pullbackDist42_self h) (pullbackDist42_nonneg h) i]
      exact pullbackDist42_comm h _ _
  exact (tendsto_pullbackDist42_neg_self h).congr e

/-- Helper: the sup metric of a metric `ρ` on `ℝ` bounded by `B` is a metric on `ℕ → ℝ`. -/
private theorem isMetric_supMetric_of {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) {B : ℝ} (hB : ∀ x y, ρ x y ≤ B) :
    IsMetric (fun f g : ℕ → ℝ => supMetric ρ f g) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hρ
  have bdd : ∀ f g : ℕ → ℝ, BddAbove (Set.range fun x => ρ (f x) (g x)) := fun f g =>
    ⟨B, by rintro _ ⟨x, rfl⟩; exact hB _ _⟩
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g hfg => ?_⟩
  · show (⨆ x, ρ (f x) (f x)) = 0
    simp only [h1, ciSup_const]
  · show 0 ≤ ⨆ x, ρ (f x) (g x)
    exact le_ciSup_of_le (bdd f g) 0 (h2 _ _)
  · show (⨆ x, ρ (f x) (g x)) = ⨆ x, ρ (g x) (f x)
    exact iSup_congr fun x => h3 _ _
  · show (⨆ x, ρ (f x) (k x)) ≤ (⨆ x, ρ (f x) (g x)) + ⨆ x, ρ (g x) (k x)
    refine ciSup_le fun x => ?_
    have a : ρ (f x) (g x) ≤ ⨆ y, ρ (f y) (g y) := le_ciSup (bdd f g) x
    have b : ρ (g x) (k x) ≤ ⨆ y, ρ (g y) (k y) := le_ciSup (bdd g k) x
    linarith [h4 (f x) (g x) (k x)]
  · funext x
    have hfg' : (⨆ y, ρ (f y) (g y)) = 0 := hfg
    have a : ρ (f x) (g x) ≤ ⨆ y, ρ (f y) (g y) := le_ciSup (bdd f g) x
    exact h5 _ _ (le_antisymm (by linarith) (h2 _ _))

/-- Engelking 4.2.14: the sup distance `ρ̂₁(f,g) = sup_x ρ₁(f x, g x)` is a metric on the mappings `ℕ → ℝ`
(the set `ℝ^ℕ`, which is the set of continuous maps since `ℕ` is discrete). -/
theorem isMetric_supMetric_minOneMetric :
    IsMetric (fun f g : ℕ → ℝ => supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) f g) :=
  isMetric_supMetric_of (isMetric_minOneMetric (isMetric_dist (X := ℝ))) (B := 1)
    (fun x y => show min 1 (dist x y) ≤ 1 from min_le_left _ _)

/-- Engelking 4.2.14: the sup distance `ρ̂₂(f,g) = sup_x ρ₂(f x, g x)` is a metric on the mappings `ℕ → ℝ`,
for any homeomorphism `h` of `ℝ` onto the punctured circle. -/
theorem isMetric_supMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    IsMetric (fun f g : ℕ → ℝ => supMetric (pullbackDist42 h) f g) :=
  isMetric_supMetric_of (isMetric_pullbackDist42 h) (B := 2) (pullbackDist42_le_two h)

/-- Engelking 4.2.14: the sup metrics `ρ̂₁` and `ρ̂₂` on the mappings `ℕ → ℝ` are not equivalent, for any
homeomorphism `h` of `ℝ` onto the punctured circle, even though `ρ₁` and `ρ₂` are equivalent on `ℝ`. -/
theorem not_equivalentMetrics_supMetric_pullbackDist42 (h : ℝ ≃ₜ punctCircle42) :
    ¬ EquivalentMetrics (fun f g : ℕ → ℝ => supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) f g)
      (fun f g : ℕ → ℝ => supMetric (pullbackDist42 h) f g) := by
  intro heq
  have hconv := (equivalentMetrics_iff_same_convergence isMetric_supMetric_minOneMetric
    (isMetric_supMetric_pullbackDist42 h)).mp heq ident42 perturbed42
  have h2 : ConvergesTo (fun f g : ℕ → ℝ => supMetric (pullbackDist42 h) f g) perturbed42 ident42 :=
    tendsto_supMetric_pullbackDist42_ident42_perturbed42 h
  have h1 : Filter.Tendsto (fun i : ℕ => supMetric (minOneMetric (dist : ℝ → ℝ → ℝ)) ident42 (perturbed42 i))
      Filter.atTop (𝓝 0) := hconv.mpr h2
  have hT := h1.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨i, hi1, hi2⟩ := (hT.and (Filter.eventually_ge_atTop 1)).exists
  rw [supMetric_minOneMetric_ident42_perturbed42 i hi2] at hi1
  norm_num at hi1

end Engelking

end I4_2_14

section I4_2_17

open Set Topology
namespace Engelking

universe u

/-- The sup distance dominates each pointwise distance, for continuous maps from a compact space. -/
private lemma dist_le_supMetric_cs {X Y : Type u} [TopologicalSpace X] [CompactSpace X] [MetricSpace Y]
    (f g : C(X, Y)) (x : X) : dist (f x) (g x) ≤ supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) := by
  have hc : Continuous fun x => dist (f x) (g x) :=
    continuous_dist.comp (f.continuous.prodMk g.continuous)
  exact le_ciSup (isCompact_range hc).bddAbove x

/-- A sup distance bounded pointwise by a nonnegative `r` is at most `r`. -/
private lemma supMetric_le_of_forall {X Y : Type u} [MetricSpace Y] (f g : X → Y) {r : ℝ} (hr : 0 ≤ r)
    (h : ∀ x, dist (f x) (g x) ≤ r) : supMetric (dist : Y → Y → ℝ) f g ≤ r :=
  Real.iSup_le h hr

/-- Core of 4.2.17 for a fixed metric space structure on `Y`. -/
private lemma supTopology_eq_compactOpen_metric {X Y : Type u} [TopologicalSpace X] [CompactSpace X]
    [MetricSpace Y] :
    supTopology (X := X) (Y := Y) dist = (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  apply le_antisymm
  · -- every compact-open subbasic set is sup-open
    rw [ContinuousMap.compactOpen_eq]
    apply le_generateFrom
    rintro _ ⟨K, hK, W, hW, rfl⟩
    have hK' : IsCompact K := hK
    have hW' : IsOpen W := hW
    refine isOpen_metricTopology_iff.2 ?_
    intro f hf
    have hcomp : IsCompact ((f : X → Y) '' K) := hK'.image f.continuous
    have hsubW : (f : X → Y) '' K ⊆ W := by
      rintro _ ⟨x, hx, rfl⟩
      exact hf hx
    obtain ⟨δ, hδ, hthick⟩ := hcomp.exists_thickening_subset_open hW' hsubW
    refine ⟨δ, hδ, fun g hg x hx => ?_⟩
    have hg' : supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) < δ := hg
    apply hthick
    exact Metric.mem_thickening_iff.2 ⟨(f : X → Y) x, mem_image_of_mem _ hx,
      by rw [dist_comm]; exact lt_of_le_of_lt (dist_le_supMetric_cs f g x) hg'⟩

  · -- every sup-open set is compact-open open
    intro U hU
    have hU' : ∀ f ∈ U, ∃ r > 0, ∀ g : C(X, Y), supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) < r → g ∈ U :=
      isOpen_metricTopology_iff.1 hU
    rw [isOpen_iff_forall_mem_open]
    intro f hf
    obtain ⟨r, hr, hball⟩ := hU' f hf
    have hUo : ∀ x : X, IsOpen (f ⁻¹' Metric.ball (f x) (r / 4)) :=
      fun x => Metric.isOpen_ball.preimage f.continuous
    have hcov : (univ : Set X) ⊆ ⋃ x, f ⁻¹' Metric.ball (f x) (r / 4) := fun x _ => by
      simp only [mem_iUnion, mem_preimage]
      exact ⟨x, Metric.mem_ball_self (by linarith)⟩
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
      (fun x : X => f ⁻¹' Metric.ball (f x) (r / 4)) hUo hcov
    let V : Set C(X, Y) := ⋂ x ∈ t,
      {g : C(X, Y) | MapsTo g (closure (f ⁻¹' Metric.ball (f x) (r / 4))) (Metric.ball (f x) (r / 3))}
    have hVo : IsOpen V := by
      refine isOpen_biInter_finset fun x _ => ContinuousMap.isOpen_setOfPred_mapsTo ?_ Metric.isOpen_ball
      exact isClosed_closure.isCompact
    have hfV : f ∈ V := by
      simp only [V, mem_iInter₂, mem_ofPred_eq]
      intro x _ y hy
      have hsub : closure (f ⁻¹' Metric.ball (f x) (r / 4)) ⊆ f ⁻¹' Metric.closedBall (f x) (r / 4) :=
        closure_minimal (fun y hy => Metric.ball_subset_closedBall hy)
          (Metric.isClosed_closedBall.preimage f.continuous)
      have h1 : dist (f y) (f x) ≤ r / 4 := Metric.mem_closedBall.1 (hsub hy)
      exact Metric.mem_ball.2 (by linarith)
    have hVU : V ⊆ U := by
      intro g hg
      apply hball g
      have hgx : ∀ x, dist (f x) (g x) ≤ 2 * r / 3 := by
        intro x
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (mem_univ x))
        have hgi : g x ∈ Metric.ball (f i) (r / 3) := by
          have hg' : g ∈ V := hg
          simp only [V, mem_iInter₂, mem_ofPred_eq] at hg'
          exact hg' i hi (subset_closure hxi)
        have hxi' : dist (f x) (f i) < r / 4 := Metric.mem_ball.1 hxi
        have hgi' : dist (g x) (f i) < r / 3 := Metric.mem_ball.1 hgi
        linarith [dist_triangle (f x) (f i) (g x), dist_comm (f i) (g x)]
      calc supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) ≤ 2 * r / 3 :=
            supMetric_le_of_forall _ _ (by positivity) hgx
        _ < r := by linarith
    exact ⟨V, hVU, hVo, hfV⟩
/-- Engelking 4.2.17. For a compact space `X` and a metrizable space `Y` with a metric `ρ` inducing its
topology, the topology on `Y^X` induced by the sup metric `ρ̂` is the compact-open topology. -/
theorem supTopology_eq_compactOpen {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hY : IsMetrizable Y) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) :
    supTopology (X := X) (Y := Y) ρ = (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  have _ : IsMetrizable Y := hY
  have : CompactSpace X := hX.2
  obtain ⟨hP, hτ⟩ := hρ
  obtain ⟨m, rfl, ht⟩ : ∃ m : MetricSpace Y,
      ρ = (fun a b => @dist Y m.toPseudoMetricSpace.toDist a b) ∧
        m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace Y› :=
    ⟨hP.toMetricSpace, rfl, (IsMetric.toMetricSpace_topology hP).trans hτ⟩
  subst ht
  exact supTopology_eq_compactOpen_metric

/-- Engelking 4.2.17. For a compact space `X` and a metrizable space `Y`, the topology on `Y^X` induced by
the sup metric does not depend on which metric `ρ` on `Y` (inducing the topology of `Y`) is used. -/
theorem supTopology_indep_of_metric {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hY : IsMetrizable Y) (ρ σ : Y → Y → ℝ) (hρ : IsMetricOn ρ)
    (hσ : IsMetricOn σ) :
    supTopology (X := X) (Y := Y) ρ = supTopology (X := X) (Y := Y) σ :=
  (supTopology_eq_compactOpen hX hY ρ hρ).trans (supTopology_eq_compactOpen hX hY σ hσ).symm

end Engelking

end I4_2_17

section I4_2_20

open Set Topology Filter
namespace Engelking

universe u

/-- Helper: unfolds the truncated distance `min(1, |a - b|)` on `ℝ`. -/
private theorem minOne_abs_def (a b : ℝ) :
    minOneMetric (fun x y : ℝ => |x - y|) a b = min 1 |a - b| :=
  rfl

/-- Helper: the truncated absolute distance on `ℝ` is bounded above by `1`. -/
private theorem minOne_abs_bddAbove {X : Type u} (f g : X → ℝ) :
    BddAbove (Set.range fun x => minOneMetric (fun x y : ℝ => |x - y|) (f x) (g x)) := by
  refine ⟨1, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact min_le_left 1 |f x - g x|

/-- Engelking 4.2.20. The truncated distance `ρ(x,y) = min(1, |x - y|)` on the real line is a metric. -/
theorem isMetric_minOne_abs_sub :
    IsMetric (minOneMetric (fun x y : ℝ => |x - y|)) := by
  have h : (fun x y : ℝ => |x - y|) = (dist : ℝ → ℝ → ℝ) := by
    funext x y
    rw [Real.dist_eq]
  rw [h]
  exact isMetric_minOneMetric isMetric_dist

/-- Engelking 4.2.20. For a topological space `X`, the sup distance `ρ̂(f,g) = sup_x ρ(f x, g x)`, with
`ρ(x,y) = min(1, |x - y|)`, is a metric on `ℝ^X = C(X, ℝ)`. The supremum is written out inline (the
glossary's `supMetric` needs its codomain in the same universe as `X`, which excludes `ℝ`). -/
theorem isMetric_supMetric_minOne_abs_sub {X : Type u} [TopologicalSpace X] :
    IsMetric (fun f g : C(X, ℝ) =>
      ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := isMetric_minOne_abs_sub
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g hfg => ?_⟩
  · show (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((f : X → ℝ) x)) = 0
    apply le_antisymm
    · exact Real.iSup_le (fun x => (h1 _).le) le_rfl
    · exact Real.iSup_nonneg (fun x => h2 _ _)
  · show 0 ≤ ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)
    exact Real.iSup_nonneg (fun x => h2 _ _)
  · show (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) =
      ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((g : X → ℝ) x) ((f : X → ℝ) x)
    exact iSup_congr fun x => h3 _ _
  · show (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((k : X → ℝ) x)) ≤
      (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) +
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((g : X → ℝ) x) ((k : X → ℝ) x)
    have hfg : ∀ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((k : X → ℝ) x) ≤
        (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) +
          ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((g : X → ℝ) x) ((k : X → ℝ) x) := fun x =>
      (h4 ((f : X → ℝ) x) ((g : X → ℝ) x) ((k : X → ℝ) x)).trans
        (add_le_add (le_ciSup (minOne_abs_bddAbove (f : X → ℝ) (g : X → ℝ)) x)
          (le_ciSup (minOne_abs_bddAbove (g : X → ℝ) (k : X → ℝ)) x))
    exact Real.iSup_le hfg (add_nonneg (Real.iSup_nonneg (fun x => h2 _ _))
      (Real.iSup_nonneg (fun x => h2 _ _)))
  · have hfg' : (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) = 0 :=
      hfg
    apply ContinuousMap.ext
    intro x
    have hle : minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x) ≤ 0 :=
      (le_ciSup (minOne_abs_bddAbove (f : X → ℝ) (g : X → ℝ)) x).trans_eq hfg'
    exact h5 _ _ (le_antisymm hle (h2 _ _))

/-- Helper: for real functions `fi i` and a limit `g`, uniform convergence (`IsUniformLimit`) is the
convergence to `0` of the truncated sup distances `sup_x min(1, |g x - fi i x|)`. -/
private theorem isUniformLimit_iff_tendsto_supMinOne {X : Type u} (fi : ℕ → X → ℝ) (g : X → ℝ) :
    IsUniformLimit fi g ↔
      Tendsto (fun i => ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x)) atTop (𝓝 0) := by
  have hnn : ∀ i, 0 ≤ ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x) :=
    fun i => Real.iSup_nonneg (fun x => by
      rw [minOne_abs_def]
      exact le_min zero_le_one (abs_nonneg _))
  constructor
  · intro hU
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨k, hk⟩ := hU (ε / 2) (by linarith)
    refine ⟨k, fun i hi => ?_⟩
    have hle : (⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x)) ≤ ε / 2 := by
      refine Real.iSup_le (fun x => ?_) (by linarith)
      rw [minOne_abs_def]
      exact (min_le_right _ _).trans (hk x i hi).le
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)]
    linarith
  · intro hT
    rw [Metric.tendsto_atTop] at hT
    intro ε hε
    obtain ⟨N, hN⟩ := hT (min ε 1) (lt_min hε one_pos)
    refine ⟨N, fun x i hi => ?_⟩
    have hx : minOneMetric (fun x y : ℝ => |x - y|) (g x) (fi i x) ≤
        ⨆ y : X, minOneMetric (fun x y : ℝ => |x - y|) (g y) (fi i y) :=
      le_ciSup (minOne_abs_bddAbove g (fi i)) x
    have hs := hN i hi
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)] at hs
    have hlt := lt_of_le_of_lt hx hs
    rw [minOne_abs_def] at hlt
    rcases le_total |g x - fi i x| 1 with h | h
    · rw [min_eq_right h] at hlt
      linarith [min_le_left ε 1]
    · rw [min_eq_left h] at hlt
      linarith [min_le_right ε 1]

/-- Engelking 4.2.20. For a topological space `X`, the topology of uniform convergence on `ℝ^X = C(X, ℝ)`
(`uniformTopology X`) is the topology induced by the metric `ρ̂` built from `ρ(x,y) = min(1, |x - y|)`.
The metric topology is written out as `metricTopology` of the inline sup distance, for the same universe
reason as in `isMetric_supMetric_minOne_abs_sub`. -/
theorem uniformTopology_eq_metricTopology_supMetric_minOne_abs_sub {X : Type u} [TopologicalSpace X] :
    uniformTopology X =
      metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x)) := by
  have hM := isMetric_supMetric_minOne_abs_sub (X := X)
  have hcl : ∀ A : Set C(X, ℝ), @closure _ (uniformTopology X) A =
      @closure _ (metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x))) A := by
    intro A
    ext f
    rw [closure_uniformTopology, mem_closure_metricTopology_iff_exists_seq _ hM]
    simp only [uniformClosure]
    constructor
    · rintro ⟨fi, hfi, hlim⟩
      exact ⟨fi, hfi, (isUniformLimit_iff_tendsto_supMinOne _ _).1 hlim⟩
    · rintro ⟨s, hsA, hs⟩
      exact ⟨s, hsA, (isUniformLimit_iff_tendsto_supMinOne _ _).2 hs⟩
  have hc : ∀ F : Set C(X, ℝ), @IsClosed _ (uniformTopology X) F ↔
      @IsClosed _ (metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x))) F := by
    intro F
    rw [← @closure_eq_iff_isClosed _ (uniformTopology X), ← @closure_eq_iff_isClosed _
      (metricTopology (fun f g : C(X, ℝ) =>
        ⨆ x : X, minOneMetric (fun x y : ℝ => |x - y|) ((f : X → ℝ) x) ((g : X → ℝ) x))), hcl F]
  ext U
  simpa using hc Uᶜ

/-- Engelking 4.2.20. For every topological space `X`, the function space `ℝ^X = C(X, ℝ)` with the
topology of uniform convergence is metrizable. -/
theorem isMetrizable_uniformTopology {X : Type u} [TopologicalSpace X] :
    @IsMetrizable C(X, ℝ) (uniformTopology X) := by
  unfold IsMetrizable IsMetricOn
  exact ⟨_, isMetric_supMetric_minOne_abs_sub,
    uniformTopology_eq_metricTopology_supMetric_minOne_abs_sub.symm⟩

end Engelking

end I4_2_20

section I4_2_5

open Set Topology
namespace Engelking

universe u

/-- A countable product of metrizable spaces is metrizable: the product is pseudometrizable because
its uniformity is a countable intersection of countably generated filters, and it is `T0` as a product
of `T0` spaces. -/
private theorem metrizable_pi_countable {ι : Type*} [Countable ι] {Y : ι → Type u}
    [∀ i, TopologicalSpace (Y i)] [∀ i, TopologicalSpace.MetrizableSpace (Y i)] :
    TopologicalSpace.MetrizableSpace (∀ i, Y i) := by
  have h : ∀ i, ∃ w : UniformSpace (Y i), w.toTopologicalSpace = (inferInstance : TopologicalSpace (Y i)) ∧
      (uniformity (Y i)).IsCountablyGenerated := fun i =>
    (inferInstance : TopologicalSpace.PseudoMetrizableSpace (Y i)).exists_countably_generated
  choose w hw hcg using h
  let _ : ∀ i, UniformSpace (Y i) := w
  have _ : ∀ i, (uniformity (Y i)).IsCountablyGenerated := hcg
  have htop : (Pi.uniformSpace Y).toTopologicalSpace = (inferInstance : TopologicalSpace (∀ i, Y i)) := by
    rw [Pi.uniformSpace_eq, UniformSpace.toTopologicalSpace_iInf]
    simp only [UniformSpace.toTopologicalSpace_comap, hw]
    rfl
  have : TopologicalSpace.PseudoMetrizableSpace (∀ i, Y i) :=
    ⟨⟨Pi.uniformSpace Y, htop, inferInstance⟩⟩
  infer_instance

/-- Engelking 4.2.5. The limit of an inverse sequence `S` of metrizable spaces `X i` (indexed by the
positive integers) is metrizable. The limit `S.Limit` is the subspace of threads in the product, as in
`Engelking.InverseSystem`. -/
theorem isMetrizable_limit_of_inverseSequence {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    (S : InverseSequence X) (hX : ∀ i, IsMetrizable (X i)) :
    IsMetrizable S.Limit := by
  -- A countable product of metrizable spaces is metrizable (private lemma below), and the limit is
  -- a subspace of that product, hence metrizable.
  have hM : ∀ i, TopologicalSpace.MetrizableSpace (X i) :=
    fun i => isMetrizable_iff_metrizableSpace.mp (hX i)
  rw [isMetrizable_iff_metrizableSpace]
  have hP : TopologicalSpace.MetrizableSpace (∀ i, X i) := metrizable_pi_countable
  exact Topology.IsEmbedding.subtypeVal.metrizableSpace

end Engelking

end I4_2_5

section I4_2_6

open Set Topology
namespace Engelking

universe u

/-- The reverse-triangle-type bound used for the continuity of the distance. -/
private theorem abs_metric_sub_metric_le_add_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x y x' y' : X) : |ρ x y - ρ x' y'| ≤ ρ x x' + ρ y y' := by
  obtain ⟨⟨h0, hnn, hsymm, htri⟩, _⟩ := hρ
  have h1 := htri x x' y
  have h2 := htri x' y' y
  have h3 := hsymm y' y
  have h4 := htri x' x y'
  have h5 := hsymm x' x
  have h6 := htri x y y'
  rw [abs_sub_le_iff]
  constructor <;> linarith

/-- Engelking 4.2.6. For a metric space `(X, ρ)`, the distance function `(x, y) ↦ ρ(x, y)`
is continuous on the product `X × X` with values in `ℝ`. -/
theorem continuous_metric_dist_prod {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) : Continuous (fun p : X × X => ρ p.1 p.2) := by
  obtain ⟨hm, hT⟩ := hρ
  subst hT
  let P : PseudoMetricSpace X := hm.1.toPseudoMetricSpace
  have hTop : P.toUniformSpace.toTopologicalSpace = metricTopology ρ :=
    (@metricTopology_dist X P).symm
  rw [← hTop]
  exact continuous_dist

/-- Engelking 4.2.6 (the inequality used in the proof). For a metric `ρ` on `X`, the difference
`|ρ(x, y) - ρ(x', y')|` is at most `ρ(x, x') + ρ(y, y')`. -/
theorem abs_metric_sub_metric_le_add {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x y x' y' : X) : |ρ x y - ρ x' y'| ≤ ρ x x' + ρ y y' :=
  abs_metric_sub_metric_le_add_aux hρ x y x' y'

end Engelking

end I4_2_6

section I4_2_D_baire_space

open Set Topology TopologicalSpace
namespace Engelking

universe u

/-- The basic cylinder determined by finitely many coordinate conditions `f i = d`. -/
private def baireCylinder {D : Type u} (F : Finset (ℕ × D)) : Set (ℕ → D) :=
  {f | ∀ p ∈ F, f p.1 = p.2}

/-- Each cylinder is open when `D` is discrete. -/
private theorem isOpen_baireCylinder {D : Type u} [TopologicalSpace D] [DiscreteTopology D]
    (F : Finset (ℕ × D)) : IsOpen (baireCylinder F) := by
  have h : baireCylinder F = ⋂ p ∈ F, (fun f : ℕ → D => f p.1) ⁻¹' {p.2} := by
    ext f
    simp [baireCylinder]
  rw [h]
  exact isOpen_biInter_finset fun p _ => (isOpen_discrete ({p.2} : Set D)).preimage (continuous_apply p.1)

/-- The cylinders form a base of the product topology on `ℕ → D`, `D` discrete. -/
private theorem isTopologicalBasis_baireCylinder {D : Type u} [TopologicalSpace D]
    [DiscreteTopology D] :
    IsTopologicalBasis (Set.range (fun F : Finset (ℕ × D) => baireCylinder F)) := by
  classical
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨F, rfl⟩
    exact isOpen_baireCylinder F
  · intro f u hfu hu
    obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 hu f hfu
    refine ⟨baireCylinder (I.image fun i => (i, f i)), ⟨_, rfl⟩, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
      rfl
    · intro g hg
      have hg' : ∀ p ∈ I.image (fun i => (i, f i)), g p.1 = p.2 := hg
      apply hsub
      rw [Set.mem_pi]
      intro i hi
      have hi' : i ∈ I := Finset.mem_coe.1 hi
      have hgi : g i = f i := hg' (i, f i) (Finset.mem_image.2 ⟨i, hi', rfl⟩)
      rw [hgi]
      exact (hv i hi').2

/-- The family of cylinders has cardinality at most `m` when `m ≥ ℵ₀` and `#D = m`. -/
private theorem mk_baireCylinder_le {D : Type u} [TopologicalSpace D] {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hD : Cardinal.mk D = m) :
    Cardinal.mk (Set.range (fun F : Finset (ℕ × D) => baireCylinder F)) ≤ m := by
  have hne : Nonempty D := by
    apply Cardinal.mk_ne_zero_iff.1
    rw [hD]
    exact (Cardinal.aleph0_pos.trans_le hm).ne'
  have : Infinite (ℕ × D) := inferInstance
  refine Cardinal.mk_range_le.trans ?_
  rw [Cardinal.mk_finset_of_infinite]
  simp only [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_id']
  rw [hD]
  calc Cardinal.aleph0 * m ≤ m * m := by gcongr
    _ = m := Cardinal.mul_eq_self hm

/-- Engelking 4.2.D.baire-space. The Baire space of weight `m` is `B(m) = [D(m)]^{ℵ₀}`, the countable
product of discrete spaces `D` of cardinality `m ≥ ℵ₀`, modelled here as `ℕ → D` with the product topology.
The weight of this space is `m`. -/
theorem weight_baireSpace_eq {D : Type u} [TopologicalSpace D] [DiscreteTopology D]
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hD : Cardinal.mk D = m) :
    weight (ℕ → D) = m := by
  apply le_antisymm
  · -- upper bound: the cylinders form a base of cardinality at most `m`
    exact weight_le_iff.2
      ⟨_, isBase_iff_isTopologicalBasis.2 isTopologicalBasis_baireCylinder,
        mk_baireCylinder_le hm hD⟩
  · -- lower bound: the disjoint open sets `{f | f 0 = d}` each need their own base element
    obtain ⟨B, hB, hBw⟩ := exists_isBase_mk_eq_weight (X := ℕ → D)
    have hT := isBase_iff_isTopologicalBasis.1 hB
    have hV : ∀ d : D, IsOpen {f : ℕ → D | f 0 = d} := fun d =>
      show IsOpen ((fun f : ℕ → D => f 0) ⁻¹' ({d} : Set D)) from
        (isOpen_discrete ({d} : Set D)).preimage (continuous_apply 0)
    have hchoice : ∀ d : D, ∃ U ∈ B, (fun _ : ℕ => d) ∈ U ∧ U ⊆ {f : ℕ → D | f 0 = d} :=
      fun d => hT.exists_subset_of_mem_open (show (fun _ : ℕ => d) ∈ {f : ℕ → D | f 0 = d} from rfl)
        (hV d)
    choose U hUB hxU hUV using hchoice
    have hinj : Function.Injective (fun d : D => (⟨U d, hUB d⟩ : B)) := by
      intro d e h
      have h' : U d = U e := congrArg Subtype.val h
      have h1 : (fun _ : ℕ => d) ∈ U e := by
        rw [← h']
        exact hxU d
      have h2 : (fun _ : ℕ => d) ∈ {f : ℕ → D | f 0 = e} := hUV e h1
      exact h2
    have := Cardinal.mk_le_of_injective hinj
    rw [hD, hBw] at this
    exact this

end Engelking

end I4_2_D_baire_space

section I4_2_D_metric_on_Y_X

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.D.metric-on-Y^X. For a metrizable space `Y` there is a single metric `ρ` inducing
the topology of `Y` such that every mapping of an arbitrary space `X` into `Y` has bounded image,
and for this same `ρ` the sup distance `ρ̂` is a metric on the set `Y^X` of continuous mappings
of `X` to `Y`. The book's "thus" is the link: boundedness of all mappings is what makes `ρ̂` a
metric, so both conclusions are about the same `ρ`. -/
theorem exists_isMetricOn_forall_isBoundedMapping_and_isMetric_supMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsMetrizable Y) :
    ∃ ρ : Y → Y → ℝ, IsMetricOn ρ ∧ (∀ f : X → Y, IsBoundedMapping ρ f) ∧
      IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  -- Step 1 (Theorem 4.1.3): a metric `ρ₀` inducing the topology of `Y` is replaced by an
  -- equivalent metric `ρ` with `δ(Y) < 1`, so every mapping into `Y` has bounded image.
  obtain ⟨ρ₀, hρ₀⟩ := hY
  obtain ⟨ρ, hρ, hequiv, hbdd⟩ := exists_isMetric_equivalent_isBoundedByReal_one ρ₀ hρ₀.1
  have hle : ∀ x y, ρ x y ≤ 1 := by
    intro x y
    have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
      le_iSup₂_of_le x (mem_univ x)
        (le_iSup₂_of_le (f := fun y _ => ENNReal.ofReal (ρ x y)) y (mem_univ y) le_rfl)
    exact (ENNReal.ofReal_lt_ofReal_iff'.mp (h1.trans_lt hbdd)).1.le
  have hMetOn : IsMetricOn ρ := ⟨hρ, hequiv.symm.trans hρ₀.2⟩
  have hbdd_map : ∀ f : X → Y, IsBoundedMapping ρ f := by
    intro f
    have hfin : diam ρ univ < ⊤ := hbdd.trans (ENNReal.ofReal_lt_top)
    exact lt_of_le_of_lt
      (iSup₂_le fun x _ => iSup₂_le fun y _ =>
        le_iSup₂_of_le x (mem_univ x)
          (le_iSup₂_of_le (f := fun y _ => ENNReal.ofReal (ρ x y)) y (mem_univ y) le_rfl))
      hfin
  -- Step 2: with all distances at most `1`, the sup distance on `Y^X` is a metric.
  have hbddAbove : ∀ f g : C(X, Y), BddAbove (Set.range fun x => ρ (f x) (g x)) :=
    fun f g => ⟨1, by rintro _ ⟨x, rfl⟩; exact hle _ _⟩
  have hle_sup : ∀ (f g : C(X, Y)) (x : X),
      ρ (f x) (g x) ≤ supMetric ρ (f : X → Y) (g : X → Y) := fun f g x =>
    le_ciSup (f := fun x => ρ (f x) (g x)) (hbddAbove f g) x
  have hnn_sup : ∀ f g : C(X, Y), 0 ≤ supMetric ρ (f : X → Y) (g : X → Y) := fun f g =>
    Real.iSup_nonneg fun x => hρ.1.2.1 _ _
  refine ⟨ρ, hMetOn, hbdd_map, ?_⟩
  refine ⟨⟨fun f => ?_, fun f g => hnn_sup f g, fun f g => ?_, fun f g h => ?_⟩, fun f g hfg => ?_⟩
  · show supMetric ρ (f : X → Y) (f : X → Y) = 0
    unfold supMetric
    exact le_antisymm (Real.iSup_le (fun x => (hρ.1.1 (f x)).le) le_rfl)
      (Real.iSup_nonneg fun x => hρ.1.2.1 _ _)
  · show supMetric ρ (f : X → Y) (g : X → Y) = supMetric ρ (g : X → Y) (f : X → Y)
    unfold supMetric
    congr 1
    funext x
    exact hρ.1.2.2.1 _ _
  · show supMetric ρ (f : X → Y) (h : X → Y) ≤
      supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (h : X → Y)
    exact Real.iSup_le (fun x => (hρ.1.2.2.2 _ _ _).trans
      (add_le_add (hle_sup f g x) (hle_sup g h x)))
      (add_nonneg (hnn_sup f g) (hnn_sup g h))
  · have hfg' : supMetric ρ (f : X → Y) (g : X → Y) = 0 := hfg
    exact ContinuousMap.ext fun x => hρ.2 _ _
      (le_antisymm ((hle_sup f g x).trans hfg'.le) (hρ.1.2.1 _ _))

/-- Engelking 4.2.D.metric-on-Y^X. The sup metric `ρ̂` on `Y^X` induces a topology on `Y^X`: this
topology is the metric topology of `ρ̂` (the topology `supTopology ρ`). -/
theorem supTopology_eq_metricTopology_supMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) :
    supTopology (X := X) (Y := Y) ρ =
      metricTopology (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  rfl

end Engelking

end I4_2_D_metric_on_Y_X

section I4_2_D_product_metric

open Set Topology
namespace Engelking

universe u

/-- A bound `ρ(x, y) ≤ 1` for every pair of points, extracted from `δ(X) < 1`. -/
private theorem le_one_of_isBoundedByReal_one {X : Type u} {ρ : X → X → ℝ}
    (h : IsBoundedByReal ρ 1) (x y : X) : ρ x y ≤ 1 := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
    le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  exact (ENNReal.ofReal_lt_ofReal_iff'.mp (h1.trans_lt h)).1.le

/-- The `i`-th term `2^{-(i+1)} ρ_i(x_i, y_i)` of formula (2) is summable when the `ρ_i` are
nonnegative and bounded by `1`. -/
private theorem summable_productTerm_I4_2_D_product_metric {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- Engelking 4.2.D.product-metric. Given a sequence of metrizable spaces `X i` with metrics `ρ i`
bounded by `1`, the formula `ρ(x, y) = Σ 2^{-i} ρ_i(x_i, y_i)` (formula (2)) is a metric on the
Cartesian product `∏ X i`. -/
theorem isMetric_productMetric {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsMetrizable (X i))
    (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetricOn (ρ i))
    (hbd : ∀ i, IsBoundedByReal (ρ i) 1) :
    IsMetric (productMetric ρ) := by
  have _hXused := hX
  have hm : ∀ i, IsMetric (ρ i) := fun i => (hρ i).1
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hm i).1.2.1 a b
  have hle : ∀ i (a b : X i), ρ i a b ≤ 1 := fun i a b => le_one_of_isBoundedByReal_one (hbd i) a b
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x
    have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hm i).1.1 (x i)
    unfold productMetric
    simp [h0]
  · intro x y
    exact tsum_nonneg fun i => mul_nonneg (by positivity) (hnn i _ _)
  · intro x y
    unfold productMetric
    exact tsum_congr fun i => by rw [(hm i).1.2.2.1 (x i) (y i)]
  · intro x y z
    unfold productMetric
    rw [← Summable.tsum_add (summable_productTerm_I4_2_D_product_metric ρ hnn hle x y)
      (summable_productTerm_I4_2_D_product_metric ρ hnn hle y z)]
    refine Summable.tsum_le_tsum (fun i => ?_) (summable_productTerm_I4_2_D_product_metric ρ hnn hle x z)
      ((summable_productTerm_I4_2_D_product_metric ρ hnn hle x y).add (summable_productTerm_I4_2_D_product_metric ρ hnn hle y z))
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left ((hm i).1.2.2.2 (x i) (y i) (z i)) (by positivity)
  · intro x y h
    funext i
    have hle0 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 0 := by
      have := (summable_productTerm_I4_2_D_product_metric ρ hnn hle x y).le_tsum i
        (fun j _ => mul_nonneg (by positivity) (hnn j _ _))
      unfold productMetric at h
      rw [h] at this
      exact this
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have hr : ρ i (x i) (y i) ≤ 0 := by
      by_contra hc
      have := mul_pos hpos (not_le.mp hc)
      linarith
    exact (hm i).2 (x i) (y i) (le_antisymm hr (hnn i _ _))

end Engelking

end I4_2_D_product_metric

section I4_2_D_subspace

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.D.subspace. A subspace of a metrizable space is metrizable: for every subset `M`
of a metrizable space `X`, the subspace `M` (with the subspace topology) is metrizable. -/
theorem isMetrizable_of_subset_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X) :
    IsMetrizable M :=
  isMetrizable_subset hX M

end Engelking

end I4_2_D_subspace

section I4_2_D_sup_metric

open Set Topology
namespace Engelking

universe u

/-- Helper: a bounded mapping has all pairwise distances of its values bounded by the real diameter. -/
private theorem dist_le_toReal_diam_of_isBoundedMapping {X Y : Type u} {ρ : Y → Y → ℝ} {f : X → Y}
    (hf : IsBoundedMapping ρ f) (x y : X) :
    ρ (f x) (f y) ≤ (diam ρ (Set.range f)).toReal := by
  have hf' : diam ρ (Set.range f) < ⊤ := hf
  have hle : ENNReal.ofReal (ρ (f x) (f y)) ≤ diam ρ (Set.range f) := by
    unfold diam
    exact le_iSup_of_le (f x) (le_iSup_of_le (mem_range_self x)
      (le_iSup_of_le (f y) (le_iSup_of_le (mem_range_self y) le_rfl)))
  exact (ENNReal.ofReal_le_iff_le_toReal hf'.ne).mp hle

/-- Engelking 4.2.D.sup-metric. For bounded continuous mappings `f, g` of `X` to a metric space `(Y, ρ)`,
the supremum of the distances `ρ(f x, g x)` over `x ∈ X` is a well-defined real number: the set of these
distances is bounded above. -/
theorem bddAbove_range_dist_of_mem_boundedContinuousMaps {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetric ρ) {f g : C(X, Y)}
    (hf : f ∈ boundedContinuousMaps ρ) (hg : g ∈ boundedContinuousMaps ρ) :
    BddAbove (Set.range fun x : X => ρ ((f : X → Y) x) ((g : X → Y) x)) := by
  obtain ⟨⟨_, _, _, h4⟩, _⟩ := hρ
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨0, by rintro _ ⟨x, -⟩; exact isEmptyElim x⟩
  · obtain ⟨x0⟩ := hX
    have hf' : IsBoundedMapping ρ (f : X → Y) := hf
    have hg' : IsBoundedMapping ρ (g : X → Y) := hg
    refine ⟨(diam ρ (Set.range (f : X → Y))).toReal + ρ ((f : X → Y) x0) ((g : X → Y) x0)
      + (diam ρ (Set.range (g : X → Y))).toReal, ?_⟩
    rintro _ ⟨x, rfl⟩
    have a := h4 ((f : X → Y) x) ((f : X → Y) x0) ((g : X → Y) x)
    have b := h4 ((f : X → Y) x0) ((g : X → Y) x0) ((g : X → Y) x)
    have c := dist_le_toReal_diam_of_isBoundedMapping hf' x x0
    have d := dist_le_toReal_diam_of_isBoundedMapping hg' x0 x
    linarith

/-- Engelking 4.2.D.sup-metric. The sup distance `ρ̂(f,g) = sup_x ρ(f x, g x)` is a metric (conditions
(M1)–(M3)) on the set `B(X,(Y,ρ))` of bounded continuous mappings of `X` to a metric space `(Y, ρ)`. -/
theorem isMetric_supMetric_boundedContinuousMaps {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetric ρ) :
    IsMetric (fun f g : boundedContinuousMaps ρ => supMetric ρ (f.1 : X → Y) (g.1 : X → Y)) := by
  have bdd : ∀ f g : boundedContinuousMaps ρ,
      BddAbove (Set.range fun x : X => ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) :=
    fun f g => bddAbove_range_dist_of_mem_boundedContinuousMaps (X := X) (Y := Y) hρ f.2 g.2
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hρ
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g h => ?_⟩
  · show (⨆ x : X, ρ ((f.1 : X → Y) x) ((f.1 : X → Y) x)) = 0
    apply le_antisymm
    · exact Real.iSup_le (fun x => (h1 _).le) le_rfl
    · exact Real.iSup_nonneg (fun x => h2 _ _)
  · show 0 ≤ ⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)
    exact Real.iSup_nonneg (fun x => h2 _ _)
  · show (⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) = ⨆ x : X, ρ ((g.1 : X → Y) x) ((f.1 : X → Y) x)
    congr 1
    funext x
    exact h3 _ _
  · show (⨆ x : X, ρ ((f.1 : X → Y) x) ((k.1 : X → Y) x)) ≤
      (⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) + ⨆ x : X, ρ ((g.1 : X → Y) x) ((k.1 : X → Y) x)
    apply Real.iSup_le
    · intro x
      have a : ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x) ≤ ⨆ y : X, ρ ((f.1 : X → Y) y) ((g.1 : X → Y) y) :=
        le_ciSup (bdd f g) x
      have b : ρ ((g.1 : X → Y) x) ((k.1 : X → Y) x) ≤ ⨆ y : X, ρ ((g.1 : X → Y) y) ((k.1 : X → Y) y) :=
        le_ciSup (bdd g k) x
      have c := h4 ((f.1 : X → Y) x) ((g.1 : X → Y) x) ((k.1 : X → Y) x)
      linarith
    · exact add_nonneg (Real.iSup_nonneg fun x => h2 _ _) (Real.iSup_nonneg fun x => h2 _ _)
  · have h' : (⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) = 0 := h
    apply Subtype.ext
    apply ContinuousMap.ext
    intro x
    have a : ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x) ≤ ⨆ y : X, ρ ((f.1 : X → Y) y) ((g.1 : X → Y) y) :=
      le_ciSup (bdd f g) x
    apply h5
    exact le_antisymm (by linarith) (h2 _ _)

end Engelking

end I4_2_D_sup_metric

section I4_2_D_uniform_iff_rho1

open Set Topology Filter TopologicalSpace
namespace Engelking

universe u

/-- Helper: the family `x ↦ min(1, ρ(f x, g x))` is bounded above by `1`. -/
private theorem minOne_bddAbove {X Y : Type u} (ρ : Y → Y → ℝ) (f g : X → Y) :
    BddAbove (Set.range fun x => minOneMetric ρ (f x) (g x)) := by
  refine ⟨1, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact min_le_left _ _

/-- Helper: each term of the sup distance is bounded by the sup distance. -/
private theorem minOne_le_supMetric_minOne {X Y : Type u} (ρ : Y → Y → ℝ) (f g : X → Y) (x : X) :
    minOneMetric ρ (f x) (g x) ≤ supMetric (minOneMetric ρ) f g :=
  le_ciSup (minOne_bddAbove ρ f g) x

/-- Engelking 4.2.D.uniform-iff-rho1: for continuous mappings `fi i : X → (Y, ρ)` and a mapping `f : X → Y`,
uniform convergence of `fi` to `f` holds exactly when the sup distance `ρ̂₁(f, fi i)`, computed with the
truncated metric `ρ₁ = min(1, ρ)`, tends to `0`. -/
theorem uniformlyConvergesWrt_iff_tendsto_supMetric_minOneMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ)
    (fi : ℕ → C(X, Y)) (f : X → Y) :
    UniformlyConvergesWrt ρ (fun i => (fi i : X → Y)) f ↔
      Tendsto (fun i => supMetric (minOneMetric ρ) f (fi i : X → Y)) atTop (𝓝 0) := by
  obtain ⟨⟨m1, m2, m3, m4⟩, m5⟩ := isMetric_minOneMetric hρ.1
  have hnn : ∀ i, 0 ≤ supMetric (minOneMetric ρ) f (fi i : X → Y) :=
    fun i => Real.iSup_nonneg (fun x => m2 _ _)
  constructor
  · intro hU
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨k, hk⟩ := hU (ε / 2) (by linarith)
    refine ⟨k, fun i hi => ?_⟩
    have hle : supMetric (minOneMetric ρ) f (fi i : X → Y) ≤ ε / 2 :=
      Real.iSup_le (fun x => le_of_lt (lt_of_le_of_lt (min_le_right (1 : ℝ) _) (hk i hi x)))
        (by linarith)
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)]
    linarith
  · intro hT
    rw [Metric.tendsto_atTop] at hT
    intro ε hε
    obtain ⟨N, hN⟩ := hT (min ε 1) (lt_min hε one_pos)
    refine ⟨N, fun i hi x => ?_⟩
    have hx := minOne_le_supMetric_minOne ρ f (fi i : X → Y) x
    have hs := hN i hi
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn i)] at hs
    have hlt : minOneMetric ρ (f x) (fi i x) < min ε 1 := lt_of_le_of_lt hx hs
    rcases le_total (ρ (f x) (fi i x)) 1 with h | h
    · have heq : minOneMetric ρ (f x) (fi i x) = ρ (f x) (fi i x) := min_eq_right h
      have hmin1 : minOneMetric ρ (f x) (fi i x) < ε :=
        lt_of_lt_of_le hlt (min_le_left _ _)
      linarith
    · have heq : minOneMetric ρ (f x) (fi i x) = 1 := min_eq_left h
      have := min_le_right ε 1
      linarith

/-- Engelking 4.2.D.uniform-iff-rho1: the sup distance `ρ̂₁` with truncated metric `ρ₁ = min(1, ρ)` is a metric
on the set `Y^X = C(X, Y)` of continuous mappings. -/
theorem isMetric_supMetric_minOneMetric' {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y)) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := isMetric_minOneMetric hρ.1
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g hfg => ?_⟩
  · show supMetric (minOneMetric ρ) (f : X → Y) (f : X → Y) = 0
    apply le_antisymm
    · exact Real.iSup_le (fun x => (h1 (f x)).le) le_rfl
    · exact Real.iSup_nonneg (fun x => h2 _ _)
  · show 0 ≤ supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y)
    exact Real.iSup_nonneg (fun x => h2 _ _)
  · show supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) =
      supMetric (minOneMetric ρ) (g : X → Y) (f : X → Y)
    unfold supMetric
    exact iSup_congr fun x => h3 _ _
  · show supMetric (minOneMetric ρ) (f : X → Y) (k : X → Y) ≤
      supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) +
        supMetric (minOneMetric ρ) (g : X → Y) (k : X → Y)
    have hfg : ∀ x, minOneMetric ρ (f x) (k x) ≤
        supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) +
          supMetric (minOneMetric ρ) (g : X → Y) (k : X → Y) := fun x =>
      (h4 (f x) (g x) (k x)).trans
        (add_le_add (minOne_le_supMetric_minOne ρ (f : X → Y) (g : X → Y) x)
          (minOne_le_supMetric_minOne ρ (g : X → Y) (k : X → Y) x))
    exact Real.iSup_le hfg (add_nonneg (Real.iSup_nonneg (fun x => h2 _ _))
      (Real.iSup_nonneg (fun x => h2 _ _)))
  · have hfg' : supMetric (minOneMetric ρ) (f : X → Y) (g : X → Y) = 0 := hfg
    apply ContinuousMap.ext
    intro x
    have hle := minOne_le_supMetric_minOne ρ (f : X → Y) (g : X → Y) x
    rw [hfg'] at hle
    exact h5 _ _ (le_antisymm hle (h2 _ _))

/-- Engelking 4.2.D.uniform-iff-rho1: a sequence of continuous mappings `fi` converges to `f` in the metric
space `(Y^X, ρ̂₁)` (the topology `supTopology (minOneMetric ρ)`) exactly when the sup distances
`ρ̂₁(f, fi i)` tend to `0`. -/
theorem tendsto_supTopology_minOneMetric_iff_tendsto_supMetric {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ)
    (fi : ℕ → C(X, Y)) (f : C(X, Y)) :
    @Tendsto ℕ C(X, Y) fi atTop (@nhds C(X, Y) (supTopology (minOneMetric ρ)) f) ↔
      Tendsto (fun i => supMetric (minOneMetric ρ) (f : X → Y) (fi i : X → Y)) atTop (𝓝 0) := by
  have hM := isMetric_supMetric_minOneMetric' (X := X) (Y := Y) hρ
  let _ := hM.toMetricSpace
  have hT : supTopology (minOneMetric ρ) = hM.toMetricSpace.toUniformSpace.toTopologicalSpace :=
    (IsMetric.toMetricSpace_topology hM).symm
  have hd : ∀ i, dist (fi i) f = supMetric (minOneMetric ρ) (f : X → Y) (fi i : X → Y) := fun i => by
    rw [dist_comm]
    rfl
  rw [hT]
  refine (tendsto_iff_dist_tendsto_zero).trans ?_
  simp only [hd]

end Engelking

end I4_2_D_uniform_iff_rho1

section I4_3_1

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 4.1.6 (the river metric, used in 4.3.1). The metric on the plane `ℝ × ℝ`: two points on the same
vertical line are at the distance of their heights, and two points on different vertical lines are at the sum of
their distances to the horizontal axis plus the horizontal separation. Defined here because the glossary has no
entry for it; it has the same formula as `riverMetric` in `Engelking/Ch4/S4_1/I4_1_6.lean`. -/
noncomputable def riverMetric_4_3_1 : ℝ × ℝ → ℝ × ℝ → ℝ := fun z₁ z₂ =>
  if z₁.1 = z₂.1 then |z₁.2 - z₂.2| else |z₁.2| + |z₂.2| + |z₁.1 - z₂.1|

/-! ### Helpers

A "separated sequence" argument: if a pseudometric has infinitely many points pairwise at distance at least `1`,
no finite set is `(1/2)`-dense, hence the metric is not totally bounded. -/

private theorem not_isTotallyBounded_of_separated {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (f : ℕ → X) (hf : ∀ n m, n ≠ m → 1 ≤ ρ (f n) (f m)) : ¬ IsTotallyBoundedMetric ρ := by
  intro h
  obtain ⟨A, hA, hd⟩ := h (1 / 2) (by norm_num)
  have hg : ∀ n, ∃ a ∈ A, ρ (f n) a < 1 / 2 := fun n => hd (f n)
  choose g hgA hgρ using hg
  have : Finite A := hA.to_subtype
  obtain ⟨n, m, hne, heq⟩ := Finite.exists_ne_map_eq_of_infinite (fun n => (⟨g n, hgA n⟩ : A))
  have heq' : g n = g m := congrArg Subtype.val heq
  have h1 := hf n m hne
  have h2 := hρ.2.2.2 (f n) (g n) (f m)
  have h3 := hρ.2.2.1 (g n) (f m)
  have h5 : ρ (f m) (g n) < 1 / 2 := by rw [heq']; exact hgρ m
  have h6 := hgρ n
  linarith

/-- Helper: a subset of `ℝ` that is totally bounded in the usual sense gives a totally bounded restriction
of `|x - y|` (via the subtype, whose uniform structure is the restricted one). -/
private theorem isTotallyBounded_restrictMetric_real_of_totallyBounded {s : Set ℝ} (h : TotallyBounded s) :
    IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) s) := by
  refine isTotallyBoundedMetric_dist_iff.2 ?_
  exact (totallyBounded_image_iff isUniformEmbedding_subtypeVal.isUniformInducing).1
    (by rw [image_univ, Subtype.range_coe]; exact h)

/-- Engelking 4.3.1. The discrete metric space `(X, ρ)` of 4.1.4 is totally bounded only if `X` is finite. -/
theorem finite_of_isTotallyBounded_discreteMetric {X : Type u}
    (h : IsTotallyBoundedMetric (discreteMetric X)) : Finite X := by
  obtain ⟨A, hA, hd⟩ := h 1 one_pos
  have hsub : (univ : Set X) ⊆ A := by
    intro x _
    obtain ⟨x', hx', hlt⟩ := hd x
    have hx : x = x' := by
      by_contra hne
      have : discreteMetric X x x' = 1 := by simp [discreteMetric, hne]
      linarith
    rw [hx]
    exact hx'
  exact Set.finite_univ_iff.1 (hA.subset hsub)

/-- Engelking 4.3.1. If `X` is infinite, then in the discrete metric space `(X, ρ)` of 4.1.4 no finite subset
is `1`-dense. -/
theorem not_isEpsDense_one_discreteMetric_of_infinite {X : Type u} [Infinite X] :
    ∀ A : Set X, A.Finite → ¬ IsEpsDense (discreteMetric X) A 1 := by
  intro A hA hdense
  obtain ⟨x, hx⟩ := hA.infinite_compl.nonempty
  obtain ⟨x', hx', hlt⟩ := hdense x
  have hne : x ≠ x' := by
    intro h
    subst h
    exact hx hx'
  have : discreteMetric X x x' = 1 := by simp [discreteMetric, hne]
  linarith

/-- Engelking 4.3.1. The real line with its usual metric `|x - y|` is not totally bounded. -/
theorem not_isTotallyBounded_real : ¬ IsTotallyBoundedMetric (dist : ℝ → ℝ → ℝ) := by
  refine not_isTotallyBounded_of_separated (dist : ℝ → ℝ → ℝ) isMetric_dist.1 (fun n : ℕ => (n : ℝ)) ?_
  intro n m hne
  rw [Real.dist_eq]
  rcases lt_or_gt_of_ne hne with h | h
  · have h' : (n : ℝ) + 1 ≤ m := by exact_mod_cast Nat.succ_le_of_lt h
    exact le_abs.2 (Or.inr (by linarith))
  · have h' : (m : ℝ) + 1 ≤ n := by exact_mod_cast Nat.succ_le_of_lt h
    exact le_abs.2 (Or.inl (by linarith))

/-- Engelking 4.3.1. The hedgehog `J(𝔪)` of 4.1.5, with `S` of cardinality an infinite cardinal `𝔪`, is not
totally bounded. -/
theorem not_isTotallyBounded_hedgehogMetric {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) {S : Type u}
    (hS : Cardinal.mk S = m) : ¬ IsTotallyBoundedMetric (hedgehogMetric S) := by
  have hinf : Infinite S := Cardinal.infinite_iff.2 (hS ▸ hm)
  let s : ℕ → S := fun n => Infinite.natEmbedding S n
  refine not_isTotallyBounded_of_separated (hedgehogMetric S) (isMetric_hedgehogMetric S).1
    (fun n => hedgehogPoint (s n) 1) ?_
  intro n k hne
  have hs : s n ≠ s k := fun h => hne ((Infinite.natEmbedding S).injective h)
  show 1 ≤ hedgehogMetric S (Quotient.mk _ (s n, 1)) (Quotient.mk _ (s k, 1))
  rw [hedgehogMetric_mk, hedgehogDist_of_ne (a := (s n, 1)) (b := (s k, 1)) hs]
  simp

/-- Engelking 4.3.1. The plane `ℝ × ℝ` with the river metric of 4.1.6 is not totally bounded. -/
theorem not_isTotallyBounded_riverMetric_4_3_1 : ¬ IsTotallyBoundedMetric riverMetric_4_3_1 := by
  intro h
  obtain ⟨A, hA, hd⟩ := h 1 one_pos
  obtain ⟨t, ht⟩ := (hA.image Prod.fst).infinite_compl.nonempty
  obtain ⟨z, hz, hlt⟩ := hd (t, 1)
  have hne : t ≠ z.1 := fun h => ht ⟨z, hz, h.symm⟩
  simp [riverMetric_4_3_1, hne] at hlt
  linarith [abs_nonneg z.2, abs_nonneg (t - z.1)]

/-- Engelking 4.3.1. Hilbert space `H` with its metric of 4.1.7 is not totally bounded. -/
theorem not_isTotallyBounded_hilbertSpace : ¬ IsTotallyBoundedMetric (dist : HilbertSpace → HilbertSpace → ℝ) := by
  refine not_isTotallyBounded_of_separated (dist : HilbertSpace → HilbertSpace → ℝ) isMetric_dist.1
    (fun n : ℕ => lp.single (E := fun _ : ℕ => ℝ) 2 n 1) ?_
  intro n m hne
  rw [dist_eq_norm]
  have h := lp.norm_apply_le_norm (p := 2) two_ne_zero
    (lp.single (E := fun _ : ℕ => ℝ) 2 n 1 - lp.single (E := fun _ : ℕ => ℝ) 2 m 1) n
  have hc : (lp.single (E := fun _ : ℕ => ℝ) 2 n 1 - lp.single (E := fun _ : ℕ => ℝ) 2 m 1 : lp (fun _ : ℕ => ℝ) 2) n = 1 := by
    rw [lp.coeFn_sub, Pi.sub_apply, lp.single_apply_self, lp.single_apply_ne _ _ _ hne]
    norm_num
  rw [hc, norm_one] at h
  exact h

/-- Engelking 4.3.1. The Baire space `B(𝔪) = [D(𝔪)]^{ℵ₀}` of 4.2.D.baire-space, with the metric (6) of that
item, is not totally bounded. Here `D` has cardinality an infinite cardinal `𝔪`, and the space is `ℕ → D`. -/
theorem not_isTotallyBounded_baireSpace {D : Type u} {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hD : Cardinal.mk D = m) : ¬ IsTotallyBoundedMetric (bairePointMetric : (ℕ → D) → (ℕ → D) → ℝ) := by
  classical
  have hinf : Infinite D := Cardinal.infinite_iff.2 (hD ▸ hm)
  let d : ℕ ↪ D := Infinite.natEmbedding D
  refine not_isTotallyBounded_of_separated (bairePointMetric : (ℕ → D) → (ℕ → D) → ℝ)
    isMetric_bairePointMetric.1 (fun n : ℕ => fun _ : ℕ => d n) ?_
  intro n k hne
  have hex : ∃ i : ℕ, (fun _ : ℕ => d n) i ≠ (fun _ : ℕ => d k) i :=
    ⟨0, fun h => hne (d.injective h)⟩
  have h0 : (fun _ : ℕ => d n) 0 ≠ (fun _ : ℕ => d k) 0 := fun h => hne (d.injective h)
  show 1 ≤ bairePointMetric (fun _ : ℕ => d n) (fun _ : ℕ => d k)
  unfold bairePointMetric
  simp only [hex, ↓reduceDIte]
  have hfind : Nat.find hex = 0 := Nat.eq_zero_of_le_zero (Nat.find_min' hex h0)
  rw [hfind]
  norm_num

/-- Engelking 4.3.1. Every closed interval `[a, b]` of the real line, with the restriction of `|x - y|`, is
totally bounded. -/
theorem isTotallyBounded_restrictMetric_Icc {a b : ℝ} (hab : a ≤ b) :
    IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) (Set.Icc a b)) := by
  exact (fun _ : a ≤ b => isTotallyBounded_restrictMetric_real_of_totallyBounded (totallyBounded_Icc a b)) hab

/-- Engelking 4.3.1. Every open interval `(a, b)` of the real line, with the restriction of `|x - y|`, is
totally bounded. -/
theorem isTotallyBounded_restrictMetric_Ioo {a b : ℝ} (hab : a < b) :
    IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) (Set.Ioo a b)) := by
  exact (fun _ : a < b => isTotallyBounded_restrictMetric_real_of_totallyBounded
    ((totallyBounded_Icc a b).subset Set.Ioo_subset_Icc_self)) hab

/-- Engelking 4.3.1. The real line is homeomorphic to the open interval `(-1, 1)`. -/
theorem nonempty_homeomorph_real_Ioo_neg_one_one : Nonempty (ℝ ≃ₜ Set.Ioo (-1 : ℝ) 1) :=
  ⟨(orderIsoIooNegOneOne ℝ).toHomeomorph⟩

/-- Engelking 4.3.1. A space homeomorphic to a totally bounded space need not be totally bounded: the real line
is homeomorphic to the totally bounded interval `(-1, 1)`, but the real line itself is not totally bounded. -/
theorem homeomorph_totallyBounded_but_not_totallyBounded :
    Nonempty (ℝ ≃ₜ Set.Ioo (-1 : ℝ) 1) ∧
      IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) (Set.Ioo (-1 : ℝ) 1)) ∧
      ¬ IsTotallyBoundedMetric (dist : ℝ → ℝ → ℝ) :=
  ⟨nonempty_homeomorph_real_Ioo_neg_one_one, isTotallyBounded_restrictMetric_Ioo (by norm_num),
    not_isTotallyBounded_real⟩

/-- Engelking 4.3.1. The real line is metrizable by a totally bounded metric. -/
theorem isMetrizableByTotallyBounded_real : IsMetrizableByTotallyBounded ℝ := by
  let h : ℝ ≃ₜ Set.Ioo (-1 : ℝ) 1 := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let m : MetricSpace ℝ := MetricSpace.induced h h.injective inferInstance
  have htop : m.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace ℝ) := by
    show (UniformSpace.comap h _).toTopologicalSpace = _
    rw [UniformSpace.toTopologicalSpace_comap]
    exact h.isInducing.eq_induced.symm
  refine ⟨@dist ℝ m.toDist, ⟨@isMetric_dist ℝ m, ?_⟩, ?_⟩
  · exact (@metricTopology_dist ℝ m.toPseudoMetricSpace).trans htop
  · intro ε hε
    obtain ⟨B, hB, hd⟩ := isTotallyBounded_restrictMetric_Ioo (show (-1 : ℝ) < 1 by norm_num) ε hε
    refine ⟨h.symm '' B, hB.image _, fun x => ?_⟩
    obtain ⟨b, hbB, hlt⟩ := hd (h x)
    refine ⟨h.symm b, ⟨b, hbB, rfl⟩, ?_⟩
    show dist (h x) (h (h.symm b)) < ε
    rw [h.apply_symm_apply]
    exact hlt

/-- Engelking 4.3.1. A metric space isometric to a totally bounded metric space is totally bounded. -/
theorem isTotallyBoundedMetric_of_areIsometric {X Y : Type u} {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    (h : AreIsometric ρ σ) (hσ : IsTotallyBoundedMetric σ) : IsTotallyBoundedMetric ρ := by
  obtain ⟨f, hf, hiso⟩ := h
  intro ε hε
  obtain ⟨B, hB, hd⟩ := hσ ε hε
  refine ⟨f ⁻¹' B, hB.preimage hf.1.injOn, fun x => ?_⟩
  obtain ⟨b, hbB, hlt⟩ := hd (f x)
  obtain ⟨x', rfl⟩ := hf.2 b
  exact ⟨x', hbB, by rw [← hiso x x']; exact hlt⟩

/-- Engelking 4.3.1 (with Theorem 4.3.27): every metric on a compact space is totally bounded. -/
theorem isTotallyBoundedMetric_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) : IsTotallyBoundedMetric ρ := by
  intro ε hε
  have hopen : ∀ x : X, IsOpen (openBall ρ x ε) := by
    intro x
    have : @IsOpen X (metricTopology ρ) (openBall ρ x ε) := by
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hxy : ρ x y < ε := hy
      refine ⟨ε - ρ x y, sub_pos.2 hxy, fun z hz => ?_⟩
      show ρ x z < ε
      have := hρ.1.1.2.2.2 x y z
      linarith
    rw [hρ.2] at this
    exact this
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x : X => openBall ρ x ε) hopen
    (fun y _ => mem_iUnion.2 ⟨y, show ρ y y < ε by rw [hρ.1.1.1 y]; exact hε⟩)
  refine ⟨(t : Set X), t.finite_toSet, fun y => ?_⟩
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  refine ⟨i, hi, ?_⟩
  show ρ y i < ε
  rw [hρ.1.1.2.2.1 y i]
  exact hyi

end Engelking

end I4_3_1

section I4_3_10

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: in a metric space, Engelking's diameter (with the metric `dist`) is Mathlib's
extended diameter. -/
private theorem diam_dist_eq_ediam {X : Type u} [MetricSpace X] (A : Set X) :
    diam (dist : X → X → ℝ) A = Metric.ediam A := by
  simp only [diam, Metric.ediam, edist_dist]

/-- Auxiliary: the statement for a Mathlib metric space, with Mathlib's extended diameter. -/
private theorem core_metric {X : Type u} [MetricSpace X] :
    CompleteSpace X ↔
      ∀ (S : Type v) (F : S → Set X), (∀ s, IsClosed (F s)) → FiniteIntersectionProperty F →
        (∀ ε : ℝ, 0 < ε → ∃ s, Metric.ediam (F s) < ENNReal.ofReal ε) → (⋂ s, F s).Nonempty := by
  classical
  constructor
  · intro hc S F hcl hfip hsmall
    unfold FiniteIntersectionProperty at hfip
    obtain ⟨hne, hT⟩ := hfip
    choose σ hσ using fun j : ℕ => hsmall (1 / ((j : ℝ) + 1)) (by positivity)
    have hbd : ∀ n, Bornology.IsBounded (F (σ n)) := fun n =>
      Metric.isBounded_iff_ediam_ne_top.2 (ne_top_of_lt (hσ n))
    have hdiam : ∀ n, Metric.diam (F (σ n)) ≤ 1 / ((n : ℝ) + 1) := by
      intro n
      unfold Metric.diam
      exact ENNReal.toReal_le_of_le_ofReal (by positivity) (hσ n).le
    have htend : Filter.Tendsto (fun n => Metric.diam (F (σ n))) Filter.atTop (𝓝 0) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        tendsto_one_div_add_atTop_nhds_zero_nat (fun n => Metric.diam_nonneg) hdiam
    have hfin : ∀ s₀ : S, ∀ N : ℕ, (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ N), F (σ j)).Nonempty := by
      intro s₀ N
      refine (hT (insert s₀ ((Finset.range (N + 1)).image σ)) (Finset.insert_nonempty _ _)).mono ?_
      intro x hx
      refine ⟨mem_iInter₂.1 hx s₀ (Finset.mem_insert_self _ _), mem_iInter₂.2 fun j hj =>
        mem_iInter₂.1 hx (σ j) (Finset.mem_insert_of_mem
          (Finset.mem_image_of_mem σ (Finset.mem_range.2 (Nat.lt_succ_of_le hj))))⟩
    have hmain : ∀ s₀ : S, (F s₀ ∩ ⋂ j, F (σ j)).Nonempty := by
      intro s₀
      have hsub : ∀ n, (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)) ⊆ F (σ n) :=
        fun n x hx => mem_iInter₂.1 hx.2 n le_rfl
      have hcl' : ∀ n, IsClosed (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)) := fun n =>
        (hcl s₀).inter (isClosed_iInter fun j => isClosed_iInter fun _ => hcl _)
      have hbb : ∀ n, Bornology.IsBounded (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)) := fun n =>
        (hbd n).subset (hsub n)
      have hnonempty : ∀ N : ℕ, (⋂ n ≤ N, F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j)).Nonempty := fun N =>
        (hfin s₀ N).mono fun x (hx : x ∈ F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ N), F (σ j)) =>
          mem_iInter₂.2 fun n (hn : n ≤ N) =>
            ⟨hx.1, mem_iInter₂.2 fun j (hj : j ≤ n) => mem_iInter₂.1 hx.2 j (le_trans hj hn)⟩
      have htend' : Filter.Tendsto
          (fun n => Metric.diam (F s₀ ∩ ⋂ j, ⋂ (_ : j ≤ n), F (σ j))) Filter.atTop (𝓝 0) :=
        tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds htend
          (fun n => Metric.diam_nonneg) (fun n => Metric.diam_mono (hsub n) (hbd n))
      obtain ⟨y, hy⟩ := Metric.nonempty_iInter_of_nonempty_biInter hcl' hbb hnonempty htend'
      refine ⟨y, (mem_iInter.1 hy 0).1, mem_iInter.2 fun j => ?_⟩
      exact mem_iInter₂.1 (mem_iInter.1 hy j).2 j le_rfl
    obtain ⟨s₁⟩ := hne
    obtain ⟨y, hy⟩ := hmain s₁
    refine ⟨y, mem_iInter.2 fun s => ?_⟩
    obtain ⟨z, hzs, hz⟩ := hmain s
    have hdist : dist y z ≤ 0 :=
      ge_of_tendsto htend (Filter.Eventually.of_forall fun n =>
        Metric.dist_le_diam_of_mem (hbd n) (mem_iInter.1 hy.2 n) (mem_iInter.1 hz n))
    rw [dist_le_zero.1 hdist]
    exact hzs
  · intro h
    apply Metric.complete_of_cauchySeq_tendsto
    intro u hu
    have hfip : FiniteIntersectionProperty (fun n : ULift.{v} ℕ => closure (u '' Set.Ici n.down)) := by
      refine ⟨⟨ULift.up 0⟩, fun T _ => ⟨u (T.sup (fun n : ULift.{v} ℕ => n.down)), mem_iInter₂.2 fun s hs =>
        subset_closure ⟨T.sup (fun n : ULift.{v} ℕ => n.down),
          Set.mem_Ici.2 (Finset.le_sup (f := fun n : ULift.{v} ℕ => n.down) hs), rfl⟩⟩⟩
    have hsmall : ∀ ε : ℝ, 0 < ε → ∃ s : ULift.{v} ℕ,
        Metric.ediam (closure (u '' Set.Ici s.down)) < ENNReal.ofReal ε := by
      intro ε hε
      obtain ⟨N, hN⟩ := Metric.cauchySeq_iff'.1 hu (ε / 4) (by positivity)
      refine ⟨ULift.up N, ?_⟩
      rw [Metric.ediam_closure]
      have hb : Metric.ediam (u '' Set.Ici N) ≤ ENNReal.ofReal (ε / 2) := by
        apply Metric.ediam_le_of_forall_dist_le
        rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
        have hi' : N ≤ i := hi
        have hj' : N ≤ j := hj
        have h1 := hN i hi'
        have h2 := hN j hj'
        have h3 := dist_triangle_right (u i) (u j) (u N)
        linarith
      exact lt_of_le_of_lt hb ((ENNReal.ofReal_lt_ofReal_iff (by positivity)).2 (by linarith))
    obtain ⟨x, hx⟩ := h (ULift.{v} ℕ) (fun n : ULift.{v} ℕ => closure (u '' Set.Ici n.down))
      (fun _ => isClosed_closure) hfip hsmall
    refine ⟨x, ?_⟩
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨M, hM⟩ := Metric.cauchySeq_iff'.1 hu (ε / 3) (by positivity)
    obtain ⟨_, ⟨k, hk, rfl⟩, hxk⟩ :=
      Metric.mem_closure_iff.1 (mem_iInter.1 hx ⟨M⟩) (ε / 3) (by positivity)
    refine ⟨M, fun n hn => ?_⟩
    have hk' : M ≤ k := hk
    have h1 := hM n hn
    have h2 := hM k hk'
    have h3 := dist_triangle (u n) (u M) x
    have h4 := dist_triangle (u M) (u k) x
    rw [dist_comm x (u k)] at hxk
    rw [dist_comm (u M) (u k)] at h4
    linarith

/-- Engelking 4.3.10. A metric space `(X, ρ)` is complete if and only if every indexed family of
closed sets with the finite intersection property, which for every `ε > 0` contains a member of
diameter less than `ε`, has non-empty intersection. Closedness is taken in the topology `metricTopology ρ`. -/
theorem isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam {X : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    IsCompleteMetric ρ ↔
      ∀ (S : Type v) (F : S → Set X),
        (∀ s, @IsClosed X (metricTopology ρ) (F s)) →
        FiniteIntersectionProperty F →
        (∀ ε : ℝ, 0 < ε → ∃ s, diam ρ (F s) < ENNReal.ofReal ε) →
        (⋂ s, F s).Nonempty := by
  let m : MetricSpace X := hρ.toMetricSpace
  have hτ : m.toUniformSpace.toTopologicalSpace = metricTopology ρ :=
    IsMetric.toMetricSpace_topology hρ
  have hc : IsCompleteMetric ρ ↔ CompleteSpace X := isCompleteMetric_dist_iff
  have hd : ∀ A : Set X, diam ρ A = Metric.ediam A := fun A => diam_dist_eq_ediam A
  rw [hc, ← hτ]
  simp only [hd]
  exact core_metric

end Engelking

end I4_3_10

section I4_3_11

open Set Topology
open Filter
namespace Engelking

universe u

/-- Engelking 4.3.11. If a metric `ρ` on `X` is complete, then for every closed subset `M` of `X`
the restricted metric on `M` is complete. -/
theorem isCompleteMetric_restrictMetric_of_isClosed {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (hcomp : IsCompleteMetric ρ) (M : Set X)
    (hM : @IsClosed X (metricTopology ρ) M) :
    IsCompleteMetric (restrictMetric ρ M) := by
  have _hρ_used := hρ
  intro s hs
  -- The sequence `s` is Cauchy in the ambient metric as well, so it converges in `X`.
  have hcs : IsCauchySeqMetric ρ (fun i => (s i : X)) := by
    intro ε hε
    obtain ⟨k, hk⟩ := hs ε hε
    exact ⟨k, fun i hi => hk i hi⟩
  obtain ⟨p, hp⟩ := hcomp (fun i => (s i : X)) hcs
  have hp' : Tendsto (fun i => ρ p (s i : X)) atTop (𝓝 0) := hp
  -- The limit lies in `M`, because `M` is closed.
  have hpM : p ∈ M := by
    by_contra hpn
    have hopen := isOpen_metricTopology_iff.mp hM.isOpen_compl
    obtain ⟨r, hr, hball⟩ := hopen p hpn
    have hev : ∀ᶠ i in atTop, ρ p (s i : X) < r := hp'.eventually (gt_mem_nhds hr)
    obtain ⟨i, hi⟩ := hev.exists
    exact hball (s i) hi (s i).2
  refine ⟨⟨p, hpM⟩, ?_⟩
  exact hp'

/-- Engelking 4.3.11. For an arbitrary metric `ρ` on `X`, if a subset `M` is complete in the
restricted metric, then `M` is closed in the topology induced by `ρ`. -/
theorem isClosed_of_isCompleteMetric_restrictMetric {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (M : Set X) (hM : IsCompleteMetric (restrictMetric ρ M)) :
    @IsClosed X (metricTopology ρ) M := by
  obtain ⟨⟨hrefl, hnonneg, hsymm, htri⟩, hzero⟩ := hρ
  -- We show the complement is open: a point outside `M` that is a limit of points of `M`
  -- would give a Cauchy sequence in `M`, whose limit in `M` must equal that point.
  have hopen : @IsOpen X (metricTopology ρ) Mᶜ := by
    rw [isOpen_metricTopology_iff]
    intro x hx
    by_contra hcon
    have hsel : ∀ n : ℕ, ∃ y, ρ x y < 1 / ((n : ℝ) + 1) ∧ y ∈ M := by
      intro n
      by_contra h'
      apply hcon
      exact ⟨1 / ((n : ℝ) + 1), by positivity, fun y hy hyM => h' ⟨y, hy, hyM⟩⟩
    choose y hy using hsel
    let s : ℕ → M := fun n => ⟨y n, (hy n).2⟩
    have hcauchy : IsCauchySeqMetric (restrictMetric ρ M) s := by
      intro ε hε
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
      refine ⟨k, fun i hi => ?_⟩
      have hik : 1 / ((i : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) := by
        apply one_div_le_one_div_of_le
        · positivity
        · have : (k : ℝ) ≤ i := by exact_mod_cast hi
          linarith
      have h1 := (hy i).1
      have h2 := (hy k).1
      have h3 := htri (y i) x (y k)
      rw [hsymm (y i) x] at h3
      show ρ (y i) (y k) ≤ ε
      linarith
    obtain ⟨p, hp⟩ := hM s hcauchy
    have hp' : Tendsto (fun i => ρ (p : X) (y i)) atTop (𝓝 0) := hp
    have hkey : ∀ ε : ℝ, 0 < ε → ρ x p < ε := by
      intro ε hε
      have hA : ∀ᶠ i in atTop, ρ (p : X) (y i) < ε / 2 :=
        hp'.eventually (gt_mem_nhds (half_pos hε))
      have hB : ∀ᶠ i : ℕ in atTop, 1 / ((i : ℝ) + 1) < ε / 2 :=
        tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos hε))
      obtain ⟨i, hi1, hi2⟩ := (hA.and hB).exists
      have h1 := (hy i).1
      have h3 := htri x (y i) (p : X)
      rw [hsymm (y i) (p : X)] at h3
      linarith
    have hx0 : ρ x p = 0 := by
      by_contra hne
      have hpos : 0 < ρ x p := lt_of_le_of_ne (hnonneg x p) (Ne.symm hne)
      exact lt_irrefl _ (hkey _ hpos)
    have hxp : x = (p : X) := hzero x p hx0
    have hxM : x ∈ M := by
      rw [hxp]
      exact p.2
    exact hx hxM
  exact (@isOpen_compl_iff X M (metricTopology ρ)).mp hopen

end Engelking

end I4_3_11

section I4_3_14

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.14. Every metric space `(X, ρ)` is isometric to a subspace of some complete metric space:
there is a complete metric `σ` on a set `Z` and an isometry of `(X, ρ)` into `(Z, σ)`, whose image is then a
subspace of `(Z, σ)` isometric to `(X, ρ)`. -/
theorem exists_complete_metric_isometric_embedding {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    ∃ (Z : Type u) (σ : Z → Z → ℝ), IsMetric σ ∧ IsCompleteMetric σ ∧
      ∃ f : X → Z, IsIsometryWrt ρ σ f := by
  -- Give `X` the topology of the metric space `(X, ρ)`, i.e. the Mathlib metric space with `dist = ρ`.
  let _ : MetricSpace X := hρ.toMetricSpace
  -- The book's space `(Y, σ)` of bounded continuous real functions on `X` with the sup metric.
  -- Its completeness is the book's 4.3.13 specialised to `Y = ℝ`; Mathlib provides it directly
  -- (4.3.13 needs `Y` in the same universe as `X`, which `ℝ` is not).
  refine ⟨BoundedContinuousFunction X ℝ, dist,isMetric_dist, isCompleteMetric_dist_iff.2 inferInstance, ?_⟩
  rcases isEmpty_or_nonempty X with hE | ⟨⟨a⟩⟩
  · exact ⟨fun x => isEmptyElim x, fun x => isEmptyElim x⟩
  have hR : ∀ y : X, Continuous (fun z : X => ρ z y) := fun y => continuous_id.dist continuous_const
  -- The function `f_x(z) = ρ(z, x) - ρ(z, a)`, which is bounded by `ρ(a, x)` in absolute value.
  have hb : ∀ x z : X, |ρ z x - ρ z a| ≤ ρ a x := by
    intro x z
    rw [abs_le]
    constructor
    · linarith [hρ.1.2.2.2 z x a, hρ.1.2.2.1 x a]
    · linarith [hρ.1.2.2.2 z a x]
  let F : X → BoundedContinuousFunction X ℝ := fun x =>
    BoundedContinuousFunction.mkOfBound ⟨fun z => ρ z x - ρ z a, (hR x).sub (hR a)⟩ (2 * ρ a x)
      (fun z w => by
        show dist (ρ z x - ρ z a) (ρ w x - ρ w a) ≤ 2 * ρ a x
        rw [Real.dist_eq]
        have h1 := abs_le.1 (hb x z)
        have h2 := abs_le.1 (hb x w)
        rw [abs_le]
        constructor <;> linarith [h1.1, h1.2, h2.1, h2.2])
  refine ⟨F, fun x y => ?_⟩
  -- Pointwise distances of `f_x` and `f_y` are at most `ρ(x, y)` by the triangle inequality.
  have hterm : ∀ z : X, dist (F x z) (F y z) ≤ ρ x y := by
    intro z
    show dist (ρ z x - ρ z a) (ρ z y - ρ z a) ≤ ρ x y
    rw [Real.dist_eq, abs_le]
    constructor
    · linarith [hρ.1.2.2.2 z x y, hρ.1.2.2.2 z y x, hρ.1.2.2.1 y x]
    · linarith [hρ.1.2.2.2 z y x, hρ.1.2.2.2 z x y, hρ.1.2.2.1 y x]
  -- At the point `y` the distance is exactly `ρ(x, y)`.
  have hdiag : dist (F x y) (F y y) = ρ x y := by
    show dist (ρ y x - ρ y a) (ρ y y - ρ y a) = ρ x y
    have e : (ρ y x - ρ y a) - (0 - ρ y a) = ρ y x := by ring
    rw [Real.dist_eq, hρ.1.1 y, e, abs_of_nonneg (hρ.1.2.1 y x), hρ.1.2.2.1 y x]
  apply le_antisymm
  · exact (BoundedContinuousFunction.dist_le (hρ.1.2.1 x y)).2 hterm
  · calc ρ x y = dist (F x y) (F y y) := hdiag.symm
      _ ≤ dist (F x) (F y) := BoundedContinuousFunction.dist_coe_le_dist y

end Engelking

end I4_3_14

section I4_3_15

open Set Topology

namespace Engelking

universe u

/-- A metrizable space carries a metric whose topology is the given one. -/
private theorem exists_metric_topology_eq {X : Type u} [t : TopologicalSpace X] (h : IsMetrizable X) :
    ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t := by
  obtain ⟨ρ, hρ, hτ⟩ := h
  exact ⟨hρ.toMetricSpace, (IsMetric.toMetricSpace_topology hρ).trans hτ⟩

/-- Engelking 4.3.15. Every metrizable space is embeddable in a completely metrizable space: for a
metrizable space `X` there is a completely metrizable space `Y` and a homeomorphic embedding of `X`
into `Y`. -/
theorem exists_completelyMetrizable_of_isMetrizable (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), TopologicalSpace.IsCompletelyMetrizableSpace Y ∧ IsEmbeddableIn X Y := by
  -- Take the metric compatible with the topology and pass to its completion: the completion of
  -- a metric space is complete and contains the original space as an isometric dense subspace.
  obtain ⟨m, rfl⟩ := exists_metric_topology_eq hX
  refine ⟨UniformSpace.Completion X, inferInstance, ⟨⟨inferInstance, rfl, inferInstance⟩⟩, ?_⟩
  exact ⟨(↑), (UniformSpace.Completion.isUniformEmbedding_coe X).isEmbedding⟩

end Engelking

end I4_3_15

section I4_3_16

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a set is open in a metric-induced topology iff it is a union of balls in the metric. -/
private theorem isOpen_iff_of_isMetricOn_I4_3_16 {Y : Type u} [TopologicalSpace Y] {σ : Y → Y → ℝ}
    (hσ : IsMetricOn σ) (U : Set Y) :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, σ x y < r → y ∈ U := by
  have h := isOpen_metricTopology_iff (ρ := σ) (U := U)
  rw [hσ.2] at h
  exact h

/-- Auxiliary: open balls are open. -/
private theorem isOpen_ball_of_isMetricOn_I4_3_16 {Y : Type u} [TopologicalSpace Y] {σ : Y → Y → ℝ}
    (hσ : IsMetricOn σ) (y : Y) (r : ℝ) : IsOpen {s : Y | σ y s < r} := by
  rw [isOpen_iff_of_isMetricOn_I4_3_16 hσ]
  intro s hs
  have hs' : σ y s < r := hs
  refine ⟨r - σ y s, by linarith, fun t ht => ?_⟩
  have htri := hσ.1.1.2.2.2 y s t
  show σ y t < r
  linarith

/-- Auxiliary: a real number bounded by `b + e` for all small `e > 0` is bounded by `b`. -/
private theorem le_of_small {a b : ℝ} (h : ∀ e : ℝ, 0 < e → a ≤ b + e) : a ≤ b := by
  by_contra hc
  rw [not_le] at hc
  have := h ((a - b) / 2) (by linarith)
  linarith

/-- Auxiliary: if all pairs in `S` are within `c`, so are all pairs in the closure of `S`. -/
private theorem closure_pair_le {Y : Type u} [TopologicalSpace Y] {σ : Y → Y → ℝ}
    (hσ : IsMetricOn σ) {S : Set Y} {c : ℝ} (hS : ∀ z ∈ S, ∀ z' ∈ S, σ z z' ≤ c)
    {y y' : Y} (hy : y ∈ closure S) (hy' : y' ∈ closure S) : σ y y' ≤ c := by
  have htri := hσ.1.1.2.2.2
  have hsymm := hσ.1.1.2.2.1
  have hrefl := hσ.1.1.1
  have hnear : ∀ v ∈ closure S, ∀ r : ℝ, 0 < r → ∃ s ∈ S, σ v s < r := by
    intro v hv r hr
    have hmem : v ∈ {s : Y | σ v s < r} := by
      show σ v v < r
      rw [hrefl]
      exact hr
    obtain ⟨s, hso, hsS⟩ := mem_closure_iff.1 hv _ (isOpen_ball_of_isMetricOn_I4_3_16 hσ v r) hmem
    exact ⟨s, hsS, hso⟩
  apply le_of_small
  intro e he
  obtain ⟨s, hsS, hs⟩ := hnear y hy (e / 2) (by linarith)
  obtain ⟨s', hs'S, hs'⟩ := hnear y' hy' (e / 2) (by linarith)
  have h1 := hS s hsS s' hs'S
  have h2 := htri y s y'
  have h3 := htri s s' y'
  have h4 := hsymm s' y'
  linarith

/-- Auxiliary: a set whose pairwise distances are at most `c` has diameter at most `ofReal c`. -/
private theorem diam_le_of_pairwise_le {Y : Type u} {σ : Y → Y → ℝ} {S : Set Y} {c : ℝ}
    (hS : ∀ z ∈ S, ∀ z' ∈ S, σ z z' ≤ c) : diam σ S ≤ ENNReal.ofReal c := by
  unfold diam
  exact iSup₂_le fun z hz => iSup₂_le fun z' hz' => ENNReal.ofReal_le_ofReal (hS z hz z' hz')

/-- Auxiliary: each distance inside `S` is bounded by the diameter of `S`. -/
private theorem ofReal_le_diam {Y : Type u} {σ : Y → Y → ℝ} {S : Set Y} {z z' : Y}
    (hz : z ∈ S) (hz' : z' ∈ S) : ENNReal.ofReal (σ z z') ≤ diam σ S := by
  unfold diam
  exact le_iSup₂_of_le z hz (le_iSup₂_of_le z' hz' le_rfl)

/-- Auxiliary: a diameter strictly below `ofReal c` (with `c > 0`) bounds all pairwise distances by `c`. -/
private theorem pairwise_le_of_diam_lt {Y : Type u} {σ : Y → Y → ℝ} {S : Set Y} {c : ℝ}
    (hc : 0 < c) (h : diam σ S < ENNReal.ofReal c) : ∀ z ∈ S, ∀ z' ∈ S, σ z z' ≤ c :=
  fun _ hz _ hz' =>
    ((ENNReal.ofReal_lt_ofReal_iff hc).1 (lt_of_le_of_lt (ofReal_le_diam hz hz') h)).le

/-- Engelking 4.3.16 (presupposed by the statement and its proof). For a continuous mapping `f` of a
subset `A` of a topological space `X` into a metric space `(Y, σ)`, every point of `A` has oscillation
zero, so `A` lies in the set of points of zero oscillation of `f`. -/
theorem subset_oscillationZeroSet_of_continuous {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] (σ : Y → Y → ℝ) (hσ : IsMetricOn σ)
    (A : Set X) (f : A → Y) (hf : Continuous f) :
    A ⊆ oscillationZeroSet σ A f := by
  intro x hx
  show OscillationZeroAt σ A f x
  intro ε hε
  have hpre : IsOpen (f ⁻¹' {s : Y | σ (f ⟨x, hx⟩) s < ε / 3}) :=
    hf.isOpen_preimage _ (isOpen_ball_of_isMetricOn_I4_3_16 hσ _ _)
  obtain ⟨V, hV, hVpre⟩ := isOpen_induced_iff.1 hpre
  have hall : ∀ q : A, (q : X) ∈ V → σ (f ⟨x, hx⟩) (f q) < ε / 3 := by
    intro q hq
    have hq' : q ∈ Subtype.val ⁻¹' V := hq
    rw [hVpre] at hq'
    exact hq'
  refine ⟨V, hV, ?_, ?_⟩
  · have hmem : (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' V := by
      rw [hVpre]
      show σ (f ⟨x, hx⟩) (f ⟨x, hx⟩) < ε / 3
      rw [hσ.1.1.1]
      linarith
    exact hmem
  · have hbound : ∀ z ∈ f '' {p : A | (p : X) ∈ V}, ∀ z' ∈ f '' {p : A | (p : X) ∈ V},
        σ z z' ≤ 2 * (ε / 3) := by
      rintro _ ⟨q, hq, rfl⟩ _ ⟨q', hq', rfl⟩
      have h1 := hall q hq
      have h2 := hall q' hq'
      have h3 := hσ.1.1.2.2.2 (f q) (f ⟨x, hx⟩) (f q')
      have h4 := hσ.1.1.2.2.1 (f q) (f ⟨x, hx⟩)
      linarith
    have hc := diam_le_of_pairwise_le hbound
    exact lt_of_le_of_lt hc ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))

/-- Engelking 4.3.16. Let `X` be a topological space, `(Y, σ)` a complete metric space, and `A` a dense
subset of `X`. Every continuous mapping `f : A → Y` extends to a continuous mapping `F` defined on the set
of points of `X` at which the oscillation of `f` is zero. -/
theorem exists_continuous_extension_on_oscillationZeroSet {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] (σ : Y → Y → ℝ) (hσ : IsMetricOn σ)
    (hcomplete : IsCompleteMetric σ)
    (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    ∃ F : oscillationZeroSet σ A f → Y, Continuous F ∧
      ∀ (a : A) (h : (a : X) ∈ oscillationZeroSet σ A f), F ⟨a, h⟩ = f a := by
  -- Continuity of `f` is not needed for the extension argument itself.
  have _ := hf
  -- Step 1: each point of the zero-oscillation set lies in the intersection of the closures.
  have key : ∀ x : oscillationZeroSet σ A f, ∃ y : Y, ∀ U : Set X, IsOpen U → (x : X) ∈ U →
      y ∈ closure (f '' {a : A | (a : X) ∈ U}) := by
    rintro ⟨x, hx⟩
    have hx' : OscillationZeroAt σ A f x := hx
    have hclosed : ∀ U : {U : Set X // IsOpen U ∧ x ∈ U},
        @IsClosed Y (metricTopology σ) (closure (f '' {a : A | (a : X) ∈ U.1})) := by
      intro U
      rw [hσ.2]
      exact isClosed_closure
    have hfip : FiniteIntersectionProperty
        (fun U : {U : Set X // IsOpen U ∧ x ∈ U} => closure (f '' {a : A | (a : X) ∈ U.1})) := by
      unfold FiniteIntersectionProperty
      refine ⟨⟨⟨univ, isOpen_univ, mem_univ x⟩⟩, ?_⟩
      intro T _
      have hUo : IsOpen (⋂ s ∈ T, s.1) :=
        isOpen_biInter_finset (f := fun s : {U : Set X // IsOpen U ∧ x ∈ U} => s.1)
          fun s _ => s.2.1
      have hxU : x ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
      obtain ⟨a, haU, haA⟩ := hA.inter_open_nonempty _ hUo ⟨x, hxU⟩
      refine ⟨f ⟨a, haA⟩, mem_iInter₂.2 fun s hs => subset_closure ⟨⟨a, haA⟩, ?_, rfl⟩⟩
      exact mem_iInter₂.1 haU s hs
    have hsmall : ∀ ε : ℝ, 0 < ε → ∃ s : {U : Set X // IsOpen U ∧ x ∈ U},
        diam σ (closure (f '' {a : A | (a : X) ∈ s.1})) < ENNReal.ofReal ε := by
      intro ε hε
      obtain ⟨U, hUo, hxU, hd⟩ := hx' (ε / 2) (by linarith)
      refine ⟨⟨U, hUo, hxU⟩, ?_⟩
      have hS := pairwise_le_of_diam_lt (by linarith : (0 : ℝ) < ε / 2) hd
      have hc : diam σ (closure (f '' {a : A | (a : X) ∈ U})) ≤ ENNReal.ofReal (ε / 2) :=
        diam_le_of_pairwise_le (fun y hy y' hy' => closure_pair_le hσ hS hy hy')
      exact lt_of_le_of_lt hc ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))
    obtain ⟨y, hy⟩ := (isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam σ hσ.1).1 hcomplete
      {U : Set X // IsOpen U ∧ x ∈ U}
      (fun U => closure (f '' {a : A | (a : X) ∈ U.1})) hclosed hfip hsmall
    exact ⟨y, fun U hU hxU => Set.mem_iInter.1 hy ⟨U, hU, hxU⟩⟩
  choose F hF using key
  refine ⟨F, ?_, ?_⟩
  · -- Step 2: continuity of the extension at each point.
    refine continuous_iff_continuousAt.2 fun p => tendsto_nhds.2 fun V hVo hFp => ?_
    obtain ⟨r, hr, hball⟩ := (isOpen_iff_of_isMetricOn_I4_3_16 hσ V).1 hVo (F p) hFp
    have hpX : OscillationZeroAt σ A f p.1 := p.2
    obtain ⟨U, hUo, hpU, hd⟩ := hpX (r / 2) (by linarith)
    have hS := pairwise_le_of_diam_lt (by linarith : (0 : ℝ) < r / 2) hd
    have hUB : IsOpen (Subtype.val ⁻¹' U : Set (oscillationZeroSet σ A f)) :=
      hUo.preimage continuous_subtypeVal
    filter_upwards [hUB.mem_nhds hpU] with q hq
    apply hball
    have h1 := closure_pair_le hσ hS (hF p U hUo hpU) (hF q U hUo hq)
    linarith
  · -- Step 3: the extension agrees with `f` on `A`.
    intro a h
    have hx' : OscillationZeroAt σ A f a := h
    have h0 : σ (F ⟨a, h⟩) (f a) ≤ 0 := by
      apply le_of_small
      intro e he
      obtain ⟨U, hUo, haU, hd⟩ := hx' (e / 2) (by linarith)
      have hS := pairwise_le_of_diam_lt (by linarith : (0 : ℝ) < e / 2) hd
      have hfa : f a ∈ closure (f '' {p : A | (p : X) ∈ U}) := subset_closure ⟨a, haU, rfl⟩
      have h1 := closure_pair_le hσ hS (hF ⟨a, h⟩ U hUo haU) hfa
      linarith
    exact hσ.1.2 _ _ (le_antisymm h0 (hσ.1.1.2.1 _ _))

end Engelking

end I4_3_16

section I4_3_17

open Set Topology
namespace Engelking

universe u

/-- Helper (Mathlib language): a uniformly continuous map from a dense subset of a pseudometric space into a
complete metric space extends to a uniformly continuous map on the whole space. This is the book's
argument with the oscillation step replaced by Mathlib's extension along a dense subset. -/
private theorem exists_dist_extension_aux {X Y : Type u} [PseudoMetricSpace X] [MetricSpace Y]
    [CompleteSpace Y] (A : Set X) (hA : Dense A) (f : A → Y)
    (hf : ∀ ε > 0, ∃ δ > 0, ∀ x x' : A, dist x x' < δ → dist (f x) (f x') < ε) :
    ∃ F : X → Y, (∀ ε > 0, ∃ δ > 0, ∀ x x' : X, dist x x' < δ → dist (F x) (F x') < ε) ∧
      ∀ a : A, F a = f a := by
  have hf' : UniformContinuous f := Metric.uniformContinuous_iff.2 hf
  exact ⟨hA.extend f, Metric.uniformContinuous_iff.1 (hA.uniformContinuous_extend hf'),
    fun a => hA.extend_of_ind hf' a⟩

/-- Engelking 4.3.17. Let `(X, ρ)` be a metric space and `(Y, σ)` a complete metric space. If `A` is a dense
subset of `X` and `f : A → Y` is uniformly continuous with respect to the restriction `ρ_A` of `ρ` to `A` and
to `σ`, then `f` extends to a map `F : X → Y` which is uniformly continuous with respect to `ρ` and `σ`. -/
theorem exists_uniformlyContinuous_extension_of_dense {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) (hσ : IsMetricOn σ) (hc : IsCompleteMetric σ)
    {A : Set X} (hA : Dense A) (f : A → Y)
    (hf : UniformlyContinuousWrt (restrictMetric ρ A) σ f) :
    ∃ F : X → Y, UniformlyContinuousWrt ρ σ F ∧ ∀ a : A, F (a : X) = f a := by
  -- Bridge to Mathlib: the metric `ρ` gives a Mathlib pseudometric whose topology is the given one,
  -- and `σ` gives a complete Mathlib metric on `Y`. The extension itself is done in `aux` below.
  have htop : hρ.1.toMetricSpace.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    (IsMetric.toMetricSpace_topology hρ.1).trans hρ.2
  have hA' : @Dense X hρ.1.toMetricSpace.toUniformSpace.toTopologicalSpace A := by
    rw [htop]
    exact hA
  have hcY : @CompleteSpace Y hσ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace :=
    (@isCompleteMetric_dist_iff Y hσ.1.toMetricSpace.toPseudoMetricSpace).1 hc
  obtain ⟨F, hF1, hF2⟩ := @exists_dist_extension_aux X Y hρ.1.toMetricSpace.toPseudoMetricSpace
    hσ.1.toMetricSpace hcY A hA' f hf
  exact ⟨F, hF1, hF2⟩

end Engelking

end I4_3_17
