/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Bounded
public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Spaces.MillerBiconnectedSet
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.SparseTwin038
public import TopologyByExample.Theorems.AlternatingReciprocals
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.SparseTwin009

/-!
# `TopologyByExample.Theorems.LeafBundle019`

Sparse DAG bundle of 12 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.IndiscreteCardinality
section _Consolidated_001

/-!
# Cardinalities of indiscrete examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.IndiscreteCardinality

/-- Giving a countable set the indiscrete topology preserves its countability. -/
theorem countable (X : Type*) [Countable X] : Countable (WithTopology X ⊤) :=
  (WithTopology.equiv X ⊤).injective.countable

/-- The indiscrete real line has continuum cardinality. -/
theorem real_continuum : CardinalityContinuum (WithTopology ℝ ⊤) := by
  unfold CardinalityContinuum
  rw [Cardinal.mk_congr (WithTopology.equiv ℝ ⊤), Cardinal.mk_real]

/-- The indiscrete real line is uncountable. -/
theorem real_not_countable : ¬ Countable (WithTopology ℝ ⊤) := by
  intro h
  have : Countable ℝ := (WithTopology.equiv ℝ ⊤).symm.injective.countable
  exact not_countable this

/-- The indiscrete natural numbers form an infinite space. -/
theorem nat_not_finite : ¬ Finite (WithTopology ℕ ⊤) := by
  intro h
  have : Finite ℕ := Finite.of_injective _ (WithTopology.equiv ℕ ⊤).symm.injective
  exact not_finite ℕ

end TopologyByExample.IndiscreteCardinality

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.LiphamObstructionsWave3
section _Consolidated_002

/-!
# Wave-3 ZFC obstructions for Lipham spaces

We prove that every separable, hyperconnected (`PreirreducibleSpace`), countable dense homogeneous
space is homogeneous, and deduce that every separable, locally connected, $T_1$, nondegenerate,
biconnected, countable dense homogeneous space is homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every separable, hyperconnected, countable dense homogeneous space is homogeneous. -/
theorem homogeneousSpace_of_separable_preirreducible_cdh {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] [PreirreducibleSpace X] [CountableDenseHomogeneousSpace X] :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  let orbit (p : X) : Set X := {q | ∃ h : X ≃ₜ X, h p = q}
  have horb_not_dense : ∀ p : X, ¬Dense (D \ orbit p) := by
    intro p hdp
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (insert p (D \ orbit p)) (D \ orbit p)
      ((hDc.mono sdiff_subset).insert p) (hdp.mono (subset_insert _ _))
      (hDc.mono sdiff_subset) hdp
    have hmem : h p ∈ D \ orbit p := hh ▸ mem_image_of_mem h (mem_insert p _)
    exact hmem.2 ⟨h, rfl⟩
  have hex_open : ∀ p : X, ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U ∩ D ⊆ orbit p := by
    intro p
    have hne : (closure (D \ orbit p))ᶜ.Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
      exact horb_not_dense p (dense_iff_closure_eq.mpr hemp)
    refine ⟨(closure (D \ orbit p))ᶜ, isClosed_closure.isOpen_compl, hne, fun z ⟨hzU, hzD⟩ ↦ ?_⟩
    by_contra hnot
    exact hzU (subset_closure ⟨hzD, hnot⟩)
  obtain ⟨U, hUo, hUne, hUsub⟩ := hex_open x
  obtain ⟨V, hVo, hVne, hVsub⟩ := hex_open y
  have hUVne : (U ∩ V).Nonempty := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
    (by simpa using hUne) (by simpa using hVne) |> fun ⟨z, _, hzU, hzV⟩ ↦ ⟨z, hzU, hzV⟩
  obtain ⟨z, hzD, hzU, hzV⟩ := hDd.exists_mem_open (hUo.inter hVo) hUVne
  obtain ⟨h₁, hh₁⟩ := hUsub ⟨hzU, hzD⟩
  obtain ⟨h₂, hh₂⟩ := hVsub ⟨hzV, hzD⟩
  exact ⟨h₁.trans h₂.symm, by simp [hh₁, ← hh₂]⟩

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected, countable dense
homogeneous space is homogeneous. -/
theorem homogeneousSpace_of_separable_locallyConnected_t1_biconnected_cdh {X : Type*}
    [TopologicalSpace X] [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] [CountableDenseHomogeneousSpace X] : HomogeneousSpace X := by
  have : PreirreducibleSpace X :=
    preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  exact homogeneousSpace_of_separable_preirreducible_cdh

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.MillerLiphamProfile
section _Consolidated_003

/-!
# Lipham-space profile facts for Miller's biconnected set

Under the continuum hypothesis, the fixed countable dense seed of Miller's
planar biconnected set is a countable dispersion set: any nondegenerate
connected subset is dense by wide connectedness, hence meets the trace of any
stage separating curve, and every point of Miller's set on that curve lies in
the countable seed.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MillerBiconnectedSet

open MillerPlane MillerCH

