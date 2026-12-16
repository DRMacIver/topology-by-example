/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.MooreLSpace.Bundle01
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.MetricAndDimension.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle05`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CardinalitySpaceCoverage
section _Consolidated_001

/-!
# Countability of further spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal
namespace TopologyByExample.CardinalitySpaceCoverage

/-- The Cantor space is uncountable. -/
theorem cantor_not_countable : ¬ Countable (ℕ → Bool) := by
  intro h
  have hc := mk_le_aleph0 (α := ℕ → Bool)
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

/-- The prime spectrum of the integers is countable. -/
theorem primeIdeal_countable : Countable (PrimeSpectrum ℤ) := by
  have h : Function.Injective (fun I : Ideal ℤ => Submodule.IsPrincipal.generator I) := by
    intro I J hij
    change Submodule.IsPrincipal.generator I = Submodule.IsPrincipal.generator J at hij
    rw [← Ideal.span_singleton_generator I, ← Ideal.span_singleton_generator J, hij]
  let : Countable (Ideal ℤ) := h.countable
  exact (show Function.Injective (fun p : PrimeSpectrum ℤ => p.asIdeal) from
    fun _ _ h => PrimeSpectrum.ext h).countable

/-- The interlocking interval space is uncountable. -/
theorem interlocking_not_countable : ¬ Countable InterlockingInterval := by
  intro h
  let f : Ioo (0 : ℝ) 1 → InterlockingInterval :=
    fun x => InterlockingInterval.mk x 0 (by simpa using x.property.1)
      (by simpa using x.property.2)
  have hf : Function.Injective f := by
    intro x y hxy
    exact Subtype.ext (congrArg InterlockingInterval.toReal hxy)
  let : Countable (Ioo (0 : ℝ) 1) := hf.countable
  have hc := mk_le_aleph0 (α := Ioo (0 : ℝ) 1)
  rw [mk_Ioo_real (by norm_num)] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

/-- The right order topology on the reals has an uncountable underlying set. -/
theorem rightOrderReals_not_countable : ¬ Countable (Topology.WithUpper ℝ) := by
  change ¬ Countable ℝ
  exact not_countable (α := ℝ)

/-- The chosen bounded right order example has countably many points. -/
theorem rightOrderBounded_countable : Countable (Topology.WithUpper (WithTop ℕ)) := by
  change Countable (WithTop ℕ)
  infer_instance

/-- The open extension of the indiscrete pair is countable. -/
theorem openExtensionPair_countable : Countable (OpenExtension (WithTopology Bool ⊤)) := by
  let : Countable (WithTopology Bool ⊤) :=
    (WithTopology.equiv Bool ⊤).injective.countable
  infer_instance

/-- The closed extension of the indiscrete pair is countable. -/
theorem closedExtensionPair_countable : Countable (ClosedExtension (WithTopology Bool ⊤)) := by
  let : Countable (WithTopology Bool ⊤) :=
    (WithTopology.equiv Bool ⊤).injective.countable
  infer_instance

end TopologyByExample.CardinalitySpaceCoverage

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CardinalityTransfers
section _Consolidated_002

/-!
# Cardinal upper bounds under constructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Cardinal
namespace TopologyByExample
universe u
variable {X Y : Type u}

private theorem aleph0_le_two_power_continuum : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

/-- Finite sums preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_sum (hX : CardinalityAtMostTwoToContinuum X)
    (hY : CardinalityAtMostTwoToContinuum Y) : CardinalityAtMostTwoToContinuum (X ⊕ Y) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hX hY).trans_eq (add_eq_self aleph0_le_two_power_continuum)

/-- Finite products preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_prod (hX : CardinalityAtMostTwoToContinuum X)
    (hY : CardinalityAtMostTwoToContinuum Y) : CardinalityAtMostTwoToContinuum (X × Y) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hX hY).trans_eq (mul_eq_self aleph0_le_two_power_continuum)

/-- Countable powers preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_power (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (ℕ → X) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero]
  calc
    #X ^ ℵ₀ ≤ (2 ^ 𝔠) ^ ℵ₀ := power_le_power_right hX
    _ = 2 ^ 𝔠 := by rw [← power_mul, continuum_mul_aleph0]

/-- Adding a point preserves the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_option (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (Option X) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_option]
  exact (add_le_add hX (one_le_aleph0.trans aleph0_le_two_power_continuum)).trans_eq
    (add_eq_self aleph0_le_two_power_continuum)

/-- Open extensions preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_openExtension
    (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (OpenExtension X) :=
  cardinalityAtMostTwoToContinuum_option hX

/-- Closed extensions preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_closedExtension
    (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (ClosedExtension X) :=
  cardinalityAtMostTwoToContinuum_option hX

/-- Adjoining the point at infinity preserves the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_onePoint (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (OnePoint X) :=
  cardinalityAtMostTwoToContinuum_option hX

/-- The discrete real line has continuum cardinality. -/
theorem discreteReals_cardinalityContinuum : CardinalityContinuum (WithDiscreteTopology ℝ) := by
  unfold CardinalityContinuum
  rw [mk_congr (WithTopology.equiv ℝ ⊥), mk_real]

/-- The first uncountable ordinal has cardinality at most continuum. -/
theorem omegaOne_cardinal_le_continuum : #OmegaOne ≤ 𝔠 := by
  change #(Ordinal.ToType (Ordinal.omega 1)) ≤ 𝔠
  rw [mk_toType, Ordinal.card_omega]
  exact aleph_one_le_continuum

/-- The first uncountable ordinal satisfies the upper chart bound. -/
theorem omegaOne_cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum OmegaOne :=
  omegaOne_cardinal_le_continuum.trans (cantor 𝔠).le

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CardinalityBoundCoverage
section _Consolidated_003

/-!
# Upper cardinal bounds for retopologized ordinal and real spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Topology
namespace TopologyByExample.CardinalityBoundCoverage

/-- A subtype of the real line has cardinality at most continuum. -/
theorem real_subtype (s : Set ℝ) : CardinalityAtMostTwoToContinuum s := by
  exact ((mk_set_le s).trans_eq mk_real).trans (cantor 𝔠).le

/-- The Alexandroff square has continuum cardinality. -/
theorem alexandroffSquare : CardinalityContinuum AlexandroffSquare := by
  change #(unitInterval × unitInterval) = 𝔠
  rw [mk_prod, lift_id, mk_unitInterval, continuum_mul_self]

/-- The lexicographic square has continuum cardinality. -/
theorem lexicographicSquare : CardinalityContinuum LexicographicSquare := by
  change #(unitInterval × unitInterval) = 𝔠
  rw [mk_prod, lift_id, mk_unitInterval, continuum_mul_self]

/-- The cofinite left-ray topology has ordinal cardinality. -/
theorem cofiniteLeftRay : CardinalityAtMostTwoToContinuum CofiniteLeftRayOmegaOne :=
  omegaOne_cardinalityAtMostTwoToContinuum

/-- The left-ray topology has ordinal cardinality. -/
theorem leftRay : CardinalityAtMostTwoToContinuum LeftRay := by
  change #(WithLowerSet OmegaOne) ≤ 2 ^ 𝔠
  exact omegaOne_cardinalityAtMostTwoToContinuum

/-- The interlocking-interval carrier is a subset of the real line. -/
theorem interlockingInterval : CardinalityAtMostTwoToContinuum InterlockingInterval :=
  real_subtype {x : ℝ | 0 < x ∧ ∀ n : ℤ, x ≠ n}

/-- The right-order ordinal topology has ordinal cardinality. -/
theorem rightOrderOmegaOne : CardinalityAtMostTwoToContinuum (WithUpper OmegaOne) :=
  omegaOne_cardinalityAtMostTwoToContinuum

/-- The closed-ray ordinal topology has ordinal cardinality. -/
theorem closedRayOmegaOne : CardinalityAtMostTwoToContinuum (WithUpperSet OmegaOne) :=
  omegaOne_cardinalityAtMostTwoToContinuum

end TopologyByExample.CardinalityBoundCoverage

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableExtentEmbeddings
section _Consolidated_004

/-!
# Countable extent and closed embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- Countable extent passes to closed subspaces. -/
theorem countableExtent_of_isClosedEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f)
    (hY : ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.2
  intro s hs hd
  have hc := countableExtent_iff.1 hY (f '' s) (hf.isClosedMap s hs)
    (hd.image hf.isEmbedding.isInducing)
  exact countable_of_injective_of_countable_image hf.isEmbedding.injective.injOn hc

/-- An uncountable discrete closed subspace obstructs countable extent. -/
theorem not_countableExtent_of_uncountable_closed_discrete {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X] [Uncountable X]
    {f : X → Y} (hf : IsClosedEmbedding f) :
    ¬ ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s) := by
  intro h
  have hc := countable_of_countableExtent (countableExtent_of_isClosedEmbedding hf h)
  exact not_countable hc

/-- An uncountable particular-point space does not have countable extent. -/
theorem ClosedExtension.not_countableExtent_of_discrete {X : Type*}
    [TopologicalSpace X] [DiscreteTopology X] [Uncountable X] :
    ¬ ∀ s : Set (ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  not_countableExtent_of_uncountable_closed_discrete ClosedExtension.isClosedEmbedding_some

/-- The Ellentuck space does not have countable extent. -/
theorem Ellentuck.not_countableExtent :
    ¬ ∀ s : Set Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hF := countableExtent_of_isClosedEmbedding
    Ellentuck.isClosed_oddSupersets.isClosedEmbedding_subtypeVal h
  have hc := countableExtent_iff.1 hF _ Ellentuck.isClosed_relativeChoices
    (isDiscrete_iff_discreteTopology.2 inferInstance)
  have hcount := hc.to_subtype
  exact Cardinal.aleph0_lt_continuum.not_ge
    (Ellentuck.continuum_le_relativeChoices.trans Cardinal.mk_le_aleph0)

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CountableExtentSum
section _Consolidated_005

/-!
# Countable extent of a disjoint sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A binary disjoint sum has countable extent exactly when both summands do. -/
theorem countableExtent_sum_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔
      (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧
      (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  constructor
  · intro h
    exact ⟨countableExtent_of_isClosedEmbedding IsClosedEmbedding.inl h,
      countableExtent_of_isClosedEmbedding IsClosedEmbedding.inr h⟩
  · rintro ⟨hX, hY⟩
    apply countableExtent_iff.2
    intro s hs hd
    have hA := countableExtent_iff.1 hX (Sum.inl ⁻¹' s) (hs.preimage continuous_inl)
      (hd.preimage continuous_inl.continuousOn Sum.inl_injective)
    have hB := countableExtent_iff.1 hY (Sum.inr ⁻¹' s) (hs.preimage continuous_inr)
      (hd.preimage continuous_inr.continuousOn Sum.inr_injective)
    have he : s = Sum.inl '' (Sum.inl ⁻¹' s) ∪ Sum.inr '' (Sum.inr ⁻¹' s) := by
      ext x
      cases x <;> simp
    rw [he]
    exact (hA.image Sum.inl).union (hB.image Sum.inr)

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DiscreteExtentExamples
section _Consolidated_006

/-!
# Uncountable closed discrete subsets in two product spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A fixed rational coordinate gives an uncountable closed discrete subspace. -/
theorem not_countableExtent_rationals_discrete_reals :
    ¬ ∀ s : Set (ℚ × WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  let : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  apply not_countableExtent_of_uncountable_closed_discrete
    (f := fun x : WithDiscreteTopology ℝ ↦ ((0 : ℚ), x))
  refine ⟨isEmbedding_prodMkRight 0, ?_⟩
  have he : range (fun x : WithDiscreteTopology ℝ ↦ ((0 : ℚ), x)) =
      {z : ℚ × WithDiscreteTopology ℝ | z.1 = 0} := by
    ext z
    simp only [mem_range, mem_ofPred_eq]
    aesop
  rw [he]
  exact isClosed_eq continuous_fst continuous_const

/-- The constant sequences form an uncountable closed discrete subspace. -/
theorem BaireMetricC.not_countableExtent :
    ¬ ∀ s : Set BaireMetricC.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  let : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  let f : WithDiscreteTopology ℝ → BaireMetricC.Space := fun x _ ↦ x
  apply not_countableExtent_of_uncountable_closed_discrete (f := f)
  have hleft : Function.LeftInverse (fun x : BaireMetricC.Space ↦ x 0) f := fun _ ↦ rfl
  refine ⟨hleft.isEmbedding (continuous_apply 0) (continuous_pi fun _ ↦ continuous_id), ?_⟩
  have he : range f = ⋂ n : ℕ, {x : BaireMetricC.Space | x n = x 0} := by
    ext x
    simp only [mem_range, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨a, rfl⟩ n
      rfl
    · intro h
      exact ⟨x 0, funext fun n ↦ (h n).symm⟩
  rw [he]
  exact isClosed_iInter fun n ↦ isClosed_eq (continuous_apply n) (continuous_apply 0)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.DiscreteNaturalsPower
section _Consolidated_007

/-!
# Arbitrary powers of the discrete naturals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.DiscreteNaturalsPower
variable {ι : Type*}
/-- Classical equality for the index set. -/
local instance indexDecidableEq : DecidableEq ι := Classical.decEq ι

/-- A cylinder fixes the coordinates in a finite set. -/
def cylinder (x : (ι → ℕ)) (F : Finset ι) :
    Set (ι → ℕ) := {y | ∀ i ∈ F, y i = x i}

/-- Membership in a finite coordinate cylinder is coordinatewise agreement. -/
theorem mem_cylinder_iff {x y : ι → ℕ} {F : Finset ι} :
    y ∈ cylinder x F ↔ ∀ i ∈ F, y i = x i := Iff.rfl

/-- Every cylinder contains its centre. -/
theorem mem_cylinder (x : (ι → ℕ)) (F : Finset ι) :
    x ∈ cylinder x F := fun _ _ ↦ rfl

/-- Finite coordinate cylinders are open. -/
theorem isOpen_cylinder (x : (ι → ℕ)) (F : Finset ι) :
    IsOpen (cylinder x F) := by
  have he : cylinder x F = ⋂ i ∈ F, {y : (ι → ℕ) | y i = x i} := by
    ext y
    simp [cylinder]
  rw [he]
  exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete ({x i} : Set ℕ)).preimage
    (show Continuous (fun y : ι → ℕ ↦ y i) from continuous_apply i)

/-- An open neighbourhood contains a finite coordinate cylinder. -/
theorem exists_cylinder {U : Set (ι → ℕ)} (hU : IsOpen U)
    {x : (ι → ℕ)} (hx : x ∈ U) : ∃ F, cylinder x F ⊆ U := by
  obtain ⟨F, A, hA, hsub⟩ := isOpen_pi_iff.mp hU x hx
  refine ⟨F, fun y hy ↦ hsub ?_⟩
  intro i hi
  rw [hy i hi]
  exact (hA i hi).2

/-- Nested finite coordinate cylinders have a common extension. -/
theorem nonempty_iInter_cylinder (x : ℕ → (ι → ℕ))
    (F : ℕ → Finset ι) (h : Antitone (fun n ↦ cylinder (x n) (F n))) :
    (⋂ n, cylinder (x n) (F n)).Nonempty := by
  classical
  let z : (ι → ℕ) := fun j ↦
    if hj : ∃ n, j ∈ F n then x hj.choose j else 0
  refine ⟨z, mem_iInter.mpr fun n j hj ↦ ?_⟩
  have hex : ∃ n, j ∈ F n := ⟨n, hj⟩
  simp only [z, dite_eq_left hex]
  let m := hex.choose
  have hm : j ∈ F m := hex.choose_spec
  have hmn : x (max m n) ∈ cylinder (x m) (F m) :=
    h (le_max_left _ _) (mem_cylinder _ _)
  have hnn : x (max m n) ∈ cylinder (x n) (F n) :=
    h (le_max_right _ _) (mem_cylinder _ _)
  exact (hmn j hm).symm.trans (hnn j hj)

/-- Fusion of finite coordinate conditions proves the Baire property. -/
theorem baireSpace : BaireSpace (ι → ℕ) := by
  classical
  constructor
  intro U hU hd
  apply dense_iff_inter_open.mpr
  intro O hO hOne
  obtain ⟨x, hx⟩ := hOne
  obtain ⟨F, hF⟩ := exists_cylinder hO hx
  have step (n : ℕ) (p : (ι → ℕ) × Finset ι) :
      ∃ q : (ι → ℕ) × Finset ι,
        cylinder q.1 q.2 ⊆ cylinder p.1 p.2 ∩ U n := by
    obtain ⟨y, hyp, hyU⟩ := dense_iff_inter_open.mp (hd n) _
      (isOpen_cylinder p.1 p.2) ⟨p.1, mem_cylinder _ _⟩
    obtain ⟨G, hG⟩ := exists_cylinder ((isOpen_cylinder p.1 p.2).inter (hU n))
      ⟨hyp, hyU⟩
    exact ⟨(y, G), hG⟩
  choose next hnext using step
  let p : ℕ → (ι → ℕ) × Finset ι :=
    Nat.rec (x, F) (fun n p ↦ next n p)
  have hp (n : ℕ) : cylinder (p (n + 1)).1 (p (n + 1)).2 ⊆
      cylinder (p n).1 (p n).2 ∩ U n := hnext n (p n)
  have hanti : Antitone (fun n ↦ cylinder (p n).1 (p n).2) :=
    antitone_nat_of_succ_le fun n ↦ (hp n).trans inter_subset_left
  obtain ⟨z, hz⟩ := nonempty_iInter_cylinder (fun n ↦ (p n).1) (fun n ↦ (p n).2) hanti
  refine ⟨z, hF (mem_iInter.mp hz 0), mem_iInter.mpr fun n ↦ ?_⟩
  exact (hp n (mem_iInter.mp hz (n + 1))).2


/-- Every power of the discrete naturals satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set (ι → ℕ)),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hS hd
  by_contra hunc
  have hA : ¬(Set.univ : Set S).Countable := by
    simpa only [countable_univ_iff, countable_coe_iff] using hunc
  choose x hx using fun U : S ↦ (hS U U.property).2
  choose F hF using fun U : S ↦ exists_cylinder (hS U U.property).1 (hx U)
  let q : S → Finset (ι × ℕ) := fun U ↦ (F U).image (fun i ↦ (i, x U i))
  obtain ⟨r, hr⟩ := finiteSupportKernel Set.univ hA q
  obtain ⟨U, _, _, hrU, _⟩ := hr ∅ countable_empty ∅ countable_empty
  obtain ⟨V, _, hVU, hrV, havoid⟩ := hr {U} (countable_singleton U)
    ((F U : Set ι) ×ˢ (Set.univ : Set ℕ)) ((F U).countable_toSet.prod countable_univ)
  let z : ι → ℕ := fun i ↦ if i ∈ F U then x U i else x V i
  have hzU : z ∈ (U : Set (ι → ℕ)) := hF U (fun i hi ↦ by simp [z, hi])
  have hzV : z ∈ (V : Set (ι → ℕ)) := by
    apply hF V
    intro i hi
    by_cases hiU : i ∈ F U
    · have hpair : (i, x V i) ∈ q V := Finset.mem_image_of_mem _ hi
      have hroot := havoid (i, x V i) hpair ⟨hiU, mem_univ _⟩
      obtain ⟨j, hj, he⟩ := Finset.mem_image.mp (hrU hroot)
      have hji : j = i := congrArg Prod.fst he
      have hval : x U i = x V i := by simpa only [hji] using congrArg Prod.snd he
      simpa [z, hiU] using hval
    · simp [z, hiU]
  have hne : (U : Set (ι → ℕ)) ≠ (V : Set (ι → ℕ)) := by
    intro he
    exact hVU (by simpa only [mem_singleton_iff] using (Subtype.ext he).symm)
  exact Set.disjoint_left.mp (hd U.property V.property hne) hzU hzV

/-- A nonempty open set leaves some coordinate completely unrestricted. -/
theorem exists_free_coordinate [Infinite ι] {U : Set (ι → ℕ)} (hU : IsOpen U)
    {x : (ι → ℕ)} (hx : x ∈ U) :
    ∃ a : ι, ∀ n : ℕ, Function.update x a n ∈ U := by
  classical
  obtain ⟨I, A, hA, hsub⟩ := isOpen_pi_iff.mp hU x hx
  obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset I
  refine ⟨a, fun n ↦ hsub ?_⟩
  intro i hi
  have hia : i ≠ a := by intro he; exact ha (he ▸ hi)
  simpa only [Function.update_of_ne hia] using (hA i hi).2

/-- The product has no isolated points. -/
theorem no_isolated_point [Infinite ι] : ¬∃ x : (ι → ℕ), IsOpen ({x} : Set _) := by
  classical
  rintro ⟨x, hx⟩
  obtain ⟨a, ha⟩ := exists_free_coordinate hx (mem_singleton x)
  have h := congrFun (ha (x a + 1)) a
  simp at h

/-- The product is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace [Infinite ι] : ¬WeaklyLocallyCompactSpace (ι → ℕ) := by
  classical
  intro h
  let z : (ι → ℕ) := fun _ ↦ 0
  obtain ⟨K, hK, hzK⟩ := exists_compact_mem_nhds z
  obtain ⟨U, hUK, hU, hzU⟩ := mem_nhds_iff.mp hzK
  obtain ⟨a, ha⟩ := exists_free_coordinate hU hzU
  have he : (fun f : (ι → ℕ) ↦ f a) '' K = Set.univ := by
    apply Set.eq_univ_of_forall
    intro n
    exact ⟨Function.update z a n, hUK (ha n), Function.update_self a n z⟩
  have hc := hK.image (continuous_apply a)
  rw [he] at hc
  exact Set.infinite_univ (hc.finite IsDiscrete.univ)

/-- A coordinate projection gives an unbounded continuous real-valued function. -/
theorem not_pseudocompactSpace [Nonempty ι] : ¬PseudocompactSpace (ι → ℕ) := by
  intro h
  let f : C((ι → ℕ), ℝ) :=
    ⟨fun x ↦ (x (Classical.arbitrary ι) : ℝ),
      continuous_of_discreteTopology.comp (continuous_apply (Classical.arbitrary ι))⟩
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have hle : (n : ℝ) ≤ b := hb ⟨fun _ ↦ n, rfl⟩
  exact hn.not_ge hle

/-- There is a convergent sequence which is not eventually constant. -/
theorem not_sequentiallyDiscreteSpace [Infinite ι] : ¬SequentiallyDiscreteSpace (ι → ℕ) := by
  classical
  intro h
  let e : ℕ ↪ ι := Infinite.natEmbedding ι
  let z : (ι → ℕ) := fun _ ↦ 0
  let u : ℕ → (ι → ℕ) := fun n ↦ Function.update z (e n) 1
  have ht : Tendsto u atTop (𝓝 z) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    by_cases hi : ∃ k, e k = i
    · obtain ⟨k, rfl⟩ := hi
      filter_upwards [eventually_gt_atTop k] with n hn
      simp [u, Function.update_of_ne (e.injective.ne hn.ne)]
    · have hi' : ∀ n, i ≠ e n := by simpa [eq_comm] using hi
      filter_upwards [] with n
      simp [u, Function.update_of_ne (hi' n)]
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u z ht).exists
  have he := congrFun hn (e n)
  simp [u, z] at he


/-- Enlarging the index set gives a closed embedding by filling new coordinates with zero. -/
theorem exists_isClosedEmbedding {κ : Type*} (e : ι ↪ κ) :
    ∃ s : (ι → ℕ) → (κ → ℕ), IsClosedEmbedding s := by
  classical
  let r : (κ → ℕ) → (ι → ℕ) := fun f a ↦ f (e a)
  let s : (ι → ℕ) → (κ → ℕ) := fun f i ↦ if h : ∃ a, e a = i then f h.choose else 0
  have hs : Continuous s := by
    apply continuous_pi
    intro i
    dsimp [s]
    split_ifs
    · exact continuous_apply _
    · exact continuous_const
  have hr : Continuous r := continuous_pi fun a ↦ continuous_apply (e a)
  have hrs : Function.LeftInverse r s := by
    intro f
    funext a
    have he : ∃ b, e b = e a := ⟨a, rfl⟩
    simp only [r, s, dite_eq_left he]
    exact congrArg f (e.injective he.choose_spec)
  exact ⟨s, hrs.isClosedEmbedding hr hs⟩

end TopologyByExample.DiscreteNaturalsPower

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.ExactCardinalityTransfers
section _Consolidated_008

/-!
# Exact continuum cardinality under finite constructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.ExactCardinalityTransfers
universe u v
variable {X : Type u} {Y : Type v}

/-- Adding a set of size at most continuum to a continuum-sized set preserves its size. -/
theorem sum_left (hX : CardinalityContinuum X) (hY : #Y ≤ 𝔠) :
    CardinalityContinuum (X ⊕ Y) := by
  unfold CardinalityContinuum at *
  rw [mk_sum, hX, lift_continuum]
  exact add_eq_left aleph0_le_continuum (by simpa only [lift_continuum] using lift_le.2 hY)

/-- Multiplying by a nonempty set of size at most continuum preserves continuum size. -/
theorem prod_left [Nonempty Y] (hX : CardinalityContinuum X) (hY : #Y ≤ 𝔠) :
    CardinalityContinuum (X × Y) := by
  unfold CardinalityContinuum at *
  rw [mk_prod, hX, lift_continuum]
  exact mul_eq_left aleph0_le_continuum
    (by simpa only [lift_continuum] using lift_le.2 hY) (by simp [mk_ne_zero Y])

/-- Sums of two continuum-sized sets have continuum size. -/
theorem sum (hX : CardinalityContinuum X) (hY : CardinalityContinuum Y) :
    CardinalityContinuum (X ⊕ Y) := sum_left hX hY.le

/-- Products of two continuum-sized sets have continuum size. -/
theorem prod (hX : CardinalityContinuum X) (hY : CardinalityContinuum Y) :
    CardinalityContinuum (X × Y) := by
  unfold CardinalityContinuum at *
  rw [mk_prod, hX, hY, lift_continuum, lift_continuum,
    mul_eq_self aleph0_le_continuum]

/-- A smaller summand does not change continuum size. -/
theorem sum_left_less (hX : CardinalityContinuum X) (hY : CardinalityLessThanContinuum Y) :
    CardinalityContinuum (X ⊕ Y) := sum_left hX hY.le

/-- A smaller summand does not change continuum size. -/
theorem sum_right_less (hX : CardinalityLessThanContinuum X) (hY : CardinalityContinuum Y) :
    CardinalityContinuum (X ⊕ Y) := by
  unfold CardinalityContinuum
  rw [mk_congr (Equiv.sumComm X Y)]
  exact sum_left_less hY hX

/-- A nonempty smaller factor does not change continuum size. -/
theorem prod_left_less [Nonempty Y] (hX : CardinalityContinuum X)
    (hY : CardinalityLessThanContinuum Y) : CardinalityContinuum (X × Y) := prod_left hX hY.le

/-- A nonempty smaller factor does not change continuum size. -/
theorem prod_right_less [Nonempty X] (hX : CardinalityLessThanContinuum X)
    (hY : CardinalityContinuum Y) : CardinalityContinuum (X × Y) := by
  unfold CardinalityContinuum
  rw [mk_congr (Equiv.prodComm X Y)]
  exact prod_left_less hY hX

/-- A finite sum of sets smaller than continuum remains smaller than continuum. -/
theorem sum_less (hX : CardinalityLessThanContinuum X) (hY : CardinalityLessThanContinuum Y) :
    CardinalityLessThanContinuum (X ⊕ Y) := by
  unfold CardinalityLessThanContinuum at *
  rw [mk_sum]
  exact add_lt_of_lt aleph0_le_continuum
    (by simpa only [lift_continuum] using lift_lt.2 hX)
    (by simpa only [lift_continuum] using lift_lt.2 hY)

/-- A finite product of sets smaller than continuum remains smaller than continuum. -/
theorem prod_less (hX : CardinalityLessThanContinuum X) (hY : CardinalityLessThanContinuum Y) :
    CardinalityLessThanContinuum (X × Y) := by
  unfold CardinalityLessThanContinuum at *
  rw [mk_prod]
  exact mul_lt_of_lt aleph0_le_continuum
    (by simpa only [lift_continuum] using lift_lt.2 hX)
    (by simpa only [lift_continuum] using lift_lt.2 hY)

/-- Adding one point preserves continuum cardinality. -/
theorem option (hX : CardinalityContinuum X) : CardinalityContinuum (Option X) := by
  unfold CardinalityContinuum at *
  rw [mk_option, hX]
  exact add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)

/-- Adding one point preserves cardinality smaller than continuum. -/
theorem option_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (Option X) := by
  unfold CardinalityLessThanContinuum at *
  rw [mk_option]
  exact add_lt_of_lt aleph0_le_continuum hX (one_lt_aleph0.trans aleph0_lt_continuum)

/-- An open extension preserves continuum cardinality. -/
theorem openExtension (hX : CardinalityContinuum X) :
    CardinalityContinuum (OpenExtension X) := option hX

/-- A closed extension preserves continuum cardinality. -/
theorem closedExtension (hX : CardinalityContinuum X) :
    CardinalityContinuum (ClosedExtension X) := option hX

/-- A one-point compactification preserves continuum cardinality. -/
theorem onePoint (hX : CardinalityContinuum X) :
    CardinalityContinuum (OnePoint X) := option hX

/-- An open extension preserves cardinality smaller than continuum. -/
theorem openExtension_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (OpenExtension X) := option_less hX

/-- A closed extension preserves cardinality smaller than continuum. -/
theorem closedExtension_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (ClosedExtension X) := option_less hX

/-- A one-point compactification preserves cardinality smaller than continuum. -/
theorem onePoint_less (hX : CardinalityLessThanContinuum X) :
    CardinalityLessThanContinuum (OnePoint X) := option_less hX

end TopologyByExample.ExactCardinalityTransfers

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.MartinAxiomCentredSubfamily
section _Consolidated_009

/-!
# Under `MA(ℵ₁)`, uncountable families in a ccc poset have uncountable centred subfamilies

Let `P` be a ccc forcing poset and `s : ω₁ → P`. Under `MA(ℵ₁)` there is an uncountable set `F` of
indices such that `{s α | α ∈ F}` is centred
(`SetTheory.exists_uncountable_centred_of_martinsAxiom`).

The proof first finds a condition `q` such that every extension of `q` is compatible with
uncountably many `s α` (otherwise a maximal antichain of conditions compatible with only countably
many `s α` yields a contradiction), then applies `MA(ℵ₁)` to the extensions of `q` with the dense
sets "some `s α` with `α ≥ γ` lies below", `γ < ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.SetTheory

