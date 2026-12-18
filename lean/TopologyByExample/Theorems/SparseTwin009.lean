/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin009`

Sparse DAG bundle of 14 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ChartCardinality
section _Consolidated_001

/-!
# Cardinality predicates from the book charts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample

universe u v

/-- The underlying set has cardinality strictly smaller than the continuum. -/
def CardinalityLessThanContinuum (X : Type u) : Prop := #X < 𝔠

/-- The underlying set has cardinality equal to the continuum. -/
def CardinalityContinuum (X : Type u) : Prop := #X = 𝔠

/-- The underlying set has cardinality at most the cardinality of the power set of the reals. -/
def CardinalityAtMostTwoToContinuum (X : Type u) : Prop := #X ≤ 2 ^ 𝔠

variable {X : Type u} {Y : Type v}

/-- Every countable set has cardinality smaller than the continuum. -/
theorem countable_cardinalityLessThanContinuum [Countable X] :
    CardinalityLessThanContinuum X :=
  mk_le_aleph0.trans_lt aleph0_lt_continuum

/-- A cardinal smaller than the continuum is at most two to the continuum. -/
theorem cardinalityLessThanContinuum_atMost (h : CardinalityLessThanContinuum X) :
    CardinalityAtMostTwoToContinuum X :=
  h.le.trans (cantor 𝔠).le

/-- A set of continuum cardinality has cardinality at most two to the continuum. -/
theorem cardinalityContinuum_atMost (h : CardinalityContinuum X) :
    CardinalityAtMostTwoToContinuum X := by
  change #X ≤ 2 ^ 𝔠
  rw [h]
  exact (cantor 𝔠).le

/-- Continuum cardinality excludes cardinality smaller than the continuum. -/
theorem cardinalityContinuum_not_less (h : CardinalityContinuum X) :
    ¬ CardinalityLessThanContinuum X := by
  change ¬ #X < 𝔠
  rw [h]
  exact lt_irrefl _

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Cardinality smaller than the continuum is invariant under homeomorphism. -/
theorem cardinalityLessThanContinuum_iff (e : X ≃ₜ Y) :
    CardinalityLessThanContinuum X ↔ CardinalityLessThanContinuum Y := by
  have h := e.toEquiv.lift_cardinal_eq
  simpa [CardinalityLessThanContinuum] using
    (show (lift.{v} #X < 𝔠) ↔ (lift.{u} #Y < 𝔠) by rw [h])

/-- Continuum cardinality is invariant under homeomorphism. -/
theorem cardinalityContinuum_iff (e : X ≃ₜ Y) :
    CardinalityContinuum X ↔ CardinalityContinuum Y := by
  have h := e.toEquiv.lift_cardinal_eq
  have h' : (lift.{v} #X = lift.{v} (𝔠 : Cardinal.{u})) ↔
      (lift.{u} #Y = lift.{u} (𝔠 : Cardinal.{v})) := by
    simp only [lift_continuum]
    rw [h]
  simpa only [lift_inj, CardinalityContinuum] using h'

/-- Cardinality at most two to the continuum is invariant under homeomorphism. -/
theorem cardinalityAtMostTwoToContinuum_iff (e : X ≃ₜ Y) :
    CardinalityAtMostTwoToContinuum X ↔ CardinalityAtMostTwoToContinuum Y := by
  have h := e.toEquiv.lift_cardinal_eq
  have h' : (lift.{v} #X ≤ lift.{v} (2 ^ 𝔠 : Cardinal.{u})) ↔
      (lift.{u} #Y ≤ lift.{u} (2 ^ 𝔠 : Cardinal.{v})) := by
    simp only [lift_power, lift_ofNat, lift_continuum]
    rw [h]
  simpa only [lift_le, CardinalityAtMostTwoToContinuum] using h'

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactAbelian.Determined
section _Consolidated_002

/-!
# Character groups and determined abelian groups

The *character group* `CharDual G` of an abelian topological group `G` is the group of
continuous homomorphisms `G → Circle`, as a subtype of `C(G, Circle)` with the compact-open
topology. A Hausdorff abelian topological group `G` is *determined* if, for every dense subgroup
`D ≤ G`, restriction of characters `CharDual G → CharDual D` is a homeomorphism.

These definitions were written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews them and is responsible for them; they were moved here from an
open-problem statement module by Claude (Anthropic's AI model).
-/

@[expose] public section

open Function

namespace TopologyByExample

universe u

/-- The Pontryagin character dual of an abelian topological group with compact-open topology. -/
abbrev CharDual (G : Type u) [CommGroup G] [TopologicalSpace G] : Type u :=
  {χ : C(G, Circle) // ∀ x y : G, χ (x * y) = χ x * χ y}

/-- A Hausdorff abelian topological group `G` is *determined* if restriction `G^ → D^` is a
homeomorphism for every dense subgroup `D ≤ G`. -/
abbrev IsDeterminedAbelianGroup (G : Type) [CommGroup G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ D : Subgroup G, Dense (D : Set G) →
    let res : CharDual G → CharDual D := fun χ =>
      ⟨⟨fun d => χ.val d.val, χ.val.continuous.comp continuous_subtypeVal⟩,
        fun x y => χ.property x.val y.val⟩
    Bijective res ∧ Continuous res ∧ IsOpenMap res

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.Effros
section _Consolidated_003

/-!
# The Effros theorem for homogeneous compact metric spaces (pointwise form)

Let `X` be a compact metric space whose homeomorphism group acts transitively. For every point
`a` and every `η > 0` there is `δ > 0` such that every point `b` with `dist b a < δ` is the image
of `a` under a homeomorphism `h` of `X` moving no point by `η` or more
(`effros_pointwise`). This is the classical theorem of Effros (in the form used for homogeneous
continua, e.g. by Prajs).

The proof represents the homeomorphisms of `X` as the closed set `homeoPairs X` of pairs
`(f, g)` of mutually inverse continuous self-maps inside `C(X, X) × C(X, X)` with the sup metric.
That set is a group under composition, a topological group, complete (a closed subset of a
complete space) and separable (a subspace of the second-countable space `C(X, X)`). It acts
continuously and transitively on the Baire space `X`, and the Effros open mapping theorem for such
actions (`effros_nhds_of_transitive`, proved by the usual back-and-forth Cauchy sequence argument)
gives that the image of the orbit map at `a` of the sup-ball of radius `η` about the identity is a
neighbourhood of `a`.

## Provenance

The following declarations are adapted, closely, from private declarations of the module
`TopologyByExample.Theorems.PolishSpacesExclusionsV3`, whose disclosure line says that it "was
written by Gemini (Google's AI model) working under the direction of David R. MacIver":

* `continuous_comp_continuousMap` and `continuous_eval_compact` (copied with only renaming of
  universe variables);
* `homeoPairs` and `isClosed_homeoPairs`, the `Group` and `IsTopologicalGroup` instances, adapted
  from `HomeoSubSet`, `isClosed_homeoSubSet`, `instGroupHomeoSub` and
  `instIsTopologicalGroupHomeoSub` by dropping the basepoint condition;
* `effros_mem_interior_closure` and `effros_nhds_of_transitive` (copied essentially verbatim).

The remaining declarations (the completeness and separability of `homeoPairs`, the action and
its properties, the conversion of a pair to a homeomorphism, and `effros_pointwise`) were written
for this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

/-- Composition of continuous self-maps of a compact metric space is jointly continuous. -/
theorem continuous_comp_continuousMap {K : Type*} [MetricSpace K] [CompactSpace K] :
    Continuous (fun fg : C(K, K) × C(K, K) ↦ fg.1.comp fg.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, g⟩ ε hε
  obtain ⟨δ, hδ, huc⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous f.continuous) (ε / 2) (half_pos hε)
  refine ⟨min (ε / 2) δ, lt_min (half_pos hε) hδ, ?_⟩
  rintro ⟨f', g'⟩ hdist
  have hf' : dist f' f < ε / 2 :=
    lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hdist (min_le_left _ _))
  have hg' : dist g' g < δ :=
    lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hdist (min_le_right _ _))
  rw [ContinuousMap.dist_lt_iff hε]
  intro z
  calc dist (f' (g' z)) (f (g z))
      ≤ dist (f' (g' z)) (f (g' z)) + dist (f (g' z)) (f (g z)) := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add
        (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (g' z)) hf')
        (huc (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist z) hg'))
    _ = ε := add_halves ε

/-- Continuous evaluation `C(K, K) × K → K` on a compact metric space. -/
theorem continuous_eval_compact {K : Type*} [MetricSpace K] [CompactSpace K] :
    Continuous (fun p : C(K, K) × K ↦ p.1 p.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, x⟩ ε hε
  obtain ⟨δ, hδ, hcont⟩ :=
    Metric.continuousAt_iff.1 f.continuous.continuousAt (ε / 2) (half_pos hε)
  refine ⟨min (ε / 2) δ, lt_min (half_pos hε) hδ, ?_⟩
  rintro ⟨g, y⟩ hdist
  have hgf : dist g f < ε / 2 :=
    lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hdist (min_le_left _ _))
  have hyx : dist y x < δ :=
    lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hdist (min_le_right _ _))
  calc dist (g y) (f x) ≤ dist (g y) (f y) + dist (f y) (f x) := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add
        (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist y) hgf) (hcont hyx)
    _ = ε := add_halves ε

/-- The set of pairs `(f, g)` of mutually inverse continuous self-maps of `K`. -/
def homeoPairs (K : Type*) [TopologicalSpace K] : Set (C(K, K) × C(K, K)) :=
  { fg | fg.1.comp fg.2 = ContinuousMap.id K ∧ fg.2.comp fg.1 = ContinuousMap.id K }

/-- The homeomorphisms of `K`, represented as pairs inside `C(K, K) × C(K, K)`. -/
abbrev HomeoPairs (K : Type*) [TopologicalSpace K] : Type _ :=
  ↥(homeoPairs K)

/-- The pairs of mutually inverse self-maps form a closed subset of `C(K, K) × C(K, K)`. -/
theorem isClosed_homeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    IsClosed (homeoPairs K) := by
  have h1 : IsClosed { fg : C(K, K) × C(K, K) | fg.1.comp fg.2 = ContinuousMap.id K } :=
    isClosed_singleton.preimage continuous_comp_continuousMap
  have h2 : IsClosed { fg : C(K, K) × C(K, K) | fg.2.comp fg.1 = ContinuousMap.id K } :=
    isClosed_singleton.preimage (continuous_comp_continuousMap.comp continuous_swap)
  exact h1.inter h2

/-- Pairs of mutually inverse maps form a group under composition. -/
instance instGroupHomeoPairs {K : Type*} [TopologicalSpace K] : Group (HomeoPairs K) where
  one := ⟨(ContinuousMap.id K, ContinuousMap.id K), by simp [homeoPairs]⟩
  mul a b := ⟨(a.val.1.comp b.val.1, b.val.2.comp a.val.2), by
    refine ⟨?_, ?_⟩
    · ext z
      change a.val.1 (b.val.1 (b.val.2 (a.val.2 z))) = z
      have hb : b.val.1 (b.val.2 (a.val.2 z)) = a.val.2 z :=
        congrArg (fun f : C(K, K) ↦ f (a.val.2 z)) b.property.1
      rw [hb]
      exact congrArg (fun f : C(K, K) ↦ f z) a.property.1
    · ext z
      change b.val.2 (a.val.2 (a.val.1 (b.val.1 z))) = z
      have ha : a.val.2 (a.val.1 (b.val.1 z)) = b.val.1 z :=
        congrArg (fun f : C(K, K) ↦ f (b.val.1 z)) a.property.2
      rw [ha]
      exact congrArg (fun f : C(K, K) ↦ f z) b.property.2⟩
  inv a := ⟨(a.val.2, a.val.1), ⟨a.property.2, a.property.1⟩⟩
  mul_assoc a b c := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  one_mul a := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  mul_one a := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  inv_mul_cancel a := Subtype.ext (Prod.ext a.property.2 a.property.2)

/-- With the sup metric, composition and inversion of pairs are continuous. -/
instance instIsTopologicalGroupHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    IsTopologicalGroup (HomeoPairs K) where
  continuous_mul := by
    refine Continuous.subtype_mk ?_ _
    refine Continuous.prodMk ?_ ?_
    · exact continuous_comp_continuousMap.comp
        ((continuous_fst.comp continuous_subtypeVal).comp continuous_fst |>.prodMk
          ((continuous_fst.comp continuous_subtypeVal).comp continuous_snd))
    · exact continuous_comp_continuousMap.comp
        ((continuous_snd.comp continuous_subtypeVal).comp continuous_snd |>.prodMk
          ((continuous_snd.comp continuous_subtypeVal).comp continuous_fst))
  continuous_inv := by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_snd.comp continuous_subtypeVal).prodMk
      (continuous_fst.comp continuous_subtypeVal)

/-- The group of pairs is complete, being closed in a complete space. -/
instance instCompleteSpaceHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    CompleteSpace (HomeoPairs K) :=
  isClosed_homeoPairs.completeSpace_coe

/-- The group of pairs is separable, as a subspace of a second-countable space. -/
instance instSeparableSpaceHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    SeparableSpace (HomeoPairs K) :=
  inferInstance

/-- Helper: if a separable topological group `G` acts continuously on `Y` and an orbit `G • y₀`
is not covered by countably many nowhere-dense sets in `Y`, then for every open neighborhood `W`
of `1` in `G`, `y₀ ∈ interior (closure ((fun g ↦ act g y₀) '' W))`. -/
theorem effros_mem_interior_closure {G Y : Type*}
    [TopologicalSpace G] [SeparableSpace G] [Group G] [IsTopologicalGroup G]
    [TopologicalSpace Y] (act : G → Y → Y)
    (hact_cont : Continuous (fun p : G × Y ↦ act p.1 p.2))
    (hact_one : ∀ y, act 1 y = y)
    (hact_mul : ∀ g h y, act (g * h) y = act g (act h y))
    {y₀ : Y}
    (hnonmeager : ¬∃ N : ℕ → Set Y,
      (∀ k, interior (closure (N k)) = ∅) ∧ range (fun g ↦ act g y₀) ⊆ ⋃ k, N k)
    {W : Set G} (hWo : IsOpen W) (hW1 : (1 : G) ∈ W) :
    y₀ ∈ interior (closure ((fun g ↦ act g y₀) '' W)) := by
  let hhomeo : ∀ g : G, Y ≃ₜ Y := fun g ↦
    { toFun := act g
      invFun := act g⁻¹
      left_inv := fun y ↦ by rw [← hact_mul, inv_mul_cancel, hact_one]
      right_inv := fun y ↦ by rw [← hact_mul, mul_inv_cancel, hact_one]
      continuous_toFun := hact_cont.comp (continuous_const.prodMk continuous_id)
      continuous_invFun := hact_cont.comp (continuous_const.prodMk continuous_id) }
  have hmul_cont : Continuous (fun p : G × G ↦ p.1⁻¹ * p.2) :=
    (continuous_inv.comp continuous_fst).mul continuous_snd
  have hpre : (fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' W ∈ 𝓝 ((1 : G), (1 : G)) :=
    (hWo.preimage hmul_cont).mem_nhds (by simpa only [mem_preimage, inv_one, mul_one] using hW1)
  rw [nhds_prod_eq] at hpre
  obtain ⟨V₁, hV₁, V₂, hV₂, hV12⟩ := Filter.mem_prod_iff.1 hpre
  let V : Set G := interior V₁ ∩ interior V₂
  have hVo : IsOpen V := isOpen_interior.inter isOpen_interior
  have hV1 : (1 : G) ∈ V := ⟨mem_interior_iff_mem_nhds.2 hV₁, mem_interior_iff_mem_nhds.2 hV₂⟩
  have hVV : ∀ a ∈ V, ∀ b ∈ V, a⁻¹ * b ∈ W := fun a ha b hb ↦
    hV12 (show (a, b) ∈ V₁ ×ˢ V₂ from ⟨interior_subset ha.1, interior_subset hb.2⟩)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense G
  have hDne : D.Nonempty := hDd.nonempty_iff.2 ⟨1⟩
  obtain ⟨d, hd_range⟩ := hDc.exists_eq_range hDne
  have hGcov : (⋃ k : ℕ, (fun h ↦ d k * h) '' V) = univ := by
    ext g
    simp only [mem_iUnion, mem_image, mem_univ, iff_true]
    have hopen : IsOpen ((fun x ↦ x⁻¹ * g) ⁻¹' V) :=
      hVo.preimage (continuous_inv.mul continuous_const)
    have hgmem : g ∈ (fun x ↦ x⁻¹ * g) ⁻¹' V := by simpa only [mem_preimage,
        inv_mul_cancel] using hV1
    obtain ⟨x, hxV, hxD⟩ := hDd.inter_open_nonempty _ hopen ⟨g, hgmem⟩
    rw [hd_range] at hxD
    obtain ⟨k, rfl⟩ := hxD
    exact ⟨k, (d k)⁻¹ * g, hxV, by simp only [mul_inv_cancel_left]⟩
  have hOcov : range (fun g ↦ act g y₀) ⊆
      ⋃ k : ℕ, (hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V) := by
    rintro _ ⟨g, rfl⟩
    obtain ⟨k, v, hv, rfl⟩ := mem_iUnion.1 (hGcov ▸ (mem_univ g))
    exact mem_iUnion.2 ⟨k, act v y₀, ⟨v, hv, rfl⟩, (hact_mul (d k) v y₀).symm⟩
  have hex : ∃ k : ℕ,
      (interior (closure ((hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V)))).Nonempty := by
    by_contra hnone
    push Not at hnone
    exact hnonmeager ⟨fun k ↦ (hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V), hnone, hOcov⟩
  obtain ⟨k, z, hz⟩ := hex
  have hneV : (interior (closure ((fun h ↦ act h y₀) '' V))).Nonempty := by
    rw [← (hhomeo (d k)).image_closure, ← (hhomeo (d k)).image_interior] at hz
    obtain ⟨w, hw, _⟩ := hz
    exact ⟨w, hw⟩
  obtain ⟨u, hu⟩ := hneV
  obtain ⟨w, hwint, ⟨v₀, hv₀, rfl⟩⟩ :=
    mem_closure_iff.1 (interior_subset hu) _ isOpen_interior hu
  have hy₀_mem : y₀ ∈ (hhomeo v₀⁻¹) '' interior (closure ((fun h ↦ act h y₀) '' V)) :=
    ⟨act v₀ y₀, hwint, by
      change act v₀⁻¹ (act v₀ y₀) = y₀
      rw [← hact_mul, inv_mul_cancel, hact_one]⟩
  rw [(hhomeo v₀⁻¹).image_interior, (hhomeo v₀⁻¹).image_closure] at hy₀_mem
  refine interior_mono (closure_mono ?_) hy₀_mem
  rintro _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
  exact ⟨v₀⁻¹ * v, hVV v₀ hv₀ v hv, hact_mul v₀⁻¹ v y₀⟩

/-- Back-and-forth Effros open mapping theorem for a transitive continuous action of a complete
separable metric group on a Baire metric space. -/
theorem effros_nhds_of_transitive {G Z : Type*}
    [MetricSpace G] [CompleteSpace G] [SeparableSpace G] [Group G] [IsTopologicalGroup G]
    [MetricSpace Z] [BaireSpace Z]
    (act : G → Z → Z)
    (hact_cont : Continuous (fun p : G × Z ↦ act p.1 p.2))
    (hact_one : ∀ z, act 1 z = z)
    (hact_mul : ∀ g h z, act (g * h) z = act g (act h z))
    (htrans : ∀ z w : Z, ∃ g : G, act g z = w)
    (z₀ : Z) {U : Set G} (hUo : IsOpen U) (hU1 : (1 : G) ∈ U) :
    (fun g ↦ act g z₀) '' U ∈ 𝓝 z₀ := by
  have hclaim : ∀ (z : Z) {W : Set G}, IsOpen W → (1 : G) ∈ W →
      z ∈ interior (closure ((fun g ↦ act g z) '' W)) := fun z W hWo hW1 ↦ by
    refine effros_mem_interior_closure act hact_cont hact_one hact_mul ?_ hWo hW1
    rintro ⟨N, hNnd, hNcov⟩
    have hrange : range (fun g ↦ act g z) = univ :=
      eq_univ_iff_forall.2 fun w ↦ htrans z w
    rw [hrange] at hNcov
    have hdense : Dense (⋂ k : ℕ, (closure (N k))ᶜ) :=
      dense_iInter_of_isOpen (fun _ ↦ isClosed_closure.isOpen_compl) fun k ↦ by
        rw [← interior_eq_empty_iff_dense_compl]; exact hNnd k
    obtain ⟨w, hw⟩ := hdense.nonempty_iff.2 ⟨z⟩
    obtain ⟨k, hwk⟩ := mem_iUnion.1 (hNcov (mem_univ w))
    exact (mem_iInter.1 hw k) (subset_closure hwk)
  -- Pick `r > 0` such that `dist q 1 < r` and `dist p 1 < r` imply `q⁻¹ * p ∈ U`.
  have hqp_cont : Continuous (fun pq : G × G ↦ pq.1⁻¹ * pq.2) :=
    (continuous_inv.comp continuous_fst).mul continuous_snd
  obtain ⟨r, hrpos, hrU⟩ := Metric.isOpen_iff.1 (hUo.preimage hqp_cont) ((1 : G), (1 : G))
    (by simpa only [mem_preimage, inv_one, mul_one] using hU1)
  have hnbhd : ∀ (g : G) (ε : ℝ), 0 < ε →
      ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ h ∈ W, dist (h * g) g < ε := by
    intro g ε hε
    have hcont : Continuous (fun h : G ↦ h * g) := continuous_id.mul continuous_const
    let W : Set G := (fun h : G ↦ h * g) ⁻¹' Metric.ball g ε
    exact ⟨W, Metric.isOpen_ball.preimage hcont, by simp [W, hε], fun h hh ↦ hh⟩
  let W₀ : Set G := Metric.ball (1 : G) (r / 4)
  have hW₀o : IsOpen W₀ := Metric.isOpen_ball
  have hW₀1 : (1 : G) ∈ W₀ := Metric.mem_ball_self (by linarith)
  let N : Set Z := interior (closure ((fun g ↦ act g z₀) '' W₀))
  have hNnhds : N ∈ 𝓝 z₀ := isOpen_interior.mem_nhds (hclaim z₀ hW₀o hW₀1)
  refine Filter.mem_of_superset hNnhds fun y hyN ↦ ?_
  -- Back-and-forth inductive state at stage `n`.
  let State (n : ℕ) : Type _ :=
    { tup : G × G × Set G //
      IsOpen tup.2.2 ∧ (1 : G) ∈ tup.2.2 ∧
      (∀ h ∈ tup.2.2, dist (h * tup.1) tup.1 < (r / 4) * (1 / 2 : ℝ) ^ n) ∧
      act tup.2.1 y ∈ interior (closure ((fun h ↦ act h (act tup.1 z₀)) '' tup.2.2)) }
  have hstep : ∀ n (s : State n), ∃ t : State (n + 1),
      dist t.val.1 s.val.1 < (r / 4) * (1 / 2 : ℝ) ^ n ∧
      dist t.val.2.1 s.val.2.1 < (r / 4) * (1 / 2 : ℝ) ^ n ∧
      dist (act t.val.2.1 y) (act t.val.1 z₀) < (1 / 2 : ℝ) ^ (n + 1) := by
    intro n ⟨⟨p, q, W⟩, hWo, hW1, hWdist, hqmem⟩
    have hεn : (0 : ℝ) < (r / 4) * (1 / 2 : ℝ) ^ n := by positivity
    have hεn1 : (0 : ℝ) < (r / 4) * (1 / 2 : ℝ) ^ (n + 1) := by positivity
    obtain ⟨W', hW'o, hW'1, hW'dist⟩ := hnbhd q ((r / 4) * (1 / 2 : ℝ) ^ n) hεn
    let M : Set Z := interior (closure ((fun h ↦ act h (act q y)) '' W'))
    have hqM : act q y ∈ M := hclaim (act q y) hW'o hW'1
    let O : Set Z := M ∩ interior (closure ((fun h ↦ act h (act p z₀)) '' W))
    have hOo : IsOpen O := isOpen_interior.inter isOpen_interior
    have hqO : act q y ∈ O := ⟨hqM, hqmem⟩
    obtain ⟨_, hmemO, ⟨a, haW, rfl⟩⟩ :=
      mem_closure_iff.1 (interior_subset hqmem) O hOo hqO
    let p' : G := a * p
    have hp'_act : act p' z₀ = act a (act p z₀) := hact_mul a p z₀
    have hp'_M : act p' z₀ ∈ M := hp'_act.symm ▸ hmemO.1
    obtain ⟨W₁, hW₁o, hW₁1, hW₁dist⟩ := hnbhd p' ((r / 4) * (1 / 2 : ℝ) ^ (n + 1)) hεn1
    let M' : Set Z := interior (closure ((fun h ↦ act h (act p' z₀)) '' W₁))
    have hp'_M' : act p' z₀ ∈ M' := hclaim (act p' z₀) hW₁o hW₁1
    let O' : Set Z := M' ∩ M ∩ Metric.ball (act p' z₀) ((1 / 2 : ℝ) ^ (n + 1))
    have hO'o : IsOpen O' := (isOpen_interior.inter isOpen_interior).inter Metric.isOpen_ball
    have hp'_O' : act p' z₀ ∈ O' := ⟨⟨hp'_M', hp'_M⟩, Metric.mem_ball_self (by positivity)⟩
    obtain ⟨_, hmemO', ⟨b, hbW', rfl⟩⟩ :=
      mem_closure_iff.1 (interior_subset hp'_M) O' hO'o hp'_O'
    let q' : G := b * q
    have hq'_act : act q' y = act b (act q y) := hact_mul b q y
    refine ⟨⟨(p', q', W₁), hW₁o, hW₁1, hW₁dist, hq'_act.symm ▸ hmemO'.1.1⟩,
      hWdist a haW, hW'dist b hbW', ?_⟩
    simpa only [hq'_act, one_div, inv_pow, mem_ball] using hmemO'.2
  let hs0 : State 0 := ⟨(1, 1, W₀), hW₀o, hW₀1, fun h hh ↦ by
    simpa [W₀, Metric.mem_ball] using hh, by simpa [hact_one] using hyN⟩
  let seq : ∀ n : ℕ, State n := Nat.rec hs0 fun n prev ↦ (hstep n prev).choose
  have hseq_p : ∀ n, dist (seq (n + 1)).val.1 (seq n).val.1 < (r / 4) * (1 / 2 : ℝ) ^ n :=
    fun n ↦ (hstep n (seq n)).choose_spec.1
  have hseq_q : ∀ n,
      dist (seq (n + 1)).val.2.1 (seq n).val.2.1 < (r / 4) * (1 / 2 : ℝ) ^ n :=
    fun n ↦ (hstep n (seq n)).choose_spec.2.1
  have hseq_close : ∀ n,
      dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀) <
        (1 / 2 : ℝ) ^ (n + 1) :=
    fun n ↦ (hstep n (seq n)).choose_spec.2.2
  have hp_cauchy : CauchySeq (fun n ↦ (seq n).val.1) :=
    cauchySeq_of_le_geometric (1 / 2) (r / 4) (by norm_num) fun n ↦ by
      rw [dist_comm]; exact le_of_lt (hseq_p n)
  have hq_cauchy : CauchySeq (fun n ↦ (seq n).val.2.1) :=
    cauchySeq_of_le_geometric (1 / 2) (r / 4) (by norm_num) fun n ↦ by
      rw [dist_comm]; exact le_of_lt (hseq_q n)
  obtain ⟨p, hp_lim⟩ := cauchySeq_tendsto_of_complete hp_cauchy
  obtain ⟨q, hq_lim⟩ := cauchySeq_tendsto_of_complete hq_cauchy
  have hp_dist : dist p 1 < r := by
    have hle : dist (seq 0).val.1 p ≤ (r / 4) / (1 - 1 / 2) :=
      dist_le_of_le_geometric_of_tendsto₀ (1 / 2) (r / 4) (by norm_num)
        (fun n ↦ by rw [dist_comm]; exact le_of_lt (hseq_p n)) hp_lim
    have h0 : (seq 0).val.1 = 1 := rfl
    rw [h0, dist_comm] at hle
    have hr2 : (r / 4) / (1 - 1 / 2 : ℝ) = r / 2 := by ring
    linarith
  have hq_dist : dist q 1 < r := by
    have hle : dist (seq 0).val.2.1 q ≤ (r / 4) / (1 - 1 / 2) :=
      dist_le_of_le_geometric_of_tendsto₀ (1 / 2) (r / 4) (by norm_num)
        (fun n ↦ by rw [dist_comm]; exact le_of_lt (hseq_q n)) hq_lim
    have h0 : (seq 0).val.2.1 = 1 := rfl
    rw [h0, dist_comm] at hle
    have hr2 : (r / 4) / (1 - 1 / 2 : ℝ) = r / 2 := by ring
    linarith
  have hqp_mem : q⁻¹ * p ∈ U := hrU (show (q, p) ∈ Metric.ball ((1 : G), (1 : G)) r by
    rw [Metric.mem_ball, Prod.dist_eq]
    exact max_lt hq_dist hp_dist)
  have hp_act : Tendsto (fun n ↦ act (seq (n + 1)).val.1 z₀) atTop (𝓝 (act p z₀)) :=
    (hact_cont.comp (continuous_id.prodMk continuous_const)).continuousAt.tendsto.comp
      (hp_lim.comp (tendsto_add_atTop_nat 1))
  have hq_act : Tendsto (fun n ↦ act (seq (n + 1)).val.2.1 y) atTop (𝓝 (act q y)) :=
    (hact_cont.comp (continuous_id.prodMk continuous_const)).continuousAt.tendsto.comp
      (hq_lim.comp (tendsto_add_atTop_nat 1))
  have hdist_lim : Tendsto
      (fun n ↦ dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀))
      atTop (𝓝 (dist (act q y) (act p z₀))) := hq_act.dist hp_act
  have hdist_zero : Tendsto
      (fun n ↦ dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀))
      atTop (𝓝 0) :=
    squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ le_of_lt (hseq_close n))
      ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
        (tendsto_add_atTop_nat 1))
  have heq : act q y = act p z₀ := dist_eq_zero.1 (tendsto_nhds_unique hdist_lim hdist_zero)
  refine ⟨q⁻¹ * p, hqp_mem, ?_⟩
  change act (q⁻¹ * p) z₀ = y
  rw [hact_mul, ← heq, ← hact_mul, inv_mul_cancel, hact_one]

section Pointwise

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- The homeomorphism of `X` represented by a pair in `homeoPairs X`. -/
def HomeoPairs.toHomeomorph (g : HomeoPairs X) : X ≃ₜ X where
  toFun := g.val.1
  invFun := g.val.2
  left_inv z := congrArg (fun f : C(X, X) ↦ f z) g.property.2
  right_inv z := congrArg (fun f : C(X, X) ↦ f z) g.property.1
  continuous_toFun := g.val.1.continuous
  continuous_invFun := g.val.2.continuous

/-- A homeomorphism of `X` as a pair in `homeoPairs X`. -/
def HomeoPairs.ofHomeomorph (h : X ≃ₜ X) : HomeoPairs X :=
  ⟨(⟨h, h.continuous⟩, ⟨h.symm, h.symm.continuous⟩), by
    refine ⟨?_, ?_⟩ <;> ext z <;> simp⟩

/-- The evaluation action of `homeoPairs X` on `X` is jointly continuous. -/
theorem continuous_homeoPairs_act :
    Continuous (fun p : HomeoPairs X × X ↦ p.1.val.1 p.2) :=
  continuous_eval_compact.comp
    (((continuous_fst.comp continuous_subtypeVal).comp continuous_fst).prodMk continuous_snd)

/-- **Effros theorem** (pointwise form) for a compact metric space with a transitive
homeomorphism group: homeomorphisms close to the identity move a given point `a` onto every point
of some neighbourhood of `a`. -/
theorem effros_pointwise
    (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) (a : X) {η : ℝ} (hη : 0 < η) :
    ∃ δ > 0, ∀ b, dist b a < δ → ∃ h : X ≃ₜ X, h a = b ∧ ∀ z, dist (h z) z < η := by
  have hnhds := effros_nhds_of_transitive (G := HomeoPairs X) (Z := X)
    (fun g z ↦ g.val.1 z) continuous_homeoPairs_act (fun _ ↦ rfl) (fun _ _ _ ↦ rfl)
    (fun z w ↦ by
      obtain ⟨h, hh⟩ := hX z w
      exact ⟨HomeoPairs.ofHomeomorph h, hh⟩)
    a (U := Metric.ball 1 η) Metric.isOpen_ball (Metric.mem_ball_self hη)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  refine ⟨δ, hδ, fun b hb ↦ ?_⟩
  obtain ⟨g, hg, hgb⟩ := hball (Metric.mem_ball.2 hb)
  refine ⟨g.toHomeomorph, hgb, fun z ↦ ?_⟩
  have h1 : dist g.val.1 (ContinuousMap.id X) < η := by
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq] at hg
    exact lt_of_le_of_lt (le_max_left _ _) hg
  exact lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := g.val.1)
    (g := ContinuousMap.id X) z) h1

end Pointwise

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.EventualBounds
section _Consolidated_004

/-!
# Eventual bounds and the bounding and dominating numbers

The bounding and dominating numbers are minima over actual families of
functions on the naturals. Countable families have a diagonal eventual
bound. The minima are attained, and their small-family interfaces do not
assume any cardinal-characteristic equality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.CardinalCharacteristics

/-- A family of natural-valued functions has a common eventual upper bound. -/
def IsEventuallyBounded (F : Set (ℕ → ℕ)) : Prop :=
  ∃ g : ℕ → ℕ, ∀ f ∈ F, f ≤ᶠ[atTop] g

/-- A family is unbounded in the eventual domination order. -/
def IsUnbounded (F : Set (ℕ → ℕ)) : Prop := ¬IsEventuallyBounded F

/-- Every natural-valued function is eventually dominated by a family member. -/
def IsDominating (F : Set (ℕ → ℕ)) : Prop :=
  ∀ g : ℕ → ℕ, ∃ f ∈ F, g ≤ᶠ[atTop] f

/-- Eventual boundedness passes to subfamilies. -/
theorem IsEventuallyBounded.mono {F G : Set (ℕ → ℕ)} (hG : IsEventuallyBounded G)
    (hFG : F ⊆ G) : IsEventuallyBounded F := by
  obtain ⟨g, hg⟩ := hG
  exact ⟨g, fun f hf ↦ hg f (hFG hf)⟩

/-- A diagonal maximum eventually bounds each row of a sequence. -/
theorem exists_bound_sequence (f : ℕ → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ i, f i ≤ᶠ[atTop] g := by
  classical
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup (fun i ↦ f i n), ?_⟩
  intro i
  filter_upwards [eventually_ge_atTop i] with n hn
  exact Finset.le_sup (f := fun j ↦ f j n) (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))

/-- Every countable family is eventually bounded. -/
theorem isEventuallyBounded_of_countable {F : Set (ℕ → ℕ)} (hF : F.Countable) :
    IsEventuallyBounded F := by
  classical
  by_cases hne : F.Nonempty
  · let : Countable F := hF.to_subtype
    let : Nonempty F := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat F
    obtain ⟨g, hg⟩ := exists_bound_sequence (fun n ↦ (e n).val)
    refine ⟨g, ?_⟩
    intro f hf
    obtain ⟨n, hn⟩ := he ⟨f, hf⟩
    simpa only [hn] using hg n
  · refine ⟨fun _ ↦ 0, ?_⟩
    intro f hf
    exact (hne ⟨f, hf⟩).elim

/-- No function eventually dominates every function. -/
theorem isUnbounded_univ : IsUnbounded (univ : Set (ℕ → ℕ)) := by
  rintro ⟨g, hg⟩
  have h := hg (fun n ↦ g n + 1) (mem_univ _)
  obtain ⟨n, hn⟩ := h.exists
  exact Nat.not_succ_le_self _ hn

/-- The entire function space is dominating. -/
theorem isDominating_univ : IsDominating (univ : Set (ℕ → ℕ)) :=
  fun g ↦ ⟨g, mem_univ _, Eventually.of_forall (fun _ ↦ le_rfl)⟩

/-- Every dominating family is unbounded. -/
theorem IsDominating.isUnbounded {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    IsUnbounded F := by
  rintro ⟨g, hg⟩
  obtain ⟨f, hf, hgf⟩ := hF (fun n ↦ g n + 1)
  have hbad : ∀ᶠ n in atTop, g n + 1 ≤ g n := hgf.trans (hg f hf)
  obtain ⟨n, hn⟩ := hbad.exists
  exact Nat.not_succ_le_self _ hn

/-- The bounding number is the least cardinality of an unbounded family. -/
def boundingNumber : Cardinal := sInf {κ | ∃ F : Set (ℕ → ℕ), IsUnbounded F ∧ #F = κ}

/-- The dominating number is the least cardinality of a dominating family. -/
def dominatingNumber : Cardinal := sInf {κ | ∃ F : Set (ℕ → ℕ), IsDominating F ∧ #F = κ}

/-- The minimum defining the bounding number is attained. -/
theorem exists_unbounded_cardinal_eq :
    ∃ F : Set (ℕ → ℕ), IsUnbounded F ∧ #F = boundingNumber :=
  by
    change boundingNumber ∈ {κ | ∃ F : Set (ℕ → ℕ), IsUnbounded F ∧ #F = κ}
    exact csInf_mem ⟨_, univ, isUnbounded_univ, rfl⟩

/-- The minimum defining the dominating number is attained. -/
theorem exists_dominating_cardinal_eq :
    ∃ F : Set (ℕ → ℕ), IsDominating F ∧ #F = dominatingNumber :=
  by
    change dominatingNumber ∈ {κ | ∃ F : Set (ℕ → ℕ), IsDominating F ∧ #F = κ}
    exact csInf_mem ⟨_, univ, isDominating_univ, rfl⟩

/-- Every unbounded family has at least the bounding number of members. -/
theorem IsUnbounded.boundingNumber_le {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    boundingNumber ≤ #F := csInf_le' ⟨F, hF, rfl⟩

/-- Every dominating family has at least the dominating number of members. -/
theorem IsDominating.dominatingNumber_le {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    dominatingNumber ≤ #F := csInf_le' ⟨F, hF, rfl⟩

/-- Every family of size less than the bounding number has an eventual bound. -/
theorem isEventuallyBounded_of_cardinal_lt {F : Set (ℕ → ℕ)} (hF : #F < boundingNumber) :
    IsEventuallyBounded F := by
  by_contra h
  exact hF.not_ge (IsUnbounded.boundingNumber_le h)

/-- A family smaller than the dominating number misses an eventual domination target. -/
theorem exists_not_dominated_of_cardinal_lt {F : Set (ℕ → ℕ)}
    (hF : #F < dominatingNumber) : ∃ g : ℕ → ℕ, ∀ f ∈ F, ¬g ≤ᶠ[atTop] f := by
  by_contra! h
  exact hF.not_ge (IsDominating.dominatingNumber_le h)

/-- The bounding number is uncountable. -/
theorem aleph0_lt_boundingNumber : ℵ₀ < boundingNumber := by
  obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
  rw [← hc]
  by_contra! h
  exact hF (isEventuallyBounded_of_countable (le_aleph0_iff_set_countable.mp h))

/-- The bounding number is at least aleph one. -/
theorem aleph_one_le_boundingNumber : aleph 1 ≤ boundingNumber := by
  rw [← succ_aleph0]
  exact Order.succ_le_of_lt aleph0_lt_boundingNumber

/-- The bounding number does not exceed the dominating number. -/
theorem boundingNumber_le_dominatingNumber : boundingNumber ≤ dominatingNumber := by
  obtain ⟨F, hF, hc⟩ := exists_dominating_cardinal_eq
  exact hc ▸ hF.isUnbounded.boundingNumber_le

/-- The dominating number does not exceed the continuum. -/
theorem dominatingNumber_le_continuum : dominatingNumber ≤ continuum := by
  have h := isDominating_univ.dominatingNumber_le
  simpa only [ge_iff_le, mk_univ, mk_pi, mk_eq_aleph0, prod_const, lift_eq_id, id_eq,
      aleph0_power_aleph0] using h

/-- The bounding number does not exceed the continuum. -/
theorem boundingNumber_le_continuum : boundingNumber ≤ continuum :=
  boundingNumber_le_dominatingNumber.trans dominatingNumber_le_continuum

/-- CH identifies both eventual-domination cardinals with the continuum. -/
theorem bounding_dominating_eq_of_ch (hCH : continuum.{0} = aleph 1) :
    boundingNumber = continuum ∧ dominatingNumber = continuum := by
  have hb : continuum ≤ boundingNumber := by
    rw [hCH]
    exact aleph_one_le_boundingNumber
  exact ⟨boundingNumber_le_continuum.antisymm hb,
    dominatingNumber_le_continuum.antisymm (hb.trans boundingNumber_le_dominatingNumber)⟩

end TopologyByExample.CardinalCharacteristics

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.InfiniteClosedDiscrete
section _Consolidated_005

/-!
# Infinite closed discrete sets in non-compact σ-compact spaces

A non-compact σ-compact weakly locally compact `T₁` space has an infinite set all of
whose subsets are closed (`TopologyByExample.CofiniteTrace.exists_infinite_discrete`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CofiniteTrace

variable {D : Type} [TopologicalSpace D]

/-- A non-compact σ-compact locally compact `T₁` space has an infinite set all of whose
subsets are closed. -/
theorem exists_infinite_discrete [T1Space D] [WeaklyLocallyCompactSpace D] [SigmaCompactSpace D]
    (hnc : ¬CompactSpace D) : ∃ A : Set D, A.Infinite ∧ ∀ S ⊆ A, IsClosed S := by
  let K := CompactExhaustion.choice D
  have hK : ∀ n, ∃ x, x ∉ K n := fun n ↦ by
    by_contra hall
    push Not at hall
    exact hnc ⟨by
      have : K n = univ := eq_univ_of_forall hall
      exact this ▸ K.isCompact n⟩
  choose x hx using hK
  refine ⟨range x, fun hfin ↦ ?_, fun S hS ↦ ?_⟩
  · obtain ⟨m, hm⟩ := K.exists_superset_of_isCompact hfin.isCompact
    exact hx m (hm (mem_range_self m))
  · refine isClosed_of_closure_subset fun p hp ↦ ?_
    obtain ⟨m, hm⟩ := K.exists_mem_nhds p
    have hfin : (S ∩ K m).Finite := by
      refine ((finite_Iio m).image x).subset fun y hy ↦ ?_
      obtain ⟨n, rfl⟩ := hS hy.1
      refine ⟨n, ?_, rfl⟩
      by_contra hn
      exact hx n (K.subset (not_lt.1 hn) hy.2)
    have hp' : p ∈ closure (S ∩ K m) := mem_closure_iff_nhds.2 fun t ht ↦ by
      obtain ⟨y, ⟨hyt, hyK⟩, hyS⟩ := mem_closure_iff_nhds.1 hp _ (inter_mem ht hm)
      exact ⟨y, hyt, hyS, hyK⟩
    rw [hfin.isClosed.closure_eq] at hp'
    exact hp'.1

end TopologyByExample.CofiniteTrace

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.Morita.HurewiczBasic
section _Consolidated_006

/-!
# σ-locally compact sets and the locally compact region of a metric space

A topological space is *σ-locally compact* if it is covered by countably many closed subsets each
of which is locally compact in the subspace topology
(`TopologyByExample.Morita.IsSigmaLocallyCompact`).
We work mostly with a set-level version: `IsLCSet F` says that `F` is closed and every point of
`F` has a neighbourhood `U` with `F ∩ U` contained in a compact set, and `SigmaLC S` says that
`S` is a countable union of such sets. In a Hausdorff space `IsLCSet F` is the same as `F` being
closed and locally compact as a subspace (`isLCSet_iff`), so `IsSigmaLocallyCompact X` is
`SigmaLC univ` (`isSigmaLocallyCompact_iff`).

## Main statements

* `SigmaLC.iUnion`, `SigmaLC.inter_isClosed`, `SigmaLC.inter_isOpen`: countable unions,
  intersections with closed sets, and (in metric spaces) intersections with open sets of
  σ-locally compact sets are σ-locally compact.
* `LocallyFinite.isLCSet_iUnion`: a locally finite union of closed locally compact sets is closed
  and locally compact.
* `sigmaLC_lcRegion`: in a metric space `X`, the open set `lcRegion X` of points having a
  σ-locally compact closed ball around them is itself σ-locally compact.
* `not_isCompact_inter_closedBall`: hence the complement `K` of `lcRegion X` is nowhere locally
  compact: `K ∩ closedBall x r` is not compact for `x ∈ K` and `r > 0`.

The proof of `sigmaLC_lcRegion` is our own reconstruction of the standard argument. The open
subspace `lcRegion X` is metrizable, hence paracompact; a locally finite open refinement `v` of
the cover by half-balls gives closures `closure (v y)`, each a closed subset of a σ-locally
compact ball, hence a countable union of sets `G y n`. For fixed `n` and `m` the family
`G y n ∩ innerPart W m`, where `innerPart W m` is the closed set of points at distance at least
`1 / (m + 1)` from the complement of `W`, is locally finite in the whole space, so its union is
closed and locally compact.

No source for this argument was read; the theorem is in the spirit of Hurewicz's classical
theorem that a Polish space which is not `σ`-compact contains a closed copy of the irrationals.
This file is part of the infrastructure for Morita's implication M(b) ⇒ M(c)
(`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`), which yields M(c) (catalogue
problem TBE-OP-0066) from the proof of M(b) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.Morita

/-- A topological space is σ-locally compact if it is covered by countably many closed subsets,
each locally compact in the subspace topology. -/
def IsSigmaLocallyCompact (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = Set.univ

section Topological

variable {X : Type*} [TopologicalSpace X]

/-- `F` is closed and each point of `F` has a neighbourhood `U` such that `F ∩ U` lies in a
compact set. -/
def IsLCSet (F : Set X) : Prop :=
  IsClosed F ∧ ∀ x ∈ F, ∃ U ∈ 𝓝 x, ∃ K, IsCompact K ∧ F ∩ U ⊆ K

/-- `S` is a countable union of closed locally compact sets. -/
def SigmaLC (S : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsLCSet (F n)) ∧ ⋃ n, F n = S

/-- Every point (not only points of `F`) has a neighbourhood `U` such that `F ∩ U` lies in a
compact set. -/
theorem IsLCSet.exists_nhds {F : Set X} (hF : IsLCSet F) (x : X) :
    ∃ U ∈ 𝓝 x, ∃ K, IsCompact K ∧ F ∩ U ⊆ K := by
  by_cases hx : x ∈ F
  · exact hF.2 x hx
  · exact ⟨Fᶜ, hF.1.isOpen_compl.mem_nhds hx, ∅, isCompact_empty, by simp⟩

/-- The empty set is closed and locally compact. -/
theorem isLCSet_empty : IsLCSet (∅ : Set X) := ⟨isClosed_empty, by simp⟩

/-- The intersection of a closed locally compact set with a closed set is closed and locally
compact. -/
theorem IsLCSet.inter_isClosed {F C : Set X} (hF : IsLCSet F) (hC : IsClosed C) :
    IsLCSet (F ∩ C) := by
  refine ⟨hF.1.inter hC, fun x hx => ?_⟩
  obtain ⟨U, hU, K, hK, hFK⟩ := hF.2 x hx.1
  exact ⟨U, hU, K, hK, fun y hy => hFK ⟨hy.1.1, hy.2⟩⟩

/-- In a Hausdorff space a compact set is closed and locally compact. -/
theorem IsCompact.isLCSet [T2Space X] {K : Set X} (hK : IsCompact K) : IsLCSet K :=
  ⟨hK.isClosed, fun _ _ => ⟨univ, univ_mem, K, hK, inter_subset_left⟩⟩

/-- In a Hausdorff space, `IsLCSet F` means that `F` is closed and locally compact. -/
theorem isLCSet_iff [T2Space X] {F : Set X} :
    IsLCSet F ↔ IsClosed F ∧ LocallyCompactSpace F := by
  constructor
  · rintro ⟨hc, hl⟩
    refine ⟨hc, ?_⟩
    have : WeaklyLocallyCompactSpace F := ⟨fun y => by
      obtain ⟨U, hU, K, hK, hFK⟩ := hl y y.property
      refine ⟨(↑) ⁻¹' K, ?_, mem_of_superset
        (continuous_subtypeVal.continuousAt.preimage_mem_nhds hU) fun z hz => hFK ⟨z.property, hz⟩⟩
      rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe]
      exact hK.inter_right hc⟩
    infer_instance
  · rintro ⟨hc, hl⟩
    refine ⟨hc, fun x hx => ?_⟩
    obtain ⟨C, hCc, hC⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : F)
    obtain ⟨U, hU, hUC⟩ := (mem_nhds_subtype F ⟨x, hx⟩ C).1 hC
    exact ⟨U, hU, (↑) '' C, hCc.image continuous_subtypeVal,
      fun y hy => ⟨⟨y, hy.1⟩, hUC hy.2, rfl⟩⟩

/-- In a Hausdorff space, σ-local compactness of the space is `SigmaLC univ`. -/
theorem isSigmaLocallyCompact_iff [T2Space X] :
    IsSigmaLocallyCompact X ↔ SigmaLC (univ : Set X) := by
  simp only [IsSigmaLocallyCompact, SigmaLC, isLCSet_iff]

/-- A locally finite union of closed locally compact sets is closed and locally compact. -/
theorem LocallyFinite.isLCSet_iUnion {ι : Type*} {F : ι → Set X} (hf : LocallyFinite F)
    (hF : ∀ i, IsLCSet (F i)) : IsLCSet (⋃ i, F i) := by
  refine ⟨hf.isClosed_iUnion fun i => (hF i).1, fun x _ => ?_⟩
  obtain ⟨N, hN, hS⟩ := hf x
  choose U hU K hK hFK using fun i => (hF i).exists_nhds x
  refine ⟨N ∩ ⋂ i ∈ {i | (F i ∩ N).Nonempty}, U i,
    inter_mem hN ((biInter_mem hS).2 fun i _ => hU i),
    ⋃ i ∈ {i | (F i ∩ N).Nonempty}, K i, hS.isCompact_biUnion fun i _ => hK i, ?_⟩
  rintro y ⟨hy, hyN, hyU⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 hy
  have hi' : i ∈ {i | (F i ∩ N).Nonempty} := ⟨y, hi, hyN⟩
  exact mem_biUnion hi' (hFK i ⟨hi, mem_iInter₂.1 hyU i hi'⟩)

/-- The empty set is σ-locally compact. -/
theorem sigmaLC_empty : SigmaLC (∅ : Set X) :=
  ⟨fun _ => ∅, fun _ => isLCSet_empty, by simp only [iUnion_empty]⟩

/-- A closed locally compact set is σ-locally compact. -/
theorem IsLCSet.sigmaLC {F : Set X} (hF : IsLCSet F) : SigmaLC F :=
  ⟨fun _ => F, fun _ => hF, iUnion_const F⟩

/-- A countable union of σ-locally compact sets is σ-locally compact. -/
theorem SigmaLC.iUnion {ι : Type*} [Countable ι] {S : ι → Set X} (h : ∀ i, SigmaLC (S i)) :
    SigmaLC (⋃ i, S i) := by
  choose F hF hFS using h
  rcases isEmpty_or_nonempty ι with hι | hι
  · simpa only [iUnion_of_empty] using (sigmaLC_empty : SigmaLC (∅ : Set X))
  · obtain ⟨g, hg⟩ := exists_surjective_nat (ι × ℕ)
    refine ⟨fun n => F (g n).1 (g n).2, fun n => hF _ _, ?_⟩
    ext x
    simp only [mem_iUnion, ← hFS]
    constructor
    · rintro ⟨n, hn⟩
      exact ⟨_, _, hn⟩
    · rintro ⟨i, m, hm⟩
      obtain ⟨n, hn⟩ := hg (i, m)
      exact ⟨n, by rw [hn]; exact hm⟩

/-- A union of two σ-locally compact sets is σ-locally compact. -/
theorem SigmaLC.union {S T : Set X} (hS : SigmaLC S) (hT : SigmaLC T) : SigmaLC (S ∪ T) := by
  rw [union_eq_iUnion]
  exact SigmaLC.iUnion fun b => by cases b <;> assumption

/-- The intersection of a σ-locally compact set with a closed set is σ-locally compact. -/
theorem SigmaLC.inter_isClosed {S C : Set X} (h : SigmaLC S) (hC : IsClosed C) :
    SigmaLC (S ∩ C) := by
  obtain ⟨F, hF, rfl⟩ := h
  exact ⟨fun n => F n ∩ C, fun n => (hF n).inter_isClosed hC, by rw [iUnion_inter]⟩

/-- A closed subset of a σ-locally compact set is σ-locally compact. -/
theorem SigmaLC.mono_isClosed {S C : Set X} (h : SigmaLC S) (hC : IsClosed C) (hCS : C ⊆ S) :
    SigmaLC C := by
  simpa only [inter_eq_right.2 hCS] using h.inter_isClosed hC

end Topological

section Metric

variable {X : Type*} [MetricSpace X]

/-- The closed set of points at distance at least `1 / (m + 1)` from the complement of `U`. -/
noncomputable def innerPart (U : Set X) (m : ℕ) : Set X :=
  (thickening (1 / ((m : ℝ) + 1)) Uᶜ)ᶜ

/-- `innerPart U m` is closed. -/
theorem isClosed_innerPart (U : Set X) (m : ℕ) : IsClosed (innerPart U m) :=
  isOpen_thickening.isClosed_compl

/-- `innerPart U m` is contained in `U`. -/
theorem innerPart_subset (U : Set X) (m : ℕ) : innerPart U m ⊆ U := fun x hx => by
  by_contra h
  exact hx (self_subset_thickening Nat.one_div_pos_of_nat _ h)

/-- An open set is the union of its inner parts. -/
theorem iUnion_innerPart {U : Set X} (hU : IsOpen U) : ⋃ m, innerPart U m = U := by
  refine Subset.antisymm (iUnion_subset fun m => innerPart_subset U m) fun x hx => ?_
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU x hx
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine mem_iUnion.2 ⟨m, fun h => ?_⟩
  obtain ⟨z, hz, hxz⟩ := mem_thickening_iff.1 h
  exact hz (hball (by rw [mem_ball, dist_comm]; exact hxz.trans hm))

/-- In a metric space, the intersection of a σ-locally compact set with an open set is
σ-locally compact. -/
theorem SigmaLC.inter_isOpen {S U : Set X} (h : SigmaLC S) (hU : IsOpen U) :
    SigmaLC (S ∩ U) := by
  rw [← iUnion_innerPart hU, inter_iUnion]
  exact SigmaLC.iUnion fun m => h.inter_isClosed (isClosed_innerPart U m)

variable (X) in
/-- The points of `X` around which some closed ball is σ-locally compact. -/
def lcRegion : Set X := {x | ∃ r > 0, SigmaLC (closedBall x r)}

/-- If the closed ball `closedBall x r` is σ-locally compact, the open ball `ball x r` lies in the
locally compact region. -/
theorem ball_subset_lcRegion {x : X} {r : ℝ} (h : SigmaLC (closedBall x r)) :
    ball x r ⊆ lcRegion X := fun y hy =>
  ⟨r - dist y x, sub_pos.2 hy,
    h.mono_isClosed isClosed_closedBall (closedBall_subset_closedBall' (by linarith))⟩

/-- The locally compact region is open. -/
theorem isOpen_lcRegion : IsOpen (lcRegion X) :=
  Metric.isOpen_iff.2 fun _ ⟨r, hr, h⟩ => ⟨r, hr, ball_subset_lcRegion h⟩

/-- The locally compact region of a metric space is σ-locally compact. -/
theorem sigmaLC_lcRegion : SigmaLC (lcRegion X) := by
  set W := lcRegion X with hW
  have hWo : IsOpen W := isOpen_lcRegion
  choose r hr hrW using fun y : W => (y.property : ∃ r > 0, SigmaLC (closedBall (y : X) r))
  choose F hF hFU using fun y : W =>
    (hrW y : ∃ F : ℕ → Set X, (∀ n, IsLCSet (F n)) ∧ ⋃ n, F n = closedBall (y : X) (r y))
  obtain ⟨v, -, hvU, hvlf, hvu⟩ := precise_refinement
    (fun y : W => ((↑) : W → X) ⁻¹' ball (y : X) (r y / 2))
    (fun y => isOpen_ball.preimage continuous_subtypeVal)
    (eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, by simp [hr y]⟩)
  set A : W → Set X := fun y => closure (((↑) : W → X) '' v y) with hA
  have hAball : ∀ y, A y ⊆ closedBall (y : X) (r y / 2) := fun y =>
    (closure_mono ((image_mono (hvu y)).trans (image_preimage_subset _ _))).trans
      closure_ball_subset_closedBall
  have hAF : ∀ y, A y ⊆ ⋃ n, F y n := fun y => by
    rw [hFU y]
    exact (hAball y).trans (closedBall_subset_closedBall (half_le_self (hr y).le))
  have hAlf : ∀ x ∈ W, ∃ O ∈ 𝓝 x, {y | (A y ∩ O).Nonempty}.Finite := by
    intro x hx
    obtain ⟨N, hN, hNf⟩ := hvlf ⟨x, hx⟩
    obtain ⟨u, hu, huN⟩ := (mem_nhds_subtype W ⟨x, hx⟩ N).1 hN
    refine ⟨interior u, interior_mem_nhds.2 hu, hNf.subset ?_⟩
    rintro y hy
    obtain ⟨_, ⟨w, hwv, rfl⟩, hwu⟩ := (closure_inter_open_nonempty_iff isOpen_interior).1 hy
    exact ⟨w, hwv, huN (interior_subset hwu : (w : X) ∈ u)⟩
  have hlf : ∀ n m, LocallyFinite fun y => F y n ∩ A y ∩ innerPart W m := by
    intro n m x
    by_cases hx : x ∈ W
    · obtain ⟨O, hO, hOf⟩ := hAlf x hx
      exact ⟨O, hO, hOf.subset fun y ⟨z, hz, hzO⟩ => ⟨z, hz.1.2, hzO⟩⟩
    · refine ⟨(innerPart W m)ᶜ, (isClosed_innerPart W m).isOpen_compl.mem_nhds
        fun h => hx (innerPart_subset W m h), finite_empty.subset ?_⟩
      rintro y ⟨z, hz, hzc⟩
      exact hzc hz.2
  have hG : ∀ n m, IsLCSet (⋃ y, F y n ∩ A y ∩ innerPart W m) := fun n m =>
    LocallyFinite.isLCSet_iUnion (hlf n m) fun y =>
      ((hF y n).inter_isClosed isClosed_closure).inter_isClosed (isClosed_innerPart W m)
  have hEq : (⋃ p : ℕ × ℕ, ⋃ y, F y p.1 ∩ A y ∩ innerPart W p.2) = W := by
    refine Subset.antisymm (iUnion_subset fun p => iUnion_subset fun y =>
      inter_subset_right.trans (innerPart_subset W p.2)) fun x hx => ?_
    have hxv : (⟨x, hx⟩ : W) ∈ ⋃ y, v y := by rw [hvU]; trivial
    obtain ⟨y, hy⟩ := mem_iUnion.1 hxv
    have hxA : x ∈ A y := subset_closure ⟨_, hy, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hAF y hxA)
    have hxm : x ∈ ⋃ m, innerPart W m := by rw [iUnion_innerPart hWo]; exact hx
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxm
    exact mem_iUnion.2 ⟨(n, m), mem_iUnion.2 ⟨y, ⟨hn, hxA⟩, hm⟩⟩
  rw [← hEq]
  exact SigmaLC.iUnion fun p => (hG p.1 p.2).sigmaLC

/-- The complement of the locally compact region is nowhere locally compact. -/
theorem not_isCompact_inter_closedBall {x : X} (hx : x ∉ lcRegion X) {r : ℝ} (hr : 0 < r) :
    ¬ IsCompact ((lcRegion X)ᶜ ∩ closedBall x r) := by
  intro hK
  apply hx
  refine ⟨r, hr, ?_⟩
  have : closedBall x r = ((lcRegion X)ᶜ ∩ closedBall x r) ∪ (lcRegion X ∩ closedBall x r) := by
    rw [← union_inter_distrib_right, compl_union_self, univ_inter]
  rw [this]
  exact (IsCompact.isLCSet hK).sigmaLC.union (sigmaLC_lcRegion.inter_isClosed isClosed_closedBall)

end Metric

end TopologyByExample.Morita

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.OscillatoryGraphSeries
section _Consolidated_007

/-!
# A uniformly convergent series of rational oscillations

The function studied here is the sum of positive summable multiples of
`sin (1 / (x - q))`, with each rational `q` appearing once. The inverse of
zero is zero, so the selected value of each oscillation at its pole is zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- A fixed enumeration without repetition of the rational numbers. -/
def rational (n : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm n : ℚ)

/-- The weights of the oscillatory summands. -/
def weight (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n / 2

/-- The oscillatory summand with pole at the `n`th rational. -/
def term (n : ℕ) (x : ℝ) : ℝ := weight n * Real.sin (x - rational n)⁻¹

/-- The uniformly convergent sum of the rational oscillations. -/
def oscillation (x : ℝ) : ℝ := ∑' n, term n x

/-- The enumeration of the rational poles is injective. -/
theorem rational_injective : Function.Injective rational := by
  intro m n h
  exact (Denumerable.eqv ℚ).symm.injective (Rat.cast_injective h)

/-- Every rational number occurs among the poles. -/
theorem rational_surjective (q : ℚ) : ∃ n, rational n = q := by
  refine ⟨Denumerable.eqv ℚ q, ?_⟩
  simp only [rational, Equiv.symm_apply_apply]

/-- All weights are strictly positive. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by
  unfold weight
  positivity

/-- The weights are summable. -/
theorem summable_weight : Summable weight := by
  exact (summable_geometric_of_abs_lt_one (r := (1 / 2 : ℝ)) (by norm_num)).div_const 2

/-- The absolute value of a summand is bounded by its weight, uniformly in the argument. -/
theorem norm_term_le (n : ℕ) (x : ℝ) : ‖term n x‖ ≤ weight n := by
  rw [term, norm_mul, Real.norm_eq_abs, abs_of_pos (weight_pos n)]
  exact (mul_le_mul_of_nonneg_left (Real.abs_sin_le_one _) (weight_pos n).le).trans_eq
    (mul_one _)

/-- The oscillatory series converges absolutely at every real number. -/
theorem summable_term (x : ℝ) : Summable (fun n ↦ term n x) :=
  summable_weight.of_norm_bounded fun n ↦ norm_term_le n x

/-- Each individual summand is continuous away from its pole. -/
theorem continuousAt_term {n : ℕ} {x : ℝ} (hx : x ≠ rational n) :
    ContinuousAt (term n) x := by
  exact continuousAt_const.mul (Real.continuous_sin.continuousAt.comp
    ((continuousAt_id.sub continuousAt_const).inv₀ (sub_ne_zero.mpr hx)))

/-- The series is continuous at every point that is not a rational pole. -/
theorem continuousAt_oscillation {x : ℝ} (hx : ∀ n, x ≠ rational n) :
    ContinuousAt oscillation x := by
  have hu := tendstoUniformly_tsum summable_weight norm_term_le
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ℕ ↦ ∑ n ∈ s, term n x)
  · filter_upwards with s
    have ht : ∀ n, ContinuousAt (term n) x := fun n ↦ continuousAt_term (hx n)
    have hc : ContinuousAt (fun y ↦ ∑ n ∈ s, term n y) x := by fun_prop
    exact hc
  · exact (summable_term x).hasSum

/-- The series with one oscillatory summand omitted. -/
def remainder (n : ℕ) (x : ℝ) : ℝ := ∑' k, if k = n then 0 else term k x

/-- Splitting off one summand gives the continuous remainder at its pole. -/
theorem oscillation_eq_term_add_remainder (n : ℕ) (x : ℝ) :
    oscillation x = term n x + remainder n x := by
  exact (summable_term x).tsum_eq_add_tsum_ite n

/-- The remainder is continuous at the omitted pole. -/
theorem continuousAt_remainder (n : ℕ) : ContinuousAt (remainder n) (rational n) := by
  have hb (k : ℕ) (x : ℝ) : ‖if k = n then 0 else term k x‖ ≤ weight k := by
    split_ifs
    · simpa only [norm_zero] using (weight_pos k).le
    · exact norm_term_le k x
  have hu := tendstoUniformly_tsum summable_weight hb
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ℕ ↦ ∑ k ∈ s, if k = n then 0 else term k (rational n))
  · filter_upwards with s
    have ht (k : ℕ) : ContinuousAt (fun x ↦ if k = n then 0 else term k x)
        (rational n) := by
      by_cases hk : k = n
      · simp only [hk, ↓reduceIte]
        exact continuousAt_const
      · simp only [hk, ↓reduceIte]
        exact continuousAt_term (fun h ↦ hk (rational_injective h.symm))
    have hc : ContinuousAt (fun x ↦ ∑ k ∈ s, if k = n then 0 else term k x)
        (rational n) := by fun_prop
    exact hc
  · exact (summable_weight.of_norm_bounded (fun k ↦ hb k (rational n))).hasSum

/-- The value at a pole is the value of the continuous remainder there. -/
theorem oscillation_at_pole (n : ℕ) : oscillation (rational n) = remainder n (rational n) := by
  rw [oscillation_eq_term_add_remainder n]
  simp only [term, sub_self, inv_zero, Real.sin_zero, mul_zero, zero_add]

end TopologyByExample.OscillatoryGraph

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.OscillatoryGraphApproach
section _Consolidated_008

/-!
# Approaching the selected values of the oscillatory graph

The graph approaches each of its points from both horizontal directions.
At every rational pole a second sequence approaches a different vertical
limit, proving discontinuity there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- Positive displacements at which the singular sine vanishes. -/
def zeroStep (k : ℕ) : ℝ := (((k : ℝ) + 1) * Real.pi)⁻¹

/-- The displacements are strictly positive. -/
theorem zeroStep_pos (k : ℕ) : 0 < zeroStep k := by
  unfold zeroStep
  positivity

/-- The vanishing-sine displacements tend to zero. -/
theorem tendsto_zeroStep : Tendsto zeroStep atTop (𝓝 0) := by
  exact tendsto_inv_atTop_zero.comp
    ((tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).atTop_mul_const Real.pi_pos)

/-- The singular summand vanishes on the right approach sequence. -/
theorem term_add_zeroStep (n k : ℕ) : term n (rational n + zeroStep k) = 0 := by
  simp only [term, add_sub_cancel_left, zeroStep, inv_inv]
  have h : (k : ℝ) + 1 = (k + 1 : ℕ) := by norm_cast
  rw [h, Real.sin_nat_mul_pi, mul_zero]

/-- The singular summand also vanishes on the left approach sequence. -/
theorem term_sub_zeroStep (n k : ℕ) : term n (rational n - zeroStep k) = 0 := by
  have he : rational n - zeroStep k - rational n = -zeroStep k := by ring
  rw [term, he, inv_neg, Real.sin_neg]
  simp only [zeroStep, inv_inv]
  have h : (k : ℝ) + 1 = (k + 1 : ℕ) := by norm_cast
  rw [h, Real.sin_nat_mul_pi, neg_zero, mul_zero]

/-- The graph approaches the selected value at a pole from the right. -/
theorem tendsto_oscillation_add_zeroStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n + zeroStep k)) atTop
      (𝓝 (oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n + zeroStep k) atTop (𝓝 (rational n)) := by
    simpa only [add_zero] using tendsto_const_nhds.add tendsto_zeroStep
  have hr := (continuousAt_remainder n).tendsto.comp hx
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_add_zeroStep, zero_add]
    rfl

/-- The graph approaches the selected value at a pole from the left. -/
theorem tendsto_oscillation_sub_zeroStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n - zeroStep k)) atTop
      (𝓝 (oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n - zeroStep k) atTop (𝓝 (rational n)) := by
    simpa only [sub_zero] using tendsto_const_nhds.sub tendsto_zeroStep
  have hr := (continuousAt_remainder n).tendsto.comp hx
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_sub_zeroStep, zero_add]
    rfl

/-- Every graph point is approached from the right by other graph points. -/
theorem right_approach (x : ℝ) : ∃ u : ℕ → ℝ,
    (∀ n, x < u n) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x)) := by
  by_cases hx : ∃ n, x = rational n
  · obtain ⟨n, rfl⟩ := hx
    refine ⟨fun k ↦ rational n + zeroStep k, fun k ↦ lt_add_of_pos_right _ (zeroStep_pos k),
      ?_, tendsto_oscillation_add_zeroStep n⟩
    simpa only [add_zero] using tendsto_const_nhds.add tendsto_zeroStep
  · have hc := continuousAt_oscillation (not_exists.mp hx)
    have ht : Tendsto (fun k ↦ x + zeroStep k) atTop (𝓝 x) := by
      simpa only [add_zero] using tendsto_const_nhds.add tendsto_zeroStep
    exact ⟨fun k ↦ x + zeroStep k, fun k ↦ lt_add_of_pos_right _ (zeroStep_pos k),
      ht, hc.tendsto.comp ht⟩

/-- Every graph point is approached from the left by other graph points. -/
theorem left_approach (x : ℝ) : ∃ u : ℕ → ℝ,
    (∀ n, u n < x) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x)) := by
  by_cases hx : ∃ n, x = rational n
  · obtain ⟨n, rfl⟩ := hx
    refine ⟨fun k ↦ rational n - zeroStep k, fun k ↦ sub_lt_self _ (zeroStep_pos k),
      ?_, tendsto_oscillation_sub_zeroStep n⟩
    simpa only [sub_zero] using tendsto_const_nhds.sub tendsto_zeroStep
  · have hc := continuousAt_oscillation (not_exists.mp hx)
    have ht : Tendsto (fun k ↦ x - zeroStep k) atTop (𝓝 x) := by
      simpa only [sub_zero] using tendsto_const_nhds.sub tendsto_zeroStep
    exact ⟨fun k ↦ x - zeroStep k, fun k ↦ sub_lt_self _ (zeroStep_pos k),
      ht, hc.tendsto.comp ht⟩

/-- Positive displacements at which the singular sine takes the value one. -/
def highStep (k : ℕ) : ℝ := (Real.pi / 2 + (k : ℝ) * (2 * Real.pi))⁻¹

/-- The second approach sequence also tends to the pole. -/
theorem tendsto_highStep : Tendsto highStep atTop (𝓝 0) := by
  exact tendsto_inv_atTop_zero.comp
    (tendsto_const_nhds.add_atTop
      (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity)))

/-- The singular summand equals its positive weight on the second sequence. -/
theorem term_add_highStep (n k : ℕ) :
    term n (rational n + highStep k) = weight n := by
  simp only [term, highStep, add_sub_cancel_left, inv_inv, Real.sin_add_nat_mul_two_pi,
      Real.sin_pi_div_two, mul_one]

/-- The second sequence has a different vertical limit. -/
theorem tendsto_oscillation_add_highStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n + highStep k)) atTop
      (𝓝 (weight n + oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n + highStep k) atTop (𝓝 (rational n)) := by
    simpa only [add_zero] using tendsto_const_nhds.add tendsto_highStep
  have hr := (tendsto_const_nhds (x := weight n)).add
    ((continuousAt_remainder n).tendsto.comp hx)
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_add_highStep]
    rfl

/-- The sum is discontinuous at every rational pole. -/
theorem not_continuousAt_oscillation_pole (n : ℕ) :
    ¬ContinuousAt oscillation (rational n) := by
  intro h
  have hx : Tendsto (fun k ↦ rational n + highStep k) atTop (𝓝 (rational n)) := by
    simpa only [add_zero] using tendsto_const_nhds.add tendsto_highStep
  have he := tendsto_nhds_unique (h.tendsto.comp hx) (tendsto_oscillation_add_highStep n)
  have := weight_pos n
  linarith

end TopologyByExample.OscillatoryGraph

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PortAdjunction
section _Consolidated_009

/-!
# An adjunction over a closed discrete set

A family of copies of a space is attached to a common space along specified
maps of its ports. The topology is final for the copies and the common space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample

/-- Attach copies of `Y`, indexed by `B`, to `Z` along the specified maps on `P`. -/
inductive PortAdjunction (B Z : Type*) {Y : Type*} (P : Set Y) (attach : B → P → Z)
  /-- A point of the common space. -/
  | spine (z : Z)
  /-- A point outside the ports in one copy. -/
  | bulk (b : B) (y : ↥Pᶜ)

namespace PortAdjunction

variable {B Z Y : Type*} {P : Set Y} {attach : B → P → Z}

local notation "W" => PortAdjunction B Z P attach

/-- The map from one of the copies into the adjunction. -/
def copy (b : B) (y : Y) : W := by
  classical
  exact if h : y ∈ P then spine (attach b ⟨y, h⟩) else bulk b ⟨y, h⟩

@[simp] theorem copy_port (b : B) (p : P) :
    copy (attach := attach) b p.val = spine (attach b p) := by simp only [copy, p.property,
        ↓reduceDIte, Subtype.coe_eta]

@[simp] theorem copy_nonport (b : B) (y : ↥Pᶜ) :
    copy (attach := attach) b y.val = bulk b y := by simp only [copy,
        show y.val ∉ P from y.property, ↓reduceDIte, Subtype.coe_eta]

variable [TopologicalSpace Z] [TopologicalSpace Y]

instance : TopologicalSpace W where
  IsOpen s := IsOpen (spine ⁻¹' s) ∧ ∀ b, IsOpen (copy b ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ hs ht := ⟨hs.1.inter ht.1, fun b ↦ (hs.2 b).inter (ht.2 b)⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · intro b
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).2 b

/-- Openness can be tested on the common space and on each copy. -/
theorem isOpen_iff {s : Set W} :
    IsOpen s ↔ IsOpen (spine ⁻¹' s) ∧ ∀ b, IsOpen (copy b ⁻¹' s) := Iff.rfl

/-- Closedness can be tested on the same pieces. -/
theorem isClosed_iff {s : Set W} :
    IsClosed s ↔ IsClosed (spine ⁻¹' s) ∧ ∀ b, IsClosed (copy b ⁻¹' s) := by
  simp only [← isOpen_compl_iff, ← preimage_compl]
  rfl

/-- Inclusion of the common space is continuous. -/
@[fun_prop] theorem continuous_spine : Continuous (spine : Z → W) :=
  continuous_def.mpr fun _ hs ↦ hs.1

/-- Inclusion of each copy is continuous. -/
@[fun_prop] theorem continuous_copy (b : B) : Continuous (copy (attach := attach) b) :=
  continuous_def.mpr fun _ hs ↦ hs.2 b

/-- The universal property of the final topology. -/
theorem continuous_iff {T : Type*} [TopologicalSpace T] {f : W → T} :
    Continuous f ↔ Continuous (f ∘ spine) ∧ ∀ b, Continuous (f ∘ copy b) where
  mp h := ⟨h.comp continuous_spine, fun b ↦ h.comp (continuous_copy b)⟩
  mpr h := continuous_def.mpr fun _ hs ↦
    ⟨hs.preimage h.1, fun b ↦ hs.preimage (h.2 b)⟩

/-- The common space embeds as a closed subspace whenever every set of ports is closed. -/
theorem isClosedEmbedding_spine (hP : ∀ s ⊆ P, IsClosed s) :
    IsClosedEmbedding (spine : Z → W) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_spine
  · exact fun _ _ h ↦ spine.inj h
  · intro s hs
    apply isClosed_iff.mpr
    constructor
    · simpa only [preimage_image_eq _ (fun _ _ h ↦ spine.inj h)] using hs
    · intro b
      apply hP
      intro y hy
      by_contra hn
      obtain ⟨z, _, hz⟩ := hy
      rw [copy_nonport b (⟨y, hn⟩ : ↥Pᶜ)] at hz
      cases hz

/-- The nonport points in one copy form an open set. -/
theorem isOpen_range_bulk (hP : IsClosed P) (b : B) :
    IsOpen (range (bulk (attach := attach) b)) := by
  classical
  apply isOpen_iff.mpr
  constructor
  · convert isOpen_empty (X := Z) using 1
    ext z
    simp only [mem_preimage, mem_range, reduceCtorEq, exists_false, mem_empty_iff_false]
  · intro d
    by_cases h : d = b
    · subst d
      convert hP.isOpen_compl using 1
      ext y
      by_cases hy : y ∈ P <;> simp [copy, hy]
    · convert isOpen_empty (X := Y) using 1
      ext y
      by_cases hy : y ∈ P <;> simp [copy, hy, Ne.symm h]

/-- Attaching along a closed discrete subset preserves the closedness of singletons. -/
theorem t1Space [T1Space Z] [T1Space Y] (hP : ∀ s ⊆ P, IsClosed s) : T1Space W where
  t1 x := by
    classical
    cases x with
    | spine z =>
      simpa only [image_singleton] using
        (isClosedEmbedding_spine (attach := attach) hP).isClosedMap {z} isClosed_singleton
    | bulk b y =>
      apply isClosed_iff.mpr
      constructor
      · convert isClosed_empty (X := Z) using 1
        ext z
        simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
      · intro d
        by_cases he : d = b
        · subst d
          convert isClosed_singleton (x := y.val) using 1
          ext t
          by_cases ht : t ∈ P
          · have hn : t ≠ y.val := fun h ↦ y.property (h ▸ ht)
            simp only [mem_preimage, copy, ht, ↓reduceDIte, mem_singleton_iff, reduceCtorEq, hn]
          · simp only [mem_preimage, copy, ht, ↓reduceDIte, mem_singleton_iff, bulk.injEq,
              Subtype.ext_iff, true_and]
        · convert isClosed_empty (X := Y) using 1
          ext t
          by_cases ht : t ∈ P <;> simp [copy, ht, he]

end PortAdjunction

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.SeparableSubspace
section _Consolidated_010

/-!
# A separable subspace from a countable set dense in it

* `TopologyByExample.separableSpace_of_subset_closure`: a set that contains a countable set
  whose closure contains it is separable as a subspace.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A set `S` with a countable subset `D` such that `S ⊆ closure D` is separable as a
subspace. -/
theorem separableSpace_of_subset_closure {S D : Set X} (hD : D.Countable) (hDS : D ⊆ S)
    (h : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff, Subtype.image_preimage_coe, inter_eq_right.2 hDS]
  exact h

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.SeparatedSets
section _Consolidated_011

/-!
# Uniformly separated sets in metric spaces

A set `s` in a metric space is *`ε`-separated* if any two of its distinct points are at distance at
least `ε > 0`. Such a set is closed and discrete; if it is infinite, it lies in no compact set; and
if it is indexed injectively by the real line, it is a closed discrete set of cardinality `𝔠`.

## Main statements

* `TopologyByExample.isDiscrete_of_pairwise_le_dist`: a separated set is discrete.
* `TopologyByExample.not_subset_isCompact_of_pairwise_le_dist`: an infinite separated set lies in
  no compact set.
* `TopologyByExample.exists_closed_discrete_continuum_le_of_pairwise_le_dist`: an injective
  separated family indexed by `ℝ` gives a closed discrete set of cardinality `𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [MetricSpace X]