/-- Under CH, the fixed countable seed of Miller's construction is a countable dispersion set
of `MillerBiconnectedSet`. -/
theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet MillerBiconnectedSet := by
  change HasCountableDispersionSet millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  let enumSep := (exists_separator_enumeration hCH).choose
  let enumTrace := (exists_trace_enumeration hCH).choose
  let M : Set carrier := millerSetOf enumSep enumTrace
  change HasCountableDispersionSet M
  let D : Set M := (Subtype.val : M → carrier) ⁻¹' seed
  have hD_cnt : D.Countable := seed_countable.preimage Subtype.val_injective
  refine ⟨D, hD_cnt, ?_⟩
  intro C hCsub hCconn
  by_contra hnot
  have hwide : WidelyConnectedSpace M :=
    widelyConnectedSpace_constructedSet hCH
  have hCdense : Dense C := hwide.dense_of_preconnected C hCconn hnot
  let a : OmegaOne := ⊥
  let S : Set M := (Subtype.val : M → carrier) ⁻¹'
    ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages enumSep enumTrace a).curve.curve)
  have hS_sep : MillerTheory.SeparatingSet S :=
    (stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype
      (dense_millerSetOf enumSep enumTrace)
  obtain ⟨z, hzS, hzC⟩ := hS_sep.inter_nonempty hCconn hCdense
  have hz_trace : z.val ∈ (enumTrace a).val :=
    mem_trace_of_mem_curve enumSep enumTrace a z.property hzS
  have hz_seed : z ∈ D := (enumTrace a).property.1 hz_trace
  exact hCsub hzC hz_seed

end TopologyByExample.MillerBiconnectedSet

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ReciprocalMetricExamples
section _Consolidated_004

/-!
# Accumulation and metric incompleteness of the reciprocal sequence

These statements distinguish the topology of a reciprocal subspace from the
completeness of its inherited real metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.BookReciprocals
open ReciprocalSubsets

/-- The reciprocal sequence converges to zero in the ambient real line. -/
theorem tendsto_reciprocal : Tendsto reciprocal atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- Every term is strictly positive. -/
theorem reciprocal_pos (n : ℕ) : 0 < reciprocal n := by unfold reciprocal; positivity

/-- Zero is not a point of the reciprocal subspace. -/
theorem zero_not_mem_reciprocal : (0 : ℝ) ∉ reciprocalSet := by
  rintro ⟨n, hn⟩
  exact (ne_of_gt (reciprocal_pos n)) hn

/-- Each neighbourhood of zero contains infinitely many positive reciprocals. -/
theorem infinite_reciprocals_in_nhds {U : Set ℝ} (hU : U ∈ 𝓝 0) :
    (U ∩ reciprocalSet).Infinite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (tendsto_reciprocal hU)
  have hi : Function.Injective (fun n : ℕ ↦ reciprocal (n + N)) := by
    intro n m h
    exact Nat.add_right_cancel (isEmbedding_reciprocal.injective h)
  apply (Set.infinite_range_of_injective hi).mono
  rintro _ ⟨n, rfl⟩
  exact ⟨hN _ (by omega), mem_range_self _⟩

/-- Zero is an accumulation point of the sequence together with the distant interval. -/
theorem accPt_intervalUnion : AccPt (0 : ℝ) (𝓟 intervalUnion) := by
  apply accPt_iff_nhds.mpr
  intro U hU
  obtain ⟨x, hxU, hx⟩ := (infinite_reciprocals_in_nhds hU).nonempty
  refine ⟨x, ⟨hxU, Or.inl hx⟩, ?_⟩
  rintro rfl
  exact zero_not_mem_reciprocal hx

/-- In fact every neighbourhood meets that union in infinitely many points. -/
theorem infinite_intervalUnion_in_nhds {U : Set ℝ} (hU : U ∈ 𝓝 0) :
    (U ∩ intervalUnion).Infinite :=
  (infinite_reciprocals_in_nhds hU).mono (inter_subset_inter_right _ subset_union_left)

/-- A neighbourhood of zero has only countably many points of the union. -/
theorem countable_intervalUnion_in_some_nhds :
    ∃ U ∈ 𝓝 (0 : ℝ), (U ∩ intervalUnion).Countable := by
  refine ⟨Iio 2, Iio_mem_nhds (by norm_num), (countable_range reciprocal).mono ?_⟩
  rintro x ⟨hx, hxA | hxI⟩
  · exact hxA
  · exact False.elim (not_lt_of_ge hxI.1 hx)

/-- The same sequence, with codomain its positive reciprocal subspace. -/
def sequence (n : ℕ) : reciprocalSet := ⟨reciprocal n, mem_range_self n⟩

/-- The inherited metric makes this sequence Cauchy. -/
theorem cauchySeq_sequence : CauchySeq sequence := by
  rw [Metric.cauchySeq_iff]
  have hc := Metric.cauchySeq_iff.mp tendsto_reciprocal.cauchySeq
  simpa only [sequence, Subtype.dist_eq] using hc

/-- It converges to no point of the reciprocal subspace. -/
theorem not_tendsto_sequence (x : reciprocalSet) : ¬Tendsto sequence atTop (𝓝 x) := by
  intro h
  have hx : x.val = 0 := tendsto_nhds_unique (continuous_subtypeVal.tendsto x |>.comp h)
    tendsto_reciprocal
  exact zero_not_mem_reciprocal (hx ▸ x.property)

/-- It has no subsequential accumulation point in that subspace either. -/
theorem not_mapClusterPt_sequence (x : reciprocalSet) : ¬MapClusterPt x atTop sequence := by
  intro h
  exact not_tendsto_sequence x (le_nhds_of_cauchy_adhp cauchySeq_sequence h)

/-- The inherited metric is incomplete, despite the discrete topology. -/
theorem not_completeSpace_reciprocal : ¬CompleteSpace reciprocalSet := by
  intro h
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete cauchySeq_sequence
  exact not_tendsto_sequence x hx

/-- A metric on the positive integers, indexed by `n + 1`, obtained from reciprocals. -/
@[instance_reducible]
def reciprocalMetric : MetricSpace ℕ :=
  (MetricSpace.induced reciprocal isEmbedding_reciprocal.injective inferInstance).replaceTopology
    isEmbedding_reciprocal.isInducing.eq_induced

/-- The reciprocal metric has the displayed quotient formula. -/
theorem reciprocalMetric_dist (n m : ℕ) :
    reciprocalMetric.dist n m = |(n : ℝ) - m| / (((n : ℝ) + 1) * ((m : ℝ) + 1)) := by
  change |reciprocal n - reciprocal m| = _
  have hn : (n : ℝ) + 1 ≠ 0 := by positivity
  have hm : (m : ℝ) + 1 ≠ 0 := by positivity
  have he : reciprocal n - reciprocal m =
      ((m : ℝ) - n) / (((n : ℝ) + 1) * ((m : ℝ) + 1)) := by
    unfold reciprocal
    field_simp
    ring
  rw [he, abs_div, abs_of_pos (by positivity : 0 < ((n : ℝ) + 1) * ((m : ℝ) + 1)),
    abs_sub_comm]

/-- Its topology is exactly the usual discrete topology on the integers. -/
theorem reciprocalMetric_topology : reciprocalMetric.toUniformSpace.toTopologicalSpace =
    (inferInstance : TopologicalSpace ℕ) := rfl

/-- Reciprocation is an isometry for the new metric. -/
theorem reciprocalMetric_isometry :
    @Isometry ℕ ℝ reciprocalMetric.toPseudoMetricSpace.toPseudoEMetricSpace
      inferInstance reciprocal := by
  apply (@isometry_iff_dist_eq ℕ ℝ reciprocalMetric.toPseudoMetricSpace
    inferInstance reciprocal).mpr
  intro n m
  rfl

/-- This compatible metric on the positive integers is incomplete. -/
theorem reciprocalMetric_not_complete : ¬@CompleteSpace ℕ reciprocalMetric.toUniformSpace := by
  intro h
  have hc : IsClosed reciprocalSet :=
    (@Isometry.isClosedEmbedding ℕ ℝ (letI := reciprocalMetric; inferInstance) h
      inferInstance reciprocal reciprocalMetric_isometry).isClosed_range
  have hz : (0 : ℝ) ∈ closure reciprocalSet := by
    rw [ClosureComplementSubsets.closure_reciprocalSet]
    exact mem_insert 0 reciprocalSet
  exact zero_not_mem_reciprocal (hc.closure_eq ▸ hz)

/-- The same topology has its ordinary complete metric. -/
theorem ordinaryMetric_complete : CompleteSpace ℕ := inferInstance

/-- The alternating enumeration `1, 2, 1/2, 3/2, ...`. -/
def alternating (n : ℕ) : ℝ :=
  if n % 2 = 0 then reciprocal (n / 2) else 1 + reciprocal (n / 2)

/-- Even terms give the reciprocal sequence. -/
@[simp] theorem alternating_even (n : ℕ) : alternating (2 * n) = reciprocal n := by
  simp [alternating]

/-- Odd terms give its translate by one. -/
@[simp] theorem alternating_odd (n : ℕ) : alternating (2 * n + 1) = 1 + reciprocal n := by
  simp [alternating, Nat.mul_add_div]

/-- The range is exactly the alternating reciprocal subset. -/
theorem range_alternating : range alternating = AlternatingReciprocals.subset := by
  ext x
  constructor
  · rintro ⟨n, rfl⟩
    by_cases h : n % 2 = 0
    · exact Or.inl ⟨n / 2, by simp [alternating, h]⟩
    · exact Or.inr ⟨n / 2, by simp [alternating, h]⟩
  · rintro (⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact ⟨2 * n, alternating_even n⟩
    · exact ⟨2 * n + 1, alternating_odd n⟩

/-- Every neighbourhood of zero meets the alternating range infinitely often. -/
theorem infinite_alternating_in_nhds {U : Set ℝ} (hU : U ∈ 𝓝 0) :
    (U ∩ range alternating).Infinite := by
  rw [range_alternating]
  exact (infinite_reciprocals_in_nhds hU).mono
    (inter_subset_inter_right _ subset_union_left)

/-- Zero is an accumulation point of the range as a subset of the real line. -/
theorem accPt_alternating_range : AccPt (0 : ℝ) (𝓟 (range alternating)) := by
  apply accPt_iff_nhds.mpr
  intro U hU
  obtain ⟨x, hxU, hx⟩ := (infinite_reciprocals_in_nhds hU).nonempty
  refine ⟨x, ⟨hxU, ?_⟩, ?_⟩
  · rw [range_alternating]
    exact Or.inl hx
  · rintro rfl
    exact zero_not_mem_reciprocal hx

/-- Zero is a cluster point of the alternating sequence. -/
theorem alternating_cluster_zero : MapClusterPt (0 : ℝ) atTop alternating := by
  have ht : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop := by
    apply tendsto_atTop_atTop.mpr
    intro b
    exact ⟨b, fun a ha ↦ by omega⟩
  apply MapClusterPt.of_comp ht
  simpa only [Function.comp_def, alternating_even] using tendsto_reciprocal.mapClusterPt

/-- The alternating sequence does not converge to zero. -/
theorem alternating_not_tendsto_zero : ¬Tendsto alternating atTop (𝓝 (0 : ℝ)) := by
  intro h
  have ht : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop := by
    apply tendsto_atTop_atTop.mpr
    intro b
    exact ⟨b, fun a ha ↦ by omega⟩
  have hz : Tendsto (fun n ↦ 1 + reciprocal n) atTop (𝓝 (0 : ℝ)) := by
    simpa only [Function.comp_def, alternating_odd] using h.comp ht
  have ho : Tendsto (fun n ↦ 1 + reciprocal n) atTop (𝓝 (1 : ℝ)) := by
    simpa using tendsto_const_nhds.add tendsto_reciprocal
  have := tendsto_nhds_unique hz ho
  norm_num at this

/-- A usual-metric Cauchy sequence of integers is eventually constant. -/
theorem ordinary_cauchy_eventually_constant {u : ℕ → ℕ} (hu : CauchySeq u) :
    ∃ N, ∀ n ≥ N, u n = u N := by
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu 1 (by norm_num)
  refine ⟨N, fun n hn ↦ ?_⟩
  by_contra hne
  exact not_lt_of_ge (Nat.pairwise_one_le_dist hne) (hN n hn N le_rfl)

/-- The increasing integer enumeration is Cauchy for the reciprocal metric. -/
theorem reciprocalMetric_cauchy :
    @CauchySeq ℕ ℕ reciprocalMetric.toUniformSpace inferInstance (fun n ↦ n) := by
  apply (@Metric.cauchySeq_iff ℕ ℕ reciprocalMetric.toPseudoMetricSpace
    inferInstance inferInstance (fun n ↦ n)).mpr
  exact Metric.cauchySeq_iff.mp tendsto_reciprocal.cauchySeq

/-- That enumeration converges to no integer for the reciprocal metric. -/
theorem reciprocalMetric_enumeration_not_tendsto (k : ℕ) :
    letI := reciprocalMetric
    ¬Tendsto (fun n : ℕ ↦ n) atTop (𝓝 k) := by
  let : MetricSpace ℕ := reciprocalMetric
  intro h
  have hr : Tendsto reciprocal atTop (𝓝 (reciprocal k)) :=
    reciprocalMetric_isometry.continuous.tendsto k |>.comp h
  exact (ne_of_gt (reciprocal_pos k)) (tendsto_nhds_unique hr tendsto_reciprocal)

end TopologyByExample.BookReciprocals

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.RealSubspaceEmbeddings
section _Consolidated_005

/-!
# Embeddings of intervals and ambient inequivalence of finite arrangements

The open and closed unit intervals embed into one another without being
homeomorphic. The two interval-and-two-point arrangements are homeomorphic
as subspaces, but no homeomorphism of the ambient real line identifies them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.BookEmbeddings

/-- The inclusion of the open unit interval in the closed unit interval. -/
def openToClosed : Ioo (0 : ℝ) 1 → Icc (0 : ℝ) 1 :=
  inclusion Ioo_subset_Icc_self

/-- The inclusion is a topological embedding. -/
theorem isEmbedding_openToClosed : IsEmbedding openToClosed :=
  IsEmbedding.subtypeVal.codRestrict _ _

/-- Affine compression embeds the closed interval into the open one. -/
def closedToOpen (x : Icc (0 : ℝ) 1) : Ioo (0 : ℝ) 1 :=
  ⟨x.val / 2 + 1 / 4, by constructor <;> linarith [x.property.1, x.property.2]⟩

/-- The affine compression is an embedding. -/
theorem isEmbedding_closedToOpen : IsEmbedding closedToOpen := by
  have hc : Continuous closedToOpen :=
    (continuous_subtypeVal.div_const 2 |>.add_const (1 / 4 : ℝ)).subtype_mk _
  apply hc.isClosedEmbedding ?_ |>.isEmbedding
  intro x y h
  apply Subtype.ext
  have hh := congrArg Subtype.val h
  change x.val / 2 + 1 / 4 = y.val / 2 + 1 / 4 at hh
  linarith

/-- The image of the affine embedding is exactly the middle closed half. -/
theorem range_closedToOpen_val :
    range (fun x ↦ (closedToOpen x).val) = Icc (1 / 4 : ℝ) (3 / 4) := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    change 1 / 4 ≤ x.val / 2 + 1 / 4 ∧ x.val / 2 + 1 / 4 ≤ 3 / 4
    constructor <;> linarith [x.property.1, x.property.2]
  · intro hy
    refine ⟨⟨2 * y - 1 / 2, ?_⟩, ?_⟩
    · constructor <;> linarith [hy.1, hy.2]
    · change (2 * y - 1 / 2) / 2 + 1 / 4 = y
      ring

/-- The two intervals nevertheless are not homeomorphic. -/
theorem not_homeomorphic_intervals : IsEmpty (Ioo (0 : ℝ) 1 ≃ₜ Icc (0 : ℝ) 1) := by
  refine ⟨fun e ↦ ?_⟩
  let h : Icc (0 : ℝ) 1 ≃ₜ ℝ := e.symm.trans (SeparatedRealSubsets.intervalReal 0 1 (by norm_num))
  exact RealLine.not_compactSpace (h.surjective.compactSpace h.continuous)

open IntervalTwoPoints

private theorem first_bounds {x : ℝ} (hx : x ∈ firstSet) : 0 ≤ x ∧ x ≤ 3 := by
  rcases hx with (hx | hx) | hx
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num
  · constructor <;> linarith [hx.1, hx.2]
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num

private theorem second_nonneg {x : ℝ} (hx : x ∈ secondSet) : 0 ≤ x := by
  rcases hx with (hx | hx) | hx
  · exact hx.1
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num

/-- An increasing map cannot carry the first arrangement onto the second. -/
theorem no_strictMono_image {f : ℝ → ℝ} (hf : StrictMono f) :
    f '' firstSet ≠ secondSet := by
  intro he
  have hzero : (0 : ℝ) ∈ firstSet := by simp [firstSet]
  have hmin : f 0 = 0 := by
    have hlo := second_nonneg (he ▸ mem_image_of_mem f hzero)
    obtain ⟨x, hx, hfx⟩ := he.symm ▸ (show (0 : ℝ) ∈ secondSet by simp [secondSet])
    have hhi := hf.monotone (first_bounds hx).1
    rw [hfx] at hhi
    exact le_antisymm hhi hlo
  have hpos : 0 < f 1 := by simpa [hmin] using hf (show (0 : ℝ) < 1 by norm_num)
  let y : ℝ := min (f 1) 1 / 2
  have hypos : 0 < y := by dsimp [y]; positivity
  have hylt : y < f 1 := by dsimp [y]; linarith [min_le_left (f 1) 1]
  have hyone : y ≤ 1 := by dsimp [y]; linarith [min_le_right (f 1) 1]
  have hy : y ∈ secondSet := Or.inl (Or.inl ⟨hypos.le, hyone⟩)
  obtain ⟨x, hx, hfx⟩ := he.symm ▸ hy
  have hxpos : 0 < x := hf.lt_iff_lt.mp (by rw [hfx, hmin]; exact hypos)
  have hxlt : x < 1 := hf.lt_iff_lt.mp (by rw [hfx]; exact hylt)
  rcases hx with (hx | hx) | hx
  · simp only [mem_singleton_iff] at hx
    linarith
  · linarith [hx.1]
  · simp only [mem_singleton_iff] at hx
    linarith

/-- A decreasing map cannot carry the first arrangement onto the second. -/
theorem no_strictAnti_image {f : ℝ → ℝ} (hf : StrictAnti f) :
    f '' firstSet ≠ secondSet := by
  intro he
  have hthree : (3 : ℝ) ∈ firstSet := by simp [firstSet]
  have hmin : f 3 = 0 := by
    have hlo := second_nonneg (he ▸ mem_image_of_mem f hthree)
    obtain ⟨x, hx, hfx⟩ := he.symm ▸ (show (0 : ℝ) ∈ secondSet by simp [secondSet])
    have hhi := hf.antitone (first_bounds hx).2
    rw [hfx] at hhi
    exact le_antisymm hhi hlo
  have hpos : 0 < f 2 := by simpa [hmin] using hf (show (2 : ℝ) < 3 by norm_num)
  let y : ℝ := min (f 2) 1 / 2
  have hypos : 0 < y := by dsimp [y]; positivity
  have hylt : y < f 2 := by dsimp [y]; linarith [min_le_left (f 2) 1]
  have hyone : y ≤ 1 := by dsimp [y]; linarith [min_le_right (f 2) 1]
  have hy : y ∈ secondSet := Or.inl (Or.inl ⟨hypos.le, hyone⟩)
  obtain ⟨x, hx, hfx⟩ := he.symm ▸ hy
  have hxlt : x < 3 := hf.lt_iff_gt.mp (by rw [hfx, hmin]; exact hypos)
  have hxgt : 2 < x := hf.lt_iff_gt.mp (by rw [hfx]; exact hylt)
  rcases hx with (hx | hx) | hx
  · simp only [mem_singleton_iff] at hx
    linarith
  · linarith [hx.2]
  · simp only [mem_singleton_iff] at hx
    linarith

/-- No ambient real-line homeomorphism identifies the two homeomorphic subspaces. -/
theorem no_ambient_homeomorph : ¬∃ h : ℝ ≃ₜ ℝ, h '' firstSet = secondSet := by
  rintro ⟨h, he⟩
  rcases h.continuous.strictMono_of_inj h.injective with hm | ha
  · exact no_strictMono_image hm he
  · exact no_strictAnti_image ha he

end TopologyByExample.BookEmbeddings

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.RealIntervalOperations
section _Consolidated_006

/-!
# Interval operations in the real-line examples

Exact interval and closure/interior comparisons for Example 32, items 4--6.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.BookIntervals

/-- The shrinking intervals, indexed from zero. -/
def shrinking (n : ℕ) : Set ℝ := Ioo (1 - 1 / (n + 1 : ℝ)) (1 + 1 / (n + 1 : ℝ))

/-- Each shrinking interval is homeomorphic to the real line. -/
def shrinkingHomeomorph (n : ℕ) : shrinking n ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal _ _ (by
    have h : 0 < (1 : ℝ) / (n + 1) := by positivity
    linarith)

/-- The intervals have precisely their common centre in the intersection. -/
theorem iInter_shrinking : ⋂ n, shrinking n = {1} := by
  ext x
  simp only [mem_iInter, mem_singleton_iff]
  constructor
  · intro hx
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hlt)
      have h := (hx n).1
      change 1 - 1 / (n + 1 : ℝ) < x at h
      linarith
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hgt)
      have h := (hx n).2
      change x < 1 + 1 / (n + 1 : ℝ) at h
      linarith
  · rintro rfl n
    have h : 0 < (1 : ℝ) / (n + 1) := by positivity
    constructor <;> linarith

