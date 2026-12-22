/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Metric stars and compressions of almost discrete metrizable spaces

The metric star over a set `D` has a vertex and, for each `n`, a level of isolated points indexed
by `D` at distance `1 / (n + 1)` from the vertex. It is metrizable and almost discrete. If `D` is
infinite, it has the cardinality of `D`, and if `D` is uncountable, the vertex has no countable
neighbourhood.

## Main statements

* `separableCompression_of_almostDiscrete`: a metrizable almost discrete space with at most `𝔠`
  points has a coarser separable metrizable topology.
* `exists_closed_discrete_of_almostDiscrete`: a metrizable almost discrete space with `𝔠` points
  has a closed discrete subset with `𝔠` points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

private theorem induced_of_injective {X : Type*} {Z : Type*} [TopologicalSpace Z]
    [MetrizableSpace Z] [SecondCountableTopology Z] {f : X → Z} (hf : Function.Injective f) :
    @MetrizableSpace X (.induced f inferInstance) ∧
      @SeparableSpace X (.induced f inferInstance) := by
  let : TopologicalSpace X := .induced f inferInstance
  have he : IsEmbedding f := ⟨⟨rfl⟩, hf⟩
  have := he.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

/-- A metrizable almost discrete space with at most `𝔠` points has a coarser separable metrizable
topology. -/
theorem separableCompression_of_almostDiscrete {X : Type u} [TopologicalSpace X]
    [MetrizableSpace X] [AlmostDiscreteSpace X] (h : #X ≤ 𝔠) : SeparableCompression X := by
  let := metrizableSpaceMetric X
  obtain ⟨p, -, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨j⟩ : Nonempty (X ↪ Icc (0 : ℝ) 1) := by
    rw [← Cardinal.lift_mk_le', Cardinal.mk_Icc_real zero_lt_one]
    simpa using h
  let f (x : X) : ℝ × ℝ := (dist x p, dist x p * j x)
  have hf : Function.Injective f := by
    intro x y hxy
    obtain ⟨h1, h2⟩ := Prod.mk.inj hxy
    by_cases hx : dist x p = 0
    · rw [dist_eq_zero.mp hx, dist_eq_zero.mp (h1 ▸ hx : dist y p = 0)]
    · rw [← h1] at h2
      exact j.injective (Subtype.ext (mul_left_cancel₀ hx h2))
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : x = p
    · subst hx
      have hd : Filter.Tendsto (fun y ↦ dist y x) (𝓝 x) (𝓝 (dist x x)) :=
        (continuous_id.dist continuous_const).tendsto x
      refine Filter.Tendsto.prodMk_nhds hd ?_
      rw [dist_self] at hd ⊢
      rw [zero_mul]
      exact squeeze_zero (fun y ↦ mul_nonneg dist_nonneg (j y).property.1)
        (fun y ↦ mul_le_of_le_one_right dist_nonneg (j y).property.2) hd
    · rw [ContinuousAt, isOpen_singleton_iff_nhds_eq_pure _ |>.mp (hp x hx)]
      exact tendsto_pure_nhds _ _
  exact ⟨.induced f inferInstance, hc.le_induced, induced_of_injective hf⟩

/-- A metrizable almost discrete space with `𝔠` points has a closed discrete subset with `𝔠`
points. The complement of a point is a countable union of closed discrete sets, and the cofinality
of `𝔠` is uncountable. -/
theorem exists_closed_discrete_of_almostDiscrete {X : Type u} [TopologicalSpace X]
    [MetrizableSpace X] [AlmostDiscreteSpace X] (h : #X = 𝔠) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let := metrizableSpaceMetric X
  obtain ⟨p, -, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let D : ULift.{u} (Option ℕ) → Set X :=
    fun o ↦ o.down.elim {p} fun n ↦ {x | 1 / ((n : ℝ) + 1) ≤ dist x p}
  have hD : ⋃ o, D o = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x = p
    · exact ⟨⟨none⟩, hx⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
      exact ⟨⟨some n⟩, hn.le⟩
  by_contra! hc
  have hlt (o : ULift.{u} (Option ℕ)) : #(D o) < 𝔠 := by
    match o with
    | ⟨none⟩ => exact (mk_singleton p).trans_lt (one_lt_aleph0.trans aleph0_lt_continuum)
    | ⟨some n⟩ =>
      refine hc _ (isClosed_le continuous_const (continuous_id.dist continuous_const)) ?_
      refine ⟨discreteTopology_subtype_iff'.mpr fun x hx ↦ ⟨{x}, hp x ?_, ?_⟩⟩
      · rintro rfl
        have : 1 / ((n : ℝ) + 1) ≤ dist x x := hx
        rw [dist_self] at this
        exact this.not_gt Nat.one_div_pos_of_nat
      · exact singleton_inter_of_mem hx
  have := (mk_iUnion_le_sum_mk (f := D)).trans_lt (sum_lt_prod _ (fun _ ↦ 𝔠) hlt)
  rw [hD, mk_univ, h, prod_const, mk_eq_aleph0, lift_aleph0, lift_continuum,
    continuum_power_aleph0] at this
  exact this.false

/-- The metric star over a set: a vertex, and an isolated point `(d, n)` at distance `1 / (n + 1)`
from the vertex for each `d` in the set and each natural number `n`. -/
def MetricStar (D : Type u) : Type u := Option (D × ℕ)

namespace MetricStar

variable {D : Type u}

/-- The vertex of the star. -/
def vertex : MetricStar D := none

/-- The point of the level `n` with index `d`. -/
def pt (d : D) (n : ℕ) : MetricStar D := some (d, n)

/-- The distance from the vertex. -/
noncomputable def height : MetricStar D → ℝ
  | none => 0
  | some (_, n) => 1 / (n + 1)

@[simp] theorem height_vertex : height (vertex : MetricStar D) = 0 := rfl

@[simp] theorem height_pt (d : D) (n : ℕ) : height (pt d n) = 1 / (n + 1) := rfl

theorem height_nonneg : ∀ x : MetricStar D, 0 ≤ height x
  | none => le_rfl
  | some (_, n) => (Nat.one_div_pos_of_nat (n := n)).le

theorem eq_vertex_of_height : ∀ {x : MetricStar D}, height x = 0 → x = vertex
  | none, _ => rfl
  | some (_, n), h => absurd h (Nat.one_div_pos_of_nat (α := ℝ) (n := n)).ne'

theorem eq_vertex_or_pt : ∀ x : MetricStar D, x = vertex ∨ ∃ d n, x = pt d n
  | none => .inl rfl
  | some (d, n) => .inr ⟨d, n, rfl⟩

open Classical in
/-- The distance between two different points is the sum of their distances from the vertex. -/
noncomputable instance instMetricSpace : MetricSpace (MetricStar D) where
  dist x y := if x = y then 0 else height x + height y
  dist_self x := by simp
  dist_comm x y := by simp only [eq_comm (a := x), add_comm (height x)]
  dist_triangle x y z := by
    have hx := height_nonneg x
    have hy := height_nonneg y
    have hz := height_nonneg z
    by_cases hxy : x = y
    · subst hxy; simp
    by_cases hyz : y = z
    · subst hyz; simp
    simp only [hxy, hyz, ite_false]
    split_ifs <;> linarith
  eq_of_dist_eq_zero := by
    intro x y h
    by_contra hne
    change (if x = y then (0 : ℝ) else _) = 0 at h
    rw [ite_eq_right hne] at h
    have hx := height_nonneg x
    have hy := height_nonneg y
    exact hne ((eq_vertex_of_height (by linarith)).trans (eq_vertex_of_height (by linarith)).symm)

theorem dist_of_ne {x y : MetricStar D} (h : x ≠ y) : dist x y = height x + height y :=
  ite_eq_right h

/-- The points other than the vertex are isolated. -/
theorem isOpen_singleton {x : MetricStar D} (hx : x ≠ vertex) :
    IsOpen ({x} : Set (MetricStar D)) := by
  refine Metric.isOpen_singleton_iff.mpr ⟨height x, ?_, fun y hy ↦ by_contra fun hne ↦ ?_⟩
  · exact (height_nonneg x).lt_of_ne fun e ↦ hx (eq_vertex_of_height e.symm)
  · rw [dist_of_ne hne] at hy
    linarith [height_nonneg y]

/-- Every neighbourhood of the vertex contains a whole level. -/
theorem exists_level {U : Set (MetricStar D)} (hU : U ∈ 𝓝 vertex) : ∃ n, ∀ d, pt d n ∈ U := by
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n, fun d ↦ h ?_⟩
  rw [Metric.mem_ball, dist_of_ne (show pt d n ≠ vertex from Option.some_ne_none _)]
  simpa using hn

/-- The vertex is the only point that is not isolated. -/
theorem almostDiscreteSpace [Nonempty D] : AlmostDiscreteSpace (MetricStar D) := by
  refine ⟨vertex, fun h ↦ ?_, fun x hx ↦ isOpen_singleton hx⟩
  obtain ⟨n, hn⟩ := exists_level (h.mem_nhds rfl)
  exact Option.some_ne_none _ (hn (Classical.arbitrary D))

/-- The vertex has no countable neighbourhood if the star is over an uncountable set. -/
theorem not_countable_nhds [Uncountable D] {U : Set (MetricStar D)} (hU : U ∈ 𝓝 vertex) :
    ¬ U.Countable := by
  intro hc
  obtain ⟨n, hn⟩ := exists_level hU
  have hi : Function.Injective fun d : D ↦ (⟨pt d n, hn d⟩ : U) := fun d e h ↦
    (Prod.mk.inj (Option.some.inj (congrArg Subtype.val h))).1
  have := hc.to_subtype
  exact not_countable (α := D) hi.countable

/-- The star over an uncountable set is not locally countable. -/
theorem not_locallyCountableSpace [Uncountable D] : ¬ LocallyCountableSpace (MetricStar D) :=
  fun h ↦ let ⟨_, hs, hc⟩ := h.out vertex; not_countable_nhds hs hc

/-- The star over an infinite set has the cardinality of that set. -/
theorem mk_eq [Infinite D] : #(MetricStar D) = #D := by
  change #(Option (D × ℕ)) = #D
  rw [mk_option, mk_prod, lift_uzero, mk_nat, lift_aleph0,
    mul_aleph0_eq (aleph0_le_mk D), add_one_eq (aleph0_le_mk D)]

end MetricStar

end TopologyByExample