variable {P : Type} [Preorder P]

/-- An uncountable type has an element outside any countable set. -/
theorem exists_notMem_omegaOne_of_countable {I : Set OmegaOne} (hI : I.Countable) :
    ∃ β, β ∉ I := by
  by_contra h
  push Not at h
  exact not_countable (α := OmegaOne) (countable_univ_iff.1 (hI.mono fun x _ ↦ h x))

/-- In a ccc poset, a family `s : ω₁ → P` has a condition `q` all of whose extensions are
compatible with uncountably many members of the family. -/
theorem exists_forall_ge_uncountable_compatible (hccc : CCC P) (s : OmegaOne → P) :
    ∃ q : P, ∀ r, q ≤ r → ¬ {α | Compatible r (s α)}.Countable := by
  by_contra hne
  push Not at hne
  -- the conditions compatible with only countably many members
  let Bad : Set P := {r | {α | Compatible r (s α)}.Countable}
  have hBad : ∀ q : P, ∃ r ∈ Bad, q ≤ r := fun q ↦ by
    obtain ⟨r, hqr, hr⟩ := hne q
    exact ⟨r, hr, hqr⟩
  obtain ⟨A, hAB, hAmax⟩ : ∃ A ∈ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A},
      ∀ A' ∈ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A}, A ⊆ A' → A' = A := by
    have hch : ∀ c ⊆ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A}, IsChain (· ⊆ ·) c →
        ∃ ub ∈ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A}, ∀ A ∈ c, A ⊆ ub := by
      intro c hcs hc
      refine ⟨⋃₀ c, ⟨sUnion_subset fun A hA ↦ (hcs hA).1, ?_⟩, fun A hA ↦ subset_sUnion_of_mem hA⟩
      rintro p ⟨A, hA, hpA⟩ q ⟨A', hA', hqA'⟩ hpq
      rcases hc.total hA hA' with h | h
      · exact (hcs hA').2 p (h hpA) q hqA' hpq
      · exact (hcs hA).2 p hpA q (h hqA') hpq
    obtain ⟨A, hA, hAm⟩ := zorn_subset _ hch
    exact ⟨A, hA, fun A' hA' h ↦ (hAm hA' h).antisymm h⟩
  have hAc : A.Countable := hccc A hAB.2
  have hI : (⋃ r ∈ A, {α | Compatible r (s α)}).Countable :=
    hAc.biUnion fun r hr ↦ hAB.1 hr
  obtain ⟨β, hβ⟩ := exists_notMem_omegaOne_of_countable hI
  obtain ⟨r', hr'B, hr'⟩ := hBad (s β)
  by_cases hcomp : ∃ r ∈ A, Compatible r' r
  · obtain ⟨r, hrA, u, hu, hru⟩ := hcomp
    exact hβ (mem_biUnion hrA ⟨u, hru, hr'.trans hu⟩)
  · push Not at hcomp
    have hr'A : r' ∉ A := fun h ↦ hcomp r' h ⟨r', le_rfl, le_rfl⟩
    have := hAmax (insert r' A) ⟨insert_subset hr'B hAB.1, fun p hp q hq hpq ↦ ?_⟩
      (subset_insert _ _)
    · exact hr'A (this ▸ mem_insert _ _)
    · rcases hp with rfl | hp <;> rcases hq with rfl | hq
      · exact absurd rfl hpq
      · exact fun h ↦ hcomp q hq h
      · exact fun ⟨u, h1, h2⟩ ↦ hcomp p hp ⟨u, h2, h1⟩
      · exact hAB.2 p hp q hq hpq

/-- The poset of extensions of a condition `q` is again ccc. -/
theorem ccc_Ici (hccc : CCC P) (q : P) : CCC (Ici q) := by
  intro A hA
  have hinj : Set.InjOn (Subtype.val : Ici q → P) A := Subtype.val_injective.injOn
  refine countable_of_injective_of_countable_image hinj (hccc ((↑) '' A) ?_)
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab ⟨u, hau, hbu⟩
  exact hA a ha b hb (fun e ↦ hab (by rw [e])) ⟨⟨u, a.property.trans hau⟩, hau, hbu⟩

/-- **Under `MA(ℵ₁)` a family `s : ω₁ → P` in a ccc poset has an uncountable centred subfamily.** -/
theorem exists_uncountable_centred_of_martinsAxiom (hMA : MartinsAxiomKappa ℵ₁) (hccc : CCC P)
    (s : OmegaOne → P) :
    ∃ F : Set OmegaOne, ¬ F.Countable ∧
      ∀ t : Finset OmegaOne, (t : Set OmegaOne) ⊆ F → ∃ p : P, ∀ α ∈ t, s α ≤ p := by
  obtain ⟨q, hq⟩ := exists_forall_ge_uncountable_compatible hccc s
  have : Nonempty (Ici q) := ⟨⟨q, le_rfl⟩⟩
  let D : Set (Set (Ici q)) :=
    range fun γ : OmegaOne ↦ {r : Ici q | ∃ α, γ ≤ α ∧ s α ≤ r.val}
  have hO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨G, ⟨hGne, hGdir, hGlow⟩, hGD⟩ := hMA (Ici q) (ccc_Ici hccc q) D
    (by
      rintro _ ⟨γ, rfl⟩
      refine ⟨fun r r' hrr' ⟨α, hα, hsr⟩ ↦ ⟨α, hα, hsr.trans hrr'⟩, fun r ↦ ?_⟩
      obtain ⟨α, hα, hrα⟩ : ∃ α, Compatible r.val (s α) ∧ γ ≤ α := by
        by_contra h
        push Not at h
        exact hq r.val r.property ((OmegaOne.countable_Iio γ).mono fun α hα ↦ h α hα)
      obtain ⟨u, hru, hsu⟩ := hα
      exact ⟨⟨u, r.property.trans hru⟩, ⟨α, hrα, hsu⟩, hru⟩)
    ((mk_range_le).trans hO.le)
  have hex : ∀ t : Finset OmegaOne, (∀ α ∈ t, ∃ r ∈ G, s α ≤ r.val) →
      ∃ r ∈ G, ∀ α ∈ t, s α ≤ r.val := by
    intro t
    induction t using Finset.induction_on with
    | empty => intro _; obtain ⟨r, hr⟩ := hGne; exact ⟨r, hr, by simp⟩
    | insert a t _ ih =>
      intro h
      obtain ⟨r, hrG, hr⟩ := ih fun α hα ↦ h α (Finset.mem_insert_of_mem hα)
      obtain ⟨r', hr'G, hr'⟩ := h a (Finset.mem_insert_self _ _)
      obtain ⟨u, huG, hru, hr'u⟩ := hGdir r hrG r' hr'G
      refine ⟨u, huG, fun α hα ↦ ?_⟩
      rcases Finset.mem_insert.1 hα with rfl | hα
      · exact hr'.trans hr'u
      · exact (hr α hα).trans hru
  refine ⟨{α | ∃ r ∈ G, s α ≤ r.val}, fun hc ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
    obtain ⟨γ, hγ⟩ := exists_gt b
    obtain ⟨r, hrG, α, hα, hsr⟩ := hGD _ ⟨γ, rfl⟩
    exact absurd (hb ⟨r, hrG, hsr⟩) (not_le_of_gt (hγ.trans_le hα))
  · obtain ⟨r, -, hr⟩ := hex t fun α hα ↦ ht hα
    exact ⟨r.val, hr⟩

end TopologyByExample.SetTheory

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PengAnalysis
section _Consolidated_010

/-!
# Offset matrices for the Peng–Wu construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The constant column differences of Peng and Wu's Theorem 7. We phrase
uncountable disjoint families as cofinal families of increasing tuples,
from which disjoint subfamilies can be extracted by recursion. -/
def OffsetHypothesis (c : Ω → Ω → ℕ) : Prop :=
  ∀ k l : ℕ, ∀ (A : Set (Fin k → Ω)) (B : Set (Fin (l + 1) → Ω)),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
    (∀ a ∈ A, StrictMono a) → (∀ b ∈ B, StrictMono b) →
    ∃ A' ⊆ A, ∃ B' ⊆ B, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ b ∈ B', ∀ j, γ < b j) ∧ ∃ d : Fin k → Fin (l + 1) → ℤ,
      ∀ a ∈ A', ∀ b ∈ B', (∀ i, a i < b 0) → ∀ i j,
        (c (a i) (b j) : ℤ) = c (a i) (b 0) + d i j

end TopologyByExample.PengWu

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PengAnalysisWave
section _Consolidated_011

/-!
# Approximation by shifted waves in the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The parameter at a given stage cannot have a nontrivial affine relation
over the earlier parameters, even modulo the integers. -/
theorem theta_avoid (β : Ω) {q : ℤ} (hq : q ≠ 0) {a : ℝ}
    (ha : a ∈ hull (theta '' Iio β)) : (((q : ℝ) * theta β + a : ℝ) : UnitAddCircle) ≠ 0 := by
  intro he
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp he
  rw [zsmul_one] at hn
  have h := theta_fresh β (q : ℚ) (by exact_mod_cast hq) a ha
  rw [Rat.smul_def, Rat.cast_intCast, ← hn] at h
  have hone : (1 : ℝ) ∈ hull (theta '' Iio β) := Submodule.subset_span (mem_insert _ _)
  have hmem : (n : ℝ) ∈ hull (theta '' Iio β) := by
    simpa [Rat.smul_def] using (hull (theta '' Iio β)).smul_mem (n : ℚ) hone
  exact h (Submodule.subset_span (mem_insert_of_mem _ ⟨_, hmem, rfl⟩))

/-- The parameters are independent in the additive circle. -/
theorem theta_independent : LinearIndependent ℤ (fun α ↦ (theta α : UnitAddCircle)) := by
  refine linearIndependent_iff'.mpr fun s g hsum i hi ↦ ?_
  by_contra h
  let t := s.filter fun j ↦ g j ≠ 0
  have ht : t.Nonempty := ⟨i, Finset.mem_filter.mpr ⟨hi, h⟩⟩
  let β := t.max' ht
  have hb : β ∈ t := Finset.max'_mem _ _
  let a := ∑ j ∈ t.erase β, (g j : ℝ) * theta j
  have ha : a ∈ hull (theta '' Iio β) := by
    refine Submodule.sum_mem _ fun j hj ↦ ?_
    obtain ⟨hne, hj'⟩ := Finset.mem_erase.mp hj
    have hm : theta j ∈ hull (theta '' Iio β) := Submodule.subset_span
      (mem_insert_of_mem _ ⟨j, lt_of_le_of_ne (Finset.le_max' _ _ hj') hne, rfl⟩)
    simpa [Rat.smul_def] using (hull (theta '' Iio β)).smul_mem (g j : ℚ) hm
  apply theta_avoid β (Finset.mem_filter.mp hb).2 ha
  have hh : (g β : ℝ) * theta β + a = ∑ j ∈ t, (g j : ℝ) * theta j := by
    rw [add_comm]
    exact Finset.sum_erase_add _ _ hb
  rw [hh, QuotientAddGroup.mk_sum, ← hsum]
  refine (Finset.sum_congr rfl (g := fun j ↦ g j • (theta j : UnitAddCircle)) ?_).trans ?_
  · intro j _
    rw [← zsmul_eq_mul, AddCircle.coe_zsmul]
  · refine Finset.sum_subset (Finset.filter_subset _ _) ?_
    intro j hj hn
    simp only [t, Finset.mem_filter, hj, true_and, ne_eq, not_not] at hn
    rw [hn, zero_smul]

open Real in
/-- Arbitrarily short right neighbourhoods of zero see every value of the wave. -/
theorem wave_hits (y : ℝ) {r : ℝ} (hr : 0 < r) : ∃ x ∈ Ioo 0 r, wave x = y := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max r⁻¹ |y|)
  let a := π / 2 + n * (2 * π)
  have ha : max r⁻¹ |y| < a := by
    unfold a
    have hp : 1 < 2 * π := by linarith [pi_gt_three]
    have := mul_le_mul_of_nonneg_left hp.le (Nat.cast_nonneg (α := ℝ) n)
    exact hn.trans_le (by linarith [pi_pos])
  have hs : sin a = 1 := by unfold a; rw [sin_add_nat_mul_two_pi, sin_pi_div_two]
  have hy : y ∈ Icc ((a + π) * sin (a + π)) (a * sin a) := by
    rw [sin_add_pi, hs]
    have := abs_lt.mp (lt_of_le_of_lt (le_max_right _ _) ha)
    constructor <;> linarith [pi_pos]
  obtain ⟨t, ht, h⟩ := intermediate_value_Icc' (a := a) (b := a + π)
    (by linarith [pi_pos]) (f := fun x ↦ x * sin x)
    (continuous_id.mul continuous_sin).continuousOn hy
  have ht' : r⁻¹ < t := ((le_max_left _ _).trans_lt ha).trans_le ht.1
  have hp := (inv_pos.mpr hr).trans ht'
  exact ⟨t⁻¹, ⟨inv_pos.mpr hp, (inv_lt_comm₀ hp hr).mpr ht'⟩, by simpa [wave] using h⟩

/-- The periodic extension of the wave from the fundamental interval. -/
def pulse (x : ℝ) := wave (Int.fract x)

/-- Equal phases give the same value after shifting. -/
theorem pulse_shift {x y : ℝ} (h : (x : UnitAddCircle) = y) (s : ℝ) :
    pulse (x + s) = pulse (y + s) := by
  have hd : ((↑(x - y) : UnitAddCircle)) = 0 := by rw [AddCircle.coe_sub, h, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hd
  rw [zsmul_one] at hn
  unfold pulse
  rw [show x + s = y + s + n by linarith, Int.fract_add_intCast]

private theorem continuousAt_pulse {x : ℝ} (h : Int.fract x ≠ 0) : ContinuousAt pulse x := by
  have hf := continuousAt_fract (show x ≠ ↑⌊x⌋ from
    fun he ↦ h (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
  have hi := hf.inv₀ h
  exact hi.mul (Real.continuous_sin.continuousAt.comp hi)

variable {l : ℕ}

/-- At a phase where precisely the first argument is integral, the first
wave can be given an arbitrary value while all the other terms change
as little as desired. -/
theorem approximate (n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0) (s : Fin (l + 1) → ℝ)
    (hs : ∀ j : Fin l, Int.fract (-s 0 + s j.succ) ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ x : ℝ, (∑ j, (n j : ℝ) * pulse (x + s j)) ∈ U ∧
      ∀ j, Int.fract (x + s j) ≠ 0 := by
  obtain ⟨y, hy⟩ := hu
  let g := fun t : ℝ ↦ ∑ j : Fin l, (n j.succ : ℝ) * pulse (t - s 0 + s j.succ)
  have hg : ContinuousAt g 0 := by
    refine tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    exact (continuousAt_pulse (by simpa using hs j)).comp hh
  have hev : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ j : Fin l, Int.fract (t - s 0 + s j.succ) ≠ 0 := by
    refine eventually_all.mpr fun j ↦ ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    have h' : Int.fract (0 - s 0 + s j.succ) ≠ 0 := by simpa using hs j
    have hf := continuousAt_fract (show (0 : ℝ) - s 0 + s j.succ ≠ ↑⌊0 - s 0 + s j.succ⌋
      from fun he ↦ h' (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
    exact (hf.tendsto.comp hh.tendsto).eventually (isOpen_ne.mem_nhds h')
  have hv : ∀ᶠ t in 𝓝 (0 : ℝ), y - g 0 + g t ∈ U :=
    (tendsto_const_nhds.add hg).eventually (ho.mem_nhds (by simpa using hy))
  obtain ⟨r, hr, hr'⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp
    (mem_nhdsWithin_of_mem_nhds (hev.and hv))
  obtain ⟨t, ht, ht'⟩ := wave_hits ((y - g 0) / n 0) (lt_min (show 0 < r from hr) one_pos)
  obtain ⟨h₁, h₂⟩ := hr' ⟨ht.1, ht.2.trans_le (min_le_left _ _)⟩
  have hf : Int.fract (t - s 0 + s 0) = t := by
    rw [sub_add_cancel, Int.fract_eq_self.mpr ⟨ht.1.le, ht.2.trans_le (min_le_right _ _)⟩]
  refine ⟨t - s 0, ?_, Fin.cases (by rw [hf]; exact ht.1.ne') h₁⟩
  rw [Fin.sum_univ_succ, pulse, hf, ht', mul_div_cancel₀ _ (by exact_mod_cast hn)]
  exact h₂

private theorem offset_distinct {α : Ω} {b : Fin (l + 1) → Ω} (hb : StrictMono b)
    (ha : α < b 0) (d : Fin (l + 1) → ℤ) (j : Fin l) :
    Int.fract (-(theta α * d 0 + theta (b 0)) +
      (theta α * d j.succ + theta (b j.succ))) ≠ 0 := by
  have hlt := hb j.succ_pos
  let M := hull (theta '' Iio (b j.succ))
  have hm : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, ha.trans hlt, rfl⟩)
  have hk : theta (b 0) ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨_, hlt, rfl⟩)
  have hd (i) : theta α * d i ∈ M := by
    simpa [Rat.smul_def, mul_comm] using M.smul_mem (d i : ℚ) hm
  intro he
  obtain ⟨n, hn⟩ := Int.fract_eq_zero_iff.mp he
  apply theta_avoid _ (q := 1) one_ne_zero (M.sub_mem (hd j.succ) (M.add_mem (hd 0) hk))
  refine (AddCircle.coe_eq_zero_iff _).mpr ⟨n, ?_⟩
  rw [zsmul_one, hn]
  push_cast
  ring


/-- A target interval can be attained for an open set of phases and for
all nearby choices of the parameters, simultaneously. -/
theorem phase_neighbourhood {α : Ω} {b : Fin (l + 1) → Ω} (hb : StrictMono b)
    (ha : α < b 0) (d n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ O : Set UnitAddCircle, IsOpen O ∧ O.Nonempty ∧
      ∃ V ∈ 𝓝 (theta α), ∃ W ∈ 𝓝 (theta ∘ b), ∀ x : ℝ, (x : UnitAddCircle) ∈ O →
        ∀ y ∈ V, ∀ z ∈ W, (∑ j, (n j : ℝ) * pulse (x + (y * d j + z j))) ∈ U := by
  let s := fun j ↦ theta α * d j + theta (b j)
  obtain ⟨x, hx, hx'⟩ := approximate n hn s (offset_distinct hb ha d) ho hu
  let F := fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) ↦
    ∑ j, (n j : ℝ) * pulse (p.1 + (p.2.1 * d j + p.2.2 j))
  have hc : ContinuousAt F (x, theta α, theta ∘ b) := by
    refine tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul ?_
    have hh : Continuous (fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) ↦
        p.1 + (p.2.1 * d j + p.2.2 j)) := by fun_prop
    exact (continuousAt_pulse (hx' j)).tendsto.comp (hh.tendsto _)
  obtain ⟨P, hp, Q, hq, ht⟩ := mem_nhds_prod_iff.mp (hc.preimage_mem_nhds (ho.mem_nhds hx))
  obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp hq
  obtain ⟨P', hP, hP', hxP⟩ := mem_nhds_iff.mp hp
  refine ⟨(fun x : ℝ ↦ (x : UnitAddCircle)) '' P', QuotientAddGroup.isOpenMap_coe P' hP',
    ⟨_, mem_image_of_mem _ hxP⟩, V, hv, W, hw, ?_⟩
  rintro t ⟨r, hr, he⟩ y hy z hz
  simp_rw [pulse_shift (x := t) (y := r) he.symm]
  exact ht (show (r, y, z) ∈ P ×ˢ Q from ⟨hP hr, hs ⟨hy, hz⟩⟩)

end TopologyByExample.PengWu

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PengAnalysisDensity
section _Consolidated_012

/-!
# Simultaneous approximation in the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ}

private theorem condensation (A : Set (Fin k → Ω)) (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (β : Ω) :
    ∃ a ∈ A, (∀ i, β < a i) ∧ ∀ V ∈ 𝓝 (theta ∘ a), ∀ γ,
      ∃ u ∈ A, theta ∘ u ∈ V ∧ ∀ i, γ < u i := by
  choose f hf hg using fun ξ ↦ ha (max β ξ)
  by_contra! h
  have hx (ξ : Ω) : ∃ V ∈ countableBasis (Fin k → ℝ), theta ∘ f ξ ∈ V ∧
      ∃ γ, ∀ u ∈ A, theta ∘ u ∈ V → ∃ i, u i ≤ γ := by
    obtain ⟨U, hu, γ, hγ⟩ := h _ (hf ξ) (fun i ↦ (le_max_left _ _).trans_lt (hg ξ i))
    obtain ⟨V, hv, hx, hvu⟩ := (isBasis_countableBasis _).mem_nhds_iff.mp hu
    exact ⟨V, hv, hx, γ, fun u h' hu' ↦ hγ u h' (hvu hu')⟩
  choose V hv hV γ hγ using hx
  obtain ⟨_, -, hS⟩ := exists_not_bddAbove_fiber_of_mapsTo
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ)
    (f := V) (countable_countableBasis _) (fun ξ _ ↦ hv ξ)
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
  obtain ⟨η, hη, hη'⟩ := not_bddAbove_iff.mp hS (γ ξ)
  have he : V ξ = V η := Eq.trans hξ.2 (Eq.symm hη.2)
  obtain ⟨i, hi⟩ := hγ ξ _ (hf η) (he.symm ▸ hV η)
  exact (hη'.trans ((le_max_right _ _).trans_lt (hg η i))).not_ge hi

/-- Oscillation count used for the Peng–Wu generators. -/
abbrev count := osc (fun b a ↦ weight a b) traceBelow

private theorem bounded_orbit {A : Set (Fin k → Ω)} (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (hm : ∀ a ∈ A, StrictMono a) {U : Set (Fin k → UnitAddCircle)} (ho : IsOpen U)
    (hu : U.Nonempty) :
    ∃ N : ℕ, ∃ A' ⊆ A, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      ∀ a ∈ A', ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N,
        u + m • (fun i ↦ (theta (a i) : UnitAddCircle)) ∈ U := by
  choose f hf hg using ha
  choose N hN using fun ξ ↦ uniformKronecker k _ (theta_independent.comp _ (hm _ (hf ξ)).injective)
    U ho hu
  obtain ⟨n, hs⟩ := exists_not_bddAbove_fiber
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ) N
  refine ⟨n, f '' (univ ∩ N ⁻¹' {n}), image_subset_iff.mpr (fun ξ _ ↦ hf ξ), ?_, ?_⟩
  · intro γ
    obtain ⟨ξ, hξ, hh⟩ := not_bddAbove_iff.mp hs γ
    exact ⟨f ξ, mem_image_of_mem _ hξ, fun i ↦ hh.trans (hg ξ i)⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    rw [← show N ξ = n from hξ.2]
    exact hN ξ

/-- Proposition 11 of Peng and Wu, assuming the two oscillation principles.
The tuple of coordinates can be chosen strictly below the generator indices. -/
theorem simultaneous (hc : OscHypothesis count) (hd : OffsetHypothesis count)
    {A : Set (Fin k → Ω)} {B : Set (Fin (l + 1) → Ω)}
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (hb : ∀ γ, ∃ b ∈ B, ∀ j, γ < b j)
    (hma : ∀ a ∈ A, StrictMono a) (hmb : ∀ b ∈ B, StrictMono b)
    (n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0) (U : Fin k → Set ℝ)
    (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, (U i).Nonempty) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i, a i < b 0) ∧
      ∀ i, (∑ j, (n j : ℝ) * generator (b j) (a i)) ∈ U i := by
  obtain ⟨A', hA, B', hB, ha', hb', d, he⟩ := hd k l A B ha hb hma hmb
  obtain ⟨σ, hσ, -, hnearA⟩ := condensation A' ha' ⊥
  obtain ⟨δ, hδ⟩ := (finite_range σ).bddAbove
  obtain ⟨η, hη, hη', hnearB⟩ := condensation B' hb' δ
  choose O hO hne V hv W hw hhit using fun i ↦ phase_neighbourhood (hmb _ (hB hη))
    ((hδ (mem_range_self i)).trans_lt (hη' 0)) (d i) n hn (ho i) (hu i)
  let A₀ := {a ∈ A' | ∀ i, theta (a i) ∈ V i}
  let B₀ := {b ∈ B' | ∀ i, theta ∘ b ∈ W i}
  have ha₀ : ∀ γ, ∃ a ∈ A₀, ∀ i, γ < a i := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (theta ∘ σ), ∀ i, x i ∈ V i :=
      eventually_all.mpr fun i ↦ (continuous_apply i).continuousAt (hv i)
    obtain ⟨a, h, hh, h'⟩ := hnearA _ hev γ
    exact ⟨a, ⟨h, hh⟩, h'⟩
  have hb₀ : ∀ γ, ∃ b ∈ B₀, ∀ j, γ < b j := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (theta ∘ η), ∀ i, x ∈ W i := eventually_all.mpr hw
    obtain ⟨b, h, hh, h'⟩ := hnearB _ hev γ
    exact ⟨b, ⟨h, hh⟩, h'⟩
  choose t ht using hne
  obtain ⟨N, A₁, hsub, ha₁, horbit⟩ := bounded_orbit ha₀
    (fun a h ↦ hma a (hA h.1)) (isOpen_set_pi (toFinite univ) (fun i _ ↦ hO i))
    ⟨t, fun i _ ↦ ht i⟩
  let C := (fun b : Fin (l + 1) → Ω ↦ b 0) '' B₀
  have hC : ∀ γ, ∃ c ∈ C, γ < c := by
    intro γ
    obtain ⟨b, h, h'⟩ := hb₀ γ
    exact ⟨b 0, mem_image_of_mem _ h, h' 0⟩
  obtain ⟨a, ha₁', f, hf, hlt, hosc⟩ := hc k A₁ C ha₁ hC N
  obtain ⟨m, hm, hphase⟩ := horbit a ha₁' fun i ↦
    count (a i) (f 0) • (theta (a i) : UnitAddCircle)
  let m' : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  obtain ⟨b, hb₀', hb'⟩ := hf m'
  change b 0 = f m' at hb'
  have hab (i) : a i < b 0 := hb'.symm ▸ hlt i m'
  have ha₀' := hsub ha₁'
  refine ⟨a, hA ha₀'.1, b, hB hb₀'.1, hab, fun i ↦ ?_⟩
  let x := theta (a i) * count (a i) (b 0)
  have hx : (x : UnitAddCircle) ∈ O i := by
    unfold x
    rw [hb', hosc, mul_comm, ← nsmul_eq_mul, AddCircle.coe_nsmul, add_smul]
    exact hphase i trivial
  convert hhit i x hx _ (ha₀'.2 i) _ (hb₀'.2 i) using 1
  apply Finset.sum_congr rfl
  intro j _
  have hbj : a i < b j := (hab i).trans_le ((hmb b (hB hb₀'.1)).monotone (Fin.zero_le j))
  rw [generator, ite_eq_left hbj]
  have hij : (count (a i) (b j) : ℝ) = count (a i) (b 0) + (d i j : ℝ) := by
    exact_mod_cast he a ha₀'.1 b hb₀'.1 hab i j
  change _ * pulse (theta (a i) * count (a i) (b j) + theta (b j)) = _
  rw [hij, mul_add, add_assoc]
  rfl

end TopologyByExample.PengWu

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PengWalk
section _Consolidated_013

/-!
# Walks with singleton successor ladders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

theorem ladder_subset {β : Ω} (hp : ⊥ < β) : ladder β ⊆ Iio β := by
  unfold ladder
  split
  · rename_i h
    rintro _ rfl
    exact (lt_succ _).trans_eq h.choose_spec.symm
  exact cSeq_subset hp

theorem exists_ladder_ge {α β : Ω} (h : α < β) : ∃ c ∈ ladder β, α ≤ c := by
  unfold ladder
  split
  · rename_i he
    exact ⟨he.choose, rfl, lt_succ_iff.mp (he.choose_spec ▸ h)⟩
  exact exists_cSeq_ge h

theorem finite_ladder_inter {α γ : Ω} (h : γ < α) : (ladder α ∩ Iio γ).Finite := by
  unfold ladder
  split
  · exact (finite_singleton _).inter_of_left _
  exact finite_cSeq_inter h

/-- The first step from β towards α. -/
def walk (α β : Ω) := sInf {c ∈ ladder β | α ≤ c}

theorem walk_mem {α β : Ω} (h : α < β) : walk α β ∈ {c ∈ ladder β | α ≤ c} :=
  csInf_mem (exists_ladder_ge h)

theorem walk_le {α β c : Ω} (hc : c ∈ ladder β) (hac : α ≤ c) : walk α β ≤ c :=
  csInf_le (OrderBot.bddBelow _) ⟨hc, hac⟩

theorem walk_lt {α β : Ω} (h : α < β) : walk α β < β := ladder_step h

theorem le_walk {α β : Ω} (h : α < β) : α ≤ walk α β := (walk_mem h).2

/-- Greatest ladder point below α, defaulting to zero at an empty segment. -/
def foot (α β : Ω) := sSup (ladder β ∩ Iio α)

theorem foot_lt {α β : Ω} (hp : ⊥ < α) (h : α < β) : foot α β < α := by
  rcases (ladder β ∩ Iio α).eq_empty_or_nonempty with he | hn
  · simpa only [foot, he, csSup_empty] using hp
  exact (hn.csSup_mem (finite_ladder_inter h)).2

theorem le_foot {α β c : Ω} (h : α < β) (hc : c ∈ ladder β) (hca : c < α) :
    c ≤ foot α β :=
  le_csSup (finite_ladder_inter h).bddAbove ⟨hc, hca⟩

theorem trace_lt_eq {α β : Ω} (h : α < β) :
    traceBelow α β =
      insert (foot α β) ((traceBelow α (walk α β)).filter (foot α β ≤ ·)) := by
  rw [traceBelow, WellFounded.fix_eq, dite_eq_left_iff.mpr fun h' ↦ (h' h).elim]
  rfl

theorem trace_of_ge {α β : Ω} (h : ¬α < β) : traceBelow α β = ∅ := by
  rw [traceBelow, WellFounded.fix_eq, dite_eq_right_iff.mpr fun h' ↦ (h h').elim]

end TopologyByExample.PengWu

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PengTrace
section _Consolidated_014

/-!
# Lower traces for the Peng–Wu ladder

Adapted from the lower-trace arguments in MooreLSpace.Walks. The ladder of a
successor consists only of its predecessor, so the initial segment may be empty.

The original file was written by Claude (Anthropic's AI model) working under the
direction of Lucas Wiman. This adaptation was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

theorem foot_mem_traceBelow {α β : Ω} (h : α < β) :
    foot α β ∈ traceBelow α β := by
  rw [trace_lt_eq h]
  exact Finset.mem_insert_self _ _

/-- The least element of the lower trace is `foot α β`. -/
theorem min_traceBelow {α β : Ω} (h : α < β) :
    ∀ x ∈ traceBelow α β, foot α β ≤ x := by
  rw [trace_lt_eq h]
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact le_rfl
  · exact (Finset.mem_filter.1 hx).2

theorem traceBelow_self (α : Ω) : traceBelow α α = ∅ :=
  trace_of_ge (lt_irrefl α)

theorem traceBelow_lt {α : Ω} (hα : ⊥ < α) (β : Ω) : ∀ ξ ∈ traceBelow α β, ξ < α := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    by_cases h : α < β
    · rw [trace_lt_eq h]
      intro ξ hξ
      rcases Finset.mem_insert.1 hξ with rfl | hξ
      · exact foot_lt hα h
      · exact ih _ (walk_lt h) ξ (Finset.mem_filter.1 hξ).1
    · simp [trace_of_ge h]

theorem traceBelow_nonempty {α β : Ω} (h : α < β) :
    (traceBelow α β).Nonempty :=
  ⟨_, foot_mem_traceBelow h⟩

/-- Moore's Fact 1 for `⊥ < α`: lower traces concatenate along `α ≤ β ≤ γ` when separated. -/
theorem traceBelow_concat_of_bot_lt {α β γ : Ω} (hα : ⊥ < α) (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ traceBelow β γ, ∀ y ∈ traceBelow α β, x < y) :
    traceBelow α γ = traceBelow α β ∪ traceBelow β γ := by
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    rcases hαβ.eq_or_lt with rfl | hαβ
    · rw [traceBelow_self, Finset.empty_union]
    rcases hβγ.eq_or_lt with rfl | hβγ
    · rw [traceBelow_self, Finset.union_empty]
    set m := foot β γ with hm
    have hmA : ∀ y ∈ traceBelow α β, m < y := hsep m (foot_mem_traceBelow hβγ)
    have hmα : m < α :=
      (hmA _ (foot_mem_traceBelow hαβ)).trans (foot_lt hα hαβ)
    -- `ladder γ` has no element in `[α, β)`.
    have hgap : ∀ c ∈ ladder γ, c < β → c < α := fun c hc hcβ ↦
      (le_foot hβγ hc hcβ).trans_lt hmα
    have hmax : foot α γ = m := by
      have he : ladder γ ∩ Iio α = ladder γ ∩ Iio β :=
        Subset.antisymm (inter_subset_inter_right _ (Iio_subset_Iio hαβ.le))
          (fun _ hx ↦ ⟨hx.1, hgap _ hx.1 hx.2⟩)
      unfold foot
      rw [he]
      rfl
    have hwalk : walk α γ = walk β γ := by
      have h1 := walk_mem (hαβ.trans hβγ)
      have h2 := walk_mem hβγ
      refine le_antisymm (walk_le h2.1 (hαβ.le.trans h2.2)) (walk_le h1.1 ?_)
      by_contra hlt
      exact (hgap _ h1.1 (not_le.1 hlt)).not_ge h1.2
    set γ₁ := walk β γ
    have hsep' : ∀ x ∈ traceBelow β γ₁, ∀ y ∈ traceBelow α β, x < y := by
      intro x hx y hy
      by_cases hxm : m ≤ x
      · refine hsep x ?_ y hy
        rw [trace_lt_eq hβγ]
        exact Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨hx, hxm⟩)
      · exact (not_le.1 hxm).trans (hmA y hy)
    have ih' := ih γ₁ (walk_lt hβγ) (le_walk hβγ) hsep'
    rw [trace_lt_eq (hαβ.trans hβγ), hmax, hwalk, ih', trace_lt_eq hβγ, ← hm]
    ext x
    simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_union]
    constructor
    · rintro (rfl | ⟨hx | hx, hmx⟩)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl hx
      · exact Or.inr (Or.inr ⟨hx, hmx⟩)
    · rintro (hx | rfl | ⟨hx, hmx⟩)
      · exact Or.inr ⟨Or.inl hx, (hmA x hx).le⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨Or.inr hx, hmx⟩

/-- Moore's Fact 2: at a limit `δ`, the traces `L ξ δ` for `ξ` close to `δ` lie above `γ₀`. -/
theorem traceBelow_limit (δ : Ω) (hδ : IsSuccLimit δ) (γ₀ : Ω) (hγ₀ : γ₀ < δ) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ traceBelow ξ δ, γ₀ < x := by
  obtain ⟨c, hc, hsc⟩ := exists_ladder_ge (hδ.succ_lt hγ₀)
  refine ⟨c, ladder_subset (bot_le.trans_lt hγ₀) hc, fun ξ hcξ hξδ x hx ↦ ?_⟩
  exact (lt_succ γ₀).trans_le
    (hsc.trans ((le_foot hξδ hc hcξ).trans (min_traceBelow hξδ x hx)))

/-- Moore's Fact 1: lower traces concatenate along `α ≤ β ≤ γ` when separated. At `α = ⊥`
the separation hypothesis fails unless a piece is empty, since `traceBelow ⊥ β ⊆ {⊥}`. -/
theorem traceBelow_concat {α β γ : Ω} (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ traceBelow β γ, ∀ y ∈ traceBelow α β, x < y) :
    traceBelow α γ = traceBelow α β ∪ traceBelow β γ := by
  rcases (bot_le : ⊥ ≤ α).lt_or_eq with hα | rfl
  · exact traceBelow_concat_of_bot_lt hα hαβ hβγ hsep
  rcases hαβ.eq_or_lt with rfl | hαβ
  · rw [traceBelow_self, Finset.empty_union]
  rcases hβγ.eq_or_lt with rfl | hβγ
  · rw [traceBelow_self, Finset.union_empty]
  have hbot : foot ⊥ β = ⊥ := by simp [foot]
  have := hsep _ (foot_mem_traceBelow hβγ) _ (foot_mem_traceBelow hαβ)
  exact absurd (this.trans_eq hbot) not_lt_bot

/-- The lower trace satisfies the interface. -/
theorem traceBelowAxioms : LowerTraceAxioms traceBelow where
  self := traceBelow_self
  lt _ β hα := traceBelow_lt hα β
  nonempty _ _ _ h := traceBelow_nonempty h
  concat _ _ _ hαβ hβγ hsep := traceBelow_concat hαβ hβγ hsep
  limit := traceBelow_limit

end TopologyByExample.PengWu

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.PengWeight
section _Consolidated_015

/-!
# Coherence and finite fibres of the Peng–Wu weight

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open OpenProblems.Solutions.MooreLSpace

namespace PengWu

theorem weight_lt_eq {α β : Ω} (h : α < β) :
    weight α β = max (ladder β ∩ Iio α).ncard (weight α (walk α β)) := by
  rw [weight, WellFounded.fix_eq, dite_eq_left h]
  rfl

private theorem finite_steps (β : Ω) (n : ℕ) :
    {c ∈ ladder β | c < β ∧ (ladder β ∩ Iio c).ncard ≤ n}.Finite := by
  let rank (c : Ω) := (ladder β ∩ Iio c).ncard
  have hlt {c d : Ω} (hc : c ∈ ladder β) (hd : d < β) (h : c < d) : rank c < rank d := by
    apply ncard_lt_ncard _ (finite_ladder_inter hd)
    exact ⟨inter_subset_inter_right _ (Iio_subset_Iio h.le), fun he ↦
      (lt_irrefl c) (he (show c ∈ ladder β ∩ Iio d from ⟨hc, h⟩)).2⟩
  apply Set.Finite.of_finite_image (f := rank) ((finite_Iic n).subset ?_)
  · intro c hc d hd he
    exact le_antisymm (le_of_not_gt (fun h ↦ (hlt hd.1 hc.2.1 h).ne he.symm))
      (le_of_not_gt (fun h ↦ (hlt hc.1 hd.2.1 h).ne he))
  · rintro _ ⟨c, hc, rfl⟩
    exact hc.2.2

theorem finite_weight_le (β : Ω) (n : ℕ) :
    {α | α < β ∧ weight α β ≤ n}.Finite := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    refine ((finite_steps β n).biUnion (fun c hc ↦
      (ih c hc.2.1).insert c)).subset ?_
    rintro α ⟨h, hle⟩
    rw [weight_lt_eq h, max_le_iff] at hle
    have he : ladder β ∩ Iio (walk α β) ⊆ ladder β ∩ Iio α := by
      rintro d ⟨hd, hdw⟩
      exact ⟨hd, lt_of_not_ge fun h' ↦ hdw.not_ge (walk_le hd h')⟩
    exact mem_biUnion ⟨(walk_mem h).1, walk_lt h,
      (ncard_le_ncard he (finite_ladder_inter h)).trans hle.1⟩
      ((le_walk h).eq_or_lt.imp_right fun hlt ↦ ⟨hlt, hle.2⟩)

private theorem finite_weight_ne (β μ : Ω) (h : μ < β) :
    {α | α < μ ∧ weight α β ≠ weight α μ}.Finite := by
  induction β using WellFoundedLT.induction generalizing μ with
  | _ β ih =>
    let C := insert (walk μ β) (ladder β ∩ Iio μ)
    have hf : C.Finite := (finite_ladder_inter h).insert _
    have hdiff (c : Ω) (hc : c ∈ C) :
        {α | α < c ∧ α < μ ∧ weight α c ≠ weight α μ}.Finite := by
      have hcβ : c < β := by
        rcases hc with rfl | hc
        · exact walk_lt h
        · exact lt_trans hc.2 h
      rcases lt_trichotomy c μ with h' | rfl | h'
      · exact (ih μ h c h').subset fun _ ha ↦ ⟨ha.1, Ne.symm ha.2.2⟩
      · simp
      · exact (ih c hcβ μ h').subset fun _ ha ↦ ha.2
    refine ((finite_weight_le μ (ladder β ∩ Iio μ).ncard).union
      (hf.union (hf.biUnion hdiff))).subset ?_
    rintro α ⟨ha, hne⟩
    have hab := ha.trans h
    have hc : walk α β ∈ C := by
      rcases lt_or_ge (walk α β) μ with h' | h'
      · exact Or.inr ⟨(walk_mem hab).1, h'⟩
      · exact Or.inl (le_antisymm (walk_le (walk_mem h).1 (ha.le.trans (le_walk h)))
          (walk_le (walk_mem hab).1 h'))
    by_cases hn : weight α μ ≤ (ladder β ∩ Iio μ).ncard
    · exact Or.inl ⟨ha, hn⟩
    right
    rcases (le_walk hab).eq_or_lt with e | hlt
    · exact Or.inl (e.symm ▸ hc)
    refine Or.inr (mem_biUnion hc ⟨hlt, ha, fun he ↦ hne ?_⟩)
    rw [weight_lt_eq hab, he]
    exact max_eq_right ((ncard_le_ncard
      (inter_subset_inter_right _ (Iio_subset_Iio ha.le)) (finite_ladder_inter h)).trans
        (le_of_not_ge hn))

/-- The walk weights form a coherent family of finite-to-one maps. -/
theorem weight_coherent : CoherentFTO (fun b a ↦ weight a b) :=
  ⟨finite_weight_le, finite_weight_ne⟩

end PengWu

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.ScatteredAnticompact
section _Consolidated_016

/-!
# Compact-open homeomorphism groups of scattered anticompact spaces

Scatteredness makes each orbit discrete. Anticompactness makes every compact-open test
depend on the images of just finitely many points. The finite-test criterion for scattered
spaces therefore applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- The compact-open topology on the homeomorphisms of a scattered anticompact space
makes them a topological group. -/
theorem scattered_anticompact_compactOpenHomeoGroup {X : Type*} [TopologicalSpace X]
    [ScatteredSpace X] [AnticompactSpace X] : CompactOpenHomeoGroup X :=
  OpenProblems.Solutions.CompactOpenPermutations.of_scattered fun hK _ _ ↦
    Or.inl (AnticompactSpace.finite_of_isCompact _ hK)

end TopologyByExample.HomeoGroups

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
section _Consolidated_017

/-!
# Szentmiklóssy: under `MA(ℵ₁)` there is no first-countable regular `L`-space

Under `MA(ℵ₁)` every regular, hereditarily Lindelöf, first-countable space is separable
(`TopologyByExample.Szentmiklossy.separableSpace_of_martinsAxiom`).

A non-separable space has a left-separated `ω₁`-sequence `x α ∉ closure {x β | β < α}`; regularity
gives open `V α ∋ x α` whose closures miss the earlier points. The poset of finite sets `p` of
indices with `x β ∉ V α` for `α < β` in `p` is ccc: after a Δ-system argument and a thinning to
blocks of equal size and increasing position, a condensation argument in the hereditarily
Lindelöf, first-countable space finds two blocks with no obstruction between them
(`exists_pair_clear`). `MA(ℵ₁)` then provides an uncountable centred family of singleton conditions,
that is an uncountable discrete subspace, which a hereditarily Lindelöf space cannot have.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Szentmiklossy

variable {X : Type*} [TopologicalSpace X]

/-- In a hereditarily Lindelöf space, an uncountable set has a point all of whose neighbourhoods
meet it in an uncountable set. -/
theorem exists_mem_forall_nhds_uncountable [HereditarilyLindelofSpace X] {Z : Set X}
    (hZ : ¬ Z.Countable) : ∃ z ∈ Z, ∀ U ∈ 𝓝 z, ¬ (U ∩ Z).Countable := by
  by_contra h
  push Not at h
  choose! U hU hUc using h
  obtain ⟨t, htc, htZ, hcov⟩ := (HereditarilyLindelofSpace.isLindelof Z).elim_nhds_subcover U hU
  refine hZ ((htc.biUnion fun x hx ↦ hUc x (htZ x hx)).mono fun z hz ↦ ?_)
  obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 (hcov hz)
  exact mem_biUnion hx ⟨hzx, hz⟩

/-- An uncountable family of finite sets of countable ordinals contains an `ω₁`-sequence of
distinct members with a common kernel `Δ`, whose remainders have a common size `n` and lie
block-wise increasingly. -/
theorem exists_delta_block_sequence (A : Set (Finset OmegaOne)) (hA : ¬ A.Countable) :
    ∃ (Δ : Finset OmegaOne) (n : ℕ) (p : OmegaOne → Finset OmegaOne), Function.Injective p ∧
      (∀ ξ, p ξ ∈ A) ∧ (∀ ξ, Δ ⊆ p ξ) ∧ (∀ ξ, (p ξ \ Δ).card = n) ∧
      ∀ ξ ζ, ξ < ζ → ∀ a ∈ p ξ \ Δ, ∀ b ∈ p ζ \ Δ, a < b := by
  classical
  let E : Set (Set OmegaOne) := (fun p : Finset OmegaOne ↦ (p : Set OmegaOne)) '' A
  have hE : ¬ E.Countable := fun h ↦
    hA (countable_of_injective_of_countable_image Finset.coe_injective.injOn h)
  obtain ⟨C, hCE, hC, Δ₀, hΔ₀, hpair⟩ := SetTheory.exists_uncountable_delta_system E
    (by rintro _ ⟨p, -, rfl⟩; exact p.finite_toSet) hE
  let A₁ : Set (Finset OmegaOne) := {p ∈ A | (p : Set OmegaOne) ∈ C}
  have hA₁ : ¬ A₁.Countable := fun h ↦ hC
    ((h.image fun p : Finset OmegaOne ↦ (p : Set OmegaOne)).mono fun c hc ↦ by
      obtain ⟨p, hpA, rfl⟩ := hCE hc
      exact ⟨p, ⟨hpA, hc⟩, rfl⟩)
  let Δ : Finset OmegaOne := hΔ₀.toFinset
  have hpair' : ∀ p ∈ A₁, ∀ q ∈ A₁, p ≠ q → (p : Set OmegaOne) ∩ q = Δ₀ := fun p hp q hq hpq ↦
    hpair _ hp.2 _ hq.2 fun h ↦ hpq (Finset.coe_injective h)
  have hΔp : ∀ p ∈ A₁, Δ ⊆ p := by
    intro p hp
    obtain ⟨q, hq, hqp⟩ : ∃ q ∈ A₁, q ≠ p := by
      by_contra h
      push Not at h
      exact hA₁ ((countable_singleton p).mono fun q hq ↦ h q hq)
    intro d hd
    have : d ∈ (p : Set OmegaOne) ∩ q := by
      rw [hpair' p hp q hq hqp.symm]; simpa [Δ] using hd
    exact this.1
  have hdisj : ∀ p ∈ A₁, ∀ q ∈ A₁, p ≠ q → Disjoint (p \ Δ) (q \ Δ) := by
    intro p hp q hq hpq
    rw [Finset.disjoint_left]
    intro a hap haq
    have : a ∈ (p : Set OmegaOne) ∩ q := ⟨(Finset.mem_sdiff.1 hap).1, (Finset.mem_sdiff.1 haq).1⟩
    rw [hpair' p hp q hq hpq] at this
    exact (Finset.mem_sdiff.1 hap).2 (by simpa [Δ] using this)
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ¬ {p ∈ A₁ | (p \ Δ).card = n}.Countable := by
    by_contra h
    push Not at h
    have hU : (⋃ n : ℕ, {p ∈ A₁ | (p \ Δ).card = n}).Countable := countable_iUnion h
    exact hA₁ (hU.mono fun p hp ↦ mem_iUnion.2 ⟨(p \ Δ).card,
      show p ∈ {q ∈ A₁ | (q \ Δ).card = (p \ Δ).card} from ⟨hp, rfl⟩⟩)
  set A₂ : Set (Finset OmegaOne) := {p ∈ A₁ | (p \ Δ).card = n} with hA₂
  -- the next member of the sequence
  have hnext : ∀ T : Set (Finset OmegaOne), ∃ p : Finset OmegaOne, T.Countable →
      (p ∈ A₂ ∧ p ∉ T ∧ ∀ q ∈ T, ∀ a ∈ q \ Δ, ∀ b ∈ p \ Δ, a < b) := by
    intro T
    by_cases hT : T.Countable
    · have hS : (⋃ q ∈ T, ((q \ Δ : Finset OmegaOne) : Set OmegaOne)).Countable :=
        hT.biUnion fun q _ ↦ (q \ Δ).countable_toSet
      obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable hS
      have hbad : ({p ∈ A₂ | ∃ b ∈ p \ Δ, b ≤ δ}).Countable := by
        refine ((OmegaOne.countable_Iic δ).biUnion fun b _ ↦
          (Set.Subsingleton.countable (s := {p ∈ A₂ | b ∈ p \ Δ}) ?_)).mono ?_
        · intro p hp q hq
          by_contra hpq
          exact Finset.disjoint_left.1 (hdisj p hp.1.1 q hq.1.1 hpq) hp.2 hq.2
        · rintro p ⟨hpA, b, hb, hbδ⟩
          exact mem_iUnion₂.2 ⟨b, hbδ, hpA, hb⟩
      obtain ⟨p, hpA₂, hp⟩ := not_subset.1 fun h ↦ hn ((hT.union hbad).mono h)
      refine ⟨p, fun _ ↦ ⟨hpA₂, fun h ↦ hp (Or.inl h), fun q hq a ha b hb ↦ ?_⟩⟩
      have haδ : a ≤ δ := hδ (mem_iUnion₂.2 ⟨q, hq, ha⟩)
      by_contra hba
      exact hp (Or.inr ⟨hpA₂, b, hb, (not_lt.1 hba).trans haδ⟩)
    · exact ⟨∅, fun h ↦ absurd h hT⟩
  choose next hnext using hnext
  let p : OmegaOne → Finset OmegaOne :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne))
      fun ξ rec ↦ next (range fun ζ : Iio ξ ↦ rec ζ ζ.property)
  have hp : ∀ ξ, p ξ = next (range fun ζ : Iio ξ ↦ p ζ) := fun ξ ↦
    WellFounded.fix_eq _ _ _
  have hT : ∀ ξ, (range fun ζ : Iio ξ ↦ p ζ).Countable := fun ξ ↦
    have := (OmegaOne.countable_Iio ξ).to_subtype
    countable_range _
  have hspec : ∀ ξ, p ξ ∈ A₂ ∧ p ξ ∉ (range fun ζ : Iio ξ ↦ p ζ) ∧
      ∀ q ∈ (range fun ζ : Iio ξ ↦ p ζ), ∀ a ∈ q \ Δ, ∀ b ∈ p ξ \ Δ, a < b := fun ξ ↦ by
    rw [hp ξ]; exact hnext _ (hT ξ)
  refine ⟨Δ, n, p, ?_, fun ξ ↦ (hspec ξ).1.1.1, fun ξ ↦ hΔp _ (hspec ξ).1.1, fun ξ ↦
    (hspec ξ).1.2, fun ξ ζ hξζ a ha b hb ↦ (hspec ζ).2.2 _ ⟨⟨ξ, hξζ⟩, rfl⟩ a ha b hb⟩
  intro ξ ζ h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact (hspec ζ).2.1 ⟨⟨ξ, hlt⟩, h⟩
  · exact (hspec ξ).2.1 ⟨⟨ζ, hlt⟩, h.symm⟩

section Clear

variable [FirstCountableTopology X] [HereditarilyLindelofSpace X]
  {x : OmegaOne → X} {V : OmegaOne → Set X} {Q : OmegaOne → Finset OmegaOne}

/-- The core of the chain condition argument. Let `Q ξ` be finite blocks of indices, each lying
entirely above the earlier ones, and `x` an injective sequence with `x β ∉ closure (V α)` for
`β < α`. For sub-blocks `R ξ ⊆ Q ξ` of common size `n`, any two uncountable sets of indices have
uncountable subsets `A'`, `B'` such that no `x b`, `b ∈ R j` with `j ∈ B'`, lies in the closure of
any `V a` with `a ∈ Q i`, `i ∈ A'`. -/
theorem exists_clear_of_card (hx : Function.Injective x)
    (hsep : ∀ β α, β < α → x β ∉ closure (V α))
    (hQ : ∀ ξ ζ, ξ < ζ → ∀ a ∈ Q ξ, ∀ b ∈ Q ζ, a < b) (n : ℕ) :
    ∀ (R : OmegaOne → Finset OmegaOne), (∀ ξ, R ξ ⊆ Q ξ) → (∀ ξ, (R ξ).card = n) →
      ∀ A B : Set OmegaOne, ¬ A.Countable → ¬ B.Countable →
        ∃ A' ⊆ A, ∃ B' ⊆ B, ¬ A'.Countable ∧ ¬ B'.Countable ∧
          ∀ i ∈ A', ∀ j ∈ B', ∀ a ∈ Q i, ∀ b ∈ R j, x b ∉ closure (V a) := by
  induction n with
  | zero =>
    intro R _ hR A B hA hB
    refine ⟨A, subset_rfl, B, subset_rfl, hA, hB, fun i _ j _ a _ b hb ↦ ?_⟩
    simp [Finset.card_eq_zero.1 (hR j)] at hb
  | succ n ih =>
    intro R hRQ hR A B hA hB
    choose m hm using fun j ↦ Finset.card_pos.1 (by rw [hR j]; omega)
    have hmono : StrictMono m := fun j j' h ↦ hQ j j' h _ (hRQ _ (hm j)) _ (hRQ _ (hm j'))
    have hinj : Function.Injective (fun j ↦ x (m j)) := hx.comp hmono.injective
    -- a condensation point of the points `x (m j)`, `j ∈ B`
    have hZ : ¬ ((fun j ↦ x (m j)) '' B).Countable := fun h ↦
      hB (countable_of_injective_of_countable_image hinj.injOn h)
    obtain ⟨z, ⟨j₀, hj₀B, rfl⟩, hz⟩ := exists_mem_forall_nhds_uncountable hZ
    -- the indices of `A` above `j₀`
    have hA₁ : ¬ (A ∩ Ioi j₀).Countable := fun h ↦ hA
      ((h.union (OmegaOne.countable_Iic j₀)).mono fun i hi ↦
        (lt_or_ge j₀ i).elim (fun h ↦ Or.inl ⟨hi, h⟩) fun h ↦ Or.inr h)
    -- a closed set avoiding `z`
    let K : OmegaOne → Set X := fun i ↦ ⋃ a ∈ Q i, closure (V a)
    have hKc : ∀ i, IsClosed (K i) := fun i ↦
      (Q i).finite_toSet.isClosed_biUnion fun a _ ↦ isClosed_closure
    have hzK : ∀ i ∈ A ∩ Ioi j₀, x (m j₀) ∉ K i := by
      intro i hi hzi
      obtain ⟨a, ha, hza⟩ := mem_iUnion₂.1 hzi
      exact hsep _ _ (hQ j₀ i hi.2 _ (hRQ _ (hm j₀)) a ha) hza
    obtain ⟨W, hW⟩ := (𝓝 (x (m j₀))).exists_antitone_basis
    have hk : ∀ i ∈ A ∩ Ioi j₀, ∃ k, W k ⊆ (K i)ᶜ := fun i hi ↦ by
      obtain ⟨k, -, hk⟩ := hW.toHasBasis.mem_iff.1 ((hKc i).isOpen_compl.mem_nhds (hzK i hi))
      exact ⟨k, hk⟩
    obtain ⟨k, hkA⟩ : ∃ k, ¬ {i ∈ A ∩ Ioi j₀ | W k ⊆ (K i)ᶜ}.Countable := by
      by_contra h
      push Not at h
      refine hA₁ ((countable_iUnion h).mono fun i hi ↦ ?_)
      obtain ⟨k, hk⟩ := hk i hi
      exact mem_iUnion.2 ⟨k, hi, hk⟩
    -- the indices of `B` whose point lies in `W k`
    have hB₁ : ¬ {j ∈ B | x (m j) ∈ W k}.Countable := fun h ↦ by
      refine hz (W k) (hW.toHasBasis.mem_of_mem trivial) ((h.image fun j ↦ x (m j)).mono ?_)
      rintro y ⟨hyW, j, hjB, rfl⟩
      exact ⟨j, ⟨hjB, hyW⟩, rfl⟩
    obtain ⟨A', hA'A, B', hB'B, hA', hB', hAB⟩ := ih (fun j ↦ (R j).erase (m j))
      (fun j ↦ (Finset.erase_subset _ _).trans (hRQ j))
      (fun j ↦ by rw [Finset.card_erase_of_mem (hm j), hR j]; rfl) _ _ hkA hB₁
    refine ⟨A', fun i hi ↦ (hA'A hi).1.1, B', fun j hj ↦ (hB'B hj).1, hA', hB', ?_⟩
    intro i hi j hj a ha b hb
    by_cases hbm : b = m j
    · subst hbm
      intro hmem
      exact (hA'A hi).2 ((hB'B hj).2) (mem_iUnion₂.2 ⟨a, ha, hmem⟩)
    · exact hAB i hi j hj a ha b (Finset.mem_erase.2 ⟨hbm, hb⟩)

end Clear

/-- The poset: finite sets of indices `p` such that `x β ∉ V α` whenever `α < β` lie in `p`,
ordered by inclusion (larger sets are stronger). -/
abbrev Cond (x : OmegaOne → X) (V : OmegaOne → Set X) : Type :=
  {p : Finset OmegaOne // ∀ α ∈ p, ∀ β ∈ p, α < β → x β ∉ V α}

section Ccc

variable [FirstCountableTopology X] [HereditarilyLindelofSpace X]
  {x : OmegaOne → X} {V : OmegaOne → Set X}

/-- **The poset `Cond x V` has the countable chain condition.** -/
theorem Cond.ccc (hx : Function.Injective x) (hsep : ∀ β α, β < α → x β ∉ closure (V α)) :
    SetTheory.CCC (Cond x V) := by
  classical
  intro A hA
  by_contra hAc
  have hA' : ¬ (Subtype.val '' A).Countable := fun h ↦
    hAc (countable_of_injective_of_countable_image Subtype.val_injective.injOn h)
  obtain ⟨Δ, n, p, hpinj, hpA, hΔ, hcard, hblock⟩ := exists_delta_block_sequence _ hA'
  choose a haA hap using hpA
  obtain ⟨A₁, -, B₁, -, hA₁, hB₁, hAB⟩ := exists_clear_of_card hx hsep
    (Q := fun ξ ↦ p ξ \ Δ) hblock n (fun ξ ↦ p ξ \ Δ) (fun _ ↦ subset_rfl) hcard univ univ
    (not_countable (α := OmegaOne) |> fun h hc ↦ h (countable_univ_iff.1 hc))
    (not_countable (α := OmegaOne) |> fun h hc ↦ h (countable_univ_iff.1 hc))
  obtain ⟨i, hi⟩ : A₁.Nonempty :=
    ne_empty_iff_nonempty.1 fun h ↦ hA₁ (h ▸ countable_empty)
  obtain ⟨j, hj, hij⟩ : ∃ j ∈ B₁, i < j := by
    by_contra h
    push Not at h
    exact hB₁ ((OmegaOne.countable_Iic i).mono fun j hj ↦ h j hj)
  have hne : a i ≠ a j := fun h ↦
    hij.ne (hpinj ((hap i).symm.trans ((congrArg Subtype.val h).trans (hap j))))
  refine hA (a i) (haA i) (a j) (haA j) hne ⟨⟨p i ∪ p j, ?_⟩, ?_, ?_⟩
  · intro α hα β hβ hαβ
    have hi' := (a i).property
    have hj' := (a j).property
    rw [hap] at hi' hj'
    rcases Finset.mem_union.1 hα with hαi | hαj <;> rcases Finset.mem_union.1 hβ with hβi | hβj
    · exact hi' α hαi β hβi hαβ
    · by_cases hαΔ : α ∈ Δ
      · exact hj' α (hΔ j hαΔ) β hβj hαβ
      by_cases hβΔ : β ∈ Δ
      · exact hi' α hαi β (hΔ i hβΔ) hαβ
      exact fun hmem ↦ hAB i hi j hj α (Finset.mem_sdiff.2 ⟨hαi, hαΔ⟩) β
        (Finset.mem_sdiff.2 ⟨hβj, hβΔ⟩) (subset_closure hmem)
    · by_cases hαΔ : α ∈ Δ
      · exact hi' α (hΔ i hαΔ) β hβi hαβ
      by_cases hβΔ : β ∈ Δ
      · exact hj' α hαj β (hΔ j hβΔ) hαβ
      exact absurd hαβ (not_lt.2 (hblock i j hij β (Finset.mem_sdiff.2 ⟨hβi, hβΔ⟩) α
        (Finset.mem_sdiff.2 ⟨hαj, hαΔ⟩)).le)
    · exact hj' α hαj β hβj hαβ
  · change (a i).val ⊆ p i ∪ p j
    rw [hap]; exact Finset.subset_union_left
  · change (a j).val ⊆ p i ∪ p j
    rw [hap]; exact Finset.subset_union_right

end Ccc

/-- A non-separable space has a left-separated `ω₁`-sequence. -/
theorem exists_leftSeparated (hns : ¬ SeparableSpace X) :
    ∃ x : OmegaOne → X, ∀ α, x α ∉ closure (x '' Iio α) := by
  have hex : ∀ s : Set X, s.Countable → ∃ y, y ∉ closure s := fun s hs ↦ by
    by_contra h
    push Not at h
    exact hns ⟨⟨s, hs, dense_iff_closure_eq.2 (eq_univ_of_forall h)⟩⟩
  obtain ⟨y₀, -⟩ := hex ∅ countable_empty
  choose G hG using fun s : Set X ↦ show ∃ y, s.Countable → y ∉ closure s by
    by_cases hs : s.Countable
    · obtain ⟨y, hy⟩ := hex s hs
      exact ⟨y, fun _ ↦ hy⟩
    · exact ⟨y₀, fun h ↦ absurd h hs⟩
  let x : OmegaOne → X := WellFounded.fix (wellFounded_lt (α := OmegaOne))
    fun α rec ↦ G (range fun β : Iio α ↦ rec β β.property)
  have hx : ∀ α, x α = G (x '' Iio α) := fun α ↦ by
    rw [show x α = G (range fun β : Iio α ↦ x β) from WellFounded.fix_eq _ _ _]
    congr 1
    ext y
    simp
  refine ⟨x, fun α ↦ ?_⟩
  rw [hx α]
  exact hG _ ((OmegaOne.countable_Iio α).image x)

section Main

variable [RegularSpace X] [FirstCountableTopology X] [HereditarilyLindelofSpace X]

/-- **Szentmiklóssy.** Under `MA(ℵ₁)` a regular, hereditarily Lindelöf, first-countable space is
separable. -/
theorem separableSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    SeparableSpace X := by
  by_contra hns
  obtain ⟨x, hx⟩ := exists_leftSeparated hns
  -- open sets `V α ∋ x α` whose closures miss the earlier points
  have hV : ∀ α, ∃ V : Set X, IsOpen V ∧ x α ∈ V ∧ closure V ⊆ (closure (x '' Iio α))ᶜ := fun α ↦ by
    obtain ⟨N, ⟨hN, hNc⟩, hNsub⟩ := (closed_nhds_basis (x α)).mem_iff.1
      (isClosed_closure.isOpen_compl.mem_nhds (hx α))
    exact ⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.2 hN,
      (closure_minimal interior_subset hNc).trans hNsub⟩
  choose V hVo hxV hclV using hV
  have hsep : ∀ β α, β < α → x β ∉ closure (V α) := fun β α h hmem ↦
    hclV α hmem (subset_closure ⟨β, h, rfl⟩)
  have hinj : Function.Injective x := fun β α h ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact hsep β α hlt (h ▸ subset_closure (hxV α))
    · exact hsep α β hlt (h ▸ subset_closure (hxV β))
  have hccc := Cond.ccc hinj hsep
  have : Nonempty (Cond x V) := ⟨⟨∅, by simp⟩⟩
  obtain ⟨F, hF, hcent⟩ := SetTheory.exists_uncountable_centred_of_martinsAxiom hMA hccc
    fun α ↦ (⟨{α}, by simp⟩ : Cond x V)
  have hdisc : ∀ α ∈ F, ∀ β ∈ F, α < β → x β ∉ V α := by
    intro α hα β hβ hαβ
    obtain ⟨r, hr⟩ := hcent {α, β} (by simp [hα, hβ, Set.insert_subset_iff])
    have hαr : α ∈ r.val := hr α (by simp) (by simp)
    have hβr : β ∈ r.val := hr β (by simp) (by simp)
    exact r.property α hαr β hβr hαβ
  have hZ : ¬ (x '' F).Countable := fun h ↦
    hF (countable_of_injective_of_countable_image hinj.injOn h)
  obtain ⟨z, ⟨α, hαF, rfl⟩, hz⟩ := exists_mem_forall_nhds_uncountable hZ
  refine hz (V α) ?_ ((countable_singleton (x α)).mono ?_)
  · exact (hVo α).mem_nhds (hxV α)
  · rintro _ ⟨hmem, β, hβF, rfl⟩
    rcases lt_trichotomy β α with h | h | h
    · exact absurd (subset_closure hmem) (hsep β α h)
    · rw [h]; rfl
    · exact absurd hmem (hdisc α hαF β hβF h)


end Main

/-- A space with a point-countable base is first countable: the base members containing a point
form a countable neighbourhood base. -/
theorem firstCountableTopology_of_pointCountable_base {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (hpc : ∀ x : X, {U ∈ B | x ∈ U}.Countable) :
    FirstCountableTopology X :=
  ⟨fun x ↦ Filter.HasCountableBasis.isCountablyGenerated ⟨hB.nhds_hasBasis (a := x), hpc x⟩⟩

/-- **Szentmiklóssy, point-countable-base form.** Under `MA(ℵ₁)` every regular, hereditarily
Lindelöf space with a point-countable base is separable. -/
theorem separableSpace_of_pointCountable_base [RegularSpace X] [HereditarilyLindelofSpace X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (hpc : ∀ x : X, {U ∈ B | x ∈ U}.Countable) :
    SeparableSpace X :=
  have := firstCountableTopology_of_pointCountable_base hB hpc
  separableSpace_of_martinsAxiom hMA

end TopologyByExample.Szentmiklossy

end

end _Consolidated_017