/-- Taking interiors after the intersection removes the common centre. -/
theorem interior_iInter_shrinking : interior (⋂ n, shrinking n) = ∅ := by
  rw [iInter_shrinking, interior_singleton]

/-- Taking the interiors first leaves the same nonempty intersection. -/
theorem iInter_interior_shrinking : ⋂ n, interior (shrinking n) = {1} := by
  simp only [show ∀ n, interior (shrinking n) = shrinking n from
    fun _ ↦ isOpen_Ioo.interior_eq, iInter_shrinking]

/-- The left interval in the punctured unit interval. -/
def leftOpen : Set ℝ := Ioo 0 (1 / 2)

/-- The right interval in the punctured unit interval. -/
def rightOpen : Set ℝ := Ioo (1 / 2) 1

/-- The punctured interval is open. -/
theorem isOpen_punctured : IsOpen PuncturedInterval.subset := isOpen_Ioo.union isOpen_Ioo

/-- Closing the punctured interval fills its midpoint and both endpoints. -/
theorem closure_punctured : closure PuncturedInterval.subset = Icc (0 : ℝ) 1 := by
  rw [PuncturedInterval.subset, closure_union, closure_Ioo (by norm_num : (0 : ℝ) ≠ 1 / 2),
    closure_Ioo (by norm_num : (1 / 2 : ℝ) ≠ 1)]
  exact Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)

