/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Finset.Image
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Topology.Algebra.Order.Group
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.LocallyFinite
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.NotNormal
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Sets.Closeds
public import Mathlib.Topology.Subpath
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle06
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle01`

Consolidated from 39 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ArcConnectedExamples
section _Consolidated_001

/-!
# Arc connectedness of convex sets and countability obstructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {E : Type*} [AddCommGroup E] [Module ℝ E]
  [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E]

/-- Straight segments give injective paths between distinct points of a convex set. -/
theorem injectivelyPathConnectedSpace_of_convex {s : Set E}
    (hs : Convex ℝ s) : InjectivelyPathConnectedSpace s := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : (x : E) ≠ (y : E) := fun h ↦ hxy (Subtype.ext h)
  let p := Path.segment (x : E) (y : E)
  have hp : ∀ t, p t ∈ s := fun t ↦
    hs.segment_subset x.property y.property (by rw [← Path.range_segment]; exact mem_range_self t)
  let q : Path x y :=
    { toFun := fun t ↦ ⟨p t, hp t⟩
      continuous_toFun := p.continuous.subtype_mk hp
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact ⟨q, fun a b h ↦ Path.segment_injective_of_ne hne (congrArg Subtype.val h)⟩

/-- Real topological vector spaces are arc connected. -/
theorem injectivelyPathConnectedSpace_of_real_vector_space : InjectivelyPathConnectedSpace E :=
  ⟨fun x y hxy ↦ ⟨Path.segment x y, Path.segment_injective_of_ne hxy⟩⟩

/-- Real normed spaces have open convex balls as an arc-connected neighborhood basis. -/
theorem locallyInjectivelyPathConnectedSpace_of_normedSpace {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] : LocallyInjectivelyPathConnectedSpace F := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 hU x hx
  exact ⟨Metric.ball x r, Metric.isOpen_ball, Metric.mem_ball_self hr, hsub,
    injectivelyPathConnectedSpace_of_convex (convex_ball x r)⟩

/-- An arc-connected countable space has at most one point. -/
theorem subsingleton_of_countable_of_injectivelyPathConnectedSpace {X : Type*} [TopologicalSpace X]
    [Countable X] [InjectivelyPathConnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hcount : Countable unitInterval := hp.countable
  have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [Cardinal.mk_unitInterval] at hle
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle

/-- Countable spaces with two distinct points cannot be arc connected. -/
theorem not_injectivelyPathConnectedSpace_of_countable_of_nontrivial {X : Type*}
    [TopologicalSpace X]
    [Countable X] [Nontrivial X] : ¬ InjectivelyPathConnectedSpace X := by
  intro h
  have := subsingleton_of_countable_of_injectivelyPathConnectedSpace (X := X)
  exact not_subsingleton X this

/-- The closed unit interval is arc connected. -/
theorem injectivelyPathConnectedSpace_unitInterval : InjectivelyPathConnectedSpace unitInterval :=
  injectivelyPathConnectedSpace_of_convex (convex_Icc (0 : ℝ) 1)

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArcIndiscreteProduct
section _Consolidated_002

/-!
# Injective paths using a large indiscrete factor

A path in the first factor can be made injective by giving its interior points distinct
labels in an indiscrete second factor. A real injection supplies enough labels avoiding
the prescribed endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*}

private theorem exists_interval_embedding_avoiding (e : ℝ ↪ Y) (i j : Y) :
    ∃ f : unitInterval ↪ Y, (∀ t, f t ≠ i) ∧ ∀ t, f t ≠ j := by
  let r := max (Function.invFun e i) (Function.invFun e j) + 1
  let f : unitInterval ↪ Y :=
    ⟨fun t ↦ e ((t : ℝ) + r), fun _ _ h ↦ Subtype.ext (add_right_cancel (e.injective h))⟩
  refine ⟨f, ?_, ?_⟩
  · intro t h
    have he := congrArg (Function.invFun e) h
    change Function.invFun e (e ((t : ℝ) + r)) = Function.invFun e i at he
    rw [Function.leftInverse_invFun e.injective] at he
    have := le_max_left (Function.invFun e i) (Function.invFun e j)
    have := t.property.1
    dsimp [r] at he
    linarith
  · intro t h
    have he := congrArg (Function.invFun e) h
    change Function.invFun e (e ((t : ℝ) + r)) = Function.invFun e j at he
    rw [Function.leftInverse_invFun e.injective] at he
    have := le_max_right (Function.invFun e i) (Function.invFun e j)
    have := t.property.1
    dsimp [r] at he
    linarith

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- A path becomes injective after adding labels from an indiscrete factor containing
an injection of the reals, provided its prescribed product endpoints are distinct. -/
theorem Path.exists_injective_prod_indiscrete [IndiscreteTopology Y]
    {x y : X} (p : Path x y) (e : ℝ ↪ Y) (i j : Y) (hne : (x, i) ≠ (y, j)) :
    ∃ q : Path (x, i) (y, j), Function.Injective q := by
  classical
  obtain ⟨f, hfi, hfj⟩ := exists_interval_embedding_avoiding e i j
  let q : Path i j :=
    { toFun := fun t ↦ if t = 0 then i else if t = 1 then j else f t
      continuous_toFun := continuous_of_indiscreteTopology
      source' := by simp
      target' := by simp }
  refine ⟨p.prod q, ?_⟩
  intro s t h
  have hfst : p s = p t := congrArg Prod.fst h
  have hsnd : q s = q t := congrArg Prod.snd h
  by_cases hs₀ : s = 0
  · subst s
    by_cases ht₀ : t = 0
    · exact ht₀.symm
    by_cases ht₁ : t = 1
    · subst t
      exact (hne (Prod.ext (by simpa using hfst) (by simpa [q] using hsnd))).elim
    · exact (hfi t (by simpa [q, ht₀, ht₁] using hsnd.symm)).elim
  by_cases hs₁ : s = 1
  · subst s
    by_cases ht₀ : t = 0
    · subst t
      exact (hne (Prod.ext (by simpa using hfst.symm) (by simpa [q] using hsnd.symm))).elim
    by_cases ht₁ : t = 1
    · exact ht₁.symm
    · exact (hfj t (by simpa [q, ht₀, ht₁] using hsnd.symm)).elim
  by_cases ht₀ : t = 0
  · subst t
    exact (hfi s (by simpa [q, hs₀, hs₁] using hsnd)).elim
  by_cases ht₁ : t = 1
  · subst t
    exact (hfj s (by simpa [q, hs₀, hs₁] using hsnd)).elim
  exact f.injective (by simpa [q, hs₀, hs₁, ht₀, ht₁] using hsnd)

/-- A path-connected space times an indiscrete space containing an injection of the reals
is arc connected, with the empty space allowed. -/
theorem injectivelyPathConnectedSpace_prod_indiscrete_of_real_embedding [PathPreconnectedSpace X]
    [IndiscreteTopology Y] (e : ℝ ↪ Y) : InjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, i⟩ ⟨y, j⟩ hne ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  exact Path.exists_injective_prod_indiscrete p e i j hne

/-- A path-connected space times an indiscrete space of cardinality at least continuum
is arc connected, with the empty space allowed. -/
theorem injectivelyPathConnectedSpace_prod_indiscrete_of_not_small [PathPreconnectedSpace X]
    [IndiscreteTopology Y] (hY : ¬CardinalityLessThanContinuum Y) :
    InjectivelyPathConnectedSpace (X × Y) := by
  have hcard : Cardinal.continuum ≤ Cardinal.mk Y := not_lt.mp hY
  have he : Nonempty (ℝ ↪ Y) := Cardinal.lift_mk_le'.mp (by
    simpa only [Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_id'] using hcard)
  exact injectivelyPathConnectedSpace_prod_indiscrete_of_real_embedding he.some

/-- An indiscrete space of cardinality at least continuum times a path-connected space
is arc connected, with the empty space allowed. -/
theorem injectivelyPathConnectedSpace_indiscrete_prod_of_not_small [PathPreconnectedSpace X]
    [IndiscreteTopology Y] (hY : ¬CardinalityLessThanContinuum Y) :
    InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    (injectivelyPathConnectedSpace_prod_indiscrete_of_not_small hY)

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ArcLikeApproximation
section _Consolidated_003

/-!
# Small fibers and approximate factorization through an interval

A compact-domain map with small fibers has uniform small preimages of
sufficiently small target sets. A continuous interval-valued function can be
approximated through any sufficiently small-fiber interval quotient. The
approximating function is constructed from a finite partition of unity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open scoped BigOperators

namespace TopologyByExample.ArcLike

/-- Fibers have pairwise distances strictly less than the specified scale. -/
def HasSmallFibers {X Y : Type*} [PseudoMetricSpace X] (f : X → Y) (ε : ℝ) : Prop :=
  ∀ x y, f x = f y → dist x y < ε

/-- Small fibers on a compact domain have uniform small inverse images of close target pairs. -/
theorem HasSmallFibers.exists_uniform_control {X Y : Type*} [MetricSpace X]
    [CompactSpace X] [MetricSpace Y] {f : X → Y} {ε : ℝ}
    (hf : Continuous f) (hsmall : HasSmallFibers f ε) :
    ∃ δ > 0, ∀ x y, dist (f x) (f y) < δ → dist x y < ε := by
  let K : Set (X × X) := {p | ε ≤ dist p.1 p.2}
  have hK : IsCompact K :=
    (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).isCompact
  by_cases hne : K.Nonempty
  · obtain ⟨p, hp, _, hmin⟩ := hK.exists_sInf_image_eq_and_le hne
      ((hf.comp continuous_fst).dist (hf.comp continuous_snd)).continuousOn
    have hpos : 0 < dist (f p.1) (f p.2) := by
      apply dist_pos.mpr
      intro he
      exact not_lt_of_ge hp (hsmall p.1 p.2 he)
    refine ⟨dist (f p.1) (f p.2), hpos, fun x y hxy ↦ ?_⟩
    by_contra h
    exact not_lt_of_ge (hmin (x, y) (not_lt.mp h)) hxy
  · refine ⟨1, zero_lt_one, fun x y _ ↦ ?_⟩
    by_contra h
    exact hne ⟨(x, y), not_lt.mp h⟩

/-- A function with uniformly small variation on fibers can be approximated
through an interval map. -/
theorem exists_approximate_factor_of_fiber_variation {X : Type*} [TopologicalSpace X]
    [CompactSpace X] (g h : C(X, I)) (hh : Function.Surjective h) {η : ℝ} (hη : 0 < η)
    (hvar : ∀ x y, h x = h y → dist (g x) (g y) < η / 2) :
    ∃ f : C(I, I), ∀ x, dist (g x) (f (h x)) < η := by
  classical
  choose a ha using hh
  let U : I → Set I := fun y ↦
    (h '' {x | η / 2 ≤ dist (g x) (g (a y))})ᶜ
  have hU (y : I) : IsOpen (U y) :=
    (h.continuous.isClosedMap _ (isClosed_le continuous_const
      (g.continuous.dist continuous_const))).isOpen_compl
  have hyU (y : I) : y ∈ U y := by
    rintro ⟨x, hx, he⟩
    exact not_lt_of_ge hx (hvar x (a y) (he.trans (ha y).symm))
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover U hU
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hyU y⟩)
  let V : T → Set I := fun y ↦ U y.val
  have hV : (univ : Set I) ⊆ ⋃ y : T, V y := by
    intro y hy
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (hT hy)
    exact mem_iUnion.mpr ⟨⟨z, hz⟩, hyz⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ V (fun y ↦ hU y) hV
  have hsum (y : I) : ∑ i : T, ρ i y = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one (mem_univ y)
  let F : I → ℝ := fun y ↦ ∑ i : T, ρ i y * (g (a i.val) : ℝ)
  have hF : Continuous F := continuous_finsetSum _ fun i _ ↦
    (ρ i).continuous.mul continuous_const
  have hFI (y : I) : F y ∈ I := by
    constructor
    · exact Finset.sum_nonneg fun i _ ↦ mul_nonneg (ρ.nonneg i y) (g (a i.val)).property.1
    · calc
        F y ≤ ∑ i : T, ρ i y * 1 := Finset.sum_le_sum fun i _ ↦
          mul_le_mul_of_nonneg_left (g (a i.val)).property.2 (ρ.nonneg i y)
        _ = 1 := by simpa using hsum y
  refine ⟨⟨fun y ↦ ⟨F y, hFI y⟩, hF.subtype_mk _⟩, fun x ↦ ?_⟩
  change |(g x : ℝ) - F (h x)| < η
  have hbound (i : T) :
      |ρ i (h x) * ((g x : ℝ) - g (a i.val))| ≤ ρ i (h x) * (η / 2) := by
    by_cases hz : ρ i (h x) = 0
    · simp [hz]
    · have hmem : h x ∈ U i.val := hρ i (subset_tsupport _ (by exact hz))
      have hdist : dist (g x) (g (a i.val)) < η / 2 := by
        by_contra he
        exact hmem ⟨x, not_lt.mp he, rfl⟩
      rw [abs_mul, abs_of_nonneg (ρ.nonneg i (h x))]
      exact mul_le_mul_of_nonneg_left hdist.le (ρ.nonneg i (h x))
  calc
    |(g x : ℝ) - F (h x)| = |∑ i : T, ρ i (h x) * ((g x : ℝ) - g (a i.val))| := by
      congr 1
      simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum, one_mul, F]
    _ ≤ ∑ i : T, |ρ i (h x) * ((g x : ℝ) - g (a i.val))| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i : T, ρ i (h x) * (η / 2) := Finset.sum_le_sum fun i _ ↦ hbound i
    _ = η / 2 := by rw [← Finset.sum_mul, hsum, one_mul]
    _ < η := half_lt_self hη

/-- Every continuous interval-valued map on a compact metric space factors approximately through
all sufficiently small-fiber continuous interval surjections. -/
theorem exists_approximate_interval_factor {X : Type*} [MetricSpace X] [CompactSpace X]
    (g : C(X, I)) {η : ℝ} (hη : 0 < η) :
    ∃ ε > 0, ∀ h : C(X, I), Function.Surjective h → HasSmallFibers h ε →
      ∃ f : C(I, I), ∀ x, dist (g x) (f (h x)) < η := by
  obtain ⟨ε, hε, hg⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) (η / 2) (half_pos hη)
  refine ⟨ε, hε, fun h hh hsmall ↦ exists_approximate_factor_of_fiber_variation g h hh hη ?_⟩
  intro x y he
  exact hg (hsmall x y he)

end TopologyByExample.ArcLike

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ArcLikePlaneCharts
section _Consolidated_004

/-!
# Approximating interval traversals by ambient plane charts

The previously constructed traversal chart realizes any continuous interval
map as the horizontal part of an embedded arc with an arbitrarily small
vertical displacement. Composing with an ambient chart preserves this uniform
approximation, by uniform continuity on a fixed compact rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.ArcLike

/-- Extend the real coordinate of an interval map constantly beyond its endpoints. -/
def intervalExtension (f : C(I, I)) : C(ℝ, ℝ) where
  toFun := IccExtend zero_le_one (fun t ↦ (f t : ℝ))
  continuous_toFun := (continuous_subtypeVal.comp f.continuous).Icc_extend'

/-- The extension agrees with the interval map on its domain. -/
theorem intervalExtension_apply (f : C(I, I)) (t : I) :
    intervalExtension f t = (f t : ℝ) :=
  IccExtend_val zero_le_one (fun s : I ↦ (f s : ℝ)) t

/-- A traversal followed by an ambient plane chart can be uniformly approximated
by another chart. -/
theorem exists_approximating_plane_chart (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)) (f : C(I, I))
    {ε : ℝ} (hε : 0 < ε) : ∃ G : (ℝ × ℝ) ≃ₜ (ℝ × ℝ),
      ∀ t : I, dist (G ((t : ℝ), 0)) (H ((f t : ℝ), 0)) < ε := by
  let K : Set (ℝ × ℝ) := Icc 0 1 ×ˢ Icc (-1) 1
  have hK : IsCompact K := isCompact_Icc.prod isCompact_Icc
  obtain ⟨δ, hδ, hcontrol⟩ := Metric.uniformContinuousOn_iff.mp
    (hK.uniformContinuousOn_of_continuous H.continuous.continuousOn) ε hε
  let α : ℝ := min (δ / 2) (1 / 2)
  have hα : 0 < α := lt_min (half_pos hδ) (by norm_num)
  have hαδ : α < δ := (min_le_left _ _).trans_lt (half_lt_self hδ)
  have hαone : α ≤ 1 := (min_le_right _ _).trans (by norm_num)
  let p := intervalExtension f
  let G := (traversalChart p p.continuous α hα.ne').trans H
  refine ⟨G, fun t ↦ ?_⟩
  have hdiff : |(t : ℝ) - f t| ≤ 1 := by
    apply abs_le.mpr
    constructor <;> linarith [t.property.1, t.property.2, (f t).property.1, (f t).property.2]
  have hsmall : |α * ((t : ℝ) - f t)| ≤ α := by
    rw [abs_mul, abs_of_pos hα]
    exact (mul_le_mul_of_nonneg_left hdiff hα.le).trans_eq (mul_one α)
  have hmem : ((f t : ℝ), α * ((t : ℝ) - f t)) ∈ K := by
    refine ⟨(f t).property, ?_⟩
    exact abs_le.mp (hsmall.trans hαone)
  have hmem' : ((f t : ℝ), (0 : ℝ)) ∈ K := ⟨(f t).property, by norm_num⟩
  have hdist : dist ((f t : ℝ), α * ((t : ℝ) - f t)) ((f t : ℝ), (0 : ℝ)) < δ := by
    simpa only [Prod.dist_eq, dist_self, Real.dist_eq, sub_zero,
      max_eq_right (abs_nonneg (α * ((t : ℝ) - f t)))]
      using hsmall.trans_lt hαδ
  have hc := hcontrol _ hmem _ hmem' hdist
  simpa only [G, Homeomorph.trans_apply, traversalChart_axis,
    p, intervalExtension_apply] using hc

end TopologyByExample.ArcLike

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ArcPathTools
section _Consolidated_005

/-!
# Injective paths on the circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample

/-- A circle point may be prescribed as the point at infinity in a real-line chart. -/
theorem circle_chart_at_infinity (c : Circle) :
    ∃ h : OnePoint ℝ ≃ₜ Circle, h ∞ = c := by
  let e := Circle.nonempty_onePoint_real_homeomorph.some
  refine ⟨e.trans (Homeomorph.mulLeft (c * (e ∞)⁻¹)), ?_⟩
  simp

/-- Any two distinct circle points lie in a common injective real-line chart. -/
instance injectivelyPathConnectedSpace_circle : InjectivelyPathConnectedSpace Circle := by
  let : Infinite Circle := Circle.infinite
  refine ⟨fun u v huv ↦ ?_⟩
  obtain ⟨c, hc⟩ := (Set.toFinite ({u, v} : Set Circle)).exists_notMem
  have hcu : u ≠ c := fun h ↦ hc (by simp [← h])
  have hcv : v ≠ c := fun h ↦ hc (by simp [← h])
  obtain ⟨h, hInf⟩ := circle_chart_at_infinity c
  have huInf : h.symm u ≠ ∞ := fun he ↦ hcu (by rw [← hInf, ← he]; simp)
  have hvInf : h.symm v ≠ ∞ := fun he ↦ hcv (by rw [← hInf, ← he]; simp)
  obtain ⟨r, hr⟩ := OnePoint.ne_infty_iff_exists.mp huInf
  obtain ⟨s, hs⟩ := OnePoint.ne_infty_iff_exists.mp hvInf
  have hru : h (r : OnePoint ℝ) = u := by rw [hr]; simp
  have hsv : h (s : OnePoint ℝ) = v := by rw [hs]; simp
  have hrs : r ≠ s := fun he ↦ huv (by rw [← hru, ← hsv, he])
  let f : ℝ → Circle := fun t ↦ h (t : OnePoint ℝ)
  have hf : Continuous f := h.continuous.comp OnePoint.continuous_coe
  have hinj : Function.Injective f := h.injective.comp OnePoint.coe_injective
  let p : Path (f r) (f s) := (Path.segment r s).map hf
  have hp : Function.Injective p := hinj.comp (Path.segment_injective_of_ne hrs)
  exact ⟨p.cast hru.symm hsv.symm, hp⟩

/-- Concatenation preserves injectivity when the two arcs meet only at their common endpoint. -/
theorem injective_path_trans {X : Type*} [TopologicalSpace X] {x y z : X}
    (p : Path x y) (q : Path y z) (hp : Function.Injective p) (hq : Function.Injective q)
    (hmeet : ∀ s t, p s = q t → s = 1 ∧ t = 0) : Function.Injective (p.trans q) := by
  intro s t h
  rw [Path.trans_apply, Path.trans_apply] at h
  split_ifs at h with hs ht ht
  · have he := congrArg Subtype.val (hp h)
    apply Subtype.ext
    change 2 * (s : ℝ) = 2 * (t : ℝ) at he
    linarith
  · obtain ⟨h1, h0⟩ := hmeet _ _ h
    have he1 := congrArg Subtype.val h1
    have he0 := congrArg Subtype.val h0
    apply Subtype.ext
    change 2 * (s : ℝ) = 1 at he1
    change 2 * (t : ℝ) - 1 = 0 at he0
    linarith
  · obtain ⟨h1, h0⟩ := hmeet _ _ h.symm
    have he1 := congrArg Subtype.val h1
    have he0 := congrArg Subtype.val h0
    apply Subtype.ext
    change 2 * (t : ℝ) = 1 at he1
    change 2 * (s : ℝ) - 1 = 0 at he0
    linarith
  · have he := congrArg Subtype.val (hq h)
    apply Subtype.ext
    change 2 * (s : ℝ) - 1 = 2 * (t : ℝ) - 1 at he
    linarith

/-- Arc-connected fibers attached to an arc-connected section give arc connectedness,
provided the fiber arcs stay in their fibers. -/
theorem injectivelyPathConnectedSpace_of_section {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y]
    [InjectivelyPathConnectedSpace Y] (d : X → Y) (e : Y → X) (he : Continuous e)
    (hde : ∀ u, d (e u) = u)
    (hrad : ∀ x y, d x = d y → x ≠ y →
      ∃ p : Path x y, Function.Injective p ∧ ∀ t, d (p t) = d x) : InjectivelyPathConnectedSpace X
          := by
  have hinj : Function.Injective e := by
    intro u v h
    simpa only [hde] using congrArg d h
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hdir : d x = d y
  · obtain ⟨p, hp, _⟩ := hrad x y hdir hxy
    exact ⟨p, hp⟩
  obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path (d x) (d y) hdir
  let q : Path (e (d x)) (e (d y)) := c.map he
  have hq : Function.Injective q := hinj.comp hc
  have hqb : ∀ t, e (d (q t)) = q t := by
    intro t
    change e (d (e (c t))) = e (c t)
    rw [hde]
  have hk : ∃ k : Path x (e (d y)), Function.Injective k ∧
      ∀ t, d (k t) = d x ∨ e (d (k t)) = k t := by
    by_cases hx : x = e (d x)
    · exact ⟨q.cast hx rfl, hq, fun t ↦ Or.inr (hqb t)⟩
    · obtain ⟨p, hp, hpdir⟩ := hrad x (e (d x)) (hde _).symm hx
      have hmeet : ∀ s t, p s = q t → s = 1 ∧ t = 0 := by
        intro s t h
        have hb : e (d (p s)) = p s := by rw [h]; exact hqb t
        have hps : p s = e (d x) := by rw [hpdir s] at hb; exact hb.symm
        exact ⟨hp (hps.trans p.target.symm), hq (h.symm.trans (hps.trans q.source.symm))⟩
      refine ⟨p.trans q, injective_path_trans p q hp hq hmeet, fun t ↦ ?_⟩
      rw [Path.trans_apply]
      split_ifs
      · exact Or.inl (hpdir _)
      · exact Or.inr (hqb _)
  obtain ⟨k, hk, hkind⟩ := hk
  by_cases hy : y = e (d y)
  · exact ⟨k.cast rfl hy, hk⟩
  obtain ⟨p, hp, hpdir⟩ := hrad (e (d y)) y (hde _) (Ne.symm hy)
  have hpdir' : ∀ t, d (p t) = d y := by intro t; rw [hpdir t, hde]
  have hmeet : ∀ s t, k s = p t → s = 1 ∧ t = 0 := by
    intro s t h
    have hb : e (d (k s)) = k s := by
      rcases hkind s with hd | hb
      · exact (hdir (hd.symm.trans ((congrArg d h).trans (hpdir' t)))).elim
      · exact hb
    have hpt : p t = e (d y) := by
      rw [h, hpdir' t] at hb
      exact hb.symm
    exact ⟨hk (h.trans (hpt.trans k.target.symm)), hp (hpt.trans p.source.symm)⟩
  exact ⟨k.trans p, injective_path_trans k p hk hp hmeet⟩

/-- A continuous bijection transports injective paths. -/
theorem injectivelyPathConnectedSpace_of_continuous_bijective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [InjectivelyPathConnectedSpace X]
    {f : X → Y} (hf : Continuous f) (hinj : Function.Injective f) (hsurj : Function.Surjective f) :
    InjectivelyPathConnectedSpace Y := by
  refine ⟨fun y z hyz ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hsurj y
  obtain ⟨w, rfl⟩ := hsurj z
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x w (fun h ↦ hyz
      (congrArg f h))
  exact ⟨p.map hf, hinj.comp hp⟩

/-- An injective continuous map preserves arc connectedness on its image. -/
theorem injectivelyPathConnectedSpace_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hinj : Function.Injective f)
    (s : Set X) [InjectivelyPathConnectedSpace s] : InjectivelyPathConnectedSpace (f '' s) := by
  let g : s → f '' s := fun x ↦ ⟨f x, mem_image_of_mem f x.property⟩
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f := g)
    ((hf.comp continuous_subtypeVal).subtype_mk _)
  · intro x y h
    exact Subtype.ext (hinj (congrArg Subtype.val h))
  · rintro ⟨y, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩

/-- Real-line charts give an open arc-connected neighborhood basis on the circle. -/
instance locallyInjectivelyPathConnectedSpace_circle : LocallyInjectivelyPathConnectedSpace Circle
    := by
  let : Infinite Circle := Circle.infinite
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨c, hc⟩ := (Set.finite_singleton x).exists_notMem
  have hxc : x ≠ c := fun h ↦ hc (h ▸ mem_singleton x)
  obtain ⟨h, hInf⟩ := circle_chart_at_infinity c
  have hxInf : h.symm x ≠ ∞ := fun he ↦ hxc (by rw [← hInf, ← he]; simp)
  obtain ⟨r, hr⟩ := OnePoint.ne_infty_iff_exists.mp hxInf
  let f : ℝ → Circle := fun t ↦ h (t : OnePoint ℝ)
  have hfr : f r = x := by change h (r : OnePoint ℝ) = x; rw [hr]; simp
  have hf : Continuous f := h.continuous.comp OnePoint.continuous_coe
  have hfi : Function.Injective f := h.injective.comp OnePoint.coe_injective
  have hfo : IsOpenMap f := h.isOpenMap.comp OnePoint.isOpenEmbedding_coe.isOpenMap
  obtain ⟨W, hWo, hrW, hWU, hWa⟩ := LocallyInjectivelyPathConnectedSpace.exists_open r (f ⁻¹' U)
    (hU.preimage hf) (by change f r ∈ U; rw [hfr]; exact hx)
  let : InjectivelyPathConnectedSpace W := hWa
  exact ⟨f '' W, hfo W hWo, ⟨r, hrW, hfr⟩, image_subset_iff.mpr hWU,
    injectivelyPathConnectedSpace_image hf hfi W⟩

/-- Local arc connectedness passes to open subspaces. -/
theorem locallyInjectivelyPathConnectedSpace_open {X : Type*} [TopologicalSpace X]
    [LocallyInjectivelyPathConnectedSpace X] {s : Set X} (hs : IsOpen s) :
    LocallyInjectivelyPathConnectedSpace s := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  have ho : IsOpen (Subtype.val '' U : Set X) := hs.isOpenEmbedding_subtypeVal.isOpenMap U hU
  obtain ⟨V, hVo, hxV, hVU, hVa⟩ := LocallyInjectivelyPathConnectedSpace.exists_open (x : X)
    (Subtype.val '' U) ho ⟨x, hx, rfl⟩
  have hVs : V ⊆ s := hVU.trans (by rintro _ ⟨y, _, rfl⟩; exact y.property)
  let f : V → (Subtype.val ⁻¹' V : Set s) := fun y ↦ ⟨⟨y, hVs y.property⟩, y.property⟩
  let : InjectivelyPathConnectedSpace V := hVa
  refine ⟨Subtype.val ⁻¹' V, hVo.preimage continuous_subtypeVal, hxV, ?_, ?_⟩
  · intro y hy
    obtain ⟨z, hz, he⟩ := hVU hy
    exact (Subtype.ext he : z = y) ▸ hz
  · apply injectivelyPathConnectedSpace_of_continuous_bijective (f := f)
      ((continuous_subtypeVal.subtype_mk _).subtype_mk _)
    · intro y z h
      exact Subtype.ext (congrArg (fun w ↦ (w.val : X)) h)
    · intro y
      exact ⟨⟨y.val, y.property⟩, rfl⟩

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ArcJoining
section _Consolidated_006

/-!
# Joining arcs in Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two points coincide or there is an injective path between them. -/
def ArcJoined (x y : X) : Prop := x ≠ y → ∃ p : Path x y, Function.Injective p

/-- Continuous injections preserve joining by arcs. -/
theorem ArcJoined.map {x y : X} (h : ArcJoined x y) {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) : ArcJoined (f x) (f y) := by
  intro hne
  obtain ⟨p, hp⟩ := h (fun e ↦ hne (congrArg f e))
  exact ⟨p.map hf, hi.comp hp⟩

/-- Joining by arcs is symmetric. -/
theorem ArcJoined.symm {x y : X} (h : ArcJoined x y) : ArcJoined y x := by
  intro hne
  obtain ⟨p, hp⟩ := h (Ne.symm hne)
  exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩

private theorem injective_subpath {x y : X} (p : Path x y) (hp : Function.Injective p)
    {a b : unitInterval} (hab : a ≠ b) : Function.Injective (p.subpath a b) := by
  apply hp.comp
  intro s t he
  have h := congrArg Subtype.val he
  change (1 - (s : ℝ)) * a + s * b = (1 - (t : ℝ)) * a + t * b at h
  have h₀ : ((s : ℝ) - t) * ((b : ℝ) - a) = 0 := by linarith only [h]
  exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp h₀).resolve_right
    (sub_ne_zero.mpr (fun hh ↦ hab (Subtype.ext hh.symm)))))

/-- Joining by arcs is transitive in a Hausdorff space. -/
theorem ArcJoined.trans [T2Space X] {x y z : X} (hxy : ArcJoined x y) (hyz : ArcJoined y z) :
    ArcJoined x z := by
  by_cases he : x = y
  · simpa only [he] using hyz
  by_cases he' : y = z
  · simpa only [← he'] using hxy
  obtain ⟨p, hp⟩ := hxy he
  obtain ⟨q, hq⟩ := hyz he'
  let F := p ⁻¹' range q
  have hclosed : IsClosed F := (isCompact_range q.continuous).isClosed.preimage p.continuous
  have hne : F.Nonempty := ⟨1, 0, q.source.trans p.target.symm⟩
  obtain ⟨a, ha⟩ := hclosed.isCompact.exists_isLeast hne
  obtain ⟨b, hb⟩ := ha.1
  intro hxz
  by_cases ha₀ : a = 0
  · subst a
    have hb₁ : b ≠ 1 := fun hh ↦ hxz (p.source.symm.trans (hb.symm.trans (hh ▸ q.target)))
    exact ⟨(q.subpath b 1).cast (p.source.symm.trans hb.symm) q.target.symm,
      injective_subpath q hq hb₁⟩
  by_cases hb₁ : b = 1
  · subst b
    exact ⟨(p.subpath 0 a).cast p.source.symm (q.target.symm.trans hb),
      injective_subpath p hp (Ne.symm ha₀)⟩
  let r := (p.subpath 0 a).cast p.source.symm rfl
  let s := (q.subpath b 1).cast hb.symm q.target.symm
  have hr : Function.Injective r := injective_subpath p hp (Ne.symm ha₀)
  have hs : Function.Injective s := injective_subpath q hq hb₁
  refine ⟨r.trans s, injective_path_trans r s hr hs ?_⟩
  intro i j hij
  let u := Icc.convexComb 0 a i
  let v := Icc.convexComb b 1 j
  have huv : p u = q v := hij
  have huF : u ∈ F := ⟨v, huv.symm⟩
  have hua : u = a := le_antisymm (Icc.convexComb_le (bot_le : 0 ≤ a) i) (ha.2 huF)
  have hir : r i = p a := congrArg p hua
  exact ⟨hr (hir.trans r.target.symm), hs (hij.symm.trans (hir.trans s.source.symm))⟩

/-- The points joined to a given point by arcs form an open set in a locally arc-connected
Hausdorff space. -/
theorem isOpen_arcJoined [T2Space X] [LocallyInjectivelyPathConnectedSpace X] (x : X) :
    IsOpen {y | ArcJoined x y} := by
  rw [isOpen_iff_mem_nhds]
  intro y hy
  obtain ⟨U, hU, hyU, -, hA⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open y univ isOpen_univ trivial
  apply Filter.mem_of_superset (hU.mem_nhds hyU)
  intro z hz
  have harc : ArcJoined (⟨y, hyU⟩ : U) ⟨z, hz⟩ := hA.exists_injective_path _ _
  exact ArcJoined.trans hy (harc.map continuous_subtypeVal Subtype.val_injective)

/-- A connected locally arc-connected Hausdorff space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_preconnected_locally [T2Space X] [PreconnectedSpace X]
    [LocallyInjectivelyPathConnectedSpace X] : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  let s := {z | ArcJoined x z}
  have hs : IsOpen s := isOpen_arcJoined x
  have hsc : IsOpen sᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro z hz
    have hzz : ArcJoined z z := fun hn ↦ (hn rfl).elim
    apply Filter.mem_of_superset ((isOpen_arcJoined z).mem_nhds hzz)
    intro w hw hxw
    exact hz (ArcJoined.trans hxw (ArcJoined.symm hw))
  have hcl := preconnectedSpace_iff_clopen.mp (inferInstance : PreconnectedSpace X) s
    ⟨isOpen_compl_iff.mp hsc, hs⟩
  rcases hcl with h | h
  · have hx : x ∈ s := fun hn ↦ (hn rfl).elim
    simp [h] at hx
  · exact (show y ∈ s by rw [h]; trivial)

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [ContinuousAdd E] [ContinuousSMul ℝ E]

/-- A segment contained in a subspace joins its endpoints by an arc. -/
theorem arcJoined_of_segment_subset {s : Set E} {x y : s}
    (h : segment ℝ (x : E) (y : E) ⊆ s) : ArcJoined x y := by
  let p := Path.segment (x : E) (y : E)
  have hp (t) : p t ∈ s := h (by rw [← Path.range_segment]; exact mem_range_self t)
  let q : Path x y :=
    { toFun := fun t ↦ ⟨p t, hp t⟩
      continuous_toFun := p.continuous.subtype_mk hp
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  intro hxy
  have hne : (x : E) ≠ (y : E) := fun e ↦ hxy (Subtype.ext e)
  exact ⟨q, fun _ _ he ↦ Path.segment_injective_of_ne hne (congrArg Subtype.val he)⟩

/-- Every star-convex subset of a Hausdorff real topological vector space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_starConvex [T2Space E] {s : Set E} {o : E}
    (hs : StarConvex ℝ o s) : InjectivelyPathConnectedSpace s := by
  refine ⟨fun x y ↦ ?_⟩
  let hub : s := ⟨o, hs.mem ⟨x, x.property⟩⟩
  have h (z : s) : ArcJoined hub z := arcJoined_of_segment_subset (hs.segment_subset z.property)
  exact (h x).symm.trans (h y)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ArcSubspaceTools
section _Consolidated_007

/-!
# Arcs in images and open subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

/-- An injection continuous on an arc-connected subspace has arc-connected image there. -/
theorem injectivelyPathConnectedSpace_image_of_continuousOn {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {s : Set X} {f : X → Y} (hf : ContinuousOn f s)
    (hi : InjOn f s) (hs : InjectivelyPathConnectedSpace s) : InjectivelyPathConnectedSpace (f '' s)
        := by
  let g : s → f '' s := fun x ↦ ⟨f x, mem_image_of_mem _ x.property⟩
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f := g) (hf.domRestrict.subtype_mk _)
  · exact fun x y h ↦ Subtype.ext (hi x.property y.property (congrArg Subtype.val h))
  · rintro ⟨_, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩

/-- An open chart carries a local basis of arc-connected open sets to its image. -/
theorem LocallyInjectivelyPathConnectedSpace.exists_open_image {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [LocallyInjectivelyPathConnectedSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) (x : X) {U : Set Y} (hU : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ f x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := by
  obtain ⟨W, hW, hxW, hWU, hA⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x (f ⁻¹' U)
    (hU.preimage hf.continuous) hx
  exact ⟨f '' W, hf.isOpenMap W hW, mem_image_of_mem _ hxW, image_subset_iff.mpr hWU,
    (Homeomorph.injectivelyPathConnectedSpace_iff (hf.isEmbedding.homeomorphImage W)).mp hA⟩

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.ArcTransfers
section _Consolidated_008

/-!
# Products of arc connected spaces

Injectivity of one coordinate path makes a product path injective. No separation assumption
or nonemptiness condition is required. Projection does not preserve injectivity, so no
converse is asserted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Products of two arc connected spaces are arc connected. -/
instance (priority := 100) injectivelyPathConnectedSpace_prod [InjectivelyPathConnectedSpace X]
    [InjectivelyPathConnectedSpace Y] :
    InjectivelyPathConnectedSpace (X × Y) := by
  constructor
  intro a b hab
  by_cases hx : a.1 = b.1
  · have hy : a.2 ≠ b.2 := fun h ↦ hab (Prod.ext hx h)
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path a.2 b.2 hy
    obtain ⟨p⟩ := PathPreconnectedSpace.joined a.1 b.1
    exact ⟨p.prod q, fun _ _ h ↦ hq (congrArg Prod.snd h)⟩
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a.1 b.1 hx
    obtain ⟨q⟩ := PathPreconnectedSpace.joined a.2 b.2
    exact ⟨p.prod q, fun _ _ h ↦ hp (congrArg Prod.fst h)⟩

/-- Arbitrary products of arc connected spaces are arc connected. -/
instance (priority := 100) injectivelyPathConnectedSpace_pi {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, InjectivelyPathConnectedSpace (Z i)] :
    InjectivelyPathConnectedSpace (∀ i, Z i) := by
  classical
  constructor
  intro a b hab
  have hi : ∃ i, a i ≠ b i := by
    by_contra h
    push Not at h
    exact hab (funext h)
  obtain ⟨i, hi⟩ := hi
  choose p hp using fun j (h : a j ≠ b j) ↦ InjectivelyPathConnectedSpace.exists_injective_path
      (a j) (b j) h
  let q : ∀ j, Path (a j) (b j) := fun j ↦
    if h : a j = b j then h ▸ Path.refl (a j) else p j h
  refine ⟨Path.pi q, fun s t h ↦ ?_⟩
  have he : q i s = q i t := congrFun h i
  simp only [q, dite_eq_right hi] at he
  exact hp i hi he

/-- Products of locally arc connected spaces are locally arc connected. -/
instance (priority := 100) locallyInjectivelyPathConnectedSpace_prod
    [LocallyInjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace Y] :
    LocallyInjectivelyPathConnectedSpace (X × Y) := by
  constructor
  intro x U hU hx
  obtain ⟨A, B, hAo, hBo, hxA, hxB, hAB⟩ := isOpen_prod_iff.mp hU x.1 x.2 hx
  obtain ⟨C, hCo, hxC, hCA, hC⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x.1 A hAo hxA
  obtain ⟨D, hDo, hxD, hDB, hD⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x.2 B hBo hxB
  let := hC
  let := hD
  refine ⟨C ×ˢ D, hCo.prod hDo, ⟨hxC, hxD⟩, (prod_mono hCA hDB).trans hAB, ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.prod C D)).mpr inferInstance

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.ButterflyArcs
section _Consolidated_009

/-!
# Local arcs in the butterfly space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.Butterfly

/-- The parabolic arcs in a bow-tie give arc connectedness. -/
theorem injectivelyPathConnectedSpace_insert_wings (x ε : ℝ) :
    InjectivelyPathConnectedSpace (insert (axisPt x) (wings x ε) : Set Butterfly) := by
  let S : Set Butterfly := insert (axisPt x) (wings x ε)
  let c : S := ⟨axisPt x, mem_insert _ _⟩
  have hub (p : S) : ArcJoined c p := by
    intro hne
    have hp : p.val ∈ wings x ε := p.property.resolve_left
      (fun h ↦ hne (Subtype.ext h.symm))
    have hd : p.val.toPlane.1 ≠ x :=
      fun h ↦ (fst_ne_of_mem_wings hp).ne' (by simp [h])
    let f (t : unitInterval) := arc x p.val.toPlane.1 p.val.toPlane.2 t
    have hm (t : unitInterval) : f t ∈ S := arc_mem p.property t.property.1 t.property.2
    let γ : Path c p :=
      { toFun := fun t ↦ ⟨f t, hm t⟩
        continuous_toFun := ((continuous_arc p.val.snd_nonneg
          (Or.inr hd)).comp continuous_subtypeVal).subtype_mk _
        source' := Subtype.ext (arc_zero _ _ _)
        target' := Subtype.ext (arc_one _ _) }
    refine ⟨γ, fun s t h ↦ Subtype.ext ?_⟩
    have he := congrArg (fun w : S ↦ w.val.toPlane.1) h
    change x + (s : ℝ) * (p.val.toPlane.1 - x) = x + (t : ℝ) * (p.val.toPlane.1 - x) at he
    exact mul_right_cancel₀ (sub_ne_zero.mpr hd) (add_left_cancel he)
  exact ⟨fun p q ↦ (hub p).symm.trans (hub q)⟩

/-- The butterfly space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Butterfly := by
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    exact ⟨_, isOpen_insert_wings x hr, mem_insert _ _, hrs,
        injectivelyPathConnectedSpace_insert_wings x r⟩
  · let : LocallyInjectivelyPathConnectedSpace (ℝ × ℝ)
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    let : LocallyInjectivelyPathConnectedSpace {q : ℝ × ℝ // 0 < q.2} :=
      locallyInjectivelyPathConnectedSpace_open (isOpen_lt continuous_const continuous_snd)
    let q : {q : ℝ × ℝ // 0 < q.2} := ⟨p.toPlane, p.snd_nonneg.lt_of_ne (Ne.symm h)⟩
    have he : ofUpper q = p := ofPlane_toPlane p
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_ofUpper q hU
        (he ▸ hp)

end TopologyByExample.Butterfly

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
section _Consolidated_010

/-!
# Countability of sigma-locally finite bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteBase X]

private theorem secondCountableTopology_of_countable_layers
    (h : ∀ S : Set (Set X), LocallyFinite (fun s : S ↦ (s : Set X)) →
      (∀ s : S, IsOpen (s : Set X)) → {s : S | (s : Set X).Nonempty}.Countable) :
    SecondCountableTopology X := by
  obtain ⟨B, hB, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  have hc (n : ℕ) : (Subtype.val '' {b : B n | (b : Set X).Nonempty}).Countable :=
    (h (B n) (hlf n) (fun b ↦ hB.isOpen (mem_iUnion.2 ⟨n, b.property⟩))).image _
  apply hB.sdiff_empty.secondCountableTopology
  apply (countable_iUnion hc).mono
  rintro s ⟨hs, hne⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hs
  exact mem_iUnion.2 ⟨n, ⟨⟨s, hn⟩, ne_empty_iff_nonempty.1 hne, rfl⟩⟩

/-- The countable chain condition makes a sigma-locally finite base countable. -/
theorem secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SecondCountableTopology X :=
  secondCountableTopology_of_countable_layers fun _ hlf hopen ↦
    hlf.countable_nonempty_of_ccc hccc hopen

/-- A countably compact space with a sigma-locally finite base is second countable. -/
theorem secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
    [CountablyCompactSpace X] : SecondCountableTopology X :=
  secondCountableTopology_of_countable_layers fun _ hlf _ ↦
    hlf.finite_nonempty_of_countablyCompactSpace.countable

/-- A separable space with a sigma-locally finite base is second countable. -/
theorem secondCountableTopology_of_sigmaLocallyFiniteBase_of_separableSpace
    [SeparableSpace X] : SecondCountableTopology X :=
  secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc countableChainCondition_of_separableSpace

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceReflection
section _Consolidated_011

/-!
# Binary function spaces of compact clopen reflections

A continuous reflection with a continuous section, through which every binary
function factors, identifies the compact-open binary function spaces. A compact
second-countable Hausdorff reflection gives a countable discrete Polish function
space, even when the original space is not locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClopenFunctionSpace

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]

/-- Binary continuous maps from a compact space form a discrete compact-open space. -/
theorem discreteTopology_binary [CompactSpace K] : DiscreteTopology C(K, Bool) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro f
  have he : {f} = ⋂ b : Bool, {g : C(K, Bool) | MapsTo g (f ⁻¹' {b}) {b}} := by
    ext g
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro rfl b x hx
      exact hx
    · intro h
      apply ContinuousMap.ext
      intro x
      exact h (f x) rfl
  rw [he]
  apply isOpen_iInter_of_finite
  intro b
  apply ContinuousMap.isOpen_setOfPred_mapsTo
  · exact (isClosed_singleton.preimage f.continuous).isCompact
  · exact isOpen_discrete _

/-- Binary maps on a compact second-countable Hausdorff space form a countable space. -/
theorem countable_binary [CompactSpace K] [SecondCountableTopology K] [T2Space K] :
    Countable C(K, Bool) := by
  let := discreteTopology_binary (K := K)
  exact separableSpace_iff_countable.mp inferInstance

/-- Binary maps on a compact second-countable Hausdorff space form a Polish space. -/
theorem polishSpace_binary [CompactSpace K] [SecondCountableTopology K] [T2Space K] :
    PolishSpace C(K, Bool) := by
  let := discreteTopology_binary (K := K)
  let := countable_binary (K := K)
  infer_instance

/-- Restriction to a section identifies binary maps with maps on an exact reflection. -/
def binaryFunctionHomeomorph (p : C(X, K)) (s : C(K, X))
    (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : C(X, Bool) ≃ₜ C(K, Bool) where
  toFun f := f.comp s
  invFun g := g.comp p
  left_inv f := by ext x; exact (hf f x).symm
  right_inv g := by ext x; exact congrArg g (hs x)
  continuous_toFun := ContinuousMap.continuous_precomp s
  continuous_invFun := ContinuousMap.continuous_precomp p

/-- An exact compact reflection makes the binary function space discrete. -/
theorem discreteTopology_of_reflection [CompactSpace K]
    (p : C(X, K)) (s : C(K, X)) (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : DiscreteTopology C(X, Bool) := by
  let := discreteTopology_binary (K := K)
  exact (binaryFunctionHomeomorph p s hs hf).isEmbedding.discreteTopology

/-- An exact compact second-countable Hausdorff reflection makes binary maps countable. -/
theorem countable_of_reflection [CompactSpace K] [SecondCountableTopology K] [T2Space K]
    (p : C(X, K)) (s : C(K, X)) (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : Countable C(X, Bool) := by
  let := countable_binary (K := K)
  exact (binaryFunctionHomeomorph p s hs hf).injective.countable

/-- An exact compact second-countable Hausdorff reflection makes binary maps Polish. -/
theorem polishSpace_of_reflection [CompactSpace K] [SecondCountableTopology K] [T2Space K]
    (p : C(X, K)) (s : C(K, X)) (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : PolishSpace C(X, Bool) := by
  let := polishSpace_binary (K := K)
  exact (binaryFunctionHomeomorph p s hs hf).isClosedEmbedding.polishSpace

end TopologyByExample.ClopenFunctionSpace

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceCover
section _Consolidated_012

/-!
# Compact-open function spaces on locally finite closed covers

Restriction identifies the compact-open function space with the closed set of
compatible tuples of functions on a locally finite closed cover. In particular,
a countable such cover by pieces with Polish function spaces has a Polish
function space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClopenFunctionSpace

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compatible continuous functions on the members of a cover. -/
def compatible (S : ι → Set X) : Set (∀ i, C(S i, Y)) :=
  {f | ∀ i j x (hi : x ∈ S i) (hj : x ∈ S j), f i ⟨x, hi⟩ = f j ⟨x, hj⟩}

/-- Compatibility is a closed condition when the target is Hausdorff. -/
theorem isClosed_compatible [T2Space Y] (S : ι → Set X) : IsClosed (compatible (Y := Y) S) := by
  simp only [compatible, ofPred_forall]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun x ↦
    isClosed_iInter fun hi ↦ isClosed_iInter fun hj ↦ ?_
  exact isClosed_eq
    ((continuous_eval_const (⟨x, hi⟩ : S i)).comp (continuous_apply i))
    ((continuous_eval_const (⟨x, hj⟩ : S j)).comp (continuous_apply j))

/-- The compatible tuple obtained by restriction of a global function. -/
def restriction (S : ι → Set X) (f : C(X, Y)) : compatible (Y := Y) S :=
  ⟨fun i ↦ f.restrict (S i), fun _ _ _ _ _ ↦ rfl⟩

/-- Restriction is continuous for the compact-open topologies. -/
theorem continuous_restriction (S : ι → Set X) : Continuous (restriction (Y := Y) S) := by
  apply Continuous.subtype_mk
  exact continuous_pi fun i ↦ ContinuousMap.continuous_restrict (S i)

/-- Choose a piece containing a point in a covered space. -/
def coveringIndex (S : ι → Set X) (hcov : ⋃ i, S i = univ) (x : X) : ι :=
  (mem_iUnion.mp (hcov.symm ▸ mem_univ x)).choose

omit [TopologicalSpace X] in
/-- The selected covering piece contains the point. -/
theorem mem_coveringIndex (S : ι → Set X) (hcov : ⋃ i, S i = univ) (x : X) :
    x ∈ S (coveringIndex S hcov x) :=
  (mem_iUnion.mp (hcov.symm ▸ mem_univ x)).choose_spec

/-- The pointwise glued function from compatible data on a cover. -/
def glueFun (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (f : compatible (Y := Y) S) (x : X) : Y :=
  f.val (coveringIndex S hcov x) ⟨x, mem_coveringIndex S hcov x⟩

/-- Gluing recovers the given function on each piece. -/
theorem glueFun_eq (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (f : compatible (Y := Y) S) (i : ι) (x : S i) :
    glueFun S hcov f x = f.val i x :=
  f.property _ _ x.val _ x.property

/-- Compatible functions on a locally finite closed cover glue continuously. -/
theorem continuous_glueFun (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i)) (f : compatible (Y := Y) S) :
    Continuous (glueFun S hcov f) := by
  apply hlf.continuous hcov hcl
  intro i
  apply continuousOn_iff_continuous_domRestrict.mpr
  exact (f.val i).continuous.congr (fun x ↦ (glueFun_eq S hcov f i x).symm)

/-- Gluing compatible functions as a bundled continuous map. -/
def glue (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i))
    (f : compatible (Y := Y) S) : C(X, Y) :=
  ⟨glueFun S hcov f, continuous_glueFun S hcov hlf hcl f⟩

/-- Gluing is continuous for the compact-open topologies. -/
theorem continuous_glue (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i)) :
    Continuous (glue (Y := Y) S hcov hlf hcl) := by
  apply ContinuousMap.continuous_compactOpen.mpr
  intro K hK U hU
  let I := {i | (S i ∩ K).Nonempty}
  have hI : I.Finite := hlf.finite_nonempty_inter_compact hK
  have he : {f : compatible (Y := Y) S | MapsTo (glue S hcov hlf hcl f) K U} =
      ⋂ i ∈ I, {f : compatible (Y := Y) S |
        MapsTo (f.val i) ((Subtype.val : S i → X) ⁻¹' K) U} := by
    ext f
    simp only [mem_iInter, mem_ofPred_eq]
    constructor
    · intro hf i _ x hx
      rw [← glueFun_eq S hcov f i x]
      exact hf hx
    · intro hf x hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
      have heq := glueFun_eq S hcov f i ⟨x, hi⟩
      change glueFun S hcov f x ∈ U
      rw [heq]
      exact hf i ⟨x, hi, hx⟩ hx
  rw [he]
  apply hI.isOpen_biInter
  intro i _
  have hKi : IsCompact ((Subtype.val : S i → X) ⁻¹' K) :=
    (hcl i).isClosedEmbedding_subtypeVal.isCompact_preimage hK
  have hc : Continuous (fun f : compatible (Y := Y) S ↦ f.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  exact (ContinuousMap.isOpen_setOfPred_mapsTo hKi hU).preimage hc

/-- A locally finite closed cover identifies functions with compatible tuples. -/
def coverHomeomorph (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i)) :
    C(X, Y) ≃ₜ compatible (Y := Y) S where
  toFun := restriction S
  invFun := glue S hcov hlf hcl
  left_inv f := by
    ext x
    rfl
  right_inv f := by
    apply Subtype.ext
    funext i
    apply ContinuousMap.ext
    intro x
    exact glueFun_eq S hcov f i x
  continuous_toFun := continuous_restriction S
  continuous_invFun := continuous_glue S hcov hlf hcl

/-- Polish function spaces on a countable locally finite closed cover give a Polish
global compact-open function space. -/
theorem polishSpace_of_closed_cover [Countable ι] [T2Space Y]
    (S : ι → Set X) (hcov : ⋃ i, S i = univ) (hlf : LocallyFinite S)
    (hcl : ∀ i, IsClosed (S i)) [∀ i, PolishSpace C(S i, Y)] : PolishSpace C(X, Y) := by
  let := (isClosed_compatible (Y := Y) S).polishSpace
  exact (coverHomeomorph (Y := Y) S hcov hlf hcl).isClosedEmbedding.polishSpace

end TopologyByExample.ClopenFunctionSpace

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.ClopenHSpace
section _Consolidated_013

/-!
# Multiplication from a countable family of clopen sets

When a countable intersection of clopen sets is a singleton, take that point
as the identity. Return the argument first excluded by one of the sets, with
ties broken in favour of the first argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of clopen sets isolating one point gives a strict unit. -/
theorem admitsHSpace_of_clopen_sequence (e : X) (U : ℕ → Set X)
    (hu : ∀ n, IsClopen (U n)) (he : ∀ n, e ∈ U n)
    (sep : ∀ x, x ≠ e → ∃ n, x ∉ U n) : AdmitsHSpaceStructure X := by
  classical
  let A := {p : X × X | ∃ n, p.1 ∉ U n ∧ ∀ j < n, p.2 ∈ U j}
  have op : IsOpen A := by
    rw [isOpen_iff_forall_mem_open]
    rintro p ⟨n, hn, hm⟩
    refine ⟨(U n)ᶜ ×ˢ (⋂ j ∈ Finset.range n, U j), ?_,
      (hu n).compl.isOpen.prod (isOpen_biInter_finset fun j _ ↦ (hu j).isOpen),
      hn, mem_iInter₂.mpr fun j hj ↦ hm j (Finset.mem_range.mp hj)⟩
    exact fun q hq ↦ ⟨n, hq.1, fun j hj ↦ mem_iInter₂.mp hq.2 j (Finset.mem_range.mpr hj)⟩
  have bd (p : X × X) (hp : p ∈ frontier A) : p.1 = p.2 := by
    have hn : p ∉ A := fun h ↦ hp.2 (op.interior_eq.symm ▸ h)
    have hy : p.2 = e := by
      by_contra h
      have hex := sep p.2 h
      let m := Nat.find hex
      have hm : p.2 ∉ U m := Nat.find_spec hex
      let B := (⋂ j ∈ Finset.range (m + 1), U j) ×ˢ (U m)ᶜ
      have hb : IsOpen B :=
        (isOpen_biInter_finset fun j _ ↦ (hu j).isOpen).prod (hu m).compl.isOpen
      have hx : p ∈ B := by
        refine ⟨mem_iInter₂.mpr fun j hj ↦ ?_, hm⟩
        by_contra hj'
        exact hn ⟨j, hj', fun i hi ↦ by
          by_contra hi'
          exact Nat.find_min hex (lt_of_lt_of_le hi
            (Nat.le_of_lt_succ (Finset.mem_range.mp hj))) hi'⟩
      obtain ⟨q, hq, n, hx', hy'⟩ := mem_closure_iff.mp hp.1 B hb hx
      rcases le_or_gt n m with hnm | hmn
      · exact hx' (mem_iInter₂.mp hq.1 n (Finset.mem_range.mpr (Nat.lt_succ_of_le hnm)))
      · exact hq.2 (hy' m hmn)
    rw [hy]
    by_contra h
    obtain ⟨n, hne⟩ := sep p.1 h
    exact hn ⟨n, hne, fun j _ ↦ hy.symm ▸ he j⟩
  let : MulOneClass X :=
    { one := e
      mul := fun x y ↦ if (x, y) ∈ A then x else y
      one_mul := fun x ↦ ite_eq_right (fun ⟨n, h, _⟩ ↦ h (he n))
      mul_one := fun x ↦ by
        by_cases hx : x = e
        · subst x
          exact ite_self e
        obtain ⟨n, hn⟩ := sep x hx
        exact ite_eq_left ⟨n, hn, fun j _ ↦ he j⟩ }
  let : ContinuousMul X := ⟨Continuous.if bd continuous_fst continuous_snd⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace X⟩⟩

/-- An isolated point in a T₁ space can be used as a strict unit. -/
theorem admitsHSpace_of_t1_isolated [T1Space X] [HasIsolatedPoint X] :
    AdmitsHSpaceStructure X := by
  obtain ⟨e, he⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact admitsHSpace_of_clopen_sequence e (fun _ ↦ {e}) (fun _ ↦ ⟨isClosed_singleton, he⟩)
    (fun _ ↦ rfl) (fun _ h ↦ ⟨0, h⟩)

/-- In a nonempty first-countable zero-dimensional T₁ space every point can be a unit. -/
theorem admitsHSpace_of_firstCountable_zeroDimensional [Nonempty X]
    [FirstCountableTopology X] [ZeroDimensionalSpace X] [T1Space X] :
    AdmitsHSpaceStructure X := by
  obtain ⟨e⟩ := ‹Nonempty X›
  obtain ⟨B, hb⟩ := exists_antitone_basis (𝓝 e)
  have aux (n : ℕ) : ∃ U : Set X, IsClopen U ∧ e ∈ U ∧ U ⊆ B n := by
    obtain ⟨V, hv, ho, he⟩ := mem_nhds_iff.mp (hb.mem n)
    obtain ⟨U, hu, heu, huv⟩ := exists_isClopen_mem_of_isOpen ho he
    exact ⟨U, hu, heu, huv.trans hv⟩
  choose U hu he hs using aux
  refine admitsHSpace_of_clopen_sequence e U hu he fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show e ∈ ({x} : Set X)ᶜ from Ne.symm hx))
  exact ⟨n, fun h ↦ hn (hs n h) rfl⟩

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.ClopenPatterns
section _Consolidated_014

/-!
# Finite clopen patterns and their compact realizations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The clopen set specified by a signed coordinate. -/
def literal (A : ι → Clopens X) (i : ι × Bool) : Clopens X :=
  if i.2 then A i.1 else (A i.1)ᶜ

/-- A finite Boolean pattern of clopen coordinates. -/
def cell (A : ι → Clopens X) (s : Finset (ι × Bool)) : Set X :=
  ⋂ i ∈ s, (literal A i : Set X)

/-- Finite Boolean patterns are clopen. -/
theorem isClopen_cell (A : ι → Clopens X) (s : Finset (ι × Bool)) :
    IsClopen (cell A s) := isClopen_biInter_finset fun i _ ↦ (literal A i).isClopen

/-- The complete membership pattern of a point. -/
def signature (A : ι → Clopens X) (x : X) (i : ι) : Bool := by
  classical
  exact decide (x ∈ A i)

/-- A point satisfies a literal exactly when its signature has the indicated value. -/
theorem mem_literal_iff (A : ι → Clopens X) (x : X) (i : ι × Bool) :
    x ∈ (literal A i : Set X) ↔ signature A x i.1 = i.2 := by
  classical
  rcases i with ⟨i, b⟩
  cases b <;> simp [literal, signature, Clopens.coe_compl]

/-- Membership in a finite pattern in terms of coordinates. -/
theorem mem_cell_iff (A : ι → Clopens X) (s : Finset (ι × Bool)) (x : X) :
    x ∈ cell A s ↔ ∀ i ∈ s, signature A x i.1 = i.2 := by
  simp only [cell, mem_iInter, mem_literal_iff]

/-- Combining patterns intersects their realizations. -/
theorem cell_union [DecidableEq ι] (A : ι → Clopens X) (s t : Finset (ι × Bool)) :
    cell A (s ∪ t) = cell A s ∩ cell A t := by
  classical
  ext x
  simp only [mem_cell_iff, Finset.mem_union, or_imp, forall_and, mem_inter_iff]

/-- The fibre of a complete Boolean signature. -/
def fibre (A : ι → Clopens X) (t : ι → Bool) : Set X := {x | signature A x = t}

/-- A signature fibre is an intersection of clopen literals. -/
theorem fibre_eq_iInter (A : ι → Clopens X) (t : ι → Bool) :
    fibre A t = ⋂ i, (literal A (i, t i) : Set X) := by
  ext x
  simp only [fibre, mem_ofPred, mem_iInter, mem_literal_iff]
  exact funext_iff

/-- Countably many coordinates give G-delta fibres. -/
theorem isGδ_fibre [Countable ι] (A : ι → Clopens X) (t : ι → Bool) :
    IsGδ (fibre A t) := by
  rw [fibre_eq_iInter]
  exact IsGδ.iInter_of_isOpen fun i ↦ (literal A (i, t i)).isOpen

/-- Two clopen families realize exactly the same finite Boolean patterns. -/
def SamePatterns (A : ι → Clopens X) (B : ι → Clopens Y) : Prop :=
  ∀ s, (cell A s).Nonempty ↔ (cell B s).Nonempty

/-- Pattern equivalence is symmetric. -/
theorem SamePatterns.symm {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) : SamePatterns B A := fun s ↦ (h s).symm

/-- Compactness upgrades agreement on finite patterns to agreement on complete signatures. -/
theorem SamePatterns.exists_signature [CompactSpace Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B) (x : X) :
    ∃ y : Y, signature B y = signature A x := by
  classical
  have hn : (⋂ i, (literal B (i, signature A x i) : Set Y)).Nonempty := by
    apply CompactSpace.iInter_nonempty (fun i ↦ (literal B (i, signature A x i)).isClosed)
    intro s
    let f : ι → ι × Bool := fun i ↦ (i, signature A x i)
    have hx : x ∈ cell A (s.image f) := by
      rw [mem_cell_iff]
      rintro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      rfl
    obtain ⟨y, hy⟩ := (h (s.image f)).mp ⟨x, hx⟩
    refine ⟨y, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    exact (mem_literal_iff B y _).mpr
      ((mem_cell_iff B _ y).mp hy (f i) (Finset.mem_image.mpr ⟨i, hi, rfl⟩))
  rw [← fibre_eq_iInter] at hn
  exact hn

/-- Points in the same fibre satisfy the same finite patterns. -/
theorem mem_cell_of_signature_eq {A : ι → Clopens X} {B : ι → Clopens Y}
    {x : X} {y : Y} (h : signature A x = signature B y) (s : Finset (ι × Bool)) :
    x ∈ cell A s ↔ y ∈ cell B s := by
  simp only [mem_cell_iff, h]

/-- Reindexing a clopen family transports a finite pattern by its image. -/
theorem cell_reindex [DecidableEq ι] {κ : Type*} (A : ι → Clopens X) (f : κ → ι)
    (s : Finset (κ × Bool)) :
    cell (A ∘ f) s = cell A (s.image (fun i ↦ (f i.1, i.2))) := by
  classical
  ext x
  simp only [mem_cell_iff, Finset.mem_image, forall_exists_index, and_imp,
    forall_apply_eq_imp_iff₂]
  rfl

/-- Agreement of finite patterns survives arbitrary reindexing. -/
theorem SamePatterns.reindex {κ : Type*} {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) (f : κ → ι) : SamePatterns (A ∘ f) (B ∘ f) := by
  classical
  intro s
  rw [cell_reindex, cell_reindex]
  exact h _

/-- Changing only unused coordinates does not change a finite pattern. -/
theorem cell_congr_on {A B : ι → Clopens X} (s : Finset (ι × Bool))
    (h : ∀ i ∈ s, A i.1 = B i.1) : cell A s = cell B s := by
  classical
  ext x
  simp only [mem_cell_iff]
  apply forall_congr'
  intro i
  apply forall_congr'
  intro hi
  exact Iff.of_eq (congrArg (fun C : Clopens X ↦ decide (x ∈ C) = i.2) (h i hi))

end TopologyByExample.ClopenPatterns

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.ClopenTranslationSwap
section _Consolidated_015

/-!
# Swapping a clopen piece, and a coordinate swap against a one-coordinate twist

Two general facts about homeomorphism groups, used for power spaces.

* In a Hausdorff zero-dimensional space in which every point can be carried to every other point
  by a homeomorphism, every open set `W` has the property that the homeomorphisms supported in
  `W` act transitively on `W`. Given `a ≠ b` in `W` and a homeomorphism `τ` with `τ a = b`, pick
  a clopen set `A ∋ a` inside `W` so small that `A` and `τ '' A` are disjoint and lie in `W`;
  the map equal to `τ` on `A`, to `τ⁻¹` on `τ '' A` and to the identity elsewhere is a
  homeomorphism supported in `W` sending `a` to `b`. Hence such a space is strongly locally
  homogeneous.
* If a power `ι → Y` has two distinct indices and `Y` has a homeomorphism moving some point,
  then the homeomorphism group of `ι → Y` is not abelian: the swap of the two coordinates does
  not commute with the map applying the homeomorphism in one coordinate only.

Short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

open Topology Set

variable {X : Type*} [TopologicalSpace X]

/-- The homeomorphism equal to `τ` on a clopen set `A`, to `τ⁻¹` on the clopen set `τ '' A`
(assumed disjoint from `A`) and to the identity elsewhere. -/
noncomputable def clopenSwap (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) : X ≃ₜ X := by
  classical
  have hB : IsClopen (τ.symm ⁻¹' A) := hA.preimage τ.symm.continuous
  let f : X → X := fun z ↦ if z ∈ A then τ z else if τ.symm z ∈ A then τ.symm z else z
  have hinv : ∀ z, f (f z) = z := by
    intro z
    by_cases hz : z ∈ A
    · have h1 : τ z ∉ A := hdisj z hz
      simp [f, hz, h1]
    · by_cases hz' : τ.symm z ∈ A
      · simp [f, hz, hz']
      · simp [f, hz, hz']
  have hcont : Continuous f := by
    refine Continuous.if (fun z hz ↦ ?_) τ.continuous ?_
    · simp [hA.frontier_eq] at hz
    · refine Continuous.if (fun z hz ↦ ?_) τ.symm.continuous continuous_id
      have hfr : frontier {a | τ.symm a ∈ A} = ∅ := hB.frontier_eq
      simp [hfr] at hz
  exact
    { toFun := f
      invFun := f
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }

/-- On `A`, `clopenSwap` acts as `τ`. -/
theorem clopenSwap_apply_of_mem (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) {z : X} (hz : z ∈ A) : clopenSwap τ A hA hdisj z = τ z := by
  simp [clopenSwap, hz]

/-- Off `A` and `τ '' A`, `clopenSwap` is the identity. -/
theorem clopenSwap_apply_of_not_mem (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) {z : X} (hz : z ∉ A) (hz' : τ.symm z ∉ A) :
    clopenSwap τ A hA hdisj z = z := by
  simp [clopenSwap, hz, hz']

/-- A Hausdorff zero-dimensional space whose homeomorphism group acts transitively is strongly
locally homogeneous; in fact every open set can serve as its own neighbourhood `U`. -/
theorem stronglyLocallyHomogeneousSpace_of_zeroDimensional [T2Space X]
    [ZeroDimensionalSpace X] (htrans : ∀ a b : X, ∃ τ : X ≃ₜ X, τ a = b) :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hxW ↦ ⟨W, hW, hxW, subset_rfl, fun a ha b hb ↦ ?_⟩⟩
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl X, hab, fun _ _ ↦ rfl⟩
  obtain ⟨τ, hτ⟩ := htrans a b
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := t2_separation hab
  have hN : IsOpen (P ∩ W ∩ τ ⁻¹' (W ∩ Q)) :=
    (hP.inter hW).inter ((hW.inter hQ).preimage τ.continuous)
  obtain ⟨A, hA, haA, hAN⟩ :=
    exists_isClopen_mem_of_isOpen hN ⟨⟨haP, ha⟩, by simpa [hτ] using ⟨hb, hbQ⟩⟩
  have hAP : ∀ z ∈ A, z ∈ P := fun z hz ↦ (hAN hz).1.1
  have hAW : ∀ z ∈ A, z ∈ W := fun z hz ↦ (hAN hz).1.2
  have hτW : ∀ z ∈ A, τ z ∈ W ∧ τ z ∈ Q := fun z hz ↦ (hAN hz).2
  have hdisj : ∀ z ∈ A, τ z ∉ A := fun z hz hz' ↦
    hPQ.ne_of_mem (hAP _ hz') (hτW z hz).2 rfl
  refine ⟨clopenSwap τ A hA hdisj, ?_, fun z hz ↦ ?_⟩
  · rw [clopenSwap_apply_of_mem _ _ _ _ haA, hτ]
  · have hzA : z ∉ A := fun h ↦ hz (hAW z h)
    have hzA' : τ.symm z ∉ A := fun h ↦ hz (by simpa using (hτW _ h).1)
    exact clopenSwap_apply_of_not_mem _ _ _ _ hzA hzA'

/-- A product of zero-dimensional spaces is zero-dimensional. -/
theorem zeroDimensionalSpace_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, ZeroDimensionalSpace (Y i)] : ZeroDimensionalSpace (∀ i, Y i) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi fun _ ↦ isTopologicalBasis_isClopen)
  rintro _ ⟨s, I, hs, rfl⟩
  rw [Set.pi_def]
  exact isClopen_biInter_finset fun i hi ↦ (hs i hi).preimage (continuous_apply i)

/-- In a product of homogeneous spaces the homeomorphism group acts transitively. -/
theorem pi_transitive {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, ∀ a b : Y i, ∃ τ : Y i ≃ₜ Y i, τ a = b) (x y : ∀ i, Y i) :
    ∃ τ : (∀ i, Y i) ≃ₜ (∀ i, Y i), τ x = y := by
  choose τ hτ using fun i ↦ h i (x i) (y i)
  exact ⟨Homeomorph.piCongrRight τ, funext fun i ↦ hτ i⟩

/-- If `ι` has two distinct indices and `Y` has a homeomorphism moving a point, then the
homeomorphism group of `ι → Y` is not abelian. -/
theorem not_abelianHomeomorphismGroup_pi {ι Y : Type*} [TopologicalSpace Y] {i j : ι}
    (hij : i ≠ j) (φ : Y ≃ₜ Y) {y₀ : Y} (hy : φ y₀ ≠ y₀) :
    ¬ AbelianHomeomorphismGroup (ι → Y) := by
  classical
  intro h
  let S : (ι → Y) ≃ₜ (ι → Y) :=
    { toFun := fun z k ↦ z (Equiv.swap i j k)
      invFun := fun z k ↦ z (Equiv.swap i j k)
      left_inv := fun z ↦ funext fun k ↦ by simp
      right_inv := fun z ↦ funext fun k ↦ by simp
      continuous_toFun := continuous_pi fun k ↦ continuous_apply _
      continuous_invFun := continuous_pi fun k ↦ continuous_apply _ }
  let T : (ι → Y) ≃ₜ (ι → Y) :=
    Homeomorph.piCongrRight fun k ↦ if k = i then φ else Homeomorph.refl Y
  have hT (z : ι → Y) (k : ι) : T z k = if k = i then φ (z k) else z k := by
    by_cases hk : k = i <;> simp [T, hk]
  have he := congrFun (congrArg (fun f : (ι → Y) ≃ₜ (ι → Y) ↦ (f : (ι → Y) → ι → Y))
    (h.out S T)) fun _ ↦ y₀
  have hj := congrFun he j
  simp only [Homeomorph.trans_apply, hT] at hj
  simp only [hij.symm, ↓reduceIte, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
    Equiv.swap_apply_right, S, hT] at hj
  exact hy hj.symm

end TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.ClopenComposition
section _Consolidated_016

/-!
# Discontinuity of composition in homogeneous zero-dimensional spaces

Given a compact-open neighbourhood of the identity, one homeomorphism in it can move a
point off all the compact sets tested by the neighbourhood. A second one fixes all those
compact sets while moving the new point out of a prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A compact-open neighbourhood of the identity permits changes supported near a given
point and ignores changes outside a suitable compact set. -/
theorem compactOpenControl (x : X) {S : Set C(X, X)} (hs : IsOpen S)
    (he : (Homeomorph.refl X).toContinuousMap ∈ S) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h : X ≃ₜ X, (∀ y ∈ K, h y = y ∨ y ∈ V ∧ h y ∈ V) → h.toContinuousMap ∈ S := by
  rw [ContinuousMap.compactOpen_eq] at hs
  change GenerateOpen _ S at hs
  induction hs with
  | basic s hs =>
    obtain ⟨K, hK, U, hU, rfl⟩ := hs
    change IsCompact K at hK
    change IsOpen U at hU
    have sub : K ⊆ U := fun _ hy ↦ he hy
    by_cases hx : x ∈ K
    · refine ⟨K, U, hK, hU, sub hx, fun h H y hy ↦ ?_⟩
      change h y ∈ U
      rcases H y hy with eq | hmem
      · exact eq.symm ▸ sub hy
      · exact hmem.2
    · refine ⟨K, Kᶜ, hK, hK.isClosed.isOpen_compl, hx, fun h H y hy ↦ ?_⟩
      have eq := (H y hy).resolve_right fun hh ↦ hh.1 hy
      change h y ∈ U
      exact eq.symm ▸ sub hy
  | univ => exact ⟨∅, univ, isCompact_empty, isOpen_univ, trivial, fun _ _ ↦ trivial⟩
  | inter s t _ _ ih it =>
    obtain ⟨K, U, hK, hU, hx, h⟩ := ih he.1
    obtain ⟨L, V, hL, hV, hy, g⟩ := it he.2
    refine ⟨K ∪ L, U ∩ V, hK.union hL, hU.inter hV, ⟨hx, hy⟩, fun f hf ↦ ⟨?_, ?_⟩⟩
    · exact h f fun y hz ↦ (hf y (.inl hz)).imp_right fun hh ↦ ⟨hh.1.1, hh.2.1⟩
    · exact g f fun y hz ↦ (hf y (.inr hz)).imp_right fun hh ↦ ⟨hh.1.2, hh.2.2⟩
  | sUnion T _ ih =>
    obtain ⟨s, hs, he⟩ := mem_sUnion.mp he
    obtain ⟨K, V, hK, hV, hx, h⟩ := ih s hs he
    exact ⟨K, V, hK, hV, hx, fun f hf ↦ mem_sUnion.mpr ⟨s, hs, h f hf⟩⟩

variable [ZeroDimensionalSpace X]

open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

private theorem move {W : Set X} (hW : IsOpen W) {a b : X} (ha : a ∈ W) (hb : b ∈ W)
    (h : ∃ τ : X ≃ₜ X, τ a = b) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ x ∉ W, h x = x := by
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl X, hab, fun _ _ ↦ rfl⟩
  obtain ⟨τ, hτ⟩ := h
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation hab
  obtain ⟨A, hA, haA, sub⟩ := exists_isClopen_mem_of_isOpen
    ((hU.inter hW).inter ((hV.inter hW).preimage τ.continuous))
    (show a ∈ U ∩ W ∩ τ ⁻¹' (V ∩ W) from ⟨⟨hu, ha⟩, by simpa [hτ] using And.intro hv hb⟩)
  have dis : ∀ z ∈ A, τ z ∉ A := fun z hz ht ↦
    hd.ne_of_mem (sub ht).1.1 (sub hz).2.1 rfl
  refine ⟨clopenSwap τ A hA dis, (clopenSwap_apply_of_mem _ _ _ _ haA).trans hτ, ?_⟩
  intro x hx
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hx (sub h).1.2
  · exact fun h ↦ hx (by simpa using (show τ (τ.symm x) ∈ W from (sub h).2.2))


omit [T2Space X] [ZeroDimensionalSpace X] in
private theorem escape [NowhereLocallyCompactSpace X] {K V : Set X} (hK : IsCompact K)
    (hV : IsOpen V) {x : X} (hx : x ∈ V) : ∃ y ∈ V, y ∉ K := by
  by_contra! hs
  have h : x ∈ interior K := interior_maximal hs hV hx
  rw [NowhereLocallyCompactSpace.out K hK] at h
  exact h

/-- Composition fails if every neighbourhood of each point of a nonempty orbit
meets that orbit outside every compact set. -/
theorem not_compactOpenHomeoGroup_of_escaping_orbit (x : X)
    (esc : ∀ z : X, (∃ e : X ≃ₜ X, e x = z) → ∀ K V : Set X, IsCompact K → IsOpen V →
      z ∈ V → ∃ y ∈ V, y ∉ K ∧ ∃ e : X ≃ₜ X, e x = y) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hx' : ∃ e : X ≃ₜ X, e x = x := ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨z, _, hz, hz'⟩ := esc x hx' {x} univ isCompact_singleton isOpen_univ (mem_univ x)
  obtain ⟨U, W, hU, hW, hx, hzw, hd⟩ := t2_separation (Ne.symm (show z ≠ x from hz))
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU).preimage continuous_induced_dom
  have hc := ho.preimage h.continuous_comp
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd', sub⟩ :=
    hc (Homeomorph.refl X) (Homeomorph.refl X) (by simp [B, MapsTo, hx])
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (hA.inter hD)
  have hi : Homeomorph.refl X ∈ A ∩ D := ⟨ha, hd'⟩
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨y, hy, hyK, τ, hτ⟩ := esc x hx' K V hK hV hxV
  obtain ⟨w, hw, hwK, σ, hσ⟩ := esc z hz' K W hK hW hzw
  obtain ⟨f, hf, fixf⟩ := move hV hxV hy ⟨τ, hτ⟩
  obtain ⟨g, hg, fixg⟩ := move hK.isClosed.isOpen_compl hyK hwK
    ⟨τ.symm.trans σ, by simp [← hτ, hσ]⟩
  have hfA : f ∈ A ∩ D := by
    rw [← he]
    apply test
    intro a _
    by_cases hmem : a ∈ V
    · exact .inr ⟨hmem, by
        by_contra hn
        exact hn ((f.injective (fixf _ hn)).symm ▸ hmem)⟩
    · exact .inl (fixf _ hmem)
  have hgD : g ∈ A ∩ D := by
    rw [← he]
    exact test g fun a ha ↦ .inl (fixg a (fun hn ↦ hn ha))
  have hfg : (f.trans g).toContinuousMap ∈ {u : C(X, X) | MapsTo u {x} U} :=
    sub (show (f, g) ∈ A ×ˢ D from ⟨hfA.1, hgD.2⟩)
  have hmem : g (f x) ∈ U := hfg (mem_singleton x)
  rw [hf, hg] at hmem
  exact disjoint_left.mp hd hmem hw

/-- Composition fails to be continuous for the compact-open topology on a nonempty
homogeneous zero-dimensional Hausdorff space in which compact sets have empty interior. -/
theorem not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional
    [HomogeneousSpace X] [Nonempty X]
    [NowhereLocallyCompactSpace X] : ¬ CompactOpenHomeoGroup X := by
  apply not_compactOpenHomeoGroup_of_escaping_orbit (Classical.arbitrary X)
  intro z _ K V hK hV hz
  obtain ⟨y, hy, hyK⟩ := escape hK hV hz
  exact ⟨y, hy, hyK, HomogeneousSpace.out _ _⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.ClosedDiscreteContinuum
section _Consolidated_017

/-!
# Closed discrete sets of the cardinality of the continuum

We consider spaces with a closed discrete subset of cardinality at least `𝔠`, stated as
`∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s`, and record Jones's lemma in the form of
implications: such a space, if separable, is neither normal nor countably paracompact; and it does
not have countable extent, since `𝔠` is uncountable.

## Main statements

* `TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le`,
  `TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le`: Jones's
  lemma, for normality and for countable paracompactness.
* `TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le`: such a space does
  not have countable extent.
* `TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff`: the property is
  invariant under homeomorphism.

## Tags

Jones's lemma, closed discrete set, continuum, normal, countably paracompact, extent

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- **Jones's lemma.** A separable space with a closed discrete subset of cardinality at least
`𝔠` is not normal. -/
theorem not_normalSpace_of_exists_closed_discrete_continuum_le [SeparableSpace X]
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) : ¬NormalSpace X := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  have := hd.to_subtype
  exact hs.not_normal_of_continuum_le_mk hmk

/-- **Jones's lemma** for countable paracompactness. A separable space with a closed discrete
subset of cardinality at least `𝔠` is not countably paracompact. -/
theorem not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le [SeparableSpace X]
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) : ¬CountablyParacompactSpace X := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  have := hd.to_subtype
  exact hs.not_countablyParacompactSpace_of_continuum_le_mk hmk

/-- A space with a closed discrete subset of cardinality at least `𝔠` does not have countable
extent: that subset is uncountable and has no accumulation point. -/
theorem not_countableExtent_of_exists_closed_discrete_continuum_le
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    ¬∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  intro hX
  have hc := countableExtent_iff.1 hX s hs hd
  rw [← le_aleph0_iff_set_countable] at hc
  exact (aleph0_lt_continuum.trans_le hmk).not_ge hc

namespace Homeomorph

private theorem exists_closed_discrete_continuum_le_of (e : X ≃ₜ Y)
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  refine ⟨e '' s, e.isClosed_image.2 hs, hd.image e.isInducing, ?_⟩
  rw [← Cardinal.lift_le.{u}, lift_continuum, mk_image_eq_lift _ _ e.injective,
    ← lift_continuum.{v, u}, Cardinal.lift_le]
  exact hmk

/-- Having a closed discrete subset of cardinality at least `𝔠` is invariant under
homeomorphism. -/
theorem exists_closed_discrete_continuum_le_iff (e : X ≃ₜ Y) :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ↔
      ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨exists_closed_discrete_continuum_le_of e, exists_closed_discrete_continuum_le_of e.symm⟩

end Homeomorph

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.CollapseDispersion
section _Consolidated_018

/-!
# Dispersion points in collapse quotients

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Topology
namespace TopologyByExample.Collapse
variable {X : Type*} [TopologicalSpace X] {A : Set X}

/-- Away from a closed collapsed set, the quotient map is an open embedding. -/
theorem isOpenEmbedding_compl (hA : IsClosed A) :
    IsOpenEmbedding (fun x : ↥(Aᶜ) => mk A x.val) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_mk.comp continuous_subtypeVal) ?_ ?_
  · intro x y h
    exact Subtype.ext (eq_of_mk_eq_mk_of_notMem h x.property)
  · intro U hU
    have ho := hA.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap U hU
    have hs : ∀ x ∈ Subtype.val '' U, x ∈ A → A ⊆ Subtype.val '' U := by
      rintro x ⟨y, _, rfl⟩ hx
      exact (y.property hx).elim
    simpa only [Set.image_image] using isOpen_image_mk ho hs

omit [TopologicalSpace X] in
/-- The image of the uncollapsed points is the complement of the collapsed point. -/
theorem range_compl {p : X} (hp : p ∈ A) :
    Set.range (fun x : ↥(Aᶜ) => mk A x.val) = ({mk A p} : Set (Collapse A))ᶜ := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩ h
    exact x.property (mem_of_mk_eq_mk_of_mem h hp)
  · intro hy
    obtain ⟨x, rfl⟩ := surjective_mk y
    have hx : x ∉ A := fun hx => hy (mk_eq_mk_of_mem hx hp)
    exact ⟨⟨x, hx⟩, rfl⟩

/-- Collapsing a closed set containing a dispersion point preserves that property. -/
theorem isTotallyDisconnected_compl_collapsed (hA : IsClosed A) {p : X}
    (hp : p ∈ A) (hd : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    IsTotallyDisconnected ({mk A p}ᶜ : Set (Collapse A)) := by
  have hsub : Aᶜ ⊆ ({p}ᶜ : Set X) := by
    intro x hx he
    exact hx (he ▸ hp)
  have htd : TotallyDisconnectedSpace ↥(Aᶜ) :=
    totallyDisconnectedSpace_subtype_iff.mpr (fun t ht hc => hd t (ht.trans hsub) hc)
  rw [← range_compl hp]
  exact (isOpenEmbedding_compl hA).isEmbedding.isTotallyDisconnected_range.mpr htd

end TopologyByExample.Collapse

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.CombBroomArcs
section _Consolidated_019

/-!
# Arcs in the comb and the closed broom

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Any comb of vertical teeth over a horizontal interval is arc connected. -/
theorem CombSpace.injectivelyPathConnectedSpace_combOf {T : Set ℝ} (hT : T ⊆ Icc 0 1) :
    InjectivelyPathConnectedSpace (CombSpace.combOf T) := by
  let s := CombSpace.combOf T
  let B := Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ)
  have hB : Convex ℝ B := (convex_Icc 0 1).prod (convex_singleton 0)
  have hb : B ⊆ s := subset_union_left
  have h0 : ((0 : ℝ), (0 : ℝ)) ∈ B := ⟨⟨le_rfl, zero_le_one⟩, rfl⟩
  let o : s := ⟨(0, 0), hb h0⟩
  have hub (x : s) : ArcJoined x o := by
    rcases x.property with hx | ⟨hx, hy⟩
    · exact arcJoined_of_segment_subset ((hB.segment_subset hx h0).trans hb)
    let foot : s := ⟨(x.val.1, 0), hb ⟨hT hx, rfl⟩⟩
    have hf : foot.val ∈ B := ⟨hT hx, rfl⟩
    have ht : Convex ℝ ({x.val.1} ×ˢ Icc (0 : ℝ) 1) :=
      (convex_singleton _).prod (convex_Icc 0 1)
    have hsub : {x.val.1} ×ˢ Icc (0 : ℝ) 1 ⊆ s := by
      rintro z ⟨hz, hz'⟩
      exact Or.inr ⟨(mem_singleton_iff.mp hz) ▸ hx, hz'⟩
    have hxf : ArcJoined x foot := arcJoined_of_segment_subset ((ht.segment_subset
      (show x.val ∈ _ from ⟨rfl, hy⟩)
      (show foot.val ∈ _ from ⟨rfl, le_rfl, zero_le_one⟩)).trans hsub)
    exact hxf.trans (arcJoined_of_segment_subset ((hB.segment_subset hf h0).trans hb))
  exact ⟨fun x y ↦ (hub x).trans (hub y).symm⟩

/-- The comb space is arc connected. -/
theorem CombSpace.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace CombSpace :=
  injectivelyPathConnectedSpace_combOf teeth_subset_Icc

/-- The union of the segments of any set of slopes is star-convex at the origin. -/
theorem Broom.starConvex_spread_image (S : Set ℝ) :
    StarConvex ℝ (0 : ℝ × ℝ) (Broom.spread '' (Icc 0 1 ×ˢ S)) := by
  rintro _ ⟨⟨t, s⟩, ⟨ht, hs⟩, rfl⟩ a b ha hb hab
  have hbt : b * t ∈ Icc (0 : ℝ) 1 :=
    ⟨mul_nonneg hb ht.1, (mul_le_mul_of_nonneg_left ht.2 hb).trans (by nlinarith)⟩
  refine ⟨(b * t, s), ⟨hbt, hs⟩, ?_⟩
  ext <;> simp [spread, mul_assoc]

/-- The closed broom is arc connected. -/
theorem ClosedInfiniteBroom.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    ClosedInfiniteBroom := by
  change InjectivelyPathConnectedSpace Broom.closedInfiniteBroom
  rw [Broom.closedInfiniteBroom_eq]
  exact injectivelyPathConnectedSpace_of_starConvex (Broom.starConvex_spread_image _)

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.CompactComplementLocalArcs
section _Consolidated_020

/-!
# Local arcs in the compact-complement real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.CompactComplement

/-- An injective ray escaping every compact set extends to an arc starting at any
point outside the ray. -/
private theorem arcJoined_escape {U : Set CompactComplement} {x y : U} (f : ℝ → ℝ)
    (hf : Continuous f) (hi : Function.Injective f) (hlim : Tendsto f atTop (cocompact ℝ))
    (hy : ofReal (f 1) = y.val) (hU : ∀ r ≥ 1, ofReal (f r) ∈ U)
    (hx : ∀ r ≥ 1, ofReal (f r) ≠ x.val) : ArcJoined x y := by
  let g (s : ℝ) := if s ≤ 0 then x.val else ofReal (f s⁻¹)
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro s
    rcases lt_trichotomy s 0 with hs | rfl | hs
    · apply (continuousAt_const (y := x.val)).congr
      filter_upwards [Iio_mem_nhds hs] with t ht
      simp [g, (mem_Iio.mp ht).le]
    · change Tendsto g (𝓝 0) (𝓝 (g 0))
      rw [← nhdsLE_sup_nhdsGT, tendsto_sup, show g 0 = x.val by simp [g]]
      constructor
      · apply tendsto_const_nhds.congr'
        filter_upwards [self_mem_nhdsWithin] with t ht
        simp [g, mem_Iic.mp ht]
      · apply tendsto_nhds_of_tendsto_cocompact
        apply (hlim.comp tendsto_inv_nhdsGT_zero).congr'
        filter_upwards [self_mem_nhdsWithin] with t ht
        simp [g, (mem_Ioi.mp ht).not_ge]
    · apply (continuous_ofReal.continuousAt.comp (hf.continuousAt.comp
        (continuousAt_inv₀ hs.ne'))).congr
      filter_upwards [Ioi_mem_nhds hs] with t ht
      simp [g, (mem_Ioi.mp ht).not_ge]
  have hgU (s : unitInterval) : g s ∈ U := by
    by_cases hs : (s : ℝ) ≤ 0
    · simp [g, hs]
    · simpa [g, hs] using hU _ ((one_le_inv₀ (lt_of_not_ge hs)).mpr s.property.2)
  let p : Path x y :=
    { toFun := fun t ↦ ⟨g t, hgU t⟩
      continuous_toFun := (hg.comp continuous_subtypeVal).subtype_mk _
      source' := Subtype.ext (by simp [g])
      target' := Subtype.ext (by simpa [g, not_le_of_gt (zero_lt_one : (0 : ℝ) < 1)] using hy) }
  refine fun _ ↦ ⟨p, fun a b hab ↦ Subtype.ext ?_⟩
  have he : g a = g b := congrArg Subtype.val hab
  by_cases ha : (a : ℝ) ≤ 0 <;> by_cases hb : (b : ℝ) ≤ 0
  · exact (le_antisymm ha a.property.1).trans (le_antisymm hb b.property.1).symm
  · simp only [g, ha, hb, ↓reduceIte] at he
    exact (hx _ ((one_le_inv₀ (lt_of_not_ge hb)).mpr b.property.2) he.symm).elim
  · simp only [g, ha, hb, ↓reduceIte] at he
    exact (hx _ ((one_le_inv₀ (lt_of_not_ge ha)).mpr a.property.2) he).elim
  · simp only [g, ha, hb, ↓reduceIte] at he
    exact inv_injective (hi (toReal.symm.injective he))

private theorem arcJoined_of_le {p q : ℚ} {n : ℕ} (x y : basicSet p q n)
    (hxy : toReal x ≤ toReal y) : ArcJoined x y := by
  intro hne
  have hlt : toReal x < toReal y := lt_of_le_of_ne hxy (fun he ↦ hne (Subtype.ext
    (toReal.injective he)))
  have hx := x.property
  have hy := y.property
  simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or] at hx hy
  by_cases hxL : toReal x < -n
  · let f (r : ℝ) := toReal x + 1 - r
    have hf : Tendsto f atTop (cocompact ℝ) :=
      (tendsto_atBot_add_const_left _ (toReal x + 1) tendsto_neg_atTop_atBot).mono_right
        atBot_le_cocompact
    apply (ArcJoined.symm (arcJoined_escape (x := y) (y := x) f (by fun_prop)
      (fun a b h ↦ by dsimp [f] at h; linarith) hf (by simp [f]) ?_ ?_)) hne
    · intro r hr
      simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, toReal_ofReal, f]
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg _
      constructor <;> rintro ⟨h1, h2⟩
      · linarith
      · exact hx.2 ⟨by linarith, by linarith⟩
    · intro r hr he
      have he' := congrArg toReal he
      simp only [f, toReal_ofReal] at he'
      linarith
  by_cases hyR : (n : ℝ) < toReal y
  · let f (r : ℝ) := toReal y - 1 + r
    have hf : Tendsto f atTop (cocompact ℝ) :=
      (tendsto_atTop_add_const_left _ (toReal y - 1) tendsto_id).mono_right atTop_le_cocompact
    apply arcJoined_escape (x := x) (y := y) f (by fun_prop)
      (fun a b h ↦ by dsimp [f] at h; linarith) hf (by simp [f]) ?_ ?_ hne
    · intro r hr
      simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, toReal_ofReal, f]
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg _
      constructor <;> rintro ⟨h1, h2⟩
      · exact hy.1 ⟨by linarith, by linarith⟩
      · linarith
    · intro r hr he
      have he' := congrArg toReal he
      simp only [f, toReal_ofReal] at he'
      linarith
  let S := Icc (toReal x) (toReal y)
  have hmem (z : S) : ofReal z.val ∈ basicSet p q n := by
    simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, toReal_ofReal]
    constructor <;> rintro ⟨h1, h2⟩
    · exact hx.1 ⟨not_lt.mp hxL, z.property.1.trans h2⟩
    · exact hy.2 ⟨h1.trans z.property.2, not_lt.mp hyR⟩
  let F (z : S) : basicSet p q n := ⟨ofReal z.val, hmem z⟩
  let a : S := ⟨_, le_rfl, hxy⟩
  let b : S := ⟨_, hxy, le_rfl⟩
  have h : ArcJoined a b := (injectivelyPathConnectedSpace_of_convex
      (convex_Icc _ _)).exists_injective_path a b
  have hi : Function.Injective F := fun a b he ↦ Subtype.ext
    (congrArg (fun z : basicSet p q n ↦ toReal z.val) he)
  exact (h.map ((continuous_ofReal.comp continuous_subtypeVal).subtype_mk _) hi) hne

/-- The compact complement topology on the real line is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CompactComplement := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, ⟨⟨p, q, n⟩, rfl⟩, hxV, hVU⟩ :=
    isTopologicalBasis_basicSet.exists_subset_of_mem_open hx hU
  refine ⟨_, isOpen_basicSet _ _ _, hxV, hVU, ⟨fun a b ↦ ?_⟩⟩
  rcases le_total (toReal a) (toReal b) with h | h
  · exact arcJoined_of_le a b h
  · exact (arcJoined_of_le b a h).symm

end TopologyByExample.CompactComplement

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.CompactLocalInfiniteOrder
section _Consolidated_021

/-!
# Infinite orbits in strongly locally homogeneous compact metrizable spaces

Represent a homeomorphism by the pair of its forward and inverse maps. The space
of such pairs is complete. At any nonisolated point, the homeomorphisms with no
positive return through a given time form a dense open set. Baire's theorem then
gives a homeomorphism with no positive return at all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Metric TopologicalSpace

namespace TopologyByExample.HomeoGroups

section Pairs

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private def pairs (X : Type*) [MetricSpace X] : Set (C(X, X) × C(X, X)) :=
  {q | ∀ x, q.2 (q.1 x) = x ∧ q.1 (q.2 x) = x}

private theorem closed_pairs : IsClosed (pairs X) := by
  unfold pairs
  simp only [ofPred_forall, ofPred_and]
  exact isClosed_iInter fun x ↦
    (isClosed_eq (continuous_snd.eval (continuous_fst.eval continuous_const))
      continuous_const).inter
      (isClosed_eq (continuous_fst.eval (continuous_snd.eval continuous_const)) continuous_const)

private def asHomeo (p : pairs X) : X ≃ₜ X :=
  ⟨⟨p.val.1, p.val.2, fun x ↦ (p.property x).1, fun x ↦ (p.property x).2⟩,
    p.val.1.continuous, p.val.2.continuous⟩

private def asPair (f : X ≃ₜ X) : pairs X :=
  ⟨(f.toContinuousMap, f.symm.toContinuousMap),
    fun x ↦ ⟨f.symm_apply_apply x, f.apply_symm_apply x⟩⟩

private def avoids (p : X) (n : ℕ) : Set (pairs X) :=
  {q | ∀ i ∈ Icc 1 n, (asHomeo q : X → X)^[i] p ≠ p}

private theorem open_avoids (p : X) (n : ℕ) : IsOpen (avoids p n) := by
  have hc (i : ℕ) : Continuous (fun q : pairs X ↦ (asHomeo q : X → X)^[i] p) := by
    induction i with
    | zero => exact continuous_const
    | succ i ih =>
      simp only [Function.iterate_succ_apply']
      exact (continuous_fst.comp continuous_subtypeVal).eval ih
  unfold avoids
  simp only [ofPred_forall]
  exact (finite_Icc _ _).isOpen_biInter fun i _ ↦ isOpen_ne_fun (hc i) continuous_const

private theorem close_of_support {p : X} {ε : ℝ} (hε : 0 < ε)
    (f k : X ≃ₜ X) {U : Set X}
    (hU : U ⊆ ball p (ε / 2) ∩ f.symm ⁻¹' ball (f.symm p) (ε / 2))
    (hfix : ∀ z ∉ U, k z = z) : dist (asPair (f.trans k)) (asPair f) < ε := by
  have small {a b c : X} (ha : a ∈ ball c (ε / 2)) (hb : b ∈ ball c (ε / 2)) :
      dist a b < ε :=
    calc
      dist a b ≤ dist a c + dist b c := dist_triangle_right _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add ha hb
      _ = ε := add_halves _
  have bound (z : X) : dist (k z) z < ε ∧ dist (f.symm (k z)) (f.symm z) < ε := by
    by_cases hz : z ∈ U
    · have hk : k z ∈ U := by
        by_contra hn
        exact hn (by rw [k.injective (hfix _ hn)]; exact hz)
      exact ⟨small (hU hk).1 (hU hz).1, small (hU hk).2 (hU hz).2⟩
    · simp [hfix z hz, hε]
  rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
  refine ⟨(ContinuousMap.dist_lt_iff hε).mpr fun z ↦ (bound (f z)).1,
    (ContinuousMap.dist_lt_iff hε).mpr fun z ↦ ?_⟩
  change dist (f.symm (k.symm z)) (f.symm z) < ε
  simpa only [k.apply_symm_apply, dist_comm] using (bound (k.symm z)).2

private theorem dense_avoids [StronglyLocallyHomogeneousSpace X] {p : X}
    (hp : ¬IsOpen ({p} : Set X)) (n : ℕ) : Dense (avoids p n) := by
  induction n with
  | zero =>
    have h : avoids p 0 = univ := by simp [avoids]
    exact h.symm ▸ dense_univ
  | succ n ih =>
    apply dense_iff_inter_open.mpr
    intro O hO hne
    obtain ⟨q, hqO, hq⟩ := dense_iff_inter_open.mp ih O hO hne
    let f := asHomeo q
    let A := (fun i : ℕ ↦ (f : X → X)^[i] p) '' Icc 1 n
    have hpA : p ∉ A := by
      rintro ⟨i, hi, he⟩
      exact hq i hi he
    by_cases hret : (f : X → X)^[n + 1] p = p
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO q hqO
      let W := ball p (ε / 2) ∩ f.symm ⁻¹' ball (f.symm p) (ε / 2)
      have ho : IsOpen (W \ A) := (isOpen_ball.inter (isOpen_ball.preimage
        f.symm.continuous)).sdiff ((finite_Icc _ _).image _).isClosed
      have hpW : p ∈ W \ A :=
        ⟨⟨mem_ball_self (half_pos hε), mem_ball_self (half_pos hε)⟩, hpA⟩
      obtain ⟨U, hU, hpu, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out p _ ho hpW
      obtain ⟨r, hr, hrp⟩ : ∃ r ∈ U, r ≠ p := by
        by_contra! h
        exact hp ((Subset.antisymm (show U ⊆ {p} from fun z hz ↦ h z hz)
          (singleton_subset_iff.mpr hpu)) ▸ hU)
      obtain ⟨k, hk, hfix⟩ := hm p hpu r hr
      refine ⟨asPair (f.trans k), hball (close_of_support hε f k
        (fun z hz ↦ (hsub hz).1) hfix), ?_⟩
      have same (m : ℕ) (hle : m ≤ n) :
          (f.trans k : X → X)^[m] p = (f : X → X)^[m] p := by
        induction m with
        | zero => rfl
        | succ m ih =>
          rw [Function.iterate_succ_apply', ih (by omega), Function.iterate_succ_apply',
            Homeomorph.trans_apply]
          apply hfix
          intro hz
          exact (hsub hz).2 ⟨m + 1, ⟨by omega, hle⟩, Function.iterate_succ_apply' _ _ _⟩
      intro i hi
      change (f.trans k : X → X)^[i] p ≠ p
      rcases Nat.eq_or_lt_of_le hi.2 with rfl | hlt
      · rw [Function.iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← Function.iterate_succ_apply' (f : X → X) n p, hret, hk]
        exact hrp
      · rw [same i (by omega)]
        exact hq i ⟨hi.1, by omega⟩
    · refine ⟨q, hqO, fun i hi ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hi.2 with rfl | hlt
      · exact hret
      · exact hq i ⟨hi.1, by omega⟩

end Pairs

/-- A nonisolated point of a compact metrizable strongly locally homogeneous space
has an infinite orbit under a single homeomorphism. -/
theorem exists_homeomorph_no_return {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X] {p : X}
    (hp : ¬IsOpen ({p} : Set X)) :
    ∃ f : X ≃ₜ X, ∀ n : ℕ, 0 < n → (f : X → X)^[n] p ≠ p := by
  let := metrizableSpaceMetric X
  have : IsClosed (pairs X) := closed_pairs
  have : CompleteSpace (pairs X) := IsClosed.completeSpace_coe
  have : Nonempty (pairs X) := ⟨asPair (Homeomorph.refl X)⟩
  obtain ⟨q, hq⟩ := (dense_iInter_of_isOpen (open_avoids p) (dense_avoids hp)).nonempty
  exact ⟨asHomeo q, fun n hn ↦ mem_iInter.mp hq n n ⟨hn, le_rfl⟩⟩

/-- An infinite compact metrizable strongly locally homogeneous space admits a
homeomorphism of infinite order. -/
theorem not_torsion_of_infinite_compact_metrizable_slh {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X] [Infinite X] :
    ¬TorsionHomeomorphismGroup X := by
  obtain ⟨p, hp⟩ : ∃ p : X, ¬IsOpen ({p} : Set X) := by
    by_contra! h
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr h
    have : Finite X := finite_of_compact_of_discrete
    exact _root_.not_finite X
  obtain ⟨f, hf⟩ := exists_homeomorph_no_return hp
  intro h
  obtain ⟨n, hn, he⟩ := h.out f
  exact hf n hn (congrFun he p)

/-- A compact metrizable strongly locally homogeneous space with torsion homeomorphism
group is finite. -/
theorem finite_of_compact_metrizable_slh_torsion {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  exact not_torsion_of_infinite_compact_metrizable_slh (X := X) inferInstance

end TopologyByExample.HomeoGroups

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.ConnectedCardinality
section _Consolidated_022

/-!
# Real-valued functions on small connected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology
namespace TopologyByExample

/-- A connected space smaller than continuum has only constant continuous real functions. -/
theorem stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum
    {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    (h : CardinalityLessThanContinuum X) : StronglyConnectedSpace X := by
  constructor
  intro f x y
  suffices hle : ∀ x y, f x ≤ f y from le_antisymm (hle x y) (hle y x)
  intro x y
  by_contra hxy
  have hlt : f y < f x := lt_of_not_ge hxy
  have hsub : Icc (f y) (f x) ⊆ range f :=
    (isPreconnected_range f.continuous).Icc_subset (mem_range_self y) (mem_range_self x)
  have hc : continuum ≤ #(range f) :=
    (mk_Icc_real hlt).symm ▸ mk_le_mk_of_subset hsub
  have hbound := (lift_le.mpr hc).trans (mk_range_le_lift (f := f))
  rw [lift_continuum, lift_uzero] at hbound
  exact (not_le_of_gt h) hbound

end TopologyByExample

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.ConnectedPolygon
section _Consolidated_023

/-!
# Polygonal paths labelled by connected neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.LocallyConnectedPaths

/-- A finite concatenation tree, with an open connected set attached to every segment. -/
inductive Polygon (X : Type*) [TopologicalSpace X] : X → X → Type _
  /-- One segment whose endpoints belong to the specified connected open set. -/
  | segment {x y : X} (U : Set X) (ho : IsOpen U) (hc : IsConnected U)
      (hx : x ∈ U) (hy : y ∈ U) : Polygon X x y
  /-- Concatenate two trees at their common endpoint. -/
  | join {x y z : X} (left : Polygon X x y) (right : Polygon X y z) : Polygon X x z

namespace Polygon
variable {X : Type*} [TopologicalSpace X]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Realize the tree as a polygonal path in a real normed space. -/
def path (e : X → E) {x y : X} : Polygon X x y → Path (e x) (e y)
  | .segment _ _ _ _ _ => Path.segment _ _
  | .join p q => (path e p).trans (path e q)

/-- Every labelled neighbourhood lies inside the specified set. -/
def Within (S : Set X) {x y : X} : Polygon X x y → Prop
  | .segment U _ _ _ _ => U ⊆ S
  | .join p q => Within S p ∧ Within S q

/-- Every labelled neighbourhood has its pairwise distances bounded by the given number. -/
def Small (d : X → X → ℝ) (δ : ℝ) {x y : X} : Polygon X x y → Prop
  | .segment U _ _ _ _ => ∀ a ∈ U, ∀ b ∈ U, d a b ≤ δ
  | .join p q => Small d δ p ∧ Small d δ q

/-- Containment of all labelled sets is monotone in the ambient set. -/
theorem Within.mono {S T : Set X} (hST : S ⊆ T) {x y : X} {p : Polygon X x y}
    (hp : Within S p) : Within T p := by
  induction p with
  | segment U ho hc hx hy => exact hp.trans hST
  | join p q ihp ihq => exact ⟨ihp hp.1, ihq hp.2⟩

/-- Convex sets containing the labelled neighbourhoods contain the whole path. -/
theorem path_mem {S : Set X} {T : Set E} (hT : Convex ℝ T) {e : X → E}
    (he : ∀ x ∈ S, e x ∈ T) {x y : X} (p : Polygon X x y) (hp : Within S p)
    (t : unitInterval) : path e p t ∈ T := by
  induction p generalizing t with
  | segment U ho hc hx hy =>
    have hseg := hT.segment_subset (he _ (hp hx)) (he _ (hp hy))
    apply hseg
    exact (Path.range_segment _ _).le ⟨t, rfl⟩
  | join p q ihp ihq =>
    change ((path e p).trans (path e q)) t ∈ T
    rw [Path.trans_apply]
    split_ifs
    · exact ihp hp.1 _
    · exact ihq hp.2 _

omit [NormedSpace ℝ E] in
/-- Concatenating uniformly close pairs of paths preserves the same pointwise bound. -/
theorem dist_trans_le {x y z : E} (p p' : Path x y) (q q' : Path y z) {δ : ℝ}
    (hp : ∀ t, dist (p t) (p' t) ≤ δ) (hq : ∀ t, dist (q t) (q' t) ≤ δ)
    (t : unitInterval) : dist ((p.trans q) t) ((p'.trans q') t) ≤ δ := by
  simp only [Path.trans_apply]
  split_ifs
  · exact hp _
  · exact hq _

end Polygon
end TopologyByExample.LocallyConnectedPaths

end
end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.ContinuumArcs
section _Consolidated_024

/-!
# Continua injected into the real line

A compact nondegenerate connected space admitting a continuous injection into
the real line is homeomorphic to the closed unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample

/-- A nondegenerate continuum continuously injected into the line is an arc. -/
theorem exists_homeomorph_unitInterval_of_injective_real
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    {f : X → ℝ} (hf : Continuous f) (hinj : Function.Injective f) :
    Nonempty (X ≃ₜ unitInterval) := by
  have hc : IsCompact (range f) := isCompact_range hf
  have hconn : IsConnected (range f) := isConnected_range hf
  have heq := eq_Icc_of_connected_compact hconn hc
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hfx : f x ∈ Icc (sInf (range f)) (sSup (range f)) :=
    heq ▸ mem_range_self x
  have hfy : f y ∈ Icc (sInf (range f)) (sSup (range f)) :=
    heq ▸ mem_range_self y
  have hlt : sInf (range f) < sSup (range f) := by
    apply lt_of_le_of_ne (hfx.1.trans hfx.2)
    intro he
    apply hxy
    apply hinj
    exact (le_antisymm (hfx.2.trans he.ge) hfx.1).trans
      (le_antisymm (hfy.2.trans he.ge) hfy.1).symm
  let e : X ≃ range f := Equiv.ofBijective (fun x ↦ ⟨f x, mem_range_self x⟩)
    ⟨fun _ _ h ↦ hinj (congrArg Subtype.val h), by
      rintro ⟨_, x, rfl⟩
      exact ⟨x, rfl⟩⟩
  have he : Continuous e := hf.subtype_mk _
  exact ⟨he.homeoOfEquivCompactToT2 |>.trans
    ((Homeomorph.setCongr heq).trans (iccHomeoI _ _ hlt))⟩

end TopologyByExample

end
end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.ConvexLocalArcs
section _Consolidated_025

/-!
# Local arc connectedness of convex subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Convex subsets of real normed spaces are locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_convex {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] {s : Set E} (hs : Convex ℝ s) : LocallyInjectivelyPathConnectedSpace s := by
  refine ⟨fun x U hU hx => ?_⟩
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hx
  refine ⟨Metric.ball x r, Metric.isOpen_ball, Metric.mem_ball_self hr, hsub, ?_⟩
  let e := IsEmbedding.subtypeVal.homeomorphImage (Metric.ball x r)
  apply (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr
  apply injectivelyPathConnectedSpace_of_convex
  have he : Subtype.val '' Metric.ball x r = s ∩ Metric.ball (x : E) r := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨z.property, hz⟩
    · rintro ⟨hy, hb⟩
      exact ⟨⟨y, hy⟩, hb, rfl⟩
  rw [he]
  exact hs.inter (convex_ball _ _)

/-- A product of arc-connected subspaces is arc connected in the product topology. -/
theorem injectivelyPathConnectedSpace_pi_set {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] (D : ∀ i, Set (Z i)) [∀ i, InjectivelyPathConnectedSpace (D i)] :
    InjectivelyPathConnectedSpace (Set.pi univ D) := by
  let e : (∀ i, D i) ≃ₜ Set.pi univ D :=
    { toFun := fun f => ⟨fun i => (f i).val, fun i _ => (f i).property⟩
      invFun := fun f i => ⟨f.val i, f.property i (mem_univ i)⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := (continuous_pi fun i =>
        (continuous_apply i).subtypeVal).subtype_mk _
      continuous_invFun := continuous_pi fun i =>
        ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _ }
  exact (Homeomorph.injectivelyPathConnectedSpace_iff e).mp inferInstance

/-- Products of globally and locally arc-connected factors are locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_pi {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, InjectivelyPathConnectedSpace (Z i)]
    [∀ i, LocallyInjectivelyPathConnectedSpace (Z i)] : LocallyInjectivelyPathConnectedSpace (∀ i,
        Z i) := by
  classical
  refine ⟨fun x U hU hx => ?_⟩
  obtain ⟨I, A, hA, hAU⟩ := isOpen_pi_iff.mp hU x hx
  have hchoose : ∀ i, ∃ D : Set (Z i), IsOpen D ∧ x i ∈ D ∧
      (i ∈ I → D ⊆ A i) ∧ (i ∉ I → D = univ) ∧ InjectivelyPathConnectedSpace D := by
    intro i
    by_cases hi : i ∈ I
    · obtain ⟨D, hDo, hxD, hDA, hD⟩ :=
        LocallyInjectivelyPathConnectedSpace.exists_open (x i) (A i) (hA i hi).1 (hA i hi).2
      exact ⟨D, hDo, hxD, fun _ => hDA, fun hn => (hn hi).elim, hD⟩
    · refine ⟨univ, isOpen_univ, mem_univ _, fun h => (hi h).elim, fun _ => rfl, ?_⟩
      exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ
          (Z i))).mpr inferInstance
  choose D hDo hxD hDA hDu hD using hchoose
  let : ∀ i, InjectivelyPathConnectedSpace (D i) := hD
  have he : Set.pi univ D = Set.pi (I : Set ι) D := by
    ext f
    constructor
    · exact fun h i _ => h i (mem_univ i)
    · intro h i _
      by_cases hi : i ∈ I
      · exact h i hi
      · rw [hDu i hi]
        exact mem_univ _
  refine ⟨Set.pi univ D, ?_, fun i _ => hxD i, ?_, injectivelyPathConnectedSpace_pi_set D⟩
  · rw [he]
    exact isOpen_set_pi I.finite_toSet (fun i _ => hDo i)
  · exact fun f hf => hAU (fun i hi => hDA i hi (hf i (mem_univ i)))

/-- The closed unit interval is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_unitInterval : LocallyInjectivelyPathConnectedSpace
    unitInterval :=
  locallyInjectivelyPathConnectedSpace_of_convex (convex_Icc (0 : ℝ) 1)

/-- The half-open unit interval is arc connected. -/
theorem injectivelyPathConnectedSpace_halfOpenInterval : InjectivelyPathConnectedSpace (Ico
    (0 : ℝ) 1) :=
  injectivelyPathConnectedSpace_of_convex (convex_Ico (0 : ℝ) 1)

/-- The half-open unit interval is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_halfOpenInterval : LocallyInjectivelyPathConnectedSpace
    (Ico (0 : ℝ) 1) :=
  locallyInjectivelyPathConnectedSpace_of_convex (convex_Ico (0 : ℝ) 1)

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.CountableClopenExtension
section _Consolidated_026

/-!
# The countable clopen extension step

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Separation of disjoint countable unions of clopen sets by one clopen set. -/
def CountableSeparation (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : ℕ → Clopens X,
    Disjoint (⋃ n, (A n : Set X)) (⋃ n, (B n : Set X)) →
    ∃ C : Clopens X, (⋃ n, (A n : Set X)) ⊆ C ∧ (⋃ n, (B n : Set X)) ⊆ (C : Set X)ᶜ

/-- Every nonempty G-delta has infinite interior. -/
def InfiniteGdeltaInterior (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, IsGδ s → s.Nonempty → (interior s).Infinite

/-- Countable separation applies to any inhabited countable index type. -/
theorem CountableSeparation.indexed (h : CountableSeparation X)
    [Countable ι] [Nonempty ι] (A B : ι → Clopens X)
    (hd : Disjoint (⋃ i, (A i : Set X)) (⋃ i, (B i : Set X))) :
    ∃ C : Clopens X, (⋃ i, (A i : Set X)) ⊆ C ∧ (⋃ i, (B i : Set X)) ⊆ (C : Set X)ᶜ := by
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have ha : (⋃ n, (A (e n) : Set X)) = ⋃ i, (A i : Set X) := he.iUnion_comp (fun i ↦ (A i : Set X))
  have hb : (⋃ n, (B (e n) : Set X)) = ⋃ i, (B i : Set X) := he.iUnion_comp (fun i ↦ (B i : Set X))
  obtain ⟨C, hc, hd⟩ := h (A ∘ e) (B ∘ e) (by simpa only [Function.comp_apply, ha, hb] using hd)
  exact ⟨C, by simpa only [Function.comp_apply, ha] using hc,
    by simpa only [Function.comp_apply, hb] using hd⟩

/-- Infinite interior contains two disjoint nonempty clopen sets. -/
theorem exists_two_clopens [ZeroDimensionalSpace X] [T1Space X]
    {s : Set X} (hs : (interior s).Infinite) :
    ∃ D E : Clopens X, (D : Set X).Nonempty ∧ (E : Set X).Nonempty ∧
      Disjoint (D : Set X) E ∧ (D : Set X) ⊆ s ∧ (E : Set X) ⊆ s := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hs.nontrivial
  obtain ⟨D, hD, hxD, hDs⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior.inter (isClosed_singleton (x := y)).isOpen_compl) ⟨hx, hxy⟩
  have hyD : y ∉ D := fun h ↦ (hDs h).2 rfl
  obtain ⟨E, hE, hyE, hEs⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior.inter hD.compl.isOpen) ⟨hy, hyD⟩
  refine ⟨⟨D, hD⟩, ⟨E, hE⟩, ⟨x, hxD⟩, ⟨y, hyE⟩,
    disjoint_left.mpr (fun z hz hze ↦ (hEs hze).2 hz), ?_, ?_⟩
  · exact fun _ hz ↦ interior_subset (hDs hz).1
  · exact fun _ hz ↦ interior_subset (hEs hz).1

/-- Simultaneously split the interiors of all nonempty countable signature fibres.
Different fibres are disjoint, so all left choices avoid all right choices. -/
theorem exists_fibre_splitting [ZeroDimensionalSpace X] [T1Space X] [Countable ι]
    (hG : InfiniteGdeltaInterior X) (A : ι → Clopens X) :
    ∃ D E : (ι → Bool) → Clopens X,
      (∀ t, (D t : Set X) ⊆ fibre A t ∧ (E t : Set X) ⊆ fibre A t) ∧
      (∀ t, (fibre A t).Nonempty → (D t : Set X).Nonempty ∧ (E t : Set X).Nonempty) ∧
      ∀ t u, Disjoint (D t : Set X) (E u) := by
  classical
  have hex (t : ι → Bool) : ∃ D E : Clopens X,
      (D : Set X) ⊆ fibre A t ∧ (E : Set X) ⊆ fibre A t ∧
      ((fibre A t).Nonempty → (D : Set X).Nonempty ∧ (E : Set X).Nonempty) ∧
      Disjoint (D : Set X) E := by
    by_cases ht : (fibre A t).Nonempty
    · obtain ⟨D, E, hD, hE, hd, hDt, hEt⟩ :=
        exists_two_clopens (hG _ (isGδ_fibre A t) ht)
      exact ⟨D, E, hDt, hEt, fun _ ↦ ⟨hD, hE⟩, hd⟩
    · exact ⟨⊥, ⊥, empty_subset _, empty_subset _, fun h ↦ (ht h).elim, disjoint_bot_left⟩
  choose D E hD hE hn hd using hex
  refine ⟨D, E, fun t ↦ ⟨hD t, hE t⟩, hn, ?_⟩
  intro t u
  by_cases htu : t = u
  · subst u; exact hd t
  · apply disjoint_left.mpr
    intro x hx hy
    exact htu ((hD t hx).symm.trans (hE u hy))

/-- A clopen set can be added to one side of a countable pattern equivalence,
preserving exactly which old finite patterns meet it and its complement. -/
theorem exists_matching_clopen [CompactSpace Y] [ZeroDimensionalSpace Y] [T1Space Y]
    [Countable ι] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B) (U : Clopens X) :
    ∃ V : Clopens Y, ∀ s : Finset (ι × Bool),
      ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
      ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty) := by
  classical
  obtain ⟨D, E, hDE, hne, hdis⟩ := exists_fibre_splitting hG B
  let pos (s : Finset (ι × Bool)) : Prop := (cell A s ∩ (U : Set X)).Nonempty
  let neg (s : Finset (ι × Bool)) : Prop := (cell A s ∩ (U : Set X)ᶜ).Nonempty
  let lw (s : Finset (ι × Bool)) : Clopens Y :=
    if hs : pos s then D (signature A hs.choose) else ⊥
  let rw (s : Finset (ι × Bool)) : Clopens Y :=
    if hs : neg s then E (signature A hs.choose) else ⊥
  let lf (s : Finset (ι × Bool)) : Clopens Y :=
    if neg s then ⊥ else ⟨cell B s, isClopen_cell B s⟩
  let rf (s : Finset (ι × Bool)) : Clopens Y :=
    if pos s then ⊥ else ⟨cell B s, isClopen_cell B s⟩
  have hlw (s) : (lw s : Set Y) ⊆ cell B s := by
    dsimp [lw]
    split_ifs with hs
    · intro y hy
      exact (mem_cell_of_signature_eq (hDE _ |>.1 hy) s).mpr hs.choose_spec.1
    · exact empty_subset _
  have hrw (s) : (rw s : Set Y) ⊆ cell B s := by
    dsimp [rw]
    split_ifs with hs
    · intro y hy
      exact (mem_cell_of_signature_eq (hDE _ |>.2 hy) s).mpr hs.choose_spec.1
    · exact empty_subset _
  have hlwn (s) (hs : pos s) : (lw s : Set Y).Nonempty := by
    dsimp [lw]; rw [dite_eq_left hs]
    exact (hne _ (h.exists_signature hs.choose)).1
  have hrwn (s) (hs : neg s) : (rw s : Set Y).Nonempty := by
    dsimp [rw]; rw [dite_eq_left hs]
    exact (hne _ (h.exists_signature hs.choose)).2
  have hff (s t) : Disjoint (lf s : Set Y) (rf t) := by
    by_cases hn : neg s
    · simp [lf, hn]
    by_cases hp : pos t
    · simp [rf, hp]
    simp only [lf, ite_eq_right hn, rf, ite_eq_right hp, Clopens.coe_mk]
    apply disjoint_left.mpr
    intro y hy ht
    have hy' : y ∈ cell B (s ∪ t) := (cell_union B s t).symm ▸ ⟨hy, ht⟩
    obtain ⟨x, hx⟩ := (h (s ∪ t)).mpr ⟨y, hy'⟩
    have hxs : x ∈ cell A s := ((cell_union A s t) ▸ hx).1
    have hxt : x ∈ cell A t := ((cell_union A s t) ▸ hx).2
    by_cases hxu : x ∈ U
    · exact hp ⟨x, hxt, hxu⟩
    · exact hn ⟨x, hxs, hxu⟩
  have hfw (s t) : Disjoint (lf s : Set Y) (rw t) := by
    by_cases hn : neg s
    · simp [lf, hn]
    by_cases ht : neg t
    · simp only [lf, ite_eq_right hn, rw, dite_eq_left ht, Clopens.coe_mk]
      apply disjoint_left.mpr
      intro y hy hyt
      have hx := (mem_cell_of_signature_eq (hDE _ |>.2 hyt) s).mp hy
      exact hn ⟨ht.choose, hx, ht.choose_spec.2⟩
    · simp [rw, ht]
  have hwf (s t) : Disjoint (lw s : Set Y) (rf t) := by
    by_cases hs : pos s
    · by_cases hp : pos t
      · simp [rf, hp]
      · simp only [lw, dite_eq_left hs, rf, ite_eq_right hp, Clopens.coe_mk]
        apply disjoint_left.mpr
        intro y hy hyt
        have hx := (mem_cell_of_signature_eq (hDE _ |>.1 hy) t).mp hyt
        exact hp ⟨hs.choose, hx, hs.choose_spec.2⟩
    · simp [lw, hs]
  have hww (s t) : Disjoint (lw s : Set Y) (rw t) := by
    dsimp [lw, rw]
    split_ifs
    · exact hdis _ _
    · exact disjoint_bot_right
    · exact disjoint_bot_left
    · exact disjoint_bot_left
  let L (s) : Clopens Y := lf s ⊔ lw s
  let R (s) : Clopens Y := rf s ⊔ rw s
  have hd : Disjoint (⋃ s, (L s : Set Y)) (⋃ t, (R t : Set Y)) := by
    apply disjoint_iUnion_left.mpr
    intro s
    apply disjoint_iUnion_right.mpr
    intro t
    exact (disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨hff s t, hfw s t⟩,
      disjoint_union_right.mpr ⟨hwf s t, hww s t⟩⟩)
  obtain ⟨V, hLV, hRV⟩ := hS.indexed L R hd
  have hLV' s : (L s : Set Y) ⊆ V := (subset_iUnion _ s).trans hLV
  have hRV' s : (R s : Set Y) ⊆ (V : Set Y)ᶜ := (subset_iUnion _ s).trans hRV
  refine ⟨V, fun s ↦ ⟨?_, ?_⟩⟩
  · constructor
    · intro hs
      obtain ⟨y, hy⟩ := hlwn s hs
      exact ⟨y, hlw s hy, hLV' s (Or.inr hy)⟩
    · rintro ⟨y, hy, hyv⟩
      by_contra hs
      have hyr : y ∈ (rf s : Set Y) := by
        simpa only [rf, pos, ite_eq_right hs, Clopens.coe_mk] using hy
      exact hRV' s (Or.inl hyr) hyv
  · constructor
    · intro hs
      obtain ⟨y, hy⟩ := hrwn s hs
      exact ⟨y, hrw s hy, hRV' s (Or.inr hy)⟩
    · rintro ⟨y, hy, hyv⟩
      by_contra hs
      have hyl : y ∈ (lf s : Set Y) := by
        simpa only [lf, neg, ite_eq_right hs, Clopens.coe_mk] using hy
      exact hyv (hLV' s (Or.inl hyl))

end TopologyByExample.ClopenPatterns

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.ClopenCorrespondence
section _Consolidated_027

/-!
# Partial correspondences of clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Remove the added coordinate from a finite pattern. -/
def oldPart (s : Finset (Option ι × Bool)) : Finset (ι × Bool) :=
  s.filterMap (fun i ↦ i.1.map (fun j ↦ (j, i.2))) (by
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, v⟩ h₁ h₂
    cases a <;> cases c <;> simp_all)

/-- Old literals occur in the reduced pattern exactly when their lifted literals occur. -/
theorem mem_oldPart (s : Finset (Option ι × Bool)) (i : ι × Bool) :
    i ∈ oldPart s ↔ (some i.1, i.2) ∈ s := by
  simp only [oldPart, Finset.mem_filterMap]
  constructor
  · rintro ⟨⟨j, b⟩, hj, he⟩
    cases j with
    | none => simp at he
    | some j => cases i; simp only [Option.map_some, Option.some.injEq, Prod.mk.injEq] at he
                rcases he with ⟨rfl, rfl⟩; exact hj
  · intro hi
    exact ⟨(some i.1, i.2), hi, by simp⟩

/-- Add one clopen coordinate to a family. -/
def append (U : Clopens X) (A : ι → Clopens X) : Option ι → Clopens X :=
  fun i ↦ i.elim U A

/-- Appending one coordinate adds just its two possible literal constraints. -/
theorem cell_option (A : ι → Clopens X) (U : Clopens X)
    (s : Finset (Option ι × Bool)) (x : X) :
    x ∈ cell (append U A) s ↔ x ∈ cell A (oldPart s) ∧
      ((none, true) ∈ s → x ∈ U) ∧ ((none, false) ∈ s → x ∉ U) := by
  classical
  simp only [mem_cell_iff]
  constructor
  · intro hx
    refine ⟨fun i hi ↦ hx (some i.1, i.2) ((mem_oldPart s i).mp hi), ?_, ?_⟩
    · intro hi
      exact of_decide_eq_true (hx (none, true) hi)
    · intro hi
      exact of_decide_eq_false (hx (none, false) hi)
  · rintro ⟨hx, hp, hn⟩ ⟨i, b⟩ hi
    cases i with
    | none =>
      cases b with
      | false => exact decide_eq_false (hn hi)
      | true => exact decide_eq_true (hp hi)
    | some i => exact hx (i, b) ((mem_oldPart s (i, b)).mpr hi)

/-- A matched split transports any finite pattern using the added coordinate. -/
theorem option_nonempty {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) {U : Clopens X} {V : Clopens Y}
    (hv : ∀ s : Finset (ι × Bool),
      ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
      ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty))
    (s : Finset (Option ι × Bool)) :
    (cell (append U A) s).Nonempty → (cell (append V B) s).Nonempty := by
  classical
  rintro ⟨x, hx⟩
  obtain ⟨hx, hp, hn⟩ := (cell_option A U s x).mp hx
  by_cases ht : (none, true) ∈ s
  · obtain ⟨y, hy, hyV⟩ := (hv _).1.mp ⟨x, hx, hp ht⟩
    exact ⟨y, (cell_option B V s y).mpr ⟨hy, fun _ ↦ hyV,
      fun hf ↦ (hn hf (hp ht)).elim⟩⟩
  by_cases hf : (none, false) ∈ s
  · obtain ⟨y, hy, hyV⟩ := (hv _).2.mp ⟨x, hx, hn hf⟩
    exact ⟨y, (cell_option B V s y).mpr ⟨hy, fun hh ↦ (ht hh).elim, fun _ ↦ hyV⟩⟩
  · obtain ⟨y, hy⟩ := (h _).mp ⟨x, hx⟩
    exact ⟨y, (cell_option B V s y).mpr
      ⟨hy, fun hh ↦ (ht hh).elim, fun hh ↦ (hf hh).elim⟩⟩

/-- Matching both sides of a new clopen extends finite-pattern equivalence. -/
theorem SamePatterns.option {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) {U : Clopens X} {V : Clopens Y}
    (hv : ∀ s : Finset (ι × Bool),
      ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
      ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty)) :
    SamePatterns (append U A) (append V B) := fun s ↦
  ⟨option_nonempty h hv s, option_nonempty h.symm
    (fun t ↦ ⟨(hv t).1.symm, (hv t).2.symm⟩) s⟩

/-- A relation between clopens respects every finite signed intersection of its pairs. -/
def Corresponds (R : Set (Clopens X × Clopens Y)) : Prop :=
  ∀ s : Finset ((Clopens X × Clopens Y) × Bool), (∀ i ∈ s, i.1 ∈ R) →
    ((cell (fun i : Clopens X × Clopens Y ↦ i.1) s).Nonempty ↔
      (cell (fun i : Clopens X × Clopens Y ↦ i.2) s).Nonempty)

/-- A correspondence has equivalent patterns when indexed by its members. -/
theorem Corresponds.samePatterns {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) :
    SamePatterns (fun i : R ↦ i.val.1) (fun i : R ↦ i.val.2) := by
  classical
  intro s
  have ha := cell_reindex (fun i : Clopens X × Clopens Y ↦ i.1) Subtype.val s
  have hb := cell_reindex (fun i : Clopens X × Clopens Y ↦ i.2) Subtype.val s
  change (cell ((fun i : Clopens X × Clopens Y ↦ i.1) ∘ Subtype.val) s).Nonempty ↔
    (cell ((fun i : Clopens X × Clopens Y ↦ i.2) ∘ Subtype.val) s).Nonempty
  rw [ha, hb]
  apply hR
  rintro i hi
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
  exact j.1.property

/-- A surjective indexing with matching patterns defines a correspondence. -/
theorem corresponds_range {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) : Corresponds (range fun i ↦ (A i, B i)) := by
  classical
  intro s hs
  rcases isEmpty_or_nonempty ι with hi | hn
  · have he : s = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro j hj
      obtain ⟨k, _⟩ := hs j hj
      exact isEmptyElim k
    subst s
    simpa [cell] using h ∅
  let pick (i : Clopens X × Clopens Y) : ι :=
    if hi : i ∈ range (fun j ↦ (A j, B j)) then hi.choose else Classical.choice hn
  have hp (i) (hi : i ∈ range (fun j ↦ (A j, B j))) : (A (pick i), B (pick i)) = i := by
    simp only [pick, dite_eq_left hi]
    exact hi.choose_spec
  let t := s.image (fun i ↦ (pick i.1, i.2))
  have ha : cell A t = cell (fun i : Clopens X × Clopens Y ↦ i.1) s := by
    rw [← cell_reindex A pick s]
    exact cell_congr_on s (fun i hi ↦ congrArg Prod.fst (hp _ (hs i hi)))
  have hb : cell B t = cell (fun i : Clopens X × Clopens Y ↦ i.2) s := by
    rw [← cell_reindex B pick s]
    exact cell_congr_on s (fun i hi ↦ congrArg Prod.snd (hp _ (hs i hi)))
  rw [← ha, ← hb]
  exact h t

/-- Restricting a correspondence preserves all its pattern information. -/
theorem Corresponds.mono {R S : Set (Clopens X × Clopens Y)} (hR : Corresponds R)
    (hSR : S ⊆ R) : Corresponds S := fun s hs ↦ hR s (fun i hi ↦ hSR (hs i hi))

/-- The empty relation is a correspondence between two nonempty spaces. -/
theorem corresponds_empty [Nonempty X] [Nonempty Y] :
    Corresponds (∅ : Set (Clopens X × Clopens Y)) := by
  intro s hs
  have he : s = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun i hi ↦ hs i hi
  subst s
  simp [cell]

/-- Directed unions preserve the finite-pattern invariant. -/
theorem Corresponds.iUnion {κ : Type*} [Nonempty κ]
    {R : κ → Set (Clopens X × Clopens Y)} (hR : ∀ i, Corresponds (R i))
    (hd : Directed (· ⊆ ·) R) : Corresponds (⋃ i, R i) := by
  classical
  intro s hs
  have bound (s : Finset ((Clopens X × Clopens Y) × Bool))
      (hs : ∀ i ∈ s, i.1 ∈ ⋃ j, R j) : ∃ j, ∀ i ∈ s, i.1 ∈ R j := by
    induction s using Finset.induction_on with
    | empty => exact ⟨Classical.choice inferInstance, by simp⟩
    | @insert i s hi ih =>
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hs i (Finset.mem_insert_self _ _))
      obtain ⟨k, hk⟩ := ih (fun r hr ↦ hs r (Finset.mem_insert_of_mem hr))
      obtain ⟨l, hjl, hkl⟩ := hd j k
      refine ⟨l, ?_⟩
      intro r hr
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact hjl hj
      · exact hkl (hk r hr)
  obtain ⟨j, hj⟩ := bound s hs
  exact hR j s hj

/-- A matched cut extends the underlying clopen correspondence by one pair. -/
theorem Corresponds.insert_of_matching {R : Set (Clopens X × Clopens Y)}
    (hR : Corresponds R) {U : Clopens X} {V : Clopens Y}
    (hV : ∀ s : Finset (R × Bool),
      ((cell (fun i : R ↦ i.val.1) s ∩ (U : Set X)).Nonempty ↔
        (cell (fun i : R ↦ i.val.2) s ∩ (V : Set Y)).Nonempty) ∧
      ((cell (fun i : R ↦ i.val.1) s ∩ (U : Set X)ᶜ).Nonempty ↔
        (cell (fun i : R ↦ i.val.2) s ∩ (V : Set Y)ᶜ).Nonempty)) :
    Corresponds (insert (U, V) R) := by
  have hv := corresponds_range (hR.samePatterns.option hV)
  have he : (range fun i : Option R ↦
      ((append U (fun r : R ↦ r.val.1)) i,
       (append V (fun r : R ↦ r.val.2)) i)) = insert (U, V) R := by
    have hf : (fun i : Option R ↦
        ((append U (fun r : R ↦ r.val.1)) i,
         (append V (fun r : R ↦ r.val.2)) i)) =
        (fun i : Option R ↦ i.elim (U, V) Subtype.val) := by
      funext i
      cases i <;> rfl
    rw [hf, Option.range_elim, Subtype.range_coe]
  exact he ▸ hv

/-- Countable correspondences extend to include any prescribed clopen on the left. -/
theorem Corresponds.extend_left [CompactSpace Y] [ZeroDimensionalSpace Y] [T1Space Y]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    (U : Clopens X) : ∃ V : Clopens Y, Corresponds (insert (U, V) R) := by
  let := hc.to_subtype
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG hR.samePatterns U
  exact ⟨V, hR.insert_of_matching hV⟩

/-- Swapping the sides of a correspondence preserves its invariant. -/
theorem Corresponds.swap {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) :
    Corresponds (Prod.swap '' R) := by
  have h := corresponds_range hR.samePatterns.symm
  have he : (range fun i : R ↦ (i.val.2, i.val.1)) = Prod.swap '' R := by
    change range (Prod.swap ∘ (Subtype.val : R → _)) = _
    rw [Set.range_comp, Subtype.range_coe]
  rwa [he] at h

/-- Countable correspondences extend to include any prescribed clopen on the right. -/
theorem Corresponds.extend_right [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    (V : Clopens Y) : ∃ U : Clopens X, Corresponds (insert (U, V) R) := by
  obtain ⟨U, hU⟩ := hR.swap.extend_left hS hG (hc.image Prod.swap) V
  refine ⟨U, ?_⟩
  have hu := hU.swap
  simpa only [image_insert_eq, Prod.swap_prod_mk, image_image, Prod.swap_swap,
    image_id'] using hu

end TopologyByExample.ClopenPatterns

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.CountableMetrizableTotallyDisconnected
section _Consolidated_028

/-!
# Countable metrizable spaces are totally disconnected

A connected set in a metric space has a connected image under the distance function from any of its
points, an interval of `ℝ`; if the set is countable the interval is countable, hence degenerate.

## Main declarations

* `totallyDisconnectedSpace_of_countable_metrizable`: a countable metrizable space is totally
  disconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

/-- A countable metric space is totally disconnected. -/
theorem totallyDisconnectedSpace_of_countable_metric (X : Type*) [MetricSpace X] [Countable X] :
    TotallyDisconnectedSpace X := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  intro x
  have key : ∀ y ∈ connectedComponent x, y = x := by
    intro y hy
    by_contra hne
    have hd : 0 < dist x y := dist_pos.2 (Ne.symm hne)
    have hpre : IsPreconnected ((fun p => dist x p) '' connectedComponent x) :=
      isPreconnected_connectedComponent.image _ (continuous_const.dist continuous_id).continuousOn
    have hsub := hpre.Icc_subset (a := 0) ⟨x, mem_connectedComponent, dist_self x⟩ ⟨y, hy, rfl⟩
    have hcount : (Icc (0 : ℝ) (dist x y)).Countable :=
      (Set.to_countable _ |>.image _).mono hsub
    have := Cardinal.mk_Icc_real hd
    rw [← Cardinal.le_aleph0_iff_set_countable, this] at hcount
    exact absurd hcount (not_le.2 Cardinal.aleph0_lt_continuum)
  intro y hy z hz
  rw [key y hy, key z hz]

/-- A countable metrizable space is totally disconnected. -/
theorem totallyDisconnectedSpace_of_countable_metrizable (X : Type*) [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [Countable X] : TotallyDisconnectedSpace X := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact totallyDisconnectedSpace_of_countable_metric X

end TopologyByExample

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.DeletedDiscArcs
section _Consolidated_029

/-!
# Local arcs in the deleted diameter and deleted radius topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

namespace DeletedDiscPlane

private theorem convex_disc (p : ℝ × ℝ) (r : ℝ) : Convex ℝ (disc p r) := by
  intro x hx y hy a b ha hb hab
  obtain rfl : a = 1 - b := by linarith
  change (x.1 - p.1) ^ 2 + (x.2 - p.2) ^ 2 < r ^ 2 at hx
  change (y.1 - p.1) ^ 2 + (y.2 - p.2) ^ 2 < r ^ 2 at hy
  change ((1 - b) * x.1 + b * y.1 - p.1) ^ 2 + ((1 - b) * x.2 + b * y.2 - p.2) ^ 2 < r ^ 2
  rcases ha.eq_or_lt with h | h
  · have : b = 1 := by linarith
    simpa [this] using hy
  nlinarith [mul_pos h (sub_pos.mpr hx), mul_nonneg hb (sub_nonneg.mpr hy.le),
    mul_nonneg (mul_nonneg ha hb) (sq_nonneg (x.1 - y.1)),
    mul_nonneg (mul_nonneg ha hb) (sq_nonneg (x.2 - y.2))]

variable {S : Set ℝ} (hS0 : (0 : ℝ) ∉ S)
  (hS : ∀ a b : ℝ, a ∉ S → b ∉ S → a + b ∉ S)

include hS0 hS

/-- A basic deleted disc of positive radius is arc connected. -/
theorem injectivelyPathConnectedSpace_nbhd (p : ℝ × ℝ) {r : ℝ} (hr : 0 < r) :
    InjectivelyPathConnectedSpace (ofPlane '' nbhd S p r : Set (DeletedDiscPlane S)) := by
  let F : Set (DeletedDiscPlane S) := ofPlane '' nbhd S p r
  let liftPoint (x : ℝ × ℝ) (hx : x ∈ nbhd S p r) : F := ⟨ofPlane x, x, hx, rfl⟩
  have join (x y : ℝ × ℝ) (hx : x ∈ nbhd S p r) (hy : y ∈ nbhd S p r)
      (hx₂ : x.2 = p.2) (hy₂ : y.2 ≠ p.2) : ArcJoined (liftPoint x hx) (liftPoint y hy) := by
    have hd : y.2 - x.2 ≠ 0 := sub_ne_zero.mpr (hx₂ ▸ hy₂)
    let f := line (S := S) x (y - x)
    have hf : Continuous f := continuous_line hS0 hS x hd
    have hm (t : unitInterval) : f t ∈ F := by
      refine ⟨x + (t : ℝ) • (y - x), ⟨?_, ?_⟩, rfl⟩
      · apply (convex_disc p r).segment_subset hx.1 hy.1
        rw [segment_eq_image']
        exact ⟨t, t.property, rfl⟩
      · rintro ⟨he, hdel⟩
        change x.2 + (t : ℝ) * (y.2 - x.2) = p.2 at he
        have ht : (t : ℝ) = 0 := (mul_eq_zero.mp (by linarith only [he, hx₂])).resolve_right hd
        exact hx.2 ⟨hx₂, by simpa [ht] using hdel⟩
    let γ : Path (liftPoint x hx) (liftPoint y hy) :=
      { toFun := fun t ↦ ⟨f t, hm t⟩
        continuous_toFun := (hf.comp continuous_subtypeVal).subtype_mk _
        source' := Subtype.ext (by simp [f, line, liftPoint])
        target' := Subtype.ext (by simp [f, line, liftPoint]) }
    intro _
    refine ⟨γ, fun s t hst ↦ Subtype.ext ?_⟩
    have he := congrArg (fun w : F ↦ (toPlane w.val).2) hst
    change x.2 + (s : ℝ) * (y.2 - x.2) = x.2 + (t : ℝ) * (y.2 - x.2) at he
    exact (mul_right_cancel₀ hd) (add_left_cancel he)
  have hp := mem_nbhd_self hS0 p hr
  let w : ℝ × ℝ := (p.1, p.2 + r / 2)
  have hw₂ : w.2 ≠ p.2 := by dsimp [w]; linarith
  have hw : w ∈ nbhd S p r := by
    refine ⟨?_, notMem_deleted_of_ne hw₂⟩
    change (p.1 - p.1) ^ 2 + (p.2 + r / 2 - p.2) ^ 2 < r ^ 2
    nlinarith [sq_pos_of_pos hr]
  have hub (z : F) : ArcJoined (liftPoint p hp) z := by
    obtain ⟨_, q, hq, rfl⟩ := z
    by_cases hq₂ : q.2 = p.2
    · exact (join p w hp hw rfl hw₂).trans (join q w hq hw hq₂ hw₂).symm
    · exact join p q hp hq rfl hq₂
  exact ⟨fun x y ↦ (hub x).symm.trans (hub y)⟩

/-- Basic deleted discs supply a neighbourhood basis of arc-connected open sets. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    (DeletedDiscPlane S) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨r, hr, hrU⟩ := (hasBasis_nhds hS0 hS x).mem_iff.mp (hU.mem_nhds hx)
  exact ⟨_, isOpen_nbhd hS _ r, ⟨toPlane x, mem_nbhd_self hS0 _ hr, rfl⟩, hrU,
    injectivelyPathConnectedSpace_nbhd hS0 hS _ hr⟩

end DeletedDiscPlane

/-- The deleted radius topology is locally arc connected. -/
theorem DeletedRadius.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    DeletedRadius :=
  DeletedDiscPlane.locallyInjectivelyPathConnectedSpace zero_notMem add_notMem

/-- The deleted diameter topology is locally arc connected. -/
theorem DeletedDiameter.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    DeletedDiameter :=
  DeletedDiscPlane.locallyInjectivelyPathConnectedSpace zero_notMem add_notMem

end TopologyByExample

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.DispersionCriteria
section _Consolidated_030

/-!
# Dispersion points in T₁ spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

/-- A T₁ space with a dispersion point is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint
    {X : Type*} [TopologicalSpace X] [T1Space X] [HasDispersionPoint X] :
    TotallyPathDisconnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  exact totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl p hp

end TopologyByExample

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
section _Consolidated_031

/-!
# Obstructions for locally connected spaces with a dispersion point

This file proves two ZFC obstruction families for locally connected spaces that admit a
dispersion point:

1. Without any separation assumption, every locally connected space with a dispersion point is
   path connected, locally path connected, and strongly connected. The core observation is that
   for a dispersion point `p`, every point `x ≠ p` satisfies either `p ∈ closure {x}` or
   `x ∈ closure {p}` (otherwise `x` lies in the open locally connected totally disconnected
   subspace `(closure {p})ᶜ`, making `{x}` clopen).
2. Assuming `T0Space` and `NormalSpace`, a locally connected space with a dispersion point has
   `|closure {p}| ≤ 2` and every point outside `closure {p}` is isolated. Consequently the space
   is completely normal, scattered, and countably metacompact (in fact metacompact).

## Main statements

* `TopologyByExample.pathConnectedSpace_of_hasDispersionPoint_locallyConnected`
* `TopologyByExample.locallyPathConnectedSpace_of_hasDispersionPoint_locallyConnected`
* `TopologyByExample.stronglyConnectedSpace_of_hasDispersionPoint_locallyConnected`
* `TopologyByExample.completelyNormalSpace_of_t0_normal_hasDispersionPoint_locallyConnected`
* `TopologyByExample.scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected`
* `TopologyByExample.countablyMetacompactSpace_of_t0_normal_hasDispersionPoint_locallyConnected`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Helper lemmas for specialization paths and dispersion points -/

/-- If `y ∈ closure {x}`, then `x` and `y` are joined by a path inside any set containing both. -/
private theorem joinedIn_of_mem_closure {U : Set X} {x y : X}
    (hxU : x ∈ U) (hyU : y ∈ U) (hxy : y ∈ closure ({x} : Set X)) :
    JoinedIn U x y := by
  classical
  let f : I → X := fun t ↦ if t = 1 then y else x
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro W hW
    by_cases hyW : y ∈ W
    · have hxW : x ∈ W := by
        obtain ⟨z, hzW, hzx⟩ := mem_closure_iff.mp hxy W hW hyW
        exact mem_singleton_iff.mp hzx ▸ hzW
      have hpre : f ⁻¹' W = univ := by
        ext t
        simp only [mem_preimage, mem_univ, iff_true, f]
        split_ifs <;> assumption
      rw [hpre]
      exact isOpen_univ
    · by_cases hxW : x ∈ W
      · have hpre : f ⁻¹' W = ({(1 : I)} : Set I)ᶜ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, f]
          by_cases ht : t = 1
          · simp [ht, hyW]
          · simp [ht, hxW]
        rw [hpre]
        exact isClosed_singleton.isOpen_compl
      · have hpre : f ⁻¹' W = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false, f]
          split_ifs <;> assumption
        rw [hpre]
        exact isOpen_empty
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, fun t ↦ ?_⟩
  · change f 0 = x
    simp [f]
  · change f 1 = y
    simp [f]
  · change f t ∈ U
    dsimp [f]
    split_ifs <;> assumption

/-- In a space with a dispersion point `p`, every singleton `{x}` with `x ≠ p` has
`closure {x} ⊆ {x, p}`. -/
private theorem closure_singleton_subset_pair {p x : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (hxp : x ≠ p) :
    closure ({x} : Set X) ⊆ {x, p} := by
  intro y hy
  by_cases hyp : y = p
  · exact Or.inr hyp
  · left
    have hpre : IsPreconnected ({x, y} : Set X) := by
      refine (isPreconnected_singleton (x := x)).subset_closure (by simp) ?_
      exact insert_subset (subset_closure (mem_singleton x)) (singleton_subset_iff.mpr hy)
    have hsub : ({x, y} : Set X) ⊆ {p}ᶜ := by
      intro z hz
      rcases hz with rfl | rfl <;> simp [hxp, hyp]
    exact (hp _ hsub hpre (by simp) (by simp)).symm

/-- Every point outside `closure {p}` in a locally connected space with dispersion point `p` is
isolated. -/
private theorem isOpen_singleton_of_notMem_closure [LocallyConnectedSpace X] {p x : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (hx : x ∉ closure ({p} : Set X)) :
    IsOpen ({x} : Set X) := by
  have hV_open : IsOpen (closure ({p} : Set X))ᶜ := isClosed_closure.isOpen_compl
  have hV_sub : (closure ({p} : Set X))ᶜ ⊆ {p}ᶜ :=
    compl_subset_compl.mpr (singleton_subset_iff.mpr (subset_closure (mem_singleton p)))
  have hcomp_open : IsOpen (connectedComponentIn (closure ({p} : Set X))ᶜ x) :=
    hV_open.connectedComponentIn
  have hcomp_eq : connectedComponentIn (closure ({p} : Set X))ᶜ x = {x} := by
    apply Set.Subset.antisymm
    · intro y hy
      exact hp _ (connectedComponentIn_subset _ _ |>.trans hV_sub)
        isPreconnected_connectedComponentIn hy (mem_connectedComponentIn hx)
    · exact singleton_subset_iff.mpr (mem_connectedComponentIn hx)
  rwa [← hcomp_eq]

/-- In a locally connected space with a dispersion point `p`, every point `x` is comparable to `p`
in the specialization preorder: `p ∈ closure {x}` or `x ∈ closure {p}`. -/
private theorem mem_closure_or_mem_closure_of_dispersion [HasDispersionPoint X]
    [LocallyConnectedSpace X] {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (x : X) :
    p ∈ closure ({x} : Set X) ∨ x ∈ closure ({p} : Set X) := by
  by_cases hxp : x = p
  · subst hxp
    exact Or.inl (subset_closure (mem_singleton _))
  by_contra h
  push Not at h
  obtain ⟨hpx, hxp_cl⟩ := h
  have h_open : IsOpen ({x} : Set X) := isOpen_singleton_of_notMem_closure hp hxp_cl
  have h_closed : IsClosed ({x} : Set X) := by
    rw [← closure_eq_iff_isClosed]
    apply Set.Subset.antisymm _ subset_closure
    intro y hy
    rcases closure_singleton_subset_pair hp hxp hy with hyx | hyp
    · exact mem_singleton_iff.mpr hyx
    · exact absurd (hyp ▸ hy) hpx
  have h_univ : ({x} : Set X) = univ :=
    IsClopen.eq_univ ⟨h_closed, h_open⟩ (singleton_nonempty x)
  have hp_mem : p ∈ ({x} : Set X) := h_univ.symm ▸ mem_univ p
  exact hxp (mem_singleton_iff.mp hp_mem).symm

/-! ### Part 1: No separation assumptions needed -/

/-- Every locally connected space with a dispersion point is path connected. -/
theorem pathConnectedSpace_of_hasDispersionPoint_locallyConnected
    [HasDispersionPoint X] [LocallyConnectedSpace X] :
    PathPreconnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hjoin_p : ∀ x : X, Joined x p := fun x ↦ by
    rcases mem_closure_or_mem_closure_of_dispersion hp x with hpx | hxp
    · exact (joinedIn_of_mem_closure (mem_univ x) (mem_univ p) hpx).joined
    · exact (joinedIn_of_mem_closure (mem_univ p) (mem_univ x) hxp).joined.symm
  exact ⟨fun x y ↦ (hjoin_p x).trans (hjoin_p y).symm⟩

/-- Every locally connected space with a dispersion point is locally path connected. -/
theorem locallyPathConnectedSpace_of_hasDispersionPoint_locallyConnected
    [HasDispersionPoint X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hU
  by_cases hxU : x ∈ U
  · have hEq : pathComponentIn U x = connectedComponentIn U x := by
      apply Set.Subset.antisymm
      · intro y hy
        obtain ⟨γ, hγ⟩ := hy
        exact (isPreconnected_range γ.continuous).subset_connectedComponentIn
          ⟨0, γ.source⟩ (range_subset_iff.mpr hγ) ⟨1, γ.target⟩
      intro y hy
      have hcomp_sub : connectedComponentIn U x ⊆ U := connectedComponentIn_subset U x
      by_cases hpC : p ∈ connectedComponentIn U x
      · have hjoin : ∀ z ∈ connectedComponentIn U x, JoinedIn U z p := fun z hz ↦ by
          rcases mem_closure_or_mem_closure_of_dispersion hp z with hpz | hzp
          · exact joinedIn_of_mem_closure (hcomp_sub hz) (hcomp_sub hpC) hpz
          · exact (joinedIn_of_mem_closure (hcomp_sub hpC) (hcomp_sub hz) hzp).symm
        exact (hjoin x (mem_connectedComponentIn hxU)).trans (hjoin y hy).symm
      · have hsub_compl : connectedComponentIn U x ⊆ {p}ᶜ :=
          fun z hz hzp ↦ hpC (mem_singleton_iff.mp hzp ▸ hz)
        have hyx : y = x := hp _ hsub_compl isPreconnected_connectedComponentIn
          hy (mem_connectedComponentIn hxU)
        rw [hyx]
        exact JoinedIn.refl hxU
    rw [hEq]
    exact hU.connectedComponentIn
  · have hemp : pathComponentIn U x = ∅ := by
      ext y
      simp only [mem_empty_iff_false, iff_false]
      intro hy
      exact hxU hy.source_mem
    rw [hemp]
    exact isOpen_empty

/-- Every locally connected space with a dispersion point is strongly connected. -/
theorem stronglyConnectedSpace_of_hasDispersionPoint_locallyConnected
    [HasDispersionPoint X] [LocallyConnectedSpace X] :
    StronglyConnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  refine ⟨fun f x y ↦ ?_⟩
  have hval : ∀ z : X, f z = f p := fun z ↦ by
    rcases mem_closure_or_mem_closure_of_dispersion hp z with hpz | hzp
    · have hmem : f p ∈ closure ({f z} : Set ℝ) := by
        simpa [image_singleton] using mem_closure_image f.continuous.continuousAt hpz
      rw [isClosed_singleton.closure_eq, mem_singleton_iff] at hmem
      exact hmem.symm
    · have hmem : f z ∈ closure ({f p} : Set ℝ) := by
        simpa [image_singleton] using mem_closure_image f.continuous.continuousAt hzp
      rw [isClosed_singleton.closure_eq, mem_singleton_iff] at hmem
      exact hmem
  exact (hval x).trans (hval y).symm

/-! ### Part 2: `T0Space` and `NormalSpace` force `|closure {p}| ≤ 2` -/

/-- In a `T0`, normal space with a dispersion point `p`, `closure {p} \ {p}` has at most one
point. -/
private theorem subsingleton_closure_diff_singleton [T0Space X] [NormalSpace X] {p : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    (closure ({p} : Set X) \ {p}).Subsingleton := by
  intro q₁ hq₁ q₂ hq₂
  by_contra hne
  have hclosed : ∀ q ∈ closure ({p} : Set X) \ {p}, IsClosed ({q} : Set X) := by
    intro q ⟨hq_cl, hqp⟩
    have hqp' : q ≠ p := hqp
    have hp_notMem : p ∉ closure ({q} : Set X) := by
      intro hpq
      have hind : Inseparable p q := by
        rw [inseparable_iff_closure_eq]
        exact Set.Subset.antisymm
          (closure_minimal (singleton_subset_iff.mpr hpq) isClosed_closure)
          (closure_minimal (singleton_subset_iff.mpr hq_cl) isClosed_closure)
      exact hqp' hind.eq.symm
    rw [← closure_eq_iff_isClosed]
    apply Set.Subset.antisymm _ subset_closure
    intro z hz
    rcases closure_singleton_subset_pair hp hqp' hz with hzq | hzp
    · exact mem_singleton_iff.mpr hzq
    · exact absurd (hzp ▸ hz) hp_notMem
  have hdis : Disjoint ({q₁} : Set X) {q₂} := disjoint_singleton.mpr hne
  obtain ⟨U₁, U₂, hU₁, hU₂, hq₁U₁, hq₂U₂, hU_dis⟩ :=
    normal_separation (hclosed q₁ hq₁) (hclosed q₂ hq₂) hdis
  have hpU₁ : p ∈ U₁ := by
    obtain ⟨z, hzU₁, hzp⟩ := mem_closure_iff.mp hq₁.1 U₁ hU₁ (hq₁U₁ (mem_singleton q₁))
    exact mem_singleton_iff.mp hzp ▸ hzU₁
  have hpU₂ : p ∈ U₂ := by
    obtain ⟨z, hzU₂, hzp⟩ := mem_closure_iff.mp hq₂.1 U₂ hU₂ (hq₂U₂ (mem_singleton q₂))
    exact mem_singleton_iff.mp hzp ▸ hzU₂
  exact Set.disjoint_left.mp hU_dis hpU₁ hpU₂

/-- Every subset disjoint from `closure {p}` in a locally connected space with dispersion point `p`
is open. -/
private theorem isOpen_of_disjoint_closure [LocallyConnectedSpace X] {p : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) {A : Set X}
    (hA : Disjoint A (closure ({p} : Set X))) : IsOpen A := by
  rw [isOpen_iff_forall_mem_open]
  intro x hxA
  exact ⟨{x}, singleton_subset_iff.mpr hxA,
    isOpen_singleton_of_notMem_closure hp (Set.disjoint_left.mp hA hxA), mem_singleton x⟩

/-- Every `T0`, normal, locally connected space with a dispersion point is completely normal. -/
theorem completelyNormalSpace_of_t0_normal_hasDispersionPoint_locallyConnected
    [T0Space X] [NormalSpace X] [HasDispersionPoint X] [LocallyConnectedSpace X] :
    CompletelyNormalSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hsub := subsingleton_closure_diff_singleton hp
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  have hnot_both : Disjoint A (closure ({p} : Set X)) ∨ Disjoint B (closure ({p} : Set X)) := by
    by_contra h
    push Not at h
    rw [Set.not_disjoint_iff, Set.not_disjoint_iff] at h
    obtain ⟨⟨a, haA, ha_cl⟩, ⟨b, hbB, hb_cl⟩⟩ := h
    have hab : a ≠ b := fun heq ↦
      Set.disjoint_left.mp hAB (heq ▸ subset_closure haA) hbB
    by_cases hap : a = p
    · subst hap
      exact Set.disjoint_left.mp hAB (closure_mono (singleton_subset_iff.mpr haA) hb_cl) hbB
    · by_cases hbp : b = p
      · subst hbp
        exact Set.disjoint_left.mp hBA haA (closure_mono (singleton_subset_iff.mpr hbB) ha_cl)
      · exact hab (hsub ⟨ha_cl, hap⟩ ⟨hb_cl, hbp⟩)
  rcases hnot_both with hA | hB
  · exact Filter.disjoint_iff.mpr
      ⟨A, (isOpen_of_disjoint_closure hp hA).mem_nhdsSet.mpr Subset.rfl,
       (closure A)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.mpr
         (fun b hbB hb_cl ↦ Set.disjoint_left.mp hAB hb_cl hbB),
       disjoint_compl_right.mono_left subset_closure⟩
  · exact Filter.disjoint_iff.mpr
      ⟨(closure B)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.mpr
         (fun a haA ha_cl ↦ Set.disjoint_left.mp hBA haA ha_cl),
       B, (isOpen_of_disjoint_closure hp hB).mem_nhdsSet.mpr Subset.rfl,
       disjoint_compl_left.mono_right subset_closure⟩

/-- Every `T0`, normal, locally connected space with a dispersion point is scattered. -/
theorem scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected
    [T0Space X] [NormalSpace X] [HasDispersionPoint X] [LocallyConnectedSpace X] :
    ScatteredSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hsub := subsingleton_closure_diff_singleton hp
  refine ⟨fun S hS ↦ ?_⟩
  by_contra hne
  have hSne : S.Nonempty := Set.ne_empty_iff_nonempty.mp hne
  have hnot_acc : ∃ x ∈ S, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ S ∩ U, y = x := by
    by_cases hhit : (S ∩ (closure ({p} : Set X))ᶜ).Nonempty
    · obtain ⟨x, hxS, hx_not⟩ := hhit
      exact ⟨x, hxS, {x}, isOpen_singleton_of_notMem_closure hp hx_not, mem_singleton x,
        fun _ hy ↦ mem_singleton_iff.mp hy.2⟩
    · have hS_sub : S ⊆ closure ({p} : Set X) := fun x hxS ↦ by
        by_contra hx_not
        exact hhit ⟨x, hxS, hx_not⟩
      by_cases hpS : p ∈ S
      · by_cases hdiff : (closure ({p} : Set X) \ {p}).Nonempty
        · obtain ⟨q, hq_cl, hqp⟩ := hdiff
          have hqp' : q ≠ p := hqp
          have hp_not_q : p ∉ closure ({q} : Set X) := by
            intro hpq
            have hind : Inseparable p q := by
              rw [inseparable_iff_closure_eq]
              exact Set.Subset.antisymm
                (closure_minimal (singleton_subset_iff.mpr hpq) isClosed_closure)
                (closure_minimal (singleton_subset_iff.mpr hq_cl) isClosed_closure)
            exact hqp' hind.eq.symm
          refine ⟨p, hpS, (closure ({q} : Set X))ᶜ, isClosed_closure.isOpen_compl, hp_not_q, ?_⟩
          rintro y ⟨hyS, hy_not⟩
          by_contra hyp
          have hyq : y = q := hsub ⟨hS_sub hyS, hyp⟩ ⟨hq_cl, hqp⟩
          exact hy_not (by rw [hyq]; exact subset_closure (mem_singleton q))
        · refine ⟨p, hpS, univ, isOpen_univ, mem_univ p, ?_⟩
          rintro y ⟨hyS, -⟩
          by_contra hyp
          exact hdiff ⟨y, hS_sub hyS, hyp⟩
      · obtain ⟨q, hqS⟩ := hSne
        refine ⟨q, hqS, univ, isOpen_univ, mem_univ q, ?_⟩
        rintro y ⟨hyS, -⟩
        have hyp : y ≠ p := fun h ↦ hpS (h ▸ hyS)
        have hqp : q ≠ p := fun h ↦ hpS (h ▸ hqS)
        exact hsub ⟨hS_sub hyS, hyp⟩ ⟨hS_sub hqS, hqp⟩
  obtain ⟨x, hxS, U, hU_open, hxU, hU_iso⟩ := hnot_acc
  have hacc : AccPt x (𝓟 S) := hS x hxS
  rw [accPt_iff_nhds] at hacc
  obtain ⟨y, ⟨hyU, hyS⟩, hyx⟩ := hacc U (hU_open.mem_nhds hxU)
  exact hyx (hU_iso y ⟨hyS, hyU⟩)

/-- Every `T0`, normal, locally connected space with a dispersion point is countably
metacompact (in fact metacompact). -/
theorem countablyMetacompactSpace_of_t0_normal_hasDispersionPoint_locallyConnected
    [T0Space X] [NormalSpace X] [HasDispersionPoint X] [LocallyConnectedSpace X] :
    CountablyMetacompactSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hsub := subsingleton_closure_diff_singleton hp
  have hS_fin : (closure ({p} : Set X)).Finite := by
    have hEq : closure ({p} : Set X) = insert p (closure ({p} : Set X) \ {p}) := by
      ext y
      simp only [mem_insert_iff, Set.mem_sdiff]
      by_cases hyp : y = p
      · subst hyp
        simp [subset_closure (mem_singleton y)]
      · simp [hyp]
    rw [hEq]
    exact hsub.finite.insert p
  refine ⟨fun U _ hUo hU ↦ ?_⟩
  have hcov : ∀ z ∈ closure ({p} : Set X), ∃ u ∈ U, z ∈ u := fun z _ ↦ by
    have hz : z ∈ ⋃₀ U := hU.symm ▸ mem_univ z
    exact mem_sUnion.mp hz
  choose f hfU hzf using hcov
  let F : Set (Set X) := (fun z : closure ({p} : Set X) ↦ f z.val z.property) '' univ
  have hF_fin : F.Finite := by
    have : Finite (closure ({p} : Set X)) := hS_fin.to_subtype
    exact finite_univ.image _
  let G : Set (Set X) := (fun x : X ↦ ({x} : Set X)) '' (closure ({p} : Set X))ᶜ
  refine ⟨F ∪ G, ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases hv with ⟨z, -, rfl⟩ | ⟨x, hx, rfl⟩
    · exact hUo _ (hfU z.val z.property)
    · exact isOpen_singleton_of_notMem_closure hp hx
  · apply Set.Subset.antisymm (subset_univ _)
    intro x _
    by_cases hx : x ∈ closure ({p} : Set X)
    · exact mem_sUnion.mpr ⟨f x hx, Or.inl ⟨⟨x, hx⟩, mem_univ _, rfl⟩, hzf x hx⟩
    · exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, hx, rfl⟩, mem_singleton x⟩
  · intro x
    have hsub_fin : {v : (F ∪ G : Set (Set X)) | x ∈ (v : Set X)} ⊆
        (Subtype.val ⁻¹' F) ∪ (Subtype.val ⁻¹' ({ {x} } : Set (Set X))) := by
      intro v hv
      rcases v.property with hvF | ⟨y, -, hyEq⟩
      · exact Or.inl hvF
      · right
        dsimp only at hyEq
        have hxy : x = y := by
          have : x ∈ ({y} : Set X) := hyEq.symm ▸ hv
          exact mem_singleton_iff.mp this
        change v.val = {x}
        exact hyEq.symm.trans (by rw [hxy])
    refine Set.Finite.subset (Set.Finite.union ?_ ?_) hsub_fin
    · exact hF_fin.preimage Subtype.val_injective.injOn
    · exact (finite_singleton ({x} : Set X)).preimage Subtype.val_injective.injOn
  · intro v hv
    rcases hv with ⟨z, -, rfl⟩ | ⟨x, -, rfl⟩
    · exact ⟨f z.val z.property, hfU z.val z.property, Subset.rfl⟩
    · obtain ⟨u, huU, hxu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ x)
      exact ⟨u, huU, singleton_subset_iff.mpr hxu⟩

end TopologyByExample

end

end _Consolidated_031

-- Source: TopologyByExample.Theorems.DispersionT0
section _Consolidated_032

/-!
# Separation at a dispersion point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- If a dispersion point is inseparable from another point, the whole space is indiscrete. -/
theorem indiscreteTopology_of_dispersion_inseparable [PreconnectedSpace X] {p q : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (hpq : Inseparable p q) (hne : p ≠ q) :
    IndiscreteTopology X := by
  have hc : IsPreconnected ({p}ᶜ : Set X) := by
    rw [compl_eq_univ_sdiff]
    exact IsPreconnected.diff_singleton_of_inseparable isPreconnected_univ hpq hne (mem_univ q)
  have hs := hp _ subset_rfl hc
  have h (x : X) : Inseparable p x := by
    by_cases hx : x = p
    · subst x
      exact Inseparable.refl p
    · have hxq : x = q := hs hx hne.symm
      simpa only [hxq] using hpq
  exact .of_forall_inseparable fun x y ↦ (h x).symm.trans (h y)

/-- A space with a dispersion point that is not T₀ is indiscrete. -/
theorem indiscreteTopology_of_hasDispersionPoint_not_t0 [HasDispersionPoint X]
    (h : ¬T0Space X) : IndiscreteTopology X := by
  classical
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hn : ¬∀ a b : X, Inseparable a b → a = b := by
    simpa only [← t0Space_iff_inseparable] using h
  push Not at hn
  obtain ⟨a, b, hab, hne⟩ := hn
  by_cases ha : a = p
  · subst a
    exact indiscreteTopology_of_dispersion_inseparable hp hab hne
  by_cases hb : b = p
  · subst b
    exact indiscreteTopology_of_dispersion_inseparable hp hab.symm hne.symm
  have hc : IsPreconnected ({a, b} : Set X) := by
    apply (isPreconnected_singleton (x := a)).subset_closure (by simp)
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hs := hp _ (by simpa only [insert_subset_iff, singleton_subset_iff, mem_compl_iff,
    mem_singleton_iff] using And.intro ha hb) hc
  exact (hne (hs (by simp) (by simp))).elim

end TopologyByExample

end

end _Consolidated_032

-- Source: TopologyByExample.Theorems.DoubleOriginPlaneArcs
section _Consolidated_033

/-!
# Local arcs in the double origin plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

namespace DoubleOriginPlane

/-- The two kinds of half-ball at the origins and the balls away from them are images
of convex sets, yielding local arc connectedness. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    DoubleOriginPlane := by
  refine ⟨fun q U hU hq ↦ ?_⟩
  have ht := hU.mem_nhds hq
  rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
  · obtain ⟨r, hr, hrU⟩ := nhds_basis_origin'.mem_iff.1 ht
    refine ⟨_, ((isOpen_ball.preimage continuous_proj).inter isOpen_lower),
      ⟨by simpa [mem_ball] using hr, origin'_mem_lower⟩, hrU, ?_⟩
    rw [preimage_ball_inter_lower]
    apply injectivelyPathConnectedSpace_image_of_continuousOn
      (continuousOn_ptLower_lowerPlane.mono inter_subset_right)
    · exact fun x _ y _ h ↦ by simpa using congrArg proj h
    · exact injectivelyPathConnectedSpace_of_convex ((convex_ball 0 r).inter convex_lowerPlane)
  · by_cases hz : z = 0
    · subst z
      obtain ⟨r, hr, hrU⟩ := nhds_basis_origin.mem_iff.1 ht
      refine ⟨_, ((isOpen_ball.preimage continuous_proj).inter isOpen_upper),
        ⟨by simpa [mem_ball] using hr, by simp⟩, hrU, ?_⟩
      rw [preimage_ball_inter_upper]
      exact injectivelyPathConnectedSpace_image_of_continuousOn
        (continuousOn_pt_upperPlane.mono inter_subset_right) pt_injective.injOn
        (injectivelyPathConnectedSpace_of_convex ((convex_ball 0 r).inter convex_upperPlane))
    · obtain ⟨r, hr, hrU⟩ := (nhds_basis_pt hz).mem_iff.1 ht
      let ρ := min r ‖z‖
      have hρ : 0 < ρ := lt_min hr (norm_pos_iff.mpr hz)
      have h0 := zero_not_mem_ball (z := z) (min_le_right r ‖z‖)
      refine ⟨proj ⁻¹' ball z ρ, isOpen_ball.preimage continuous_proj,
        mem_ball_self hρ, (preimage_mono (ball_subset_ball (min_le_left _ _))).trans hrU, ?_⟩
      rw [preimage_ball_eq_image h0]
      exact injectivelyPathConnectedSpace_image_of_continuousOn
        (continuousOn_pt_punctured.mono (ball_subset_punctured h0)) pt_injective.injOn
        (injectivelyPathConnectedSpace_of_convex (convex_ball z ρ))

end DoubleOriginPlane

end TopologyByExample

end

end _Consolidated_033

-- Source: TopologyByExample.Theorems.EarringArcs
section _Consolidated_034

/-!
# Arc-connected neighbourhoods in the Hawaiian earring

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric Filter

namespace TopologyByExample.HawaiianEarring

open Earring

private theorem injectivelyPathConnectedSpace_left {δ : ℝ} (hδ : 0 < δ) :
    InjectivelyPathConnectedSpace {p : HawaiianEarring | p.val.1 < δ} := by
  let B := {p : HawaiianEarring | p.val.1 < δ}
  let o : B := ⟨origin, hδ⟩
  suffices h : ∀ y : B, ArcJoined o y from ⟨fun a b ↦ (h a).symm.trans (h b)⟩
  intro y
  obtain ⟨n, hn⟩ := mem_iUnion.mp y.val.property
  obtain ⟨σ, hσ, he⟩ := exists_arc hn
  have hx := fst_mem_Icc hn
  let f : Icc 0 y.val.val.1 → B := fun t ↦
    ⟨⟨arc (radius n) σ t, mem_iUnion.mpr ⟨n, arc_mem_circle hσ ⟨t.property.1,
      t.property.2.trans hx.2⟩⟩⟩, t.property.2.trans_lt y.property⟩
  have hf : Continuous f :=
    (((continuous_arc _ _).comp continuous_subtypeVal).subtype_mk _).subtype_mk _
  have hi : Function.Injective f := fun a b h ↦ Subtype.ext
    (congrArg (fun z : B ↦ z.val.val.1) h)
  let a : Icc 0 y.val.val.1 := ⟨0, le_rfl, hx.1⟩
  let b : Icc 0 y.val.val.1 := ⟨_, hx.1, le_rfl⟩
  have hab : ArcJoined a b :=
    (injectivelyPathConnectedSpace_of_convex (convex_Icc
        (0 : ℝ) y.val.val.1)).exists_injective_path a b
  have h := hab.map hf hi
  have ho : f a = o := Subtype.ext (Subtype.ext (arc_zero _ _))
  have hy : f b = y := Subtype.ext (Subtype.ext he.symm)
  rwa [ho, hy] at h

private noncomputable def circleChart (n : ℕ) (r : ℝ) : HawaiianEarring :=
  ⟨lineMap n r, mem_iUnion.mpr ⟨n, lineMap_mem_circle n r⟩⟩

private theorem inv_chart (n : ℕ) (r : ℝ) :
    inversion (circleChart n r) = (((n : ℝ) + 1) / 2, r) :=
  inversion_inversion (fun h ↦ by
    have he := congrArg Prod.fst h
    change ((n : ℝ) + 1) / 2 = 0 at he
    linarith [Nat.cast_nonneg (α := ℝ) n])

private theorem chart_ne_zero (n : ℕ) (r : ℝ) : (circleChart n r).val ≠ (0, 0) := by
  intro h
  have he := congrArg Prod.fst (inv_chart n r)
  rw [h] at he
  simp only [inversion, zero_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    add_zero, div_zero] at he
  linarith [Nat.cast_nonneg (α := ℝ) n]

private theorem isOpenEmbedding_circleChart (n : ℕ) : IsOpenEmbedding (circleChart n) := by
  have hf : Continuous (circleChart n) := (continuous_lineMap n).subtype_mk _
  have hi : Function.Injective (circleChart n) := by
    intro a b h
    have he := congrArg (fun z : HawaiianEarring ↦ (inversion z).2) h
    simpa only [inv_chart] using he
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hf hi ?_
  intro A hA
  rw [isOpen_iff_mem_nhds]
  rintro z ⟨r, hr, rfl⟩
  have hn0 := chart_ne_zero n r
  have hc : ContinuousAt (fun p : HawaiianEarring ↦ inversion p.val) (circleChart n r) :=
    (continuousAt_inversion hn0).comp continuous_subtypeVal.continuousAt
  let c := ((n : ℝ) + 1) / 2
  have ht : ∀ᶠ z : HawaiianEarring in 𝓝 (circleChart n r),
      z.val ≠ (0, 0) ∧ (inversion z).1 ∈ ball c (1 / 4) ∧ (inversion z).2 ∈ A := by
    apply Filter.Eventually.and ((isOpen_ne.preimage continuous_subtypeVal).mem_nhds hn0)
    apply Filter.Eventually.and
    · apply hc.fst.preimage_mem_nhds
      rw [inv_chart]
      exact ball_mem_nhds _ (by norm_num)
    · apply hc.snd.preimage_mem_nhds
      rw [inv_chart]
      exact hA.mem_nhds hr
  filter_upwards [ht] with z hz
  obtain ⟨m, hm⟩ := mem_iUnion.mp z.property
  have hclose := hz.2.1
  rw [mem_ball, inversion_fst hm hz.1, Real.dist_eq, abs_lt] at hclose
  have hm' : (m : ℝ) < n + 1 := by dsimp [c] at hclose; linarith
  have hn' : (n : ℝ) < m + 1 := by dsimp [c] at hclose; linarith
  have hm'' : m < n + 1 := by exact_mod_cast hm'
  have hn'' : n < m + 1 := by exact_mod_cast hn'
  have : m = n := by omega
  subst m
  exact ⟨_, hz.2.2, Subtype.ext (eq_lineMap hm hz.1).symm⟩

/-- The Hawaiian earring is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace HawaiianEarring
    := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.val = (0, 0)
  · obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ _ _).mp (hU.mem_nhds hp)
    rw [h] at hV
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hV
    let δ := min ε (ε ^ 2 / 2)
    have hδ : 0 < δ := lt_min hε (by positivity)
    refine ⟨_, isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const,
      by simpa [h] using hδ, ?_, injectivelyPathConnectedSpace_left hδ⟩
    intro y hy
    have hscale : 2 * δ ≤ ε ^ 2 := by
      have := min_le_right ε (ε ^ 2 / 2)
      dsimp [δ]
      linarith
    exact hVU (hball (dist_zero_lt y.property hε (min_le_left _ _) hscale hy))
  · obtain ⟨n, hn⟩ := mem_iUnion.mp p.property
    have he : p = circleChart n (inversion p).2 := Subtype.ext (eq_lineMap hn h)
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image
        (isOpenEmbedding_circleChart n)
      (inversion p).2 hU (he ▸ hp)

end TopologyByExample.HawaiianEarring

end

end _Consolidated_034

-- Source: TopologyByExample.Theorems.EverywhereDoubledArcs
section _Consolidated_035

/-!
# Failure of arc connectedness in the everywhere doubled line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.EverywhereDoubledLine

/-- The two points over zero are not joined by any injective path. -/
theorem not_injective_between_origins (p : Path (pt 0 false) (pt 0 true)) :
    ¬ Function.Injective p := by
  intro hp
  let g := coord ∘ p
  have hg : Continuous g := continuous_coord.comp p.continuous
  have h₀ : g 0 = 0 := by simp [g]
  have h₁ : g 1 = 0 := by simp [g]
  let t : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩
  have ht₀ : t ≠ 0 := by intro h; have := congrArg Subtype.val h; norm_num [t] at this
  have ht₁ : t ≠ 1 := by intro h; have := congrArg Subtype.val h; norm_num [t] at this
  have ht : g t ≠ 0 := by
    intro h
    have hc := (pt_coord (p t)).symm
    change coord (p t) = 0 at h
    rw [h] at hc
    cases hb : (toProd (p t)).2 with
    | false => exact ht₀ (hp ((hb ▸ hc).trans p.source.symm))
    | true => exact ht₁ (hp ((hb ▸ hc).trans p.target.symm))
  have hfin : (range p ∩ upper).Finite :=
    ((isCompact_range p.continuous).inter_right isClosed_upper).finite
      (isDiscrete_upper.mono inter_subset_right)
  have hInf : (uIoo 0 (g t)).Infinite := by
    rcases lt_or_gt_of_ne ht with h | h
    · rw [uIoo_of_gt h]
      exact Ioo_infinite h
    · rw [uIoo_of_lt h]
      exact Ioo_infinite h
  obtain ⟨m, hm, hnot⟩ := hInf.exists_notMem_finite (hfin.image coord)
  have hm' := uIoo_subset_uIcc_self hm
  obtain ⟨a, ha, ham⟩ := intermediate_value_uIcc (a := 0) (b := t) hg.continuousOn
    (show m ∈ uIcc (g 0) (g t) by rwa [h₀])
  obtain ⟨b, hb, hbm⟩ := intermediate_value_uIcc (a := t) (b := 1) hg.continuousOn
    (show m ∈ uIcc (g t) (g 1) by rwa [h₁, uIcc_comm])
  have hl (u : unitInterval) (hu : g u = m) : p u = pt m false := by
    have hc := (pt_coord (p u)).symm
    change coord (p u) = m at hu
    rw [hu] at hc
    cases hlabel : (toProd (p u)).2 with
    | false => simpa only [hlabel] using hc
    | true =>
      have hupper : p u ∈ upper := ⟨m, by simpa only [hlabel] using hc.symm⟩
      exact (hnot ⟨p u, ⟨mem_range_self u, hupper⟩, hu⟩).elim
  have hab := hp ((hl _ ham).trans (hl _ hbm).symm)
  rw [uIcc_of_le (show 0 ≤ t from bot_le)] at ha
  rw [uIcc_of_le (show t ≤ 1 from le_top)] at hb
  have hat : a = t := le_antisymm ha.2 (hab ▸ hb.1)
  have he : m = g t := ham.symm.trans (congrArg g hat)
  exact right_notMem_uIoo (he ▸ hm)

/-- The everywhere doubled line is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace EverywhereDoubledLine
    := by
  intro h
  obtain ⟨p, hi⟩ := h.exists_injective_path (pt 0 false) (pt 0 true)
    (fun h ↦ Bool.false_ne_true (pt_injective.mp h).2)
  exact not_injective_between_origins p hi

end TopologyByExample.EverywhereDoubledLine

end

end _Consolidated_035

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedLocallyConnected
section _Consolidated_036

/-!
# Sequentially compact extremally disconnected spaces are locally connected

In an extremally disconnected space disjoint open sets have disjoint closures. In a sequentially
compact such space there is no strictly decreasing sequence `C₀ ⊋ C₁ ⊋ ⋯` of clopen sets: pick
`xₙ ∈ Cₙ \ Cₙ₊₁`, take a convergent subsequence, and separate the even-indexed and odd-indexed
differences `Cₙ \ Cₙ₊₁` into two disjoint open sets whose closures both contain the limit.
Hence every point `x` lies in a smallest clopen set `M`. Any two nonempty open subsets of `M`
meet, since otherwise the closure of one of them would be a clopen set whose removal from `M`
leaves a smaller clopen set containing `x`. So `U ∩ M` is a connected open neighbourhood of `x`
inside any open `U ∋ x`. No separation axiom is used.

Main result: `TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a sequentially compact extremally disconnected space, there is no strictly decreasing
sequence of clopen sets. -/
theorem false_of_strictAnti_isClopen [ExtremallyDisconnected X] [SeqCompactSpace X]
    (C : ℕ → Set X) (hC : ∀ n, IsClopen (C n)) (hsub : ∀ n, C (n + 1) ⊆ C n)
    (hne : ∀ n, (C n \ C (n + 1)).Nonempty) : False := by
  choose u hu using hne
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq u
  let D : ℕ → Set X := fun n ↦ C n \ C (n + 1)
  have hDo : ∀ n, IsOpen (D n) := fun n ↦ (hC n).isOpen.sdiff (hC (n + 1)).isClosed
  have hanti : Antitone C := antitone_nat_of_succ_le hsub
  have hdisj : ∀ n m, n < m → Disjoint (D n) (D m) := fun n m h ↦
    disjoint_left.2 fun z hz hz' ↦ hz.2 (hanti (Nat.succ_le_of_lt h) hz'.1)
  have hEO : Disjoint (⋃ k, D (φ (2 * k))) (⋃ k, D (φ (2 * k + 1))) := by
    refine disjoint_iUnion_left.2 fun k ↦ disjoint_iUnion_right.2 fun j ↦ ?_
    have hne : φ (2 * k) ≠ φ (2 * j + 1) := fun h ↦ by have := hφ.injective h; omega
    rcases lt_or_gt_of_ne hne with h | h
    · exact hdisj _ _ h
    · exact (hdisj _ _ h).symm
  have h2 : Tendsto (fun k : ℕ ↦ 2 * k) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ by simp only [id]; omega) tendsto_id
  have h2' : Tendsto (fun k : ℕ ↦ 2 * k + 1) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ by simp only [id]; omega) tendsto_id
  have hyE : y ∈ closure (⋃ k, D (φ (2 * k))) :=
    mem_closure_of_tendsto (hy.comp h2) (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hu _⟩)
  have hyO : y ∈ closure (⋃ k, D (φ (2 * k + 1))) :=
    mem_closure_of_tendsto (hy.comp h2') (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hu _⟩)
  exact disjoint_left.1 (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hEO
    (isOpen_iUnion fun _ ↦ hDo _) (isOpen_iUnion fun _ ↦ hDo _)) hyE hyO

/-- In a sequentially compact extremally disconnected space, every point lies in a smallest
clopen set. -/
theorem exists_minimal_isClopen [ExtremallyDisconnected X] [SeqCompactSpace X] (x : X) :
    ∃ M : Set X, IsClopen M ∧ x ∈ M ∧ ∀ D : Set X, IsClopen D → x ∈ D → M ⊆ D := by
  by_contra h
  push Not at h
  let S := {M : Set X // IsClopen M ∧ x ∈ M}
  have step : ∀ M : S, ∃ N : S, N.val ⊆ M.val ∧ (M.val \ N.val).Nonempty := by
    intro M
    obtain ⟨D, hD, hxD, hMD⟩ := h M.val M.property.1 M.property.2
    refine ⟨⟨M.val ∩ D, M.property.1.inter hD, M.property.2, hxD⟩, inter_subset_left, ?_⟩
    obtain ⟨z, hzM, hzD⟩ := not_subset.1 hMD
    exact ⟨z, hzM, fun hz ↦ hzD hz.2⟩
  choose g hg₁ hg₂ using step
  let seq : ℕ → S := fun n ↦ g^[n] ⟨univ, isClopen_univ, mem_univ x⟩
  refine false_of_strictAnti_isClopen (fun n ↦ (seq n).val) (fun n ↦ (seq n).property.1)
    (fun n ↦ ?_) (fun n ↦ ?_)
  · simp only [seq, Function.iterate_succ_apply']
    exact hg₁ _
  · simp only [seq, Function.iterate_succ_apply']
    exact hg₂ _

/-- A sequentially compact extremally disconnected space is locally connected. -/
theorem locallyConnectedSpace_of_extremallyDisconnected_seqCompact [ExtremallyDisconnected X]
    [SeqCompactSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  obtain ⟨U, hUN, hUo, hxU⟩ := mem_nhds_iff.1 hN
  obtain ⟨M, hM, hxM, hmin⟩ := exists_minimal_isClopen x
  have hcl : ∀ Z : Set X, IsOpen Z → IsClopen (closure Z) := fun Z hZ ↦
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure Z hZ⟩
  have hyper : ∀ V W : Set X, IsOpen V → IsOpen W → V ⊆ M → W ⊆ M → V.Nonempty →
      W.Nonempty → (V ∩ W).Nonempty := by
    intro V W hV hW hVM hWM ⟨v, hv⟩ ⟨w, hw⟩
    by_contra hVW
    rw [not_nonempty_iff_eq_empty] at hVW
    have hdisj : Disjoint (closure V) (closure W) :=
      ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
        (disjoint_iff_inter_eq_empty.2 hVW) hV hW
    by_cases hxV : x ∈ closure V
    · have hxW : x ∉ closure W := fun h ↦ disjoint_left.1 hdisj hxV h
      exact (hmin _ (hM.diff (hcl W hW)) ⟨hxM, hxW⟩ (hWM hw)).2 (subset_closure hw)
    · exact (hmin _ (hM.diff (hcl V hV)) ⟨hxM, hxV⟩ (hVM hv)).2 (subset_closure hv)
  have hUMo : IsOpen (U ∩ M) := hUo.inter hM.isOpen
  refine ⟨U ∩ M, inter_subset_left.trans hUN, hUMo, ⟨hxU, hxM⟩, ⟨x, hxU, hxM⟩, ?_⟩
  intro P Q hP hQ _ hUP hUQ
  obtain ⟨z, ⟨hz, hzP⟩, -, hzQ⟩ := hyper _ _ (hUMo.inter hP) (hUMo.inter hQ)
    (fun z hz ↦ hz.1.2) (fun z hz ↦ hz.1.2) hUP hUQ
  exact ⟨z, hz, hzP, hzQ⟩

end TopologyByExample

end

end _Consolidated_036

-- Source: TopologyByExample.Theorems.FanCardinality
section _Consolidated_037

/-!
# Cardinality of the punctured Knaster–Kuratowski fan

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal
namespace TopologyByExample.FanCardinality
open KnasterKuratowski

/-- Irrational heights on one nonendpoint leg already give continuum many points. -/
theorem punctured : CardinalityContinuum PuncturedKnasterKuratowskiFan := by
  unfold CardinalityContinuum
  apply le_antisymm
  · exact (mk_set_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
  · obtain ⟨c, hc, hce, _⟩ := exists_not_mem_endpoints zero_mem_cantorSet one_pos
    let H : Set ℝ := Ioo (0 : ℝ) (1 / 2) \ range ((↑) : ℚ → ℝ)
    have hH : #H = 𝔠 := by
      dsimp [H]
      have hi : (Ioo (0 : ℝ) (1 / 2)).Infinite := aleph0_le_mk_set.1 (by
        rw [mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
        exact aleph0_le_continuum)
      rw [mk_sdiff_eq_left hi]
      · exact mk_Ioo_real (by norm_num)
      · rw [mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
        exact (le_aleph0_iff_set_countable.2 (countable_range _)).trans_lt aleph0_lt_continuum
    let f : H → PuncturedKnasterKuratowskiFan := fun y =>
      ⟨legPoint (c, y), ⟨(c, y),
        ⟨hc, Ioo_subset_Ico_self y.property.1, iff_of_false hce y.property.2⟩, rfl⟩⟩
    have hf : Function.Injective f := by
      intro y z h
      exact Subtype.ext (congrArg (fun x : PuncturedKnasterKuratowskiFan => x.val.2) h)
    exact hH ▸ mk_le_of_injective hf

end TopologyByExample.FanCardinality

end

end _Consolidated_037

-- Source: TopologyByExample.Theorems.FanLabels
section _Consolidated_038

/-!
# A distinguished coordinate and countably many Boolean coordinates

Keep a prescribed model in direction zero. For every other direction there
are two candidate Boolean labels, distinguished by the first bit. At most one
of them gives a space homeomorphic to the prescribed model. The remaining bits
record the direction.

The resulting restricted product is countable. All new factors have exponent
two, so the original group determines commutativity, periodicity and whether
every element is its own inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Spaces.Incidence.FanLabels

open Axes

variable (M : Model)

/-- Encode a direction and one freely chosen bit. -/
def code (i : ℕ) (b : Bool) : ℕ → Bool
  | 0 => b
  | n + 1 => decide (i = n)

/-- At most one choice of the bit can collide with the prescribed model. -/
theorem choice (i : ℕ) :
    ∃ b, ¬ Nonempty (M.X ≃ₜ (family (code i b)).X) := by
  by_cases h : Nonempty (M.X ≃ₜ (family (code i false)).X)
  · refine ⟨true, ?_⟩
    rintro ⟨e⟩
    obtain ⟨f⟩ := h
    have he := congrFun (family_distinct _ _ (f.symm.trans e)) 0
    simp [code] at he
  exact ⟨false, h⟩

/-- The prescribed model followed by distinct Boolean models. -/
def models : ℕ → Model
  | 0 => M
  | i + 1 => family (code i (choice M i).choose)

/-- The first direction carries the prescribed model. -/
theorem zero : models M 0 = M := rfl

/-- A homeomorphism between two direction spaces forces equality of directions. -/
theorem distinct (i j : ℕ) (e : (models M i).X ≃ₜ (models M j).X) : i = j := by
  cases i with
  | zero =>
    cases j with
    | zero => rfl
    | succ j => exact ((choice M j).choose_spec ⟨e⟩).elim
  | succ i =>
    cases j with
    | zero => exact ((choice M i).choose_spec ⟨e.symm⟩).elim
    | succ j =>
      have he := congrFun (family_distinct (code i (choice M i).choose)
        (code j (choice M j).choose) e) (i + 1)
      simp [code] at he
      exact congrArg Nat.succ he.symm

/-- All coordinates except zero have exponent two. -/
theorem inv (i : ℕ) (hi : i ≠ 0) (a : (models M i).G) : a⁻¹ = a := by
  cases i with
  | zero => exact (hi rfl).elim
  | succ i => exact neg_two a

/-- Every tuple is a finite word in a countable alphabet of coordinate insertions. -/
instance : Countable (GroupOf (models M)) := by
  let letter (p : Σ i, (models M i).G) := put (M := models M) p.1 p.2
  let eval (l : List (Σ i, (models M i).G)) := (l.map letter).prod
  have onto : Function.Surjective eval := by
    intro x
    refine induction_put (M := models M) (P := fun y ↦ ∃ l, eval l = y)
      ⟨[], rfl⟩ ?_ x
    rintro y ⟨l, rfl⟩ i a
    exact ⟨l ++ [⟨i, a⟩], by simp [eval, letter]⟩
  exact onto.countable

/-- The restricted product of commutative factors is commutative. -/
theorem comm (h : ∀ a b : M.G, a * b = b * a) :
    ∀ a b : GroupOf (models M), a * b = b * a := by
  intro a b
  apply Subtype.ext
  funext i
  change a.val i * b.val i = b.val i * a.val i
  by_cases hi : i = 0
  · subst i
    exact h _ _
  rw [← inv M i hi (a.val i * b.val i), mul_inv_rev, inv M i hi, inv M i hi]

private def first : M.G →* GroupOf (models M) where
  toFun := put (M := models M) 0
  map_one' := put_one 0
  map_mul' := fun a b ↦ put_mul (M := models M) 0 a b

private theorem first_injective : Function.Injective (first M) :=
  fun _ _ he ↦ put_inj (M := models M) 0 he

/-- Insert a noncommuting pair at coordinate zero. -/
theorem noncomm (h : ∃ a b : M.G, a * b ≠ b * a) :
    ∃ a b : GroupOf (models M), a * b ≠ b * a := by
  obtain ⟨a, b, hab⟩ := h
  refine ⟨first M a, first M b, fun he ↦ hab (first_injective M ?_)⟩
  rwa [map_mul, map_mul]

/-- Twice a period of coordinate zero is a period of the whole tuple. -/
theorem torsion (h : ∀ a : M.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    ∀ a : GroupOf (models M), ∃ n : ℕ, 0 < n ∧ a ^ n = 1 := by
  intro a
  obtain ⟨n, hn, ha⟩ := h (a.val 0)
  refine ⟨n * 2, Nat.mul_pos hn (by decide), Subtype.ext ?_⟩
  funext i
  rw [Subgroup.coe_pow, Pi.pow_apply]
  change a.val i ^ (n * 2) = 1
  by_cases hi : i = 0
  · subst i
    have he : a.val 0 ^ n = 1 := ha
    rw [pow_mul, he, one_pow]
  have he : a.val i * a.val i = 1 := by simpa only [inv M i hi] using inv_mul_cancel (a.val i)
  rw [Nat.mul_comm, pow_mul, sq, he, one_pow]

/-- An element of infinite order at coordinate zero remains of infinite order. -/
theorem aperiodic (h : ∃ a : M.G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ∃ a : GroupOf (models M), ∀ n : ℕ, 0 < n → a ^ n ≠ 1 := by
  obtain ⟨a, ha⟩ := h
  refine ⟨first M a, fun n hn he ↦ ha n hn (first_injective M ?_)⟩
  rwa [map_pow, map_one]

/-- Inversion fixes a tuple when it fixes every coordinate. -/
theorem boolean (h : ∀ a : M.G, a⁻¹ = a) :
    ∀ a : GroupOf (models M), a⁻¹ = a := by
  intro a
  apply Subtype.ext
  funext i
  by_cases hi : i = 0
  · subst i
    exact h (a.val 0)
  exact inv M i hi (a.val i)

/-- A noninvolutory element at coordinate zero remains noninvolutory. -/
theorem nonbool (h : ∃ a : M.G, a⁻¹ ≠ a) :
    ∃ a : GroupOf (models M), a⁻¹ ≠ a := by
  obtain ⟨a, ha⟩ := h
  refine ⟨first M a, fun he ↦ ha (first_injective M ?_)⟩
  rwa [map_inv]

end TopologyByExample.Spaces.Incidence.FanLabels

end

end _Consolidated_038

-- Source: TopologyByExample.Theorems.FinalTopologyArcs
section _Consolidated_039

/-!
# Arc components in final topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- The points that can be joined to a given point by arcs form an arc-connected set. -/
theorem injectivelyPathConnectedSpace_arcComponent (x : X) :
    InjectivelyPathConnectedSpace {y | ArcJoined x y} := by
  let s := {y | ArcJoined x y}
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨p, hp⟩ := (a.property.symm.trans b.property) (fun he ↦ hab (Subtype.ext he))
  have hm (t : unitInterval) : p t ∈ s := by
    have h : ArcJoined (0 : unitInterval) t :=
      injectivelyPathConnectedSpace_unitInterval.exists_injective_path _ _
    have hh := h.map p.continuous hp
    rw [p.source] at hh
    exact a.property.trans hh
  let q : Path a b :=
    { toFun := fun t ↦ ⟨p t, hm t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact ⟨q, fun _ _ e ↦ hp (congrArg Subtype.val e)⟩

/-- A Hausdorff final topology determined by locally injective maps from locally
arc-connected spaces is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_final {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, LocallyInjectivelyPathConnectedSpace (Y i)]
    (f : ∀ i, Y i → X) (hc : ∀ i, Continuous (f i))
    (hop : ∀ s : Set X, (∀ i, IsOpen (f i ⁻¹' s)) → IsOpen s)
    (hinj : ∀ i z, ∃ N, IsOpen N ∧ z ∈ N ∧ InjOn (f i) N) : LocallyInjectivelyPathConnectedSpace X
        := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let c : U := ⟨x, hx⟩
  let A : Set U := {u | ArcJoined c u}
  let V : Set X := Subtype.val '' A
  have hV : IsOpen V := by
    apply hop
    intro i
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨w, hw, hwz⟩
    have hzU : f i z ∈ U := hwz ▸ w.property
    obtain ⟨N, hN, hzN, hI⟩ := hinj i z
    obtain ⟨B, hB, hzB, hBN, hAB⟩ := LocallyInjectivelyPathConnectedSpace.exists_open z
      (N ∩ f i ⁻¹' U) (hN.inter (hU.preimage (hc i))) ⟨hzN, hzU⟩
    let g : B → U := fun t ↦ ⟨f i t.val, (hBN t.property).2⟩
    have hg : Continuous g := ((hc i).comp continuous_subtypeVal).subtype_mk _
    have hi : Function.Injective g := fun a b he ↦ Subtype.ext
      (hI (hBN a.property).1 (hBN b.property).1 (congrArg Subtype.val he))
    apply Filter.mem_of_superset (hB.mem_nhds hzB)
    intro t ht
    have h : ArcJoined (⟨z, hzB⟩ : B) ⟨t, ht⟩ := hAB.exists_injective_path _ _
    have he : w = g ⟨z, hzB⟩ := Subtype.ext hwz
    exact ⟨g ⟨t, ht⟩, ArcJoined.trans (he ▸ hw) (h.map hg hi), rfl⟩
  exact ⟨V, hV, ⟨c, fun h ↦ (h rfl).elim, rfl⟩, by rintro _ ⟨u, -, rfl⟩; exact u.property,
    injectivelyPathConnectedSpace_image_of_continuousOn continuous_subtypeVal.continuousOn
      Subtype.val_injective.injOn (injectivelyPathConnectedSpace_arcComponent c)⟩

/-- Collapsing a closed discrete subset to a point preserves local arc connectedness if
the resulting quotient is Hausdorff. -/
theorem Collapse.locallyInjectivelyPathConnectedSpace_of_isClosed_isDiscrete {Y : Type*}
    [TopologicalSpace Y] [LocallyInjectivelyPathConnectedSpace Y] {A : Set Y} [T2Space (Collapse A)]
    (hA : IsClosed A) (hd : IsDiscrete A) : LocallyInjectivelyPathConnectedSpace (Collapse A) := by
  apply locallyInjectivelyPathConnectedSpace_of_final (ι := Unit) (Y := fun _ ↦ Y)
    (fun _ ↦ mk A) (fun _ ↦ continuous_mk) (fun _ h ↦ isQuotientMap_mk.isOpen_preimage.mp (h ()))
  intro _ y
  by_cases hy : y ∈ A
  · obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
    have hyU : y ∈ U := (show y ∈ U ∩ A by rw [he]; exact mem_singleton _).1
    refine ⟨U, hU, hyU, fun u hu v hv huv ↦ ?_⟩
    rcases mk_eq_mk_iff.mp huv with h | ⟨huA, hvA⟩
    · exact h
    · have hu' : u ∈ U ∩ A := ⟨hu, huA⟩
      have hv' : v ∈ U ∩ A := ⟨hv, hvA⟩
      rw [he] at hu' hv'
      exact hu'.trans hv'.symm
  · exact ⟨Aᶜ, hA.isOpen_compl, hy, fun _ hu _ _ e ↦
      (mk_eq_mk_iff.mp e).resolve_right (fun h ↦ hu h.1)⟩

/-- The countable bouquet of circles is locally arc connected. -/
theorem CountableBouquet.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CountableBouquet := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  exact Collapse.locallyInjectivelyPathConnectedSpace_of_isClosed_isDiscrete isClosed_integerPoints
    isDiscrete_integerPoints

/-- Testing openness on the lines through the origin gives a locally arc-connected topology. -/
theorem RadialInterval.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RadialInterval := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  apply locallyInjectivelyPathConnectedSpace_of_final (ι := {u : ℂ // u ≠ 0}) (Y := fun _ ↦ ℝ)
    (fun u ↦ lineMap u.val) (fun u ↦ continuous_lineMap u.property)
    (fun _ h ↦ isOpen_iff.mpr (fun u hu ↦ h ⟨u, hu⟩))
  intro u x
  exact ⟨univ, isOpen_univ, trivial, fun a _ b _ he ↦
    Complex.ofReal_injective (mul_right_cancel₀ u.property (toRI.injective he))⟩

/-- Testing openness on all affine lines gives a locally arc-connected topology. -/
theorem RadialPlane.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RadialPlane := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  apply locallyInjectivelyPathConnectedSpace_of_final (ι := (ℝ × ℝ) × {v : ℝ × ℝ // v ≠ 0})
    (Y := fun _ ↦ ℝ) (fun i ↦ line i.1 i.2.val) (fun i ↦ continuous_line _ _)
  · intro s h
    apply isOpen_iff.mpr
    intro p v
    by_cases hv : v = 0
    · subst v
      by_cases hp : ofPlane p ∈ s <;> simp [line, preimage, hp]
    · exact h (p, ⟨v, hv⟩)
  · intro i t
    refine ⟨univ, isOpen_univ, trivial, fun a _ b _ he ↦ ?_⟩
    have hsm : a • i.2.val = b • i.2.val := add_left_cancel (ofPlane_injective he)
    exact (smul_left_injective ℝ i.2.property) hsm

end TopologyByExample

end

end _Consolidated_039