/-- A set whose distinct points are at distance at least `ε > 0` from each other is discrete. -/
theorem isDiscrete_of_pairwise_le_dist {s : Set X} {ε : ℝ} (hε : 0 < ε)
    (hs : s.Pairwise fun x y ↦ ε ≤ dist x y) : IsDiscrete s := by
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
  intro x
  refine Metric.isOpen_singleton_iff.2 ⟨ε, hε, fun y hy ↦ ?_⟩
  by_contra hne
  exact (hs y.property x.property (Subtype.coe_ne_coe.2 hne)).not_gt hy

/-- An infinite set whose distinct points are at distance at least `ε > 0` from each other lies in
no compact set. -/
theorem not_subset_isCompact_of_pairwise_le_dist {s K : Set X} {ε : ℝ} (hε : 0 < ε)
    (hs : s.Pairwise fun x y ↦ ε ≤ dist x y) (hinf : s.Infinite) (hK : IsCompact K) :
    ¬s ⊆ K := fun hsK ↦
  hinf ((hK.of_isClosed_subset (Metric.isClosed_of_pairwise_le_dist hε hs) hsK).finite
    (isDiscrete_of_pairwise_le_dist hε hs))

/-- If `f : ℝ → Y` is injective and its values are at distance at least `ε > 0` from each other,
then its range is a closed discrete set of cardinality `𝔠`. (The space is in the lowest universe,
where `𝔠` is the cardinality of `ℝ`.) -/
theorem exists_closed_discrete_continuum_le_of_pairwise_le_dist {Y : Type} [MetricSpace Y]
    {f : ℝ → Y} {ε : ℝ}
    (hε : 0 < ε) (hf : Function.Injective f) (hd : ∀ s t, s ≠ t → ε ≤ dist (f s) (f t)) :
    ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have hs : (range f).Pairwise fun x y ↦ ε ≤ dist x y := by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    exact hd s t fun h ↦ hst (h ▸ rfl)
  refine ⟨range f, Metric.isClosed_of_pairwise_le_dist hε hs,
    isDiscrete_of_pairwise_le_dist hε hs, ?_⟩
  rw [mk_range_eq f hf, mk_real]