/-- The interior of its closure is the unpunctured open interval. -/
theorem interior_closure_punctured : interior (closure PuncturedInterval.subset) =
    Ioo (0 : ℝ) 1 := by rw [closure_punctured, interior_Icc]

/-- The two component intervals are individually regular open. -/
theorem component_interiors_closures :
    interior (closure leftOpen) = leftOpen ∧ interior (closure rightOpen) = rightOpen := by
  constructor <;> simp [leftOpen, rightOpen, closure_Ioo, interior_Icc]

/-- Their open union fails to be regular open. -/
theorem punctured_ne_interior_closure :
    PuncturedInterval.subset ≠ interior (closure PuncturedInterval.subset) := by
  intro h
  have hm : (1 / 2 : ℝ) ∈ interior (closure PuncturedInterval.subset) := by
    rw [interior_closure_punctured]
    constructor <;> norm_num
  rw [← h] at hm
  norm_num [PuncturedInterval.subset] at hm

/-- The two open intervals are disjoint. -/
theorem open_intersection : leftOpen ∩ rightOpen = ∅ := by
  ext x
  simp only [leftOpen, rightOpen, mem_inter_iff, mem_Ioo, mem_empty_iff_false, iff_false]
  rintro ⟨⟨_, hx⟩, ⟨hy, _⟩⟩
  exact lt_asymm hx hy

/-- Their closures instead intersect in the midpoint. -/
theorem closed_intersection : Icc (0 : ℝ) (1 / 2) ∩ Icc (1 / 2) 1 = {1 / 2} := by
  ext x
  simp only [mem_inter_iff, mem_Icc, mem_singleton_iff]
  constructor
  · rintro ⟨⟨_, hx⟩, ⟨hy, _⟩⟩
    exact le_antisymm hx hy
  · rintro rfl
    norm_num

/-- Closing the intersection and intersecting the closures give different sets. -/
theorem closure_intersection_comparison :
    closure (leftOpen ∩ rightOpen) = ∅ ∧
      closure leftOpen ∩ closure rightOpen = {1 / 2} := by
  constructor
  · simp [open_intersection]
  · simpa [leftOpen, rightOpen, closure_Ioo] using closed_intersection

/-- Each of the two adjoining closed intervals is regular closed. -/
theorem component_closures_interiors :
    closure (interior (Icc (0 : ℝ) (1 / 2))) = Icc 0 (1 / 2) ∧
      closure (interior (Icc (1 / 2 : ℝ) 1)) = Icc (1 / 2) 1 := by
  constructor <;> simp [interior_Icc, closure_Ioo]

/-- Their singleton intersection is not regular closed. -/
theorem singleton_not_regularClosed :
    closure (interior ({1 / 2} : Set ℝ)) ≠ {1 / 2} := by simp

/-- The interiors of the two closed intervals omit their common midpoint. -/
theorem interiors_union :
    interior (Icc (0 : ℝ) (1 / 2)) ∪ interior (Icc (1 / 2) 1) =
      PuncturedInterval.subset := by simp only [interior_Icc, PuncturedInterval.subset]

/-- The interior of their union includes the midpoint. -/
theorem interior_union :
    interior (Icc (0 : ℝ) (1 / 2) ∪ Icc (1 / 2) 1) = Ioo 0 1 := by
  rw [Icc_union_Icc_eq_Icc (by norm_num) (by norm_num), interior_Icc]

/-- The two open components have the real-line topological type. -/
def leftOpenHomeomorph : leftOpen ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal 0 (1 / 2) (by norm_num)

/-- The right component has the real-line topological type. -/
def rightOpenHomeomorph : rightOpen ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal (1 / 2) 1 (by norm_num)

/-- The left closed half is a closed unit interval. -/
def leftClosedHomeomorph : Icc (0 : ℝ) (1 / 2) ≃ₜ unitInterval :=
  iccHomeoI 0 (1 / 2) (by norm_num)

/-- The right closed half is a closed unit interval. -/
def rightClosedHomeomorph : Icc (1 / 2 : ℝ) 1 ≃ₜ unitInterval :=
  iccHomeoI (1 / 2) 1 (by norm_num)

/-- The iterated interior and closure operations from the punctured-interval example. -/
theorem punctured_operation_table :
    interior PuncturedInterval.subset = PuncturedInterval.subset ∧
    interior (closure (interior PuncturedInterval.subset)) = Ioo (0 : ℝ) 1 ∧
    interior (closure PuncturedInterval.subset) = Ioo (0 : ℝ) 1 ∧
    closure (interior PuncturedInterval.subset) = Icc (0 : ℝ) 1 ∧
    closure (interior (closure PuncturedInterval.subset)) = Icc (0 : ℝ) 1 ∧
    closure PuncturedInterval.subset = Icc (0 : ℝ) 1 := by
  simp only [isOpen_punctured.interior_eq, closure_punctured, interior_Icc,
    closure_Ioo (by norm_num : (0 : ℝ) ≠ 1)]
  trivial

/-- Applying exterior twice fills the missing midpoint but not the two endpoints. -/
theorem exterior_exterior_punctured :
    interior (interior PuncturedInterval.subsetᶜ)ᶜ = Ioo (0 : ℝ) 1 := by
  have h : interior PuncturedInterval.subsetᶜ = (closure PuncturedInterval.subset)ᶜ :=
    interior_compl
  rw [h, compl_compl, interior_closure_punctured]

end TopologyByExample.BookIntervals

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.HarmonicSequenceIllustrations
section _Consolidated_007

/-!
# Exact illustrations on the convergent reciprocal sequence

A continuous bijection from a discrete countable space, irrational cuts,
and the open even reciprocals whose closure is not open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
open scoped OnePoint
namespace TopologyByExample.BookConvergentSequence
open ReciprocalSubsets BookReciprocals

/-- Zero followed by all positive reciprocals. -/
def enumeration : ℕ → FortSpaces.harmonicSet
  | 0 => ⟨0, mem_insert _ _⟩
  | n + 1 => ⟨reciprocal n, mem_insert_of_mem _ (mem_range_self n)⟩

/-- This enumeration is bijective. -/
theorem enumeration_bijective : Function.Bijective enumeration := by
  constructor
  · intro n m h
    have he := congrArg Subtype.val h
    cases n with
    | zero =>
      cases m with
      | zero => rfl
      | succ m => exact False.elim ((ne_of_gt (reciprocal_pos m)) he.symm)
    | succ n =>
      cases m with
      | zero => exact False.elim ((ne_of_gt (reciprocal_pos n)) he)
      | succ m => exact congrArg Nat.succ (isEmbedding_reciprocal.injective he)
  · rintro ⟨x, hx | ⟨n, hn⟩⟩
    · exact ⟨0, Subtype.ext hx.symm⟩
    · exact ⟨n + 1, Subtype.ext hn⟩

/-- The discrete-domain enumeration is continuous. -/
theorem continuous_enumeration : Continuous enumeration := continuous_of_discreteTopology

/-- The continuous bijection does not give a homeomorphism of these spaces. -/
theorem not_homeomorphic : IsEmpty (ℕ ≃ₜ FortSpaces.harmonicSet) := by
  let : CompactSpace FortSpaces.harmonicSet :=
    isCompact_iff_compactSpace.mp FortSpaces.isCompact_harmonicSet
  refine ⟨fun h ↦ ?_⟩
  exact (not_compactSpace_iff.mpr (inferInstance : NoncompactSpace ℕ))
    (h.symm.surjective.compactSpace h.symm.continuous)

/-- Every bijection from an infinite discrete space is continuous but cannot be a homeomorphism. -/
theorem bijection_from_discrete {X : Type*} [TopologicalSpace X] [DiscreteTopology X]
    [Infinite X] (f : X → FortSpaces.harmonicSet) (hf : Function.Bijective f) :
    Function.Bijective f ∧ Continuous f ∧ IsEmpty (X ≃ₜ FortSpaces.harmonicSet) := by
  let : CompactSpace FortSpaces.harmonicSet :=
    isCompact_iff_compactSpace.mp FortSpaces.isCompact_harmonicSet
  refine ⟨hf, continuous_of_discreteTopology, ⟨fun h ↦ ?_⟩⟩
  let : CompactSpace X := h.symm.surjective.compactSpace h.symm.continuous
  have : Finite X := finite_of_compact_of_discrete
  exact _root_.not_finite X

