/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Exclusion
public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import TopologyByExample.Slices.FiniteT0.Homology

/-!
# Covering-dimension exclusions

These rules package the covering dimension and fundamental group comparison for the
finite T₀ study. The input is the explicitly stated open-cover consequence of
groupoid van Kampen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

universe u

private theorem finite_abelianization_of_trivialFirstHomology {X : Type u} [TopologicalSpace X]
    [Finite X] [TrivialFirstHomologySpace X] (x : X) :
    Finite (Group.Abelianization (FundamentalGroup X x)) := by
  let _ := FiniteT0.abelianization_subsingleton_of_trivialFirstHomology X x
  infer_instance

/-- A dimension-at-most-one finite T₀ space with trivial first homology has finite fundamental
groups, from the groupoid van Kampen open-cover theorem. -/
theorem dimAtMostOneSpace_trivialFirstHomology_finiteFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X]
    [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  finiteFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    (dimAtMostOneSpace_freeFundamentalGroup hcover) finite_abelianization_of_trivialFirstHomology

/-- A dimension-at-most-one finite T₀ space with trivial first homology has abelian fundamental
groups, from the groupoid van Kampen open-cover theorem. -/
theorem dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X]
    [TrivialFirstHomologySpace X] : AbelianFundamentalGroupSpace X :=
  abelianFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    (dimAtMostOneSpace_freeFundamentalGroup hcover) finite_abelianization_of_trivialFirstHomology


/-- A rationally acyclic finite T₀ space of covering dimension at most one is simply connected,
from the groupoid van Kampen open-cover theorem. -/
theorem dimAtMostOneSpace_rationallyAcyclic_simplyConnected
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X]
    [hR : RationallyAcyclicSpace X] : SimplyConnectedSpace X := by
  let _ := hR.pathConnected
  apply simplyConnected_of_freeFundamentalGroup_of_abelianization_torsion
    (dimAtMostOneSpace_freeFundamentalGroup hcover)
  intro x a
  let e := hurewiczH1 x
  obtain ⟨k, hk, h₀⟩ := FiniteT0.rationallyAcyclic_firstHomology_torsion (e a).toAdd
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨k, Nat.pos_of_ne_zero hk, e.injective ?_⟩
  rw [map_pow, map_one]
  exact h₀

/-- The torsion-free fundamental group rule. -/
def dimTorsionFreeFundamentalGroup :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "A finite T₀ space of covering dimension at most one has torsion-free π₁"
  premises := [(.dimAtMostOne, true)]
  conclusion := (.torsionFreeFundamentalGroup, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    exact dimAtMostOneSpace_torsionFreeFundamentalGroup hcover

/-- The finite fundamental group rule from trivial first homology. -/
def dimTrivialFirstHomologyFiniteFundamentalGroup :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "A finite T₀ space of covering dimension at most one with trivial H₁ has finite π₁"
  premises := [(.dimAtMostOne, true), (.trivialFirstHomology, true)]
  conclusion := (.finiteFundamentalGroup, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    have : TrivialFirstHomologySpace X := hp (.trivialFirstHomology, true) (by simp)
    exact dimAtMostOneSpace_trivialFirstHomology_finiteFundamentalGroup hcover

/-- The abelian fundamental group rule from trivial first homology. -/
def dimTrivialFirstHomologyAbelianFundamentalGroup :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "A finite T₀ space of covering dimension at most one with trivial H₁ has abelian π₁"
  premises := [(.dimAtMostOne, true), (.trivialFirstHomology, true)]
  conclusion := (.abelianFundamentalGroup, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    have : TrivialFirstHomologySpace X := hp (.trivialFirstHomology, true) (by simp)
    exact dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup hcover

/-- The simple connectivity rule from rational acyclicity. -/
def dimRationallyAcyclicSimplyConnected :
    ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u} where
  name := "Rational acyclicity in covering dimension at most one implies simple connectivity"
  premises := [(.dimAtMostOne, true), (.rationallyAcyclic, true)]
  conclusion := (.simplyConnected, true)
  sound := by
    intro X _ _ _ hcover hp
    have : DimAtMostOneSpace X := hp (.dimAtMostOne, true) (by simp)
    have : RationallyAcyclicSpace X := hp (.rationallyAcyclic, true) (by simp)
    exact dimAtMostOneSpace_rationallyAcyclic_simplyConnected hcover

/-- The finite-space exclusion rules obtained from the open-cover theorem and freeness. -/
def dimensionRules : List (ExclusionRule.{u} DoubleOverlapCoverFreeFundamentalGroup.{u}) :=
  [dimTorsionFreeFundamentalGroup, dimTrivialFirstHomologyFiniteFundamentalGroup,
    dimTrivialFirstHomologyAbelianFundamentalGroup, dimRationallyAcyclicSimplyConnected]

end TopologyByExample.FinitePoset