/-! ### Two families of points in the plane -/

section Complex

open Complex

/-- The points `c + (c / (n + 1)) i`, for `c > 0`, have norm between `c` and `2 c`. -/
theorem norm_bounds_seq {c : ℝ} (hc : 0 < c) (n : ℕ) :
    c ≤ ‖((c : ℂ) + (c / (n + 1) : ℝ) * I)‖ ∧ ‖((c : ℂ) + (c / (n + 1) : ℝ) * I)‖ ≤ 2 * c := by
  have hre := Complex.abs_re_le_norm ((c : ℂ) + (c / (n + 1) : ℝ) * I)
  have hle := Complex.norm_le_abs_re_add_abs_im ((c : ℂ) + (c / (n + 1) : ℝ) * I)
  have h1 : c / (n + 1) ≤ c := div_le_self hc.le (by linarith [n.cast_nonneg (α := ℝ)])
  have h2 : 0 < c / (n + 1) := by positivity
  simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
    add_zero, add_im, mul_im, zero_add] at hre hle
  rw [abs_of_pos hc] at hre hle
  rw [abs_of_pos h2] at hle
  exact ⟨hre, by linarith⟩

/-- The points `c + (c / (n + 1)) i`, for `c > 0`, are distinct. -/
theorem injective_seq {c : ℝ} (hc : 0 < c) :
    Function.Injective fun n : ℕ ↦ ((c : ℂ) + (c / (n + 1) : ℝ) * I) := by
  intro m n h
  have := congrArg Complex.im h
  simp only [add_im, ofReal_im, mul_im, ofReal_re, I_im, mul_one, I_re, mul_zero, add_zero,
    zero_add] at this
  rw [div_eq_div_iff (by positivity) (by positivity)] at this
  have : (m : ℝ) = n := by
    have h3 : c * ((m : ℝ) + 1 - (n + 1)) = 0 := by linarith
    rcases mul_eq_zero.1 h3 with h | h
    · exact absurd h hc.ne'
    · linarith
  exact_mod_cast this