/-- No irrational number belongs to the harmonic set. -/
theorem irrational_not_mem {r : ℝ} (hr : Irrational r) : r ∉ FortSpaces.harmonicSet := by
  rintro (h | ⟨n, hn⟩)
  · exact hr.ne_zero h
  · apply hr.ne_rat (1 / ((n : ℚ) + 1))
    simpa using hn.symm

/-- Cutting the harmonic set at an irrational number gives a clopen set. -/
theorem irrational_cut_clopen {r : ℝ} (hr : Irrational r) :
    IsClopen {x : FortSpaces.harmonicSet | x.val < r} := by
  refine ⟨?_, isOpen_lt continuous_subtypeVal continuous_const⟩
  apply isOpen_compl_iff.mp
  have he : {x : FortSpaces.harmonicSet | x.val < r}ᶜ = {x | r < x.val} := by
    ext x
    simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
    constructor
    · intro h
      exact lt_of_le_of_ne h (fun he ↦ irrational_not_mem hr (he ▸ x.property))
    · exact le_of_lt
  rw [he]
  exact isOpen_lt continuous_const continuous_subtypeVal

/-- The limit point of the harmonic set. -/
def zeroPoint : FortSpaces.harmonicSet := harmonicHomeomorph ∞

/-- The even positive reciprocals, `1/2, 1/4, ...`. -/
def evenPoint (n : ℕ) : FortSpaces.harmonicSet :=
  harmonicHomeomorph ((2 * n + 1 : ℕ) : OnePoint ℕ)

/-- The intervening odd positive reciprocals, `1, 1/3, ...`. -/
def oddPoint (n : ℕ) : FortSpaces.harmonicSet :=
  harmonicHomeomorph ((2 * n : ℕ) : OnePoint ℕ)

/-- The even subsequence tends to the added zero. -/
theorem tendsto_evenPoint : Tendsto evenPoint atTop (𝓝 zeroPoint) := by
  apply tendsto_subtype_rng.mpr
  change Tendsto (fun n ↦ reciprocal (2 * n + 1)) atTop (𝓝 0)
  apply tendsto_reciprocal.comp
  apply tendsto_atTop_atTop.mpr
  intro b
  exact ⟨b, fun a ha ↦ by omega⟩

/-- The odd subsequence also tends to zero. -/
theorem tendsto_oddPoint : Tendsto oddPoint atTop (𝓝 zeroPoint) := by
  apply tendsto_subtype_rng.mpr
  change Tendsto (fun n ↦ reciprocal (2 * n)) atTop (𝓝 0)
  apply tendsto_reciprocal.comp
  apply tendsto_atTop_atTop.mpr
  intro b
  exact ⟨b, fun a ha ↦ by omega⟩

/-- The even reciprocals are open in the convergent sequence. -/
theorem isOpen_range_evenPoint : IsOpen (range evenPoint) := by
  have h := harmonicHomeomorph.isOpenMap _
    (OnePoint.isOpenEmbedding_coe.isOpenMap _
      (isOpen_discrete (s := range (fun n : ℕ ↦ 2 * n + 1))))
  change IsOpen (range (fun n ↦ harmonicHomeomorph ((2 * n + 1 : ℕ) : OnePoint ℕ)))
  simpa only [← image_comp, ← range_comp, Function.comp_def] using h

/-- Their closure adds precisely zero. -/
theorem closure_evenPoint : closure (range evenPoint) = insert zeroPoint (range evenPoint) := by
  apply subset_antisymm
  · exact closure_minimal (subset_insert _ _) tendsto_evenPoint.isCompact_insert_range.isClosed
  · apply insert_subset_iff.mpr
    exact ⟨mem_closure_of_tendsto tendsto_evenPoint (Eventually.of_forall mem_range_self),
      subset_closure⟩

/-- No odd reciprocal belongs to that closure. -/
theorem oddPoint_not_mem_closure (n : ℕ) : oddPoint n ∉ closure (range evenPoint) := by
  rw [closure_evenPoint]
  rintro (h | ⟨m, hm⟩)
  · have hh := harmonicHomeomorph.injective h
    exact OnePoint.coe_ne_infty _ hh
  · have hh := OnePoint.coe_injective (harmonicHomeomorph.injective hm)
    omega

/-- The closure of this open subset is not open. -/
theorem not_isOpen_closure_evenPoint : ¬IsOpen (closure (range evenPoint)) := by
  intro h
  have hz : zeroPoint ∈ closure (range evenPoint) := by rw [closure_evenPoint]; simp
  have he : ∀ᶠ n in atTop, oddPoint n ∈ closure (range evenPoint) :=
    tendsto_oddPoint (h.mem_nhds hz)
  obtain ⟨n, hn⟩ := he.exists
  exact oddPoint_not_mem_closure n hn

end TopologyByExample.BookConvergentSequence

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.CompressedRealMetric
section _Consolidated_008

/-!
# The bounded incomplete metric on the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.CompressedRealMetric

/-- The real line identified with the bounded open interval by fractional compression. -/
def intervalHomeomorph : ℝ ≃ₜ Ioo (-1 : ℝ) 1 := (orderIsoIooNegOneOne ℝ).toHomeomorph

/-- The compression map into the real line. -/
def compress (x : ℝ) : ℝ := (intervalHomeomorph x).val

/-- The precise formula of the compression map. -/
theorem compress_eq (x : ℝ) : compress x = x / (1 + |x|) := by
  unfold compress intervalHomeomorph orderIsoIooNegOneOne
  rfl

/-- Compression is a topological embedding. -/
theorem isEmbedding_compress : IsEmbedding compress :=
  IsEmbedding.subtypeVal.comp intervalHomeomorph.isEmbedding

/-- Compression is injective. -/
theorem compress_injective : Function.Injective compress := isEmbedding_compress.injective

/-- The image of compression is exactly the open unit interval. -/
theorem range_compress : range compress = Ioo (-1 : ℝ) 1 := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact (intervalHomeomorph y).property
  · intro hx
    obtain ⟨y, hy⟩ := intervalHomeomorph.surjective ⟨x, hx⟩
    exact ⟨y, congrArg Subtype.val hy⟩

/-- Pull back the ordinary distance along compression, retaining the usual real topology. -/
@[instance_reducible]
def metric : MetricSpace ℝ :=
  (MetricSpace.induced compress compress_injective inferInstance).replaceTopology
    isEmbedding_compress.isInducing.eq_induced

/-- The metric has the exact distance formula from the bounded-real construction. -/
theorem metric_dist (x y : ℝ) :
    metric.dist x y = |x / (1 + |x|) - y / (1 + |y|)| := by
  change dist (compress x) (compress y) = _
  rw [Real.dist_eq, compress_eq, compress_eq]

/-- This new metric induces the usual topology on the real line. -/
theorem metric_topology : metric.toUniformSpace.toTopologicalSpace =
    (inferInstance : TopologicalSpace ℝ) := rfl

/-- The identity is a homeomorphism from the compressed metric to the usual real line. -/
def identityHomeomorph :
    @Homeomorph ℝ ℝ metric.toUniformSpace.toTopologicalSpace inferInstance := Homeomorph.refl ℝ

/-- Compression is an isometry for the new metric. -/
theorem isometry_compress :
    @Isometry ℝ ℝ metric.toPseudoMetricSpace.toPseudoEMetricSpace
      inferInstance compress := by
  apply (@isometry_iff_dist_eq ℝ ℝ metric.toPseudoMetricSpace inferInstance compress).mpr
  intro x y
  rfl

/-- The compressed real metric is incomplete. -/
theorem not_completeSpace : ¬ @CompleteSpace ℝ metric.toUniformSpace := by
  intro h
  have hc : IsClosed (range compress) :=
    (@Isometry.isClosedEmbedding ℝ ℝ (letI := metric; inferInstance) h
      inferInstance compress isometry_compress).isClosed_range
  rw [range_compress, isClosed_Ioo_iff] at hc
  norm_num at hc

/-- Exact formula, topology identification, and incompleteness of the compressed metric. -/
theorem metric_spec :
    (∀ x y : ℝ, metric.dist x y = |x / (1 + |x|) - y / (1 + |y|)|) ∧
    metric.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace ℝ) ∧
    ¬ @CompleteSpace ℝ metric.toUniformSpace :=
  ⟨metric_dist, metric_topology, not_completeSpace⟩

end TopologyByExample.CompressedRealMetric

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.CompressedMetricExamples
section _Consolidated_009

/-!
# Further exact illustrations for the compressed real metric

Compression is nonexpansive, and the natural-number enumeration is Cauchy
without a cluster point in the compressed metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.CompressedRealMetric

/-- Fractional compression decreases distances between nonnegative numbers. -/
theorem nonnegative_fraction_dist {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    |x / (1 + x) - y / (1 + y)| ≤ |x - y| := by
  have hd : 0 < (1 + x) * (1 + y) := by positivity
  have he : x / (1 + x) - y / (1 + y) = (x - y) / ((1 + x) * (1 + y)) := by
    field_simp
    ring
  rw [he, abs_div, abs_of_pos hd]
  apply (div_le_iff₀ hd).mpr
  exact le_mul_of_one_le_right (abs_nonneg _) (by nlinarith)

/-- Compression decreases distances across zero. -/
theorem opposite_sign_compress_dist {x y : ℝ} (hx : 0 ≤ x) (hy : y ≤ 0) :
    |compress x - compress y| ≤ |x - y| := by
  have hxp : 0 ≤ x / (1 + x) := by positivity
  have hyp : y / (1 + -y) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg hy (by linarith)
  have hxb : x / (1 + x) ≤ x := div_le_self hx (by linarith)
  have hyb : -y / (1 + -y) ≤ -y := div_le_self (by linarith) (by linarith)
  rw [compress_eq, compress_eq, abs_of_nonneg hx, abs_of_nonpos hy,
    abs_of_nonneg (by linarith : 0 ≤ x / (1 + x) - y / (1 + -y)),
    abs_of_nonneg (by linarith : 0 ≤ x - y)]
  rw [neg_div] at hyb
  linarith

/-- The new distance never exceeds ordinary real distance. -/
theorem metric_dist_le (x y : ℝ) : metric.dist x y ≤ dist x y := by
  change |compress x - compress y| ≤ |x - y|
  by_cases hx : 0 ≤ x
  · by_cases hy : 0 ≤ y
    · simpa only [compress_eq, abs_of_nonneg hx, abs_of_nonneg hy] using
        nonnegative_fraction_dist hx hy
    · exact opposite_sign_compress_dist hx (le_of_not_ge hy)
  · have hx' : x ≤ 0 := le_of_not_ge hx
    by_cases hy : 0 ≤ y
    · simpa only [abs_sub_comm] using opposite_sign_compress_dist hy hx'
    · have hy' : y ≤ 0 := le_of_not_ge hy
      simpa only [compress_eq, abs_of_nonpos hx', abs_of_nonpos hy', neg_div,
        neg_sub_neg, abs_sub_comm] using
        nonnegative_fraction_dist (neg_nonneg.mpr hx') (neg_nonneg.mpr hy')

/-- The distance formula on natural numbers. -/
theorem metric_dist_nat (n m : ℕ) :
    metric.dist (n : ℝ) m =
      |(n : ℝ) - m| / ((1 + (n : ℝ)) * (1 + (m : ℝ))) := by
  simp only [metric_dist, abs_of_nonneg (show (0 : ℝ) ≤ n by positivity),
    abs_of_nonneg (show (0 : ℝ) ≤ m by positivity)]
  have he : (n : ℝ) / (1 + n) - m / (1 + m) =
      ((n : ℝ) - m) / ((1 + n) * (1 + m)) := by
    field_simp
    ring
  rw [he, abs_div, abs_of_pos (by positivity : 0 < (1 + (n : ℝ)) * (1 + (m : ℝ)))]

/-- Compressed natural numbers tend to the missing endpoint one. -/
theorem tendsto_compress_nat : Tendsto (fun n : ℕ ↦ compress n) atTop (𝓝 1) := by
  have he (n : ℕ) : compress (n : ℝ) = 1 - 1 / ((n : ℝ) + 1) := by
    rw [compress_eq, abs_of_nonneg (Nat.cast_nonneg n)]
    field_simp
    ring
  simp_rw [he]
  simpa using tendsto_const_nhds.sub (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- The integer enumeration is Cauchy for the compressed metric. -/
theorem metric_cauchy_nat :
    @CauchySeq ℝ ℕ metric.toUniformSpace inferInstance (fun n ↦ (n : ℝ)) := by
  apply (@Metric.cauchySeq_iff ℝ ℕ metric.toPseudoMetricSpace
    inferInstance inferInstance (fun n ↦ (n : ℝ))).mpr
  exact Metric.cauchySeq_iff.mp tendsto_compress_nat.cauchySeq

/-- This Cauchy sequence has no limit in the real carrier. -/
theorem metric_nat_not_tendsto (x : ℝ) : ¬Tendsto (fun n : ℕ ↦ (n : ℝ)) atTop (𝓝 x) := by
  intro h
  have hx : compress x = 1 := tendsto_nhds_unique
    (isEmbedding_compress.continuous.tendsto x |>.comp h) tendsto_compress_nat
  exact (intervalHomeomorph x).property.2.ne hx

/-- It has no cluster point either. -/
theorem metric_nat_not_mapClusterPt (x : ℝ) :
    ¬MapClusterPt x atTop (fun n : ℕ ↦ (n : ℝ)) := by
  intro h
  apply metric_nat_not_tendsto x
  exact @le_nhds_of_cauchy_adhp ℝ metric.toUniformSpace _ x metric_cauchy_nat h

end TopologyByExample.CompressedRealMetric

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.BoundedMetrics
section _Consolidated_010

/-!
# Two bounded metrics inducing the original topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.BoundedMetrics

/-- Compress a nonnegative distance into the half-open unit interval. -/
def fraction (r : ℝ) : ℝ := r / (1 + r)

/-- Fractional compression preserves strict comparisons of nonnegative numbers. -/
theorem fraction_lt_fraction {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    fraction a < fraction b ↔ a < b := by
  rw [fraction, fraction, div_lt_div_iff₀ (by positivity) (by positivity)]
  constructor <;> intro h <;> nlinarith

/-- Fractional compression is monotone on nonnegative numbers. -/
theorem fraction_le_fraction {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a ≤ b) :
    fraction a ≤ fraction b := by
  rw [fraction, fraction, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

/-- Fractional compression never increases a nonnegative number. -/
theorem fraction_le {a : ℝ} (ha : 0 ≤ a) : fraction a ≤ a :=
  div_le_self ha (by linarith)

/-- A positive input has positive fractional compression. -/
theorem fraction_pos {a : ℝ} (ha : 0 < a) : 0 < fraction a := by
  exact div_pos ha (by linarith)

/-- Every compressed nonnegative number is strictly less than one. -/
theorem fraction_lt_one {a : ℝ} (ha : 0 ≤ a) : fraction a < 1 := by
  rw [fraction, div_lt_one (by positivity)]
  linarith

/-- Fractional compression is subadditive on nonnegative inputs. -/
theorem fraction_add_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    fraction (a + b) ≤ fraction a + fraction b := by
  unfold fraction
  rw [add_div]
  apply add_le_add
  · exact div_le_div_of_nonneg_left ha (by positivity) (by linarith)
  · exact div_le_div_of_nonneg_left hb (by positivity) (by linarith)

variable {X : Type*} [MetricSpace X]

/-- The fractionally compressed distance. -/
def fractionDist (x y : X) : ℝ := fraction (dist x y)

/-- The distance truncated at one. -/
def cappedDist (x y : X) : ℝ := min (dist x y) 1

/-- The compressed distance satisfies the triangle inequality. -/
theorem fractionDist_triangle (x y z : X) :
    fractionDist x z ≤ fractionDist x y + fractionDist y z :=
  (fraction_le_fraction dist_nonneg (add_nonneg dist_nonneg dist_nonneg)
    (dist_triangle x y z)).trans (fraction_add_le dist_nonneg dist_nonneg)

/-- The truncated distance satisfies the triangle inequality. -/
theorem cappedDist_triangle (x y z : X) :
    cappedDist x z ≤ cappedDist x y + cappedDist y z := by
  unfold cappedDist
  have htri := dist_triangle x y z
  have hxy : 0 ≤ dist x y := dist_nonneg
  have hyz : 0 ≤ dist y z := dist_nonneg
  by_cases hx : 1 ≤ dist x y
  · rw [min_eq_right hx]
    exact (min_le_right _ _).trans (le_add_of_nonneg_right (le_min hyz zero_le_one))
  by_cases hy : 1 ≤ dist y z
  · rw [min_eq_right hy]
    exact (min_le_right _ _).trans (le_add_of_nonneg_left (le_min hxy zero_le_one))
  rw [min_eq_left (le_of_not_ge hx), min_eq_left (le_of_not_ge hy)]
  exact (min_le_left _ _).trans htri

/-- The compressed balls give exactly the original open sets. -/
theorem fractionDist_open_iff (s : Set X) :
    IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, fractionDist x y < ε → y ∈ s := by
  rw [Metric.isOpen_iff]
  constructor
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨fraction ε, fraction_pos hε, fun y hy ↦ hsub ?_⟩
    have hd := (fraction_lt_fraction dist_nonneg hε.le).mp hy
    simpa only [Metric.mem_ball, dist_comm] using hd
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨ε, hε, fun y hy ↦ hsub y ?_⟩
    exact (fraction_le dist_nonneg).trans_lt (by simpa only [Metric.mem_ball, dist_comm] using hy)

/-- The truncated balls give exactly the original open sets. -/
theorem cappedDist_open_iff (s : Set X) :
    IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, cappedDist x y < ε → y ∈ s := by
  rw [Metric.isOpen_iff]
  constructor
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨min ε 1, lt_min hε zero_lt_one, fun y hy ↦ hsub ?_⟩
    have hd : dist x y < ε := by
      by_contra hn
      have hle : min ε 1 ≤ min (dist x y) 1 := min_le_min (le_of_not_gt hn) le_rfl
      exact not_lt_of_ge hle hy
    simpa only [Metric.mem_ball, dist_comm] using hd
  · intro h x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    refine ⟨ε, hε, fun y hy ↦ hsub y ?_⟩
    exact (min_le_left _ _).trans_lt (by simpa only [Metric.mem_ball, dist_comm] using hy)

/-- The actual metric with distance `d / (1 + d)`, compatible with the original topology. -/
@[instance_reducible]
def fractionMetric (X : Type*) [MetricSpace X] : MetricSpace X :=
  MetricSpace.ofDistTopology fractionDist (by intro x; simp [fractionDist, fraction])
    (by intro x y; simp [fractionDist, dist_comm]) fractionDist_triangle fractionDist_open_iff
    (by
      intro x y h
      apply eq_of_dist_eq_zero
      have hden : 1 + dist x y ≠ 0 := by positivity
      simpa [fractionDist, fraction, hden] using h)

/-- The actual metric with distance `min(d,1)`, compatible with the original topology. -/
@[instance_reducible]
def cappedMetric (X : Type*) [MetricSpace X] : MetricSpace X :=
  MetricSpace.ofDistTopology cappedDist (by intro x; simp [cappedDist])
    (by intro x y; simp [cappedDist, dist_comm]) cappedDist_triangle cappedDist_open_iff
    (by
      intro x y h
      apply eq_of_dist_eq_zero
      have hle : min (dist x y) 1 ≤ 0 := le_of_eq h
      rcases min_le_iff.mp hle with hd | hd
      · exact le_antisymm hd dist_nonneg
      · norm_num at hd)

/-- Fractional compression preserves the topological structure. -/
theorem fractionMetric_topology (X : Type*) [MetricSpace X] :
    (fractionMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) := rfl

/-- Truncation at one preserves the topological structure. -/
theorem cappedMetric_topology (X : Type*) [MetricSpace X] :
    (cappedMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) := rfl

/-- The identity identifies the compressed metric topology with the original topology. -/
def fractionHomeomorph (X : Type*) [MetricSpace X] :
    @Homeomorph X X (fractionMetric X).toUniformSpace.toTopologicalSpace inferInstance :=
  Homeomorph.refl X

/-- The identity identifies the truncated metric topology with the original topology. -/
def cappedHomeomorph (X : Type*) [MetricSpace X] :
    @Homeomorph X X (cappedMetric X).toUniformSpace.toTopologicalSpace inferInstance :=
  Homeomorph.refl X

/-- The first construction has exactly the advertised distance formula. -/
theorem fractionMetric_dist (x y : X) :
    (fractionMetric X).dist x y = dist x y / (1 + dist x y) := rfl

/-- The second construction has exactly the advertised distance formula. -/
theorem cappedMetric_dist (x y : X) :
    (cappedMetric X).dist x y = min (dist x y) 1 := rfl

/-- All distances in the fractionally compressed metric are less than one. -/
theorem fractionMetric_dist_lt_one (x y : X) : (fractionMetric X).dist x y < 1 :=
  fraction_lt_one dist_nonneg

/-- All distances in the truncated metric are at most one. -/
theorem cappedMetric_dist_le_one (x y : X) : (cappedMetric X).dist x y ≤ 1 :=
  min_le_right _ _

/-- The fractional homeomorphism is the identity on points. -/
theorem fractionHomeomorph_apply (x : X) : fractionHomeomorph X x = x := rfl

/-- The truncated homeomorphism is the identity on points. -/
theorem cappedHomeomorph_apply (x : X) : cappedHomeomorph X x = x := rfl

/-- The fractional metric has the stated formula, unit bound, and original topology. -/
theorem fractionMetric_spec (X : Type*) [MetricSpace X] :
    (∀ x y : X, (fractionMetric X).dist x y = dist x y / (1 + dist x y) ∧
      (fractionMetric X).dist x y < 1) ∧
    (fractionMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) :=
  ⟨fun x y ↦ ⟨fractionMetric_dist x y, fractionMetric_dist_lt_one x y⟩, rfl⟩

/-- The truncated metric has the stated formula, unit bound, and original topology. -/
theorem cappedMetric_spec (X : Type*) [MetricSpace X] :
    (∀ x y : X, (cappedMetric X).dist x y = min (dist x y) 1 ∧
      (cappedMetric X).dist x y ≤ 1) ∧
    (cappedMetric X).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) :=
  ⟨fun x y ↦ ⟨cappedMetric_dist x y, cappedMetric_dist_le_one x y⟩, rfl⟩

end TopologyByExample.BoundedMetrics

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.BoundedMetricExamples
section _Consolidated_011

/-!
# Total boundedness and balls for bounded metrics

The compressed real metric need not be totally bounded. For the capped metric,
the closure of a unit open ball need not be the corresponding closed ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Metric
namespace TopologyByExample.BoundedMetrics

/-- The bounded fractional metric on the real line is not totally bounded. -/
theorem real_fraction_not_totallyBounded :
    ¬ @TotallyBounded ℝ (fractionMetric ℝ).toUniformSpace univ := by
  intro h
  obtain ⟨t, ht, hcover⟩ :=
    (@Metric.totallyBounded_iff ℝ (fractionMetric ℝ).toPseudoMetricSpace univ).mp h
      (1 / 2) (by norm_num)
  obtain ⟨M, hM⟩ := ht.bddAbove
  obtain ⟨y, hy, hball⟩ := mem_iUnion₂.mp (hcover (mem_univ (M + 2)))
  change fraction (dist (M + 2) y) < 1 / 2 at hball
  have hsmall : dist (M + 2) y < 1 :=
    (fraction_lt_fraction dist_nonneg zero_le_one).mp (by
      norm_num [fraction] at hball ⊢
      exact hball)
  rw [Real.dist_eq] at hsmall
  have habs := (abs_lt.mp hsmall).2
  have hle := hM hy
  linarith

/-- The capped unit open ball about zero is the usual open interval. -/
theorem real_capped_unit_ball :
    @Metric.ball ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1 = Ioo (-1) 1 := by
  ext x
  change min (dist x 0) 1 < 1 ↔ -1 < x ∧ x < 1
  simp [min_lt_iff, abs_lt]

/-- Its closure, in the same topology, is the usual closed interval. -/
theorem real_closure_capped_unit_ball :
    closure (@Metric.ball ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1) = Icc (-1) 1 := by
  rw [real_capped_unit_ball, closure_Ioo (by norm_num : (-1 : ℝ) ≠ 1)]

/-- The corresponding capped closed ball contains every real number. -/
theorem real_capped_unit_closedBall :
    @Metric.closedBall ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1 = univ := by
  ext x
  change min (dist x 0) 1 ≤ 1 ↔ True
  exact iff_true_intro (min_le_right _ _)

/-- The open-ball closure is strictly smaller than the closed ball. -/
theorem real_capped_ball_closure_ne_closedBall :
    closure (@Metric.ball ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1) ≠
      @Metric.closedBall ℝ (cappedMetric ℝ).toPseudoMetricSpace 0 1 := by
  rw [real_closure_capped_unit_ball, real_capped_unit_closedBall]
  intro h
  have hx : (2 : ℝ) ∈ Icc (-1) 1 := h.symm ▸ mem_univ 2
  norm_num at hx

section Iteration
variable (X : Type*) [MetricSpace X]

/-- Repeated fractional compression, starting at the original metric. -/
@[instance_reducible]
def iteratedMetric : ℕ → MetricSpace X
  | 0 => inferInstance
  | n + 1 => @fractionMetric X (iteratedMetric n)

/-- Every iteration preserves the original topology. -/
theorem iteratedMetric_topology (n : ℕ) :
    (iteratedMetric X n).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

/-- Every positive iterate is bounded by one. -/
theorem iteratedMetric_dist_lt_one (n : ℕ) (x y : X) :
    (iteratedMetric X (n + 1)).dist x y < 1 :=
  @fractionMetric_dist_lt_one X (iteratedMetric X n) x y

/-- The exact distance after `n` fractional compressions. -/
theorem iteratedMetric_dist (n : ℕ) (x y : X) :
    (iteratedMetric X n).dist x y = dist x y / (1 + (n : ℝ) * dist x y) := by
  induction n with
  | zero => simp
  | succ n ih =>
    change fraction ((iteratedMetric X n).dist x y) = _
    rw [ih]
    unfold fraction
    push_cast
    have h : 0 < 1 + (n : ℝ) * dist x y := by positivity
    have h' : 0 < 1 + ((n : ℝ) + 1) * dist x y := by positivity
    field_simp
    ring

end Iteration
end TopologyByExample.BoundedMetrics

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.RealLineIllustrations
section _Consolidated_012

/-!
# Exact statements for the real-line illustrations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.BookIllustrations

/-- Infinite accumulation without condensation in the reciprocal-interval union. -/
theorem reciprocal_accumulation :
    AccPt (0 : ℝ) (𝓟 ReciprocalSubsets.intervalUnion) ∧
    (∀ U ∈ 𝓝 (0 : ℝ), (U ∩ ReciprocalSubsets.intervalUnion).Infinite) ∧
    ∃ U ∈ 𝓝 (0 : ℝ), (U ∩ ReciprocalSubsets.intervalUnion).Countable :=
  ⟨BookReciprocals.accPt_intervalUnion, fun _ h ↦ BookReciprocals.infinite_intervalUnion_in_nhds h,
    BookReciprocals.countable_intervalUnion_in_some_nhds⟩

/-- The reciprocal sequence is Cauchy without a cluster point in its own subspace. -/
theorem reciprocal_sequence :
    CauchySeq BookReciprocals.sequence ∧
    (∀ x, ¬MapClusterPt x atTop BookReciprocals.sequence) ∧
    ¬CompleteSpace ReciprocalSubsets.reciprocalSet :=
  ⟨BookReciprocals.cauchySeq_sequence, BookReciprocals.not_mapClusterPt_sequence,
    BookReciprocals.not_completeSpace_reciprocal⟩

/-- A continuous bijection between a discrete set and the convergent sequence. -/
theorem harmonic_bijection :
    Function.Bijective BookConvergentSequence.enumeration ∧
    Continuous BookConvergentSequence.enumeration ∧ IsEmpty (ℕ ≃ₜ FortSpaces.harmonicSet) :=
  ⟨BookConvergentSequence.enumeration_bijective, BookConvergentSequence.continuous_enumeration,
    BookConvergentSequence.not_homeomorphic⟩

/-- The specific even-reciprocal witness to failure of extremal disconnectedness. -/
theorem even_reciprocals :
    IsOpen (range BookConvergentSequence.evenPoint) ∧
    closure (range BookConvergentSequence.evenPoint) =
      insert BookConvergentSequence.zeroPoint (range BookConvergentSequence.evenPoint) ∧
    ¬IsOpen (closure (range BookConvergentSequence.evenPoint)) :=
  ⟨BookConvergentSequence.isOpen_range_evenPoint, BookConvergentSequence.closure_evenPoint,
    BookConvergentSequence.not_isOpen_closure_evenPoint⟩

/-- The alternating enumeration has zero as a cluster point but not as a limit. -/
theorem alternating_sequence :
    range BookReciprocals.alternating = AlternatingReciprocals.subset ∧
    AccPt (0 : ℝ) (𝓟 (range BookReciprocals.alternating)) ∧
    (∀ U ∈ 𝓝 (0 : ℝ), (U ∩ range BookReciprocals.alternating).Infinite) ∧
    MapClusterPt (0 : ℝ) atTop BookReciprocals.alternating ∧
    ¬Tendsto BookReciprocals.alternating atTop (𝓝 (0 : ℝ)) :=
  ⟨BookReciprocals.range_alternating, BookReciprocals.accPt_alternating_range,
    fun _ h ↦ BookReciprocals.infinite_alternating_in_nhds h,
    BookReciprocals.alternating_cluster_zero,
    BookReciprocals.alternating_not_tendsto_zero⟩

/-- The shrinking intervals and the failure of interior to preserve countable intersections. -/
theorem shrinking_intervals :
    (∀ n, Nonempty (BookIntervals.shrinking n ≃ₜ ℝ)) ∧
    (⋂ n, BookIntervals.shrinking n) = {1} ∧
    interior (⋂ n, BookIntervals.shrinking n) = ∅ ∧
    (⋂ n, interior (BookIntervals.shrinking n)) = {1} :=
  ⟨fun n ↦ ⟨BookIntervals.shrinkingHomeomorph n⟩, BookIntervals.iInter_shrinking,
    BookIntervals.interior_iInter_shrinking, BookIntervals.iInter_interior_shrinking⟩

/-- A union of two regular open intervals need not be regular open. -/
theorem regular_open_union :
    interior (closure BookIntervals.leftOpen) = BookIntervals.leftOpen ∧
    interior (closure BookIntervals.rightOpen) = BookIntervals.rightOpen ∧
    PuncturedInterval.subset ≠ interior (closure PuncturedInterval.subset) :=
  ⟨BookIntervals.component_interiors_closures.1, BookIntervals.component_interiors_closures.2,
    BookIntervals.punctured_ne_interior_closure⟩

/-- Regular closed intervals and their intersection and interior-of-union comparisons. -/
theorem adjoining_closed_intervals :
    closure (interior (Icc (0 : ℝ) (1 / 2))) = Icc 0 (1 / 2) ∧
    closure (interior (Icc (1 / 2 : ℝ) 1)) = Icc (1 / 2) 1 ∧
    Icc (0 : ℝ) (1 / 2) ∩ Icc (1 / 2) 1 = {1 / 2} ∧
    closure (interior ({1 / 2} : Set ℝ)) ≠ {1 / 2} ∧
    interior (Icc (0 : ℝ) (1 / 2)) ∪ interior (Icc (1 / 2) 1) = PuncturedInterval.subset ∧
    interior (Icc (0 : ℝ) (1 / 2) ∪ Icc (1 / 2) 1) = Ioo 0 1 :=
  ⟨BookIntervals.component_closures_interiors.1, BookIntervals.component_closures_interiors.2,
    BookIntervals.closed_intersection, BookIntervals.singleton_not_regularClosed,
    BookIntervals.interiors_union, BookIntervals.interior_union⟩

/-- Mutual embeddings do not imply homeomorphism, even for two real intervals. -/
theorem mutual_interval_embeddings :
    IsEmbedding BookEmbeddings.openToClosed ∧ IsEmbedding BookEmbeddings.closedToOpen ∧
    range (fun x ↦ (BookEmbeddings.closedToOpen x).val) = Icc (1 / 4 : ℝ) (3 / 4) ∧
    IsEmpty (Ioo (0 : ℝ) 1 ≃ₜ Icc (0 : ℝ) 1) :=
  ⟨BookEmbeddings.isEmbedding_openToClosed, BookEmbeddings.isEmbedding_closedToOpen,
    BookEmbeddings.range_closedToOpen_val, BookEmbeddings.not_homeomorphic_intervals⟩

/-- An ordinary complete and a reciprocal incomplete metric with the same discrete topology. -/
theorem reciprocal_metric :
    (∀ n m, BookReciprocals.reciprocalMetric.dist n m =
      |(n : ℝ) - m| / (((n : ℝ) + 1) * ((m : ℝ) + 1))) ∧
    BookReciprocals.reciprocalMetric.toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace ℕ) ∧
    ¬@CompleteSpace ℕ BookReciprocals.reciprocalMetric.toUniformSpace ∧ CompleteSpace ℕ ∧
    @CauchySeq ℕ ℕ BookReciprocals.reciprocalMetric.toUniformSpace inferInstance (fun n ↦ n) :=
  ⟨BookReciprocals.reciprocalMetric_dist, BookReciprocals.reciprocalMetric_topology,
    BookReciprocals.reciprocalMetric_not_complete, BookReciprocals.ordinaryMetric_complete,
    BookReciprocals.reciprocalMetric_cauchy⟩

/-- The closure of a capped open ball differs from the corresponding closed ball. -/
theorem capped_balls :
    @Metric.ball ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1 = Ioo (-1) 1 ∧
    closure (@Metric.ball ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1) =
      Icc (-1) 1 ∧
    @Metric.closedBall ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1 = univ :=
  ⟨BoundedMetrics.real_capped_unit_ball, BoundedMetrics.real_closure_capped_unit_ball,
    BoundedMetrics.real_capped_unit_closedBall⟩

/-- The exact topology and distances of every fractional iteration. -/
theorem iterated_metrics (X : Type*) [MetricSpace X] (n : ℕ) :
    (BoundedMetrics.iteratedMetric X n).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) ∧
    (∀ x y : X, (BoundedMetrics.iteratedMetric X n).dist x y =
      dist x y / (1 + (n : ℝ) * dist x y)) ∧
    ∀ x y : X, (BoundedMetrics.iteratedMetric X (n + 1)).dist x y < 1 :=
  ⟨BoundedMetrics.iteratedMetric_topology X n, BoundedMetrics.iteratedMetric_dist X n,
    BoundedMetrics.iteratedMetric_dist_lt_one X n⟩

/-- The compressed real metric's explicit Cauchy sequence and distance comparison. -/
theorem compressed_sequence :
    (∀ x y : ℝ, CompressedRealMetric.metric.dist x y ≤ dist x y) ∧
    @CauchySeq ℝ ℕ CompressedRealMetric.metric.toUniformSpace inferInstance
      (fun n ↦ (n : ℝ)) ∧
    ∀ x : ℝ, ¬MapClusterPt x atTop (fun n : ℕ ↦ (n : ℝ)) :=
  ⟨CompressedRealMetric.metric_dist_le, CompressedRealMetric.metric_cauchy_nat,
    CompressedRealMetric.metric_nat_not_mapClusterPt⟩

end TopologyByExample.BookIllustrations

end
end _Consolidated_012