/-- The points `1 + t i` have norm at least `1`. -/
theorem one_le_norm_one_add_mul_I (t : ℝ) : 1 ≤ ‖(1 + t * I : ℂ)‖ := by
  have := Complex.abs_re_le_norm (1 + t * I)
  simpa only [ge_iff_le, add_re, one_re, mul_re, ofReal_re, I_re, mul_zero, ofReal_im, I_im,
      mul_one, sub_self, add_zero, abs_one] using this

/-- The points `1 + t i`, for real `t`, are distinct. -/
theorem injective_one_add_mul_I : Function.Injective fun t : ℝ ↦ (1 + t * I : ℂ) := fun s t h ↦ by
  have := congrArg Complex.im h
  simpa only [add_im, one_im, mul_im, ofReal_re, I_im, mul_one, ofReal_im, I_re, mul_zero,
      add_zero, zero_add] using this

end Complex

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.SeparationQuotientProduct
section _Consolidated_012

/-!
# Separation quotients of products, and splitting off an indiscrete factor

* `SeparationQuotient.nonempty_homeomorph_prod_of_equiv`,
  `SeparationQuotient.nonempty_homeomorph_prod_of_lift_mk_eq`: a space all of whose
  inseparability classes have the cardinality of an indiscrete space `K` is homeomorphic to
  `SeparationQuotient X × K`;
* `SeparationQuotient.piHomeomorph`, `SeparationQuotient.prodHomeomorph`: the separation quotient
  of a product is the product of the separation quotients;
* `SeparationQuotient.connectedSpace_iff`, `SeparationQuotient.preconnectedSpace_iff`: the
  separation quotient is (pre)connected if and only if the space is; the separation quotient of a
  finite space is finite (`SeparationQuotient.instFinite`), and it is always T₀;
* `SeparationQuotient.homeomorphOfT0Space`: a T₀ space is homeomorphic to its separation
  quotient.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace SeparationQuotient

universe u v w

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

section Indiscrete

variable {K : Type w} [TopologicalSpace K] [IndiscreteTopology K]

/-- If every inseparability class of `X` is equivalent, as a type, to an indiscrete space `K`,
then `X` is homeomorphic to `SeparationQuotient X × K`, by a homeomorphism whose first
component is `SeparationQuotient.mk`. -/
theorem exists_homeomorph_prod_of_equiv (h : ∀ x : X, Nonempty ({y // Inseparable x y} ≃ K)) :
    ∃ e : X ≃ₜ SeparationQuotient X × K, ∀ x, (e x).1 = mk x := by
  have hc : ∀ c : SeparationQuotient X, Nonempty ({y : X // mk y = c} ≃ K) := by
    intro c
    obtain ⟨x, rfl⟩ := surjective_mk c
    obtain ⟨e⟩ := h x
    exact ⟨(Equiv.subtypeEquivRight fun y => by rw [mk_eq_mk]; exact
      ⟨Inseparable.symm, Inseparable.symm⟩).trans e⟩
  let f : X ≃ SeparationQuotient X × K :=
    (Equiv.sigmaFiberEquiv mk).symm.trans
      ((Equiv.sigmaCongrRight fun c => (hc c).some).trans (Equiv.sigmaEquivProd _ _))
  have hf1 : ∀ x, (f x).1 = mk x := fun x => rfl
  have hfc : Continuous f :=
    continuous_prodMk.2 ⟨continuous_mk.congr fun x => (hf1 x).symm,
      continuous_of_indiscreteTopology⟩
  have hfi : IsInducing f :=
    IsInducing.of_comp hfc continuous_fst (by
      have : Prod.fst ∘ f = mk := funext hf1
      rw [this]
      exact isInducing_mk)
  exact ⟨f.toHomeomorphOfIsInducing hfi, hf1⟩

/-- If every inseparability class of `X` is equivalent, as a type, to an indiscrete space `K`,
then `X` is homeomorphic to `SeparationQuotient X × K`. -/
theorem nonempty_homeomorph_prod_of_equiv (h : ∀ x : X, Nonempty ({y // Inseparable x y} ≃ K)) :
    Nonempty (X ≃ₜ SeparationQuotient X × K) :=
  let ⟨e, _⟩ := exists_homeomorph_prod_of_equiv h
  ⟨e⟩

/-- If every inseparability class of `X` has the cardinality of an indiscrete space `K`, then
`X` is homeomorphic to `SeparationQuotient X × K`. -/
theorem nonempty_homeomorph_prod_of_lift_mk_eq
    (h : ∀ x : X, Cardinal.lift.{w} (Cardinal.mk {y // Inseparable x y}) =
      Cardinal.lift.{u} (Cardinal.mk K)) :
    Nonempty (X ≃ₜ SeparationQuotient X × K) :=
  nonempty_homeomorph_prod_of_equiv fun x => Cardinal.lift_mk_eq'.1 (h x)

end Indiscrete

section Pi

variable {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]

/-- The canonical map from the separation quotient of a product to the product of the
separation quotients. -/
def piMap : SeparationQuotient (∀ i, A i) → ∀ i, SeparationQuotient (A i) :=
  lift (fun x i => mk (x i)) fun _ _ h => funext fun i => mk_eq_mk.2 (inseparable_pi.1 h i)

/-- `piMap` sends the class of `x` to the family of classes of its coordinates. -/
@[simp]
theorem piMap_mk (x : ∀ i, A i) : piMap (mk x) = fun i => mk (x i) := rfl

/-- `piMap` is continuous. -/
theorem continuous_piMap : Continuous (piMap : SeparationQuotient (∀ i, A i) → _) :=
  continuous_lift (continuous_pi fun i => continuous_mk.comp (continuous_apply i))

/-- `piMap` is a bijection: points of a product are inseparable iff their coordinates are. -/
theorem piMap_bijective : Bijective (piMap : SeparationQuotient (∀ i, A i) → _) := by
  refine ⟨fun a b hab => ?_, fun y => ?_⟩
  · obtain ⟨x, rfl⟩ := surjective_mk a
    obtain ⟨z, rfl⟩ := surjective_mk b
    exact mk_eq_mk.2 <| inseparable_pi.2 fun i => mk_eq_mk.1 (congrFun hab i)
  · choose x hx using fun i => surjective_mk (y i)
    exact ⟨mk x, funext hx⟩

/-- `piMap` is an open map. -/
theorem isOpenMap_piMap : IsOpenMap (piMap : SeparationQuotient (∀ i, A i) → _) :=
  IsOpenMap.of_comp continuous_mk surjective_mk
    (IsOpenMap.piMap (fun _ => isOpenMap_mk) (.of_forall fun _ => surjective_mk))

/-- The separation quotient of a product is homeomorphic to the product of the separation
quotients. -/
def piHomeomorph : SeparationQuotient (∀ i, A i) ≃ₜ ∀ i, SeparationQuotient (A i) :=
  (Equiv.ofBijective _ piMap_bijective).toHomeomorphOfContinuousOpen continuous_piMap
    isOpenMap_piMap

/-- `piHomeomorph` sends the class of `x` to the family of classes of its coordinates. -/
@[simp]
theorem piHomeomorph_mk (x : ∀ i, A i) : piHomeomorph (mk x) = fun i => mk (x i) := rfl

end Pi

section Prod

/-- The canonical map from the separation quotient of a binary product to the product of the
separation quotients. -/
def prodMap : SeparationQuotient (X × Y) → SeparationQuotient X × SeparationQuotient Y :=
  lift (fun x => (mk x.1, mk x.2)) fun _ _ h =>
    Prod.ext (mk_eq_mk.2 (h.map continuous_fst)) (mk_eq_mk.2 (h.map continuous_snd))

/-- `prodMap` sends the class of `x` to the pair of classes of its coordinates. -/
@[simp]
theorem prodMap_mk (x : X × Y) : prodMap (mk x) = (mk x.1, mk x.2) := rfl

/-- `prodMap` is continuous. -/
theorem continuous_prodMap : Continuous (prodMap : SeparationQuotient (X × Y) → _) :=
  continuous_lift <|
    (continuous_mk.comp continuous_fst).prodMk (continuous_mk.comp continuous_snd)

/-- `prodMap` is a bijection. -/
theorem prodMap_bijective : Bijective (prodMap : SeparationQuotient (X × Y) → _) := by
  refine ⟨fun a b hab => ?_, fun y => ?_⟩
  · obtain ⟨x, rfl⟩ := surjective_mk a
    obtain ⟨z, rfl⟩ := surjective_mk b
    simp only [prodMap_mk, Prod.mk.injEq, mk_eq_mk] at hab
    exact mk_eq_mk.2 (hab.1.prod hab.2)
  · obtain ⟨x, hx⟩ := surjective_mk y.1
    obtain ⟨z, hz⟩ := surjective_mk y.2
    exact ⟨mk (x, z), Prod.ext hx hz⟩

/-- `prodMap` is an open map. -/
theorem isOpenMap_prodMap : IsOpenMap (prodMap : SeparationQuotient (X × Y) → _) :=
  IsOpenMap.of_comp continuous_mk surjective_mk (isOpenMap_mk.prodMap isOpenMap_mk)

/-- The separation quotient of a binary product is homeomorphic to the product of the separation
quotients. -/
def prodHomeomorph :
    SeparationQuotient (X × Y) ≃ₜ SeparationQuotient X × SeparationQuotient Y :=
  (Equiv.ofBijective _ prodMap_bijective).toHomeomorphOfContinuousOpen continuous_prodMap
    isOpenMap_prodMap

/-- `prodHomeomorph` sends the class of `x` to the pair of classes of its coordinates. -/
@[simp]
theorem prodHomeomorph_mk (x : X × Y) : prodHomeomorph (mk x) = (mk x.1, mk x.2) := rfl

end Prod

section Connected

/-- The separation quotient of a space is preconnected if and only if the space is. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (SeparationQuotient X) ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_univ, preconnectedSpace_iff_univ, ← range_mk, ← image_univ,
    isInducing_mk.isPreconnected_image]

/-- The separation quotient of a space is connected if and only if the space is. -/
theorem connectedSpace_iff : ConnectedSpace (SeparationQuotient X) ↔ ConnectedSpace X := by
  refine ⟨fun h => ?_, fun _ => surjective_mk.connectedSpace continuous_mk⟩
  obtain ⟨c⟩ := h.toNonempty
  obtain ⟨x, -⟩ := surjective_mk c
  exact { toPreconnectedSpace := preconnectedSpace_iff.1 h.toPreconnectedSpace
          toNonempty := ⟨x⟩ }

/-- The separation quotient of a connected space is connected. -/
instance instConnectedSpace [ConnectedSpace X] : ConnectedSpace (SeparationQuotient X) :=
  connectedSpace_iff.2 ‹_›

/-- The separation quotient of a finite space is finite. -/
instance instFinite [Finite X] : Finite (SeparationQuotient X) :=
  Finite.of_surjective _ surjective_mk

end Connected

/-- A T₀ space is homeomorphic to its separation quotient, by `SeparationQuotient.mk`. -/
def homeomorphOfT0Space [T0Space X] : X ≃ₜ SeparationQuotient X :=
  (Equiv.ofBijective mk ⟨fun _ _ h => (mk_eq_mk.1 h).eq, surjective_mk⟩)
    |>.toHomeomorphOfContinuousOpen continuous_mk isOpenMap_mk

/-- `homeomorphOfT0Space` is `SeparationQuotient.mk`. -/
@[simp]
theorem homeomorphOfT0Space_apply [T0Space X] (x : X) : homeomorphOfT0Space x = mk x := rfl

end SeparationQuotient

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.SeqCompactProduct
section _Consolidated_013

/-!
# Products of sequentially compact spaces

A countable product of sequentially compact spaces is sequentially compact. The proof is the
classical diagonal argument: one refines a subsequence once for each coordinate and then takes
the diagonal.

## Main statements

* `TopologyByExample.exists_strictMono_forall_tendsto`: the diagonal argument. Given sequences
  `u n` in spaces `Y n`, each of which has, along every reindexing, a further subsequence
  converging to a point of `s n`, there is a single subsequence along which every `u n`
  converges to a point of `s n`.
* `TopologyByExample.isSeqCompact_univ_pi`: a countable product of sequentially compact sets is
  sequentially compact.
* `TopologyByExample.seqCompactSpace_pi`: a countable product of sequentially compact spaces is
  sequentially compact (an instance).
* `TopologyByExample.seqCompactSpace_pi_nat`, `TopologyByExample.seqCompactSpace_nat_fun`: the
  special cases `∀ n : ℕ, X n` and `ℕ → X`.
* `TopologyByExample.IsSeqCompact.prod`, `TopologyByExample.instSeqCompactSpaceProd`: a product of
  two sequentially compact sets (spaces) is sequentially compact.

No separation axioms are needed.

## Tags

sequentially compact, product, diagonal argument

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

/-- **The diagonal argument.** Let `u n` be a sequence in `Y n` for each `n : ℕ`, such that for
every reindexing `ψ : ℕ → ℕ` the sequence `u n ∘ ψ` has a subsequence converging to a point of
`s n`. Then there is a single strictly monotone `φ` such that every `u n ∘ φ` converges to a point
of `s n`. -/
theorem exists_strictMono_forall_tendsto {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)]
    {s : ∀ n, Set (Y n)} (u : ∀ n, ℕ → Y n)
    (h : ∀ n (ψ : ℕ → ℕ), ∃ y ∈ s n, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (u n ∘ ψ ∘ φ) atTop (𝓝 y)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, ∃ y ∈ s n, Tendsto (u n ∘ φ) atTop (𝓝 y) := by
  choose y hys φ hφ hφy using h
  -- `Ψ n` is the subsequence after the first `n` refinements: `Ψ (n + 1) = Ψ n ∘ φ n (Ψ n)`.
  obtain ⟨Ψ, hΨ0, hΨ⟩ : ∃ Ψ : ℕ → ℕ → ℕ, Ψ 0 = id ∧ ∀ n, Ψ (n + 1) = Ψ n ∘ φ n (Ψ n) :=
    ⟨fun n ↦ Nat.rec (motive := fun _ ↦ ℕ → ℕ) id (fun n Ψn ↦ Ψn ∘ φ n Ψn) n, rfl, fun _ ↦ rfl⟩
  have hΨmono : ∀ n, StrictMono (Ψ n) := by
    intro n
    induction n with
    | zero => exact hΨ0 ▸ strictMono_id
    | succ n ih => exact hΨ n ▸ ih.comp (hφ n _)
  -- Each later stage is a subsequence of each earlier one, reindexed by a map `≥ id`.
  have hle : ∀ m j, m ≤ j → ∀ i, ∃ k ≥ i, Ψ j i = Ψ m k := by
    intro m j hmj
    induction j, hmj using Nat.le_induction with
    | base => exact fun i ↦ ⟨i, le_rfl, rfl⟩
    | succ j _ ih =>
      intro i
      obtain ⟨k, hk, hjk⟩ := ih (φ j (Ψ j) i)
      exact ⟨k, ((hφ j _).id_le i).trans hk, by rw [hΨ]; exact hjk⟩
  refine ⟨fun j ↦ Ψ j j, strictMono_nat_of_lt_succ fun j ↦ ?_, fun n ↦ ⟨_, hys n (Ψ n), ?_⟩⟩
  · rw [hΨ]
    exact hΨmono j (j.lt_succ_self.trans_le ((hφ j _).id_le _))
  · have hn : Tendsto (u n ∘ Ψ (n + 1)) atTop (𝓝 (y n (Ψ n))) := hΨ n ▸ hφy n (Ψ n)
    refine fun U hU ↦ mem_map.2 ?_
    obtain ⟨K, hK⟩ := eventually_atTop.1 (hn hU)
    filter_upwards [eventually_ge_atTop K, eventually_ge_atTop (n + 1)] with j hKj hnj
    obtain ⟨k, hjk, hk⟩ := hle (n + 1) j hnj j
    rw [mem_preimage, Function.comp_apply, hk]
    exact hK k (hKj.trans hjk)

/-- A countable product of sequentially compact sets is sequentially compact. -/
theorem isSeqCompact_univ_pi {ι : Type*} [Countable ι] {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] {s : ∀ i, Set (X i)} (hs : ∀ i, IsSeqCompact (s i)) :
    IsSeqCompact (univ.pi s) := by
  intro x hx
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨x 0, hx 0, id, strictMono_id, tendsto_pi_nhds.2 fun i ↦ isEmptyElim i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  obtain ⟨φ, hφ, hφx⟩ := exists_strictMono_forall_tendsto (s := fun n ↦ s (e n))
    (fun n k ↦ x k (e n)) fun n ψ ↦ hs (e n) fun k ↦ hx (ψ k) (e n) trivial
  have : ∀ i, ∃ a ∈ s i, Tendsto (fun k ↦ x (φ k) i) atTop (𝓝 a) := by
    intro i
    obtain ⟨n, rfl⟩ := he i
    exact hφx n
  choose a has ha using this
  exact ⟨a, fun i _ ↦ has i, φ, hφ, tendsto_pi_nhds.2 ha⟩

/-- A countable product of sequentially compact spaces is sequentially compact. -/
instance seqCompactSpace_pi {ι : Type*} [Countable ι] {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] [∀ i, SeqCompactSpace (X i)] :
    SeqCompactSpace (∀ i, X i) :=
  ⟨pi_univ (α := X) univ ▸ isSeqCompact_univ_pi fun _ ↦ isSeqCompact_univ⟩

/-- A product `∀ n : ℕ, X n` of sequentially compact spaces is sequentially compact. -/
theorem seqCompactSpace_pi_nat {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    [∀ n, SeqCompactSpace (X n)] : SeqCompactSpace (∀ n, X n) :=
  inferInstance

/-- The countable power `ℕ → X` of a sequentially compact space is sequentially compact. -/
theorem seqCompactSpace_nat_fun {X : Type*} [TopologicalSpace X] [SeqCompactSpace X] :
    SeqCompactSpace (ℕ → X) :=
  inferInstance

/-! ### Binary products -/

/-- A product of two sequentially compact sets is sequentially compact. -/
theorem IsSeqCompact.prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {s : Set X}
    {t : Set Y} (hs : IsSeqCompact s) (ht : IsSeqCompact t) :
    IsSeqCompact (s ×ˢ t) := by
  intro u hu
  obtain ⟨a, ha, φ, hφ, hua⟩ := hs fun n ↦ (hu n).1
  obtain ⟨b, hb, ψ, hψ, hub⟩ := ht fun n ↦ (hu (φ n)).2
  exact ⟨(a, b), ⟨ha, hb⟩, φ ∘ ψ, hφ.comp hψ,
    (hua.comp hψ.tendsto_atTop).prodMk_nhds hub⟩

/-- A product of two sequentially compact spaces is sequentially compact. -/
instance instSeqCompactSpaceProd {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
  ⟨univ_prod_univ (α := X) (β := Y) ▸ IsSeqCompact.prod isSeqCompact_univ isSeqCompact_univ⟩

end TopologyByExample

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.UpperSetLinearOrder
section _Consolidated_014

/-!
# The upper set topology on a linear order of size larger than the continuum

Give a linearly ordered set `α` the topology whose open sets are its upper sets. Any two nonempty
open sets meet, so the space satisfies the countable chain condition. The closed sets are the
lower sets; if two sets `s` and `t` are separated, then neither contains a point below a point
of the other, which in a linear order forces one of them to be empty, so the space is completely
normal. Every basis must contain, for each point `x`, an open set squeezed between `{x}` and
`Ici x`, and such a set determines `x`; hence the weight is at least the cardinality of `α`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.UpperSetLinearOrder

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A linear order with the upper set topology is completely normal: separated sets cannot both
be nonempty. -/
theorem completelyNormalSpace_of_isUpperSet : CompletelyNormalSpace α := by
  refine ⟨fun s t hs ht ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simp only [nhdsSet_empty, disjoint_bot_left]
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · simp only [nhdsSet_empty, disjoint_bot_right]
  exfalso
  rcases le_total x y with h | h
  · have hxt : x ∈ closure t := closure_mono (singleton_subset_iff.2 hy)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)
    exact disjoint_left.1 ht hx hxt
  · have hys : y ∈ closure s := closure_mono (singleton_subset_iff.2 hx)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)
    exact disjoint_left.1 hs hys hy

/-- In a linear order with the upper set topology, any two nonempty open sets meet, so every
family of pairwise disjoint nonempty open sets is countable. -/
theorem ccc_of_isUpperSet (S : Set (Set α)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  refine Set.Subsingleton.countable fun s hs t ht ↦ ?_
  by_contra hne
  obtain ⟨x, hx⟩ := (hS s hs).2
  obtain ⟨y, hy⟩ := (hS t ht).2
  have us : IsUpperSet s := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hS s hs).1
  have ut : IsUpperSet t := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hS t ht).1
  exact disjoint_left.1 (hd hs ht hne) (us (le_max_left x y) hx) (ut (le_max_right x y) hy)

/-- In a linear order with the upper set topology, every basis has at least as many members as
there are points. -/
theorem mk_le_of_isTopologicalBasis {B : Set (Set α)} (hB : IsTopologicalBasis B) :
    #α ≤ #B := by
  have key : ∀ x : α, ∃ b ∈ B, x ∈ b ∧ b ⊆ Ici x := fun x ↦
    hB.exists_subset_of_mem_open (mem_Ici.2 le_rfl)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x))
  choose f hfB hxf hfsub using key
  refine mk_le_of_injective (f := fun x ↦ (⟨f x, hfB x⟩ : B)) fun x y hxy ↦ ?_
  have h : f x = f y := congrArg Subtype.val hxy
  have h1 : x ≤ y := hfsub x (h ▸ hxf y)
  have h2 : y ≤ x := hfsub y (h ▸ hxf x)
  exact le_antisymm h1 h2

end TopologyByExample.UpperSetLinearOrder

end
end _Consolidated_014
