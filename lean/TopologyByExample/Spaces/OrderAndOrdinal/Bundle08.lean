/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Compactness.LocallyCompact
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.Polish.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle08`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ClosedRealRaySums
section _Consolidated_001

/-!
# Closed-ray sums in the closure–complement example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.ClosedRealRaySums
open SeparatedRealSubsets ClosureComplementSubsets

/-- The standard closed ray. -/
abbrev Ray := ↥(Ici (0 : ℝ))

/-- Two closed rays and one closed interval. -/
abbrev Space := (Ray ⊕ unitInterval) ⊕ Ray

/-- Translation of a closed upper ray. -/
def upper (a : ℝ) : Ici a ≃ₜ Ray where
  toFun x := ⟨x.val - a, sub_nonneg.mpr x.property⟩
  invFun y := ⟨y.val + a, by have h : 0 ≤ y.val := y.property; change a ≤ y.val + a; linarith⟩
  left_inv x := Subtype.ext (by simp)
  right_inv y := Subtype.ext (by simp)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Reflection of a closed lower ray. -/
def lower (a : ℝ) : Iic a ≃ₜ Ray where
  toFun x := ⟨a - x.val, sub_nonneg.mpr x.property⟩
  invFun y := ⟨a - y.val, by have h : 0 ≤ y.val := y.property; change a - y.val ≤ a; linarith⟩
  left_inv x := Subtype.ext (by ring)
  right_inv y := Subtype.ext (by ring)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Two disjoint closed subsets form a topological sum inside their union. -/
def closedUnion {X : Type*} [TopologicalSpace X] (s t : Set X)
    (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    (s ∪ t : Set X) ≃ₜ s ⊕ t := by
  apply unionHomeomorph s t hd
  · have he : (Subtype.val ⁻¹' s : Set ↥(s ∪ t)) = (Subtype.val ⁻¹' t)ᶜ := by
      ext x
      exact ⟨fun h h' ↦ hd.notMem_of_mem_left h h', fun h ↦ x.property.resolve_right h⟩
    rw [he]
    exact (ht.preimage continuous_subtypeVal).isOpen_compl
  · have he : (Subtype.val ⁻¹' t : Set ↥(s ∪ t)) = (Subtype.val ⁻¹' s)ᶜ := by
      ext x
      exact ⟨fun h h' ↦ hd.notMem_of_mem_right h h', fun h ↦ x.property.resolve_left h⟩
    rw [he]
    exact (hs.preimage continuous_subtypeVal).isOpen_compl

/-- The complement of two open bounded intervals. -/
theorem complement_twoOpen : (Ioo (2 : ℝ) 4 ∪ Ioo 5 6)ᶜ =
    (Iic 2 ∪ Icc 4 5) ∪ Ici 6 := by
  ext x
  simp only [mem_compl_iff, mem_union, mem_Icc, mem_Iic, mem_Ioo, mem_Ici, not_or]
  constructor
  · rintro ⟨h24, h56⟩
    by_cases h2 : x ≤ 2
    · exact Or.inl (Or.inl h2)
    · have h4 : 4 ≤ x := le_of_not_gt (fun h ↦ h24 ⟨lt_of_not_ge h2, h⟩)
      by_cases h5 : x ≤ 5
      · exact Or.inl (Or.inr ⟨h4, h5⟩)
      · exact Or.inr (le_of_not_gt (fun h ↦ h56 ⟨lt_of_not_ge h5, h⟩))
  · rintro ((h | ⟨h4, h5⟩) | h)
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith

/-- The first ray and the bounded interval have the expected sum topology. -/
def firstPair : (Iic (2 : ℝ) ∪ Icc 4 5 : Set ℝ) ≃ₜ Ray ⊕ unitInterval :=
  (cutHomeomorph (Iic 2) (Icc 4 5) 3
    (by intro x hx; change x < 3; have h : x ≤ 2 := hx; linarith)
    (by intro x hx; change 3 < x; linarith [hx.1])).trans
    ((lower 2).sumCongr (iccHomeoI 4 5 (by norm_num)))

/-- The complementary closed set is two rays and one interval. -/
def basicHomeomorph : ((Iic (2 : ℝ) ∪ Icc 4 5) ∪ Ici 6 : Set ℝ) ≃ₜ Space :=
  (cutHomeomorph (Iic 2 ∪ Icc 4 5) (Ici 6) (11 / 2)
    (by
      rintro x (hx | hx)
      · change x < (11 : ℝ) / 2; have h : x ≤ 2 := hx; linarith
      · change x < (11 : ℝ) / 2; linarith [hx.2])
    (by intro x hx; change (11 : ℝ) / 2 < x; have h : 6 ≤ x := hx; linarith)).trans
    (firstPair.sumCongr (upper 6))

/-- Complementing the interior of the closed interior gives the basic mixed sum. -/
def complementInteriorClosureInteriorHomeomorph :
    ↥((interior (closure (interior original)))ᶜ) ≃ₜ Space :=
  (Homeomorph.setCongr ((congrArg compl interior_closure_interior_original).trans
    complement_twoOpen)).trans basicHomeomorph

/-- The complement of three separated open intervals. -/
theorem complement_threeOpen : ((Ioo (2 : ℝ) 4 ∪ Ioo 5 6) ∪ Ioo 7 8)ᶜ =
    (Iic 2 ∪ Icc 4 5) ∪ (Icc 6 7 ∪ Ici 8) := by
  rw [compl_union, complement_twoOpen]
  ext x
  simp only [mem_inter_iff, mem_compl_iff, mem_union, mem_Icc, mem_Iic, mem_Ioo, mem_Ici]
  constructor
  · rintro ⟨(h | h6), h78⟩
    · exact Or.inl h
    · by_cases h7 : x ≤ 7
      · exact Or.inr (Or.inl ⟨h6, h7⟩)
      · exact Or.inr (Or.inr (le_of_not_gt (fun h ↦ h78 ⟨lt_of_not_ge h7, h⟩)))
  · rintro (h | (h | h))
    · refine ⟨Or.inl h, ?_⟩
      rcases h with h | ⟨_, h⟩ <;> rintro ⟨ha, hb⟩ <;> linarith
    · exact ⟨Or.inr h.1, fun hx ↦ (not_lt_of_ge h.2) hx.1⟩
    · exact ⟨Or.inr (by linarith), fun hx ↦ (not_lt_of_ge h) hx.2⟩

/-- The last interval and closed ray form a sum. -/
def lastPair : (Icc (6 : ℝ) 7 ∪ Ici 8 : Set ℝ) ≃ₜ unitInterval ⊕ Ray :=
  (cutHomeomorph (Icc 6 7) (Ici 8) (15 / 2)
    (by intro x hx; change x < (15 : ℝ) / 2; linarith [hx.2])
    (by intro x hx; change (15 : ℝ) / 2 < x; have h : 8 ≤ x := hx; linarith)).trans
    ((iccHomeoI 6 7 (by norm_num)).sumCongr (upper 8))

/-- The complement of the interior of the closure adds a second compact interval. -/
def complementInteriorClosureHomeomorph : ↥((interior (closure original))ᶜ) ≃ₜ
    Space ⊕ unitInterval :=
  (Homeomorph.setCongr ((congrArg compl interior_closure_original).trans
    complement_threeOpen)).trans
    ((cutHomeomorph (Iic 2 ∪ Icc 4 5) (Icc 6 7 ∪ Ici 8) (11 / 2)
      (by
        rintro x (hx | hx)
        · change x < (11 : ℝ) / 2; have h : x ≤ 2 := hx; linarith
        · change x < (11 : ℝ) / 2; linarith [hx.2])
      (by
        rintro x (hx | hx)
        · change (11 : ℝ) / 2 < x; linarith [hx.1]
        · change (11 : ℝ) / 2 < x; have h : 8 ≤ x := hx; linarith)).trans
      ((firstPair.sumCongr (lastPair.trans (Homeomorph.sumComm _ _))).trans
        (Homeomorph.sumAssoc _ _ _).symm))

/-- Complementing the original interior retains the isolated missing point three. -/
theorem complement_interior_eq : (interior original)ᶜ =
    ((interior (closure (interior original)))ᶜ) ∪ {3} := by
  have he : interior original = interior (closure (interior original)) \ {3} := by
    rw [interior_closure_interior_original, interior_original, union_sdiff_distrib,
      Ioo_union_Ioo_eq_Ioo_sdiff_singleton (by norm_num) (by norm_num)]
    congr 1
    symm
    exact sdiff_eq_left.mpr (disjoint_singleton_right.mpr (by norm_num))
  calc
    (interior original)ᶜ = (interior (closure (interior original)) \ {3})ᶜ := congrArg compl he
    _ = _ := by rw [Set.compl_sdiff, union_comm]

/-- The complement of the original interior is the basic mixed sum plus a point. -/
def complementInteriorHomeomorph : ↥((interior original)ᶜ) ≃ₜ Space ⊕ Unit :=
  (Homeomorph.setCongr complement_interior_eq).trans
    ((closedUnion ((interior (closure (interior original)))ᶜ) {3}
      isOpen_interior.isClosed_compl isClosed_singleton
      (disjoint_singleton_right.mpr (by
        simp only [mem_compl_iff, not_not]
        rw [interior_closure_interior_original]
        norm_num))).trans
      (complementInteriorClosureInteriorHomeomorph.sumCongr (Homeomorph.homeomorphOfUnique _ _)))

end TopologyByExample.ClosedRealRaySums

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ClosedRealRayProperties
section _Consolidated_002

/-!
# Properties of the closed-ray sums

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClosedRealRaySums

/-- The mixed sum is nonempty. -/
theorem nonempty_space : Nonempty Space := inferInstance

/-- The mixed sum is metrizable. -/
theorem metrizable_space : MetrizableSpace Space := inferInstance

/-- The mixed sum has a countable basis. -/
theorem secondCountable_space : SecondCountableTopology Space := inferInstance

/-- The mixed sum is sigma-compact and weakly locally compact. -/
theorem sigmaLocallyCompact_space : SigmaCompactSpace Space ∧ WeaklyLocallyCompactSpace Space := by
  let : LocallyCompactSpace Ray := isClosed_Ici.locallyCompactSpace
  exact ⟨inferInstance, inferInstance⟩

/-- The unbounded closed-ray component prevents compactness. -/
theorem not_compact_space : ¬CompactSpace Space := by
  intro h
  have : CompactSpace Ray := (compactSpace_sum_iff.mp h).2
  exact HalfOpenInterval.not_compactSpace HalfOpenInterval.homeomorphIci.symm.compactSpace

/-- The three components make the sum disconnected. -/
theorem not_preconnected_space : ¬PreconnectedSpace Space := not_preconnectedSpace_sum

/-- Convex interval components make the sum locally arc connected. -/
theorem locallyInjectivelyPathConnected_space : LocallyInjectivelyPathConnectedSpace Space := by
  have hr := locallyInjectivelyPathConnectedSpace_of_convex (convex_Ici (0 : ℝ))
  have hi := locallyInjectivelyPathConnectedSpace_unitInterval
  exact locallyInjectivelyPathConnectedSpace_sum_iff.mpr
    ⟨locallyInjectivelyPathConnectedSpace_sum_iff.mpr ⟨hr, hi⟩, hr⟩

/-- The compact interval component contains a nonconstant path. -/
theorem not_totallyPathDisconnected_space : ¬TotallyPathDisconnectedSpace Space := by
  intro h
  have : TotallyPathDisconnectedSpace unitInterval :=
    (totallyPathDisconnectedSpace_sum_iff.mp
      (totallyPathDisconnectedSpace_sum_iff.mp h).1).2
  have h01 := TotallyPathDisconnectedSpace.eq_of_joined (0 : unitInterval) 1
    (UnitInterval.joined 0 1)
  exact zero_ne_one h01

/-- The three interval components together have continuum cardinality. -/
theorem cardinality_space : CardinalityContinuum Space := by
  unfold CardinalityContinuum Space Ray
  simp only [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.mk_Ici_real,
    Cardinal.mk_unitInterval, Cardinal.add_eq_self Cardinal.aleph0_le_continuum]

end TopologyByExample.ClosedRealRaySums

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CompactSuslinInterval
section _Consolidated_003

/-!
# A compact interval in the constructed Suslin line

This is the compact height interval already used by the Suslin Cantor cone,
selected directly from the assumed normal binary Souslin tree. Its existing
instances supply compactness, perfect normality and connectedness; it remains
nonseparable and every path is constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.SuslinProductCone

/-- A compact nondegenerate interval in the constructed nowhere-separable line. -/
abbrev Interval (h : SuslinLine.ExistsBinarySouslinTree) :=
  SuslinCantorCone.Height (SuslinLine.chosenLine h)

/-- The compact interval remains nonseparable. -/
theorem interval_not_separable (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬SeparableSpace (Interval h) :=
  SuslinCantorCone.height_not_separable (SuslinLine.chosenLine h)

end TopologyByExample.SuslinProductCone

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.DeletedDieudonnePlank
section _Consolidated_004

/-!
# The deleted Dieudonné plank

The *Dieudonné plank* is the product of the fortissimo space on `ω₁` (the countable ordinals, each
isolated, with a new point `p` whose neighbourhoods are the cocountable sets) and the convergent
sequence `[0, ω]`, modelled as `OnePoint ℕ`. The *deleted Dieudonné plank* is the plank with its
corner `(p, ∞)` removed, the subtype `DeletedDieudonnePlank`.

The points `(x, n)` with `x` a countable ordinal and `n` a natural number are isolated. A point
`(p, n)` of the right edge has the neighbourhoods of `p` in its row, and a point `(x, ∞)` of the
top edge those of `∞` in its column.

The space is zero-dimensional and scattered, as a subspace of a product of two zero-dimensional
scattered spaces. It is not normal and not countably paracompact, by the general argument for
deleted products
(`TopologyByExample.not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod`).
Its rows are copies of the fortissimo space, which is not weakly locally compact, so neither is the
plank; it does not satisfy the countable chain condition, since it maps onto the fortissimo space.
A function taking the value `m` on the whole column of the `m`-th of countably many countable
ordinals, and `0` elsewhere, is continuous and unbounded, so the plank is not pseudocompact.

## Main statements

* `TopologyByExample.DeletedDieudonnePlank.zeroDimensionalSpace`,
  `TopologyByExample.DeletedDieudonnePlank.scatteredSpace`.
* `TopologyByExample.DeletedDieudonnePlank.not_normalSpace_and_not_countablyParacompactSpace`,
  `TopologyByExample.DeletedDieudonnePlank.not_normalSpace`,
  `TopologyByExample.DeletedDieudonnePlank.not_countablyParacompactSpace`.
* `TopologyByExample.DeletedDieudonnePlank.not_weaklyLocallyCompactSpace`.
* `TopologyByExample.DeletedDieudonnePlank.not_countableChainCondition`.
* `TopologyByExample.DeletedDieudonnePlank.not_sequentialSpace`,
  `TopologyByExample.DeletedDieudonnePlank.not_sequentiallyDiscreteSpace`.
* `TopologyByExample.DeletedDieudonnePlank.not_pseudocompactSpace`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 89.

## Tags

Dieudonné plank, fortissimo space, normal, countably paracompact, pseudocompact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint Function

namespace TopologyByExample

/-- A map from a fortissimo space that takes the same value at the new point as at all but
countably many points of `X` is continuous: every set containing the new point and its value
contains all but countably many points. -/
theorem Fortissimo.continuous_of_countable {X T : Type*} [TopologicalSpace T]
    {g : Fortissimo X → T} (hg : {x : X | g x ≠ g Fortissimo.point}.Countable) : Continuous g := by
  refine continuous_def.2 fun s _ ↦ Fortissimo.isOpen_iff.2 fun hp ↦ hg.mono fun x hx ↦ ?_
  change g x ≠ g Fortissimo.point
  intro hx'
  exact hx (by rw [mem_preimage, mem_preimage, hx']; exact hp)

/-- The **deleted Dieudonné plank**: the product of the fortissimo space on `ω₁` with
`[0, ω] = OnePoint ℕ`, with its corner `(p, ∞)` removed, as a subspace. -/
abbrev DeletedDieudonnePlank : Type :=
  ↥({(Fortissimo.point, ∞)}ᶜ : Set (Fortissimo OmegaOne × OnePoint ℕ))

namespace DeletedDieudonnePlank

/-- The point `(z, n)` of the deleted plank, for `z` in the fortissimo space and a natural
number `n`. -/
def mkNat (z : Fortissimo OmegaOne) (n : ℕ) : DeletedDieudonnePlank :=
  ⟨(z, (n : OnePoint ℕ)), by simp⟩

/-- The point `(x, k)` of the deleted plank, for a countable ordinal `x` and `k ∈ [0, ω]`. -/
def mkSome (x : OmegaOne) (k : OnePoint ℕ) : DeletedDieudonnePlank :=
  ⟨((x : Fortissimo OmegaOne), k), by simp⟩

/-- Each row `z ↦ (z, n)` is continuous. -/
theorem continuous_mkNat (n : ℕ) : Continuous fun z ↦ mkNat z n :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- Each column `k ↦ (x, k)`, for a countable ordinal `x`, is continuous. -/
theorem continuous_mkSome (x : OmegaOne) : Continuous (mkSome x) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- The deleted plank is nonempty. -/
instance : Nonempty DeletedDieudonnePlank := ⟨mkNat Fortissimo.point 0⟩

/-- The deleted plank is zero-dimensional, as a subspace of a product of two zero-dimensional
spaces. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace DeletedDieudonnePlank :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

/-- The deleted plank is scattered, as a subspace of a product of two scattered spaces: the
fortissimo space on an uncountable set is almost discrete, and `[0, ω]` is a one-point
compactification of a discrete space. -/
theorem scatteredSpace : ScatteredSpace DeletedDieudonnePlank :=
  have : AlmostDiscreteSpace (Fortissimo OmegaOne) := Fortissimo.almostDiscreteSpace
  .of_injective Subtype.val_injective continuous_subtypeVal

/-- **The deleted plank is neither normal nor countably paracompact**, by the general argument for
deleted products: countably many neighbourhoods of the new point of the fortissimo space have a
common point other than it, and the natural numbers form an injective sequence converging to
`∞` in `[0, ω]`. -/
theorem not_normalSpace_and_not_countablyParacompactSpace :
    ¬NormalSpace DeletedDieudonnePlank ∧ ¬CountablyParacompactSpace DeletedDieudonnePlank :=
  not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod
    Fortissimo.exists_ne_point_forall_mem coe_injective (fun n ↦ coe_ne_infty n)
    TychonoffPlank.tendsto_coe_nat_infty

/-- **The deleted plank is not normal.** -/
theorem not_normalSpace : ¬NormalSpace DeletedDieudonnePlank :=
  not_normalSpace_and_not_countablyParacompactSpace.1

/-- **The deleted plank is not countably paracompact.** -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace DeletedDieudonnePlank :=
  not_normalSpace_and_not_countablyParacompactSpace.2

/-- The row of `0` is a closed embedding of the fortissimo space into the deleted plank. -/
theorem isClosedEmbedding_mkNat_zero : IsClosedEmbedding fun z ↦ mkNat z 0 := by
  refine ⟨IsEmbedding.of_comp (continuous_mkNat 0) (continuous_fst.comp continuous_subtypeVal)
    IsEmbedding.id, ?_⟩
  have : range (fun z ↦ mkNat z 0) =
      {d : DeletedDieudonnePlank | d.val.2 = ((0 : ℕ) : OnePoint ℕ)} := by
    ext ⟨⟨z, k⟩, hp⟩
    simp only [mem_range, mem_ofPred_eq]
    constructor
    · rintro ⟨w, hw⟩
      cases hw
      rfl
    · rintro rfl
      exact ⟨z, rfl⟩
  rw [this]
  exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The fortissimo space on an uncountable set is not weakly locally compact: a compact
neighbourhood of the new point would be finite, making the new point isolated. -/
theorem _root_.TopologyByExample.Fortissimo.not_weaklyLocallyCompactSpace {X : Type*}
    [Uncountable X] : ¬WeaklyLocallyCompactSpace (Fortissimo X) := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (Fortissimo.point : Fortissimo X)
  have hfin : (K \ {Fortissimo.point}).Finite := (Fortissimo.isCompact_iff_finite.1 hK).sdiff
  have hn : ({Fortissimo.point} : Set (Fortissimo X)) ∈ 𝓝 Fortissimo.point := by
    refine mem_of_superset (inter_mem hKn (hfin.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl))
      fun z ⟨hzK, hz⟩ ↦ ?_
    by_contra hne
    exact hz ⟨hzK, hne⟩
  exact Fortissimo.not_isOpen_singleton_point (isOpen_singleton_iff_nhds_eq_pure _ |>.2
    (le_antisymm (le_pure_iff.2 hn) (pure_le_nhds _)))

/-- **The deleted plank is not weakly locally compact**: its row of `0` is a closed copy of the
fortissimo space, which is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace DeletedDieudonnePlank :=
  fun _ ↦ Fortissimo.not_weaklyLocallyCompactSpace (X := OmegaOne)
    isClosedEmbedding_mkNat_zero.weaklyLocallyCompactSpace

/-- **The deleted plank does not satisfy the countable chain condition**: its projection onto the
fortissimo space is a continuous surjection, and the fortissimo space on an uncountable set is
almost discrete and uncountable. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedDieudonnePlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := fun h ↦ by
  have : AlmostDiscreteSpace (Fortissimo OmegaOne) := Fortissimo.almostDiscreteSpace
  refine Fortissimo.not_countable (X := OmegaOne) (AlmostDiscreteSpace.countable ?_)
  exact ccc_of_continuous_surjective (continuous_fst.comp continuous_subtypeVal)
    (fun z ↦ ⟨mkNat z 0, rfl⟩) h

/-- **The deleted plank is not sequentially discrete**: the points `(x, n)` converge to `(x, ∞)`
without reaching it. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedDieudonnePlank := by
  intro h
  have hT : Tendsto (fun n : ℕ ↦ mkSome ⊥ n) atTop (𝓝 (mkSome ⊥ ∞)) :=
    ((continuous_mkSome ⊥).tendsto ∞).comp TychonoffPlank.tendsto_coe_nat_infty
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ hT).exists
  exact coe_ne_infty n (congrArg (fun p : DeletedDieudonnePlank ↦ p.val.2) hn)

/-- **The deleted plank is not sequential.** The set of points `(x, 0)` with `x` a countable
ordinal is sequentially closed, since a sequence converging in the fortissimo space is eventually
constant; but it is not closed, since `(p, 0)` is in its closure. -/
theorem not_sequentialSpace : ¬SequentialSpace DeletedDieudonnePlank := by
  intro _
  set S := range fun x : OmegaOne ↦ mkSome x (0 : ℕ)
  have hS : IsSeqClosed S := by
    intro u d hu hd
    choose y hy using hu
    have h2 : d.val.2 = ((0 : ℕ) : OnePoint ℕ) :=
      isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal) |>.mem_of_tendsto
        hd (Eventually.of_forall fun n ↦ by rw [← hy n]; rfl)
    have h1 := Fortissimo.tendsto_nhds_iff.1
      (((continuous_fst.comp continuous_subtypeVal).tendsto d).comp hd)
    obtain ⟨n, hn⟩ := h1.exists
    refine ⟨y n, Subtype.ext (Prod.ext ?_ h2.symm)⟩
    simp only [Function.comp_apply] at hn
    rw [← hy n] at hn
    exact hn
  have hcl : mkNat Fortissimo.point 0 ∈ closure S := by
    have : (Fortissimo.point : Fortissimo OmegaOne) ∈
        closure (Fortissimo.some '' (univ : Set OmegaOne)) :=
      Fortissimo.point_mem_closure (not_countable_univ)
    exact map_mem_closure (f := fun z ↦ mkNat z 0) (continuous_mkNat 0) this
      (by rintro _ ⟨x, -, rfl⟩; exact ⟨x, rfl⟩)
  rw [hS.isClosed.closure_eq] at hcl
  obtain ⟨x, hx⟩ := hcl
  exact Fortissimo.some_ne_point x (congrArg (fun p : DeletedDieudonnePlank ↦ p.val.1) hx)

open Classical in
/-- A function on the fortissimo space on `ω₁` with countable support and unbounded values: it
takes the value `m` at the `m`-th of countably many distinct countable ordinals and `0`
elsewhere. -/
noncomputable def columnValue : Fortissimo OmegaOne → ℝ :=
  Fortissimo.rec (C := fun _ ↦ ℝ) 0 fun x ↦
    if x ∈ range (Infinite.natEmbedding OmegaOne) then
      ((invFun (Infinite.natEmbedding OmegaOne) x : ℕ) : ℝ)
    else 0

/-- `columnValue` vanishes at the new point. -/
theorem columnValue_point : columnValue Fortissimo.point = 0 :=
  rfl

/-- `columnValue` vanishes at the countable ordinals not chosen. -/
theorem columnValue_some_of_notMem {x : OmegaOne}
    (hx : x ∉ range (Infinite.natEmbedding OmegaOne)) : columnValue x = 0 := by
  classical
  change (if x ∈ range (Infinite.natEmbedding OmegaOne) then _ else _) = _
  simp [hx]

/-- `columnValue` is continuous: it vanishes at the new point and off a countable set. -/
theorem continuous_columnValue : Continuous columnValue := by
  refine Fortissimo.continuous_of_countable
    ((countable_range (Infinite.natEmbedding OmegaOne)).mono fun x hx ↦ ?_)
  by_contra h
  exact hx (by rw [columnValue_some_of_notMem h, columnValue_point])

/-- `columnValue` takes the value `m` at the `m`-th chosen countable ordinal. -/
theorem columnValue_some (m : ℕ) :
    columnValue (Infinite.natEmbedding OmegaOne m) = m := by
  classical
  have : invFun (Infinite.natEmbedding OmegaOne) (Infinite.natEmbedding OmegaOne m) = m :=
    leftInverse_invFun (Infinite.natEmbedding OmegaOne).injective m
  change (if _ ∈ range (Infinite.natEmbedding OmegaOne) then _ else _) = _
  simp [this]

/-- **The deleted plank is not pseudocompact**: the function equal to `m` on the column of the
`m`-th of countably many countable ordinals and `0` elsewhere is continuous and unbounded. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedDieudonnePlank := by
  intro h
  let f : C(DeletedDieudonnePlank, ℝ) :=
    ⟨fun d ↦ columnValue d.val.1, continuous_columnValue.comp
      (continuous_fst.comp continuous_subtypeVal)⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨m, hm⟩ := exists_nat_gt b
  have := hb ⟨mkSome (Infinite.natEmbedding OmegaOne m) ∞, rfl⟩
  have hv : f (mkSome (Infinite.natEmbedding OmegaOne m) ∞) = m := columnValue_some m
  linarith

end DeletedDieudonnePlank

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.DieudonnePlank
section _Consolidated_005

/-!
# The Dieudonné plank

The *Dieudonné plank* is the product of the fortissimo space on an uncountable set (here `ℝ`)
with the ordinal space `ω + 1`, modelled as `Set.Iio (ω + 1)`. Its *corner* is the pair of the new
point of the fortissimo space and `ω`. Removing the corner leaves an open subspace that is not
normal, by the general argument for deleted products
(`TopologyByExample.not_normalSpace_compl_singleton_prod`); hence the plank is not completely
normal.

## Main statements

* `TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace`: the plank without its
  corner is open and not normal.
* `TopologyByExample.DieudonnePlank.not_completelyNormalSpace`: the plank is not completely normal.

## Tags

Dieudonné plank, fortissimo space, completely normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint
open scoped Ordinal

namespace TopologyByExample

namespace OrdinalSpace

/-- The point `ω` of the ordinal space `ω + 1 = Set.Iio (ω + 1)`. -/
noncomputable def omegaPoint : Set.Iio (ω + 1 : Ordinal.{0}) :=
  ⟨ω, OrdinalSpace.omega0_lt_omega0_add_one⟩

/-- In the ordinal space `ω + 1`, the natural numbers form an injective sequence of points other
than `ω` converging to `ω`. -/
theorem exists_injective_tendsto_omegaPoint :
    ∃ y : ℕ → Set.Iio (ω + 1 : Ordinal.{0}), y.Injective ∧ (∀ n, y n ≠ omegaPoint) ∧
      Tendsto y atTop (𝓝 omegaPoint) := by
  have hq : TychonoffPlank.natHomeomorphIio ∞ = omegaPoint :=
    Subtype.ext TychonoffPlank.natHomeomorphIio_infty
  refine ⟨fun n ↦ TychonoffPlank.natHomeomorphIio n,
    TychonoffPlank.natHomeomorphIio.injective.comp coe_injective, fun n h ↦ ?_, ?_⟩
  · exact coe_ne_infty n (TychonoffPlank.natHomeomorphIio.injective (h.trans hq.symm))
  · rw [← hq]
    exact (TychonoffPlank.natHomeomorphIio.continuous.tendsto ∞).comp
      TychonoffPlank.tendsto_coe_nat_infty

end OrdinalSpace

namespace DieudonnePlank

/-- The corner of the Dieudonné plank: the new point of the fortissimo space, and `ω`. -/
noncomputable def corner : Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0}) :=
  (Fortissimo.point, OrdinalSpace.omegaPoint)

/-- **The deleted Dieudonné plank is an open subspace of the plank that is not normal.** The plank
without its corner is open, as the complement of a point of a Hausdorff space, and not normal: the
right edge and the top edge cannot be separated. -/
theorem isOpen_deleted_and_not_normalSpace :
    IsOpen ({corner}ᶜ : Set (Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0}))) ∧
      ¬NormalSpace ({corner}ᶜ : Set (Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0}))) := by
  refine ⟨isClosed_singleton.isOpen_compl, ?_⟩
  obtain ⟨y, -, hyq, hy⟩ := OrdinalSpace.exists_injective_tendsto_omegaPoint
  exact not_normalSpace_compl_singleton_prod Fortissimo.exists_ne_point_forall_mem hyq hy

/-- **The Dieudonné plank is not completely normal**: its subspace without the corner is not
normal. -/
theorem not_completelyNormalSpace :
    ¬CompletelyNormalSpace (Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0})) := fun _ ↦
  isOpen_deleted_and_not_normalSpace.2
    Topology.IsInducing.subtypeVal.completelyNormalSpace.toNormalSpace

end DieudonnePlank

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.DieudonnePlankCardinality
section _Consolidated_006

/-!
# Cardinally precise Dieudonné plank representatives

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Cardinal
namespace TopologyByExample.DieudonnePlankCardinality

/-- The Dieudonné plank whose first factor has cardinality aleph one. -/
abbrev AlephOnePlank := Fortissimo FortissimoCardinalities.AlephOne ×
  Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})

/-- All uncountable Fortissimo planks fail complete normality. -/
theorem not_completelyNormal {X : Type*} [Uncountable X] :
    ¬ CompletelyNormalSpace (Fortissimo X × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  intro h
  obtain ⟨y, _, hyq, hy⟩ := OrdinalSpace.exists_injective_tendsto_omegaPoint
  exact not_normalSpace_compl_singleton_prod (Fortissimo.exists_ne_point_forall_mem (Z := X)) hyq hy
    Topology.IsInducing.subtypeVal.completelyNormalSpace.toNormalSpace

/-- The exact source representative is not completely normal. -/
theorem alephOne_not_completelyNormal : ¬ CompletelyNormalSpace AlephOnePlank := by
  have : Uncountable FortissimoCardinalities.AlephOne :=
    FortissimoCardinalities.alephOne_uncountable
  exact not_completelyNormal

/-- The aleph-one plank has cardinality aleph one. -/
theorem alephOne_cardinality : Cardinal.mk AlephOnePlank = Cardinal.aleph 1 := by
  have : Infinite (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    Infinite.of_injective _ TychonoffPlank.natHomeomorphIio.injective
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : Countable (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    Function.Injective.countable TychonoffPlank.natHomeomorphIio.symm.injective
  rw [mk_prod, FortissimoCardinalities.alephOne_cardinal, mk_eq_aleph0,
    lift_aleph, lift_aleph0, Ordinal.lift_one]
  exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero

/-- Under CH the source plank has continuum cardinality. -/
theorem continuum_of_ch (h : continuum.{0} = aleph 1) : CardinalityContinuum AlephOnePlank := by
  have hc : continuum.{1} = aleph 1 := by
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{1, 0} h
  exact alephOne_cardinality.trans hc.symm

/-- Without CH the source plank is smaller than continuum. -/
theorem less_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    CardinalityLessThanContinuum AlephOnePlank := by
  have hc : aleph 1 < continuum.{0} := lt_of_le_of_ne aleph_one_le_continuum h.symm
  have hc' : lift.{1, 0} (aleph 1) < lift.{1, 0} continuum := lift_lt.mpr hc
  rw [lift_aleph, lift_continuum, Ordinal.lift_one] at hc'
  change Cardinal.mk AlephOnePlank < continuum
  rw [alephOne_cardinality]
  exact hc'

/-- Under CH the source plank is not smaller than continuum. -/
theorem not_less_of_ch (h : continuum.{0} = aleph 1) :
    ¬ CardinalityLessThanContinuum AlephOnePlank :=
  cardinalityContinuum_not_less (continuum_of_ch h)

/-- Without CH the source plank does not have continuum cardinality. -/
theorem not_continuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    ¬ CardinalityContinuum AlephOnePlank := by
  intro he
  exact (less_of_not_ch h).ne he

end TopologyByExample.DieudonnePlankCardinality

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.RealRaySums
section _Consolidated_007

/-!
# Open rays in the closure–complement example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.RealRaySums
open SeparatedRealSubsets ClosureComplementSubsets

/-- Translate an upper open ray to the positive real numbers. -/
def upperPositive (a : ℝ) : Ioi a ≃ₜ Ioi (0 : ℝ) where
  toFun x := ⟨x.val - a, sub_pos.mpr x.property⟩
  invFun y := ⟨y.val + a, by have h : 0 < y.val := y.property; change a < y.val + a; linarith⟩
  left_inv x := Subtype.ext (by simp)
  right_inv y := Subtype.ext (by simp)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Reflect a lower open ray to the positive real numbers. -/
def lowerPositive (a : ℝ) : Iio a ≃ₜ Ioi (0 : ℝ) where
  toFun x := ⟨a - x.val, sub_pos.mpr x.property⟩
  invFun y := ⟨a - y.val, by have h : 0 < y.val := y.property; change a - y.val < a; linarith⟩
  left_inv x := Subtype.ext (by ring)
  right_inv y := Subtype.ext (by ring)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Every upper open ray is a real line. -/
def upperReal (a : ℝ) : Ioi a ≃ₜ ℝ :=
  (upperPositive a).trans Real.expOrderIso.toHomeomorph.symm

/-- Every lower open ray is a real line. -/
def lowerReal (a : ℝ) : Iio a ≃ₜ ℝ :=
  (lowerPositive a).trans Real.expOrderIso.toHomeomorph.symm

/-- The complement of the two closed intervals consists of three open intervals or rays. -/
theorem complement_twoClosed : (Icc (2 : ℝ) 4 ∪ Icc 5 6)ᶜ =
    (Iio 2 ∪ Ioo 4 5) ∪ Ioi 6 := by
  ext x
  simp only [mem_compl_iff, mem_union, mem_Icc, mem_Iio, mem_Ioo, mem_Ioi, not_or]
  constructor
  · rintro ⟨h24, h56⟩
    by_cases h2 : x < 2
    · exact Or.inl (Or.inl h2)
    · have h4 : 4 < x := lt_of_not_ge (fun h ↦ h24 ⟨le_of_not_gt h2, h⟩)
      by_cases h5 : x < 5
      · exact Or.inl (Or.inr ⟨h4, h5⟩)
      · exact Or.inr (lt_of_not_ge (fun h ↦ h56 ⟨le_of_not_gt h5, h⟩))
  · rintro ((h | ⟨h4, h5⟩) | h)
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith

/-- The complement of the three closed intervals has four open components. -/
theorem complement_threeClosed : ((Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8)ᶜ =
    (Iio 2 ∪ Ioo 4 5) ∪ (Ioo 6 7 ∪ Ioi 8) := by
  rw [compl_union, complement_twoClosed]
  ext x
  simp only [mem_inter_iff, mem_compl_iff, mem_union, mem_Icc, mem_Iio, mem_Ioo, mem_Ioi]
  constructor
  · rintro ⟨(h | h6), h78⟩
    · exact Or.inl h
    · by_cases h7 : x < 7
      · exact Or.inr (Or.inl ⟨h6, h7⟩)
      · exact Or.inr (Or.inr (lt_of_not_ge (fun h ↦ h78 ⟨le_of_not_gt h7, h⟩)))
  · rintro (h | (h | h))
    · refine ⟨Or.inl h, ?_⟩
      rcases h with h | ⟨_, h⟩ <;> rintro ⟨ha, hb⟩ <;> linarith
    · exact ⟨Or.inr h.1, fun hx ↦ (not_lt_of_ge hx.1) h.2⟩
    · exact ⟨Or.inr (by linarith), fun hx ↦ (not_lt_of_ge hx.2) h⟩

/-- The left ray and next bounded interval form two real lines. -/
def firstPair : (Iio (2 : ℝ) ∪ Ioo 4 5 : Set ℝ) ≃ₜ ℝ ⊕ ℝ :=
  (cutHomeomorph (Iio 2) (Ioo 4 5) 3
    (by intro x hx; change x < 3; have h : x < 2 := hx; linarith)
    (by intro x hx; change 3 < x; linarith [hx.1])).trans
    ((lowerReal 2).sumCongr (intervalReal 4 5 (by norm_num)))

/-- The next bounded interval and the right ray form two real lines. -/
def lastPair : (Ioo (6 : ℝ) 7 ∪ Ioi 8 : Set ℝ) ≃ₜ ℝ ⊕ ℝ :=
  (cutHomeomorph (Ioo 6 7) (Ioi 8) (15 / 2)
    (by intro x hx; change x < (15 : ℝ) / 2; linarith [hx.2])
    (by intro x hx; change (15 : ℝ) / 2 < x; have h : 8 < x := hx; linarith)).trans
    ((intervalReal 6 7 (by norm_num)).sumCongr (upperReal 8))

/-- Complementing the closed interior gives the same three-real-line type. -/
def complementClosureInteriorHomeomorph : ↥((closure (interior original))ᶜ) ≃ₜ (ℝ ⊕ ℝ) ⊕ ℝ :=
  (Homeomorph.setCongr (congrArg compl closure_interior_original |>.trans
    complement_twoClosed)).trans
    ((cutHomeomorph (Iio 2 ∪ Ioo 4 5) (Ioi 6) (11 / 2)
      (by
        rintro x (hx | hx)
        · change x < (11 : ℝ) / 2; have h : x < 2 := hx; linarith
        · change x < (11 : ℝ) / 2; linarith [hx.2])
      (by intro x hx; change (11 : ℝ) / 2 < x; have h : 6 < x := hx; linarith)).trans
      (firstPair.sumCongr (upperReal 6)))

/-- Complementing the closed interior of the closure gives four real lines. -/
def complementClosureInteriorClosureHomeomorph : ↥((closure (interior (closure original)))ᶜ) ≃ₜ
    (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ) :=
  (Homeomorph.setCongr (congrArg compl closure_interior_closure_original |>.trans
    complement_threeClosed)).trans
    ((cutHomeomorph (Iio 2 ∪ Ioo 4 5) (Ioo 6 7 ∪ Ioi 8) (11 / 2)
      (by
        rintro x (hx | hx)
        · change x < (11 : ℝ) / 2; have h : x < 2 := hx; linarith
        · change x < (11 : ℝ) / 2; linarith [hx.2])
      (by
        rintro x (hx | hx)
        · change (11 : ℝ) / 2 < x; linarith [hx.1]
        · change (11 : ℝ) / 2 < x; have h : 8 < x := hx; linarith)).trans
      (firstPair.sumCongr lastPair))

end TopologyByExample.RealRaySums

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.ThomasPlank
section _Consolidated_008

/-!
# The Thomas plank

The *Thomas plank* is the product of the Fort space on `ℝ` (the one-point compactification
`OnePoint (WithDiscreteTopology ℝ)` of the discrete reals) and the convergent sequence
`[0, ω] = OnePoint ℕ`, with its corner `(∞, ∞)` removed: the subtype `ThomasPlank`.

Its rows `{(x, n)}` are copies of the Fort space and its columns `{(x, k)}` for real `x` are copies
of `[0, ω]`. It is an open subspace of a compact Hausdorff, zero-dimensional and scattered space,
so it is weakly locally compact, totally separated and scattered. It is not first countable, since
the Fort space on an uncountable set is not, and it does not satisfy the countable chain condition,
since it maps onto that Fort space. It is neither normal nor countably paracompact, by the general
argument for deleted products. The function equal to `m` at the point `(m, m)` and `0` elsewhere
is continuous, since these points are isolated and form a closed set, and it is unbounded; so the
plank is not pseudocompact.

## Main statements

* `TopologyByExample.ThomasPlank.totallySeparatedSpace`,
  `TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace`,
  `TopologyByExample.ThomasPlank.scatteredSpace`.
* `TopologyByExample.ThomasPlank.frechetUrysohnSpace`: it is Fréchet–Urysohn.
* `TopologyByExample.ThomasPlank.not_firstCountableTopology`.
* `TopologyByExample.ThomasPlank.not_countableChainCondition`.
* `TopologyByExample.ThomasPlank.not_normalSpace`,
  `TopologyByExample.ThomasPlank.not_countablyParacompactSpace`.
* `TopologyByExample.ThomasPlank.not_pseudocompactSpace`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 93.

## Tags

Thomas plank, Fort space, normal, countably paracompact, pseudocompact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint Function

namespace TopologyByExample

/-- **The Fort space is Fréchet–Urysohn.** If `∞` lies in the closure of a set `s` not containing
it, then `s` has infinitely many points of `X` (a finite set of them is closed), and an injective
sequence of them converges to `∞`. -/
theorem FortSpaces.frechetUrysohnSpace {X : Type*} [TopologicalSpace X] [DiscreteTopology X] :
    FrechetUrysohnSpace (OnePoint X) := by
  refine ⟨fun s z hz ↦ ?_⟩
  by_cases hzs : z ∈ s
  · exact ⟨fun _ ↦ z, fun _ ↦ hzs, tendsto_const_nhds⟩
  induction z using OnePoint.rec with
  | coe x =>
    exact absurd (mem_closure_iff.1 hz _ (FortSpaces.isOpen_singleton_coe x) rfl) fun ⟨w, hw, hws⟩ ↦
      hzs (mem_singleton_iff.1 hw ▸ hws)
  | infty =>
    have hinf : ((↑) ⁻¹' s : Set X).Infinite := by
      intro hfin
      have hsub : s ⊆ (↑) '' ((↑) ⁻¹' s : Set X) := fun w hw ↦ by
        induction w using OnePoint.rec with
        | infty => exact absurd hw hzs
        | coe x => exact ⟨x, hw, rfl⟩
      have := closure_minimal hsub (hfin.image _).isClosed hz
      obtain ⟨x, -, hx⟩ := this
      exact OnePoint.coe_ne_infty x hx
    let e := hinf.natEmbedding
    exact ⟨fun n ↦ ((e n : X) : OnePoint X), fun n ↦ (e n).property,
      FortSpaces.tendsto_infty_of_injective
        (OnePoint.coe_injective.comp (Subtype.val_injective.comp e.injective))⟩

/-- A point in the image of an open embedding of a Fréchet–Urysohn space is the limit of a sequence
from every set whose closure contains it. -/
theorem mem_seqClosure_of_isOpenEmbedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [FrechetUrysohnSpace Y] {f : Y → X} (hf : IsOpenEmbedding f) {s : Set X} {y : Y}
    (h : f y ∈ closure s) : f y ∈ seqClosure s := by
  have h' : f y ∈ closure (s ∩ range f) := by
    rw [mem_closure_iff_nhds] at h ⊢
    intro t ht
    obtain ⟨w, hw⟩ := h (t ∩ range f) (inter_mem ht (hf.isOpen_range.mem_nhds (mem_range_self y)))
    exact ⟨w, hw.1.1, hw.2, hw.1.2⟩
  have hy : y ∈ closure (f ⁻¹' s) := by
    rw [hf.isInducing.closure_eq_preimage_closure_image, image_preimage_eq_inter_range]
    exact h'
  obtain ⟨u, hu, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hy
  exact ⟨f ∘ u, hu, (hf.continuous.tendsto y).comp hlim⟩

/-- A real function vanishing off a closed set of isolated points is continuous. -/
theorem continuous_of_isClosed_of_isOpen_singleton {Z : Type*} [TopologicalSpace Z] {S : Set Z}
    (hS : IsClosed S) (hiso : ∀ z ∈ S, IsOpen ({z} : Set Z)) {f : Z → ℝ}
    (hf : ∀ z ∉ S, f z = 0) : Continuous f := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  by_cases hz : z ∈ S
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure z).1 (hiso z hz)]
    exact tendsto_pure_nhds f z
  · exact (continuousAt_const (y := (0 : ℝ))).congr
      (mem_of_superset (hS.isOpen_compl.mem_nhds hz) fun w hw ↦ (hf w hw).symm)

/-- The **Thomas plank**: the product of the Fort space on `ℝ` with `[0, ω] = OnePoint ℕ`, with its
corner `(∞, ∞)` removed, as a subspace. -/
abbrev ThomasPlank : Type :=
  ↥({(∞, ∞)}ᶜ : Set (OnePoint (WithDiscreteTopology ℝ) × OnePoint ℕ))

namespace ThomasPlank

/-- The discrete reals are uncountable. -/
instance : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩

/-- The point `(z, n)` of the plank, for `z` in the Fort space and a natural number `n`. -/
def mkNat (z : OnePoint (WithDiscreteTopology ℝ)) (n : ℕ) : ThomasPlank :=
  ⟨(z, (n : OnePoint ℕ)), by simp⟩

/-- Each row `z ↦ (z, n)` is continuous. -/
theorem continuous_mkNat (n : ℕ) : Continuous fun z ↦ mkNat z n :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The plank is nonempty. -/
instance : Nonempty ThomasPlank := ⟨mkNat ∞ 0⟩

/-- The plank is zero-dimensional, as a subspace of a product of two zero-dimensional spaces. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace ThomasPlank :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

/-- The plank is totally separated, being zero-dimensional and T₀. -/
instance totallySeparatedSpace : TotallySeparatedSpace ThomasPlank :=
  inferInstance

/-- The plank is weakly locally compact: it is an open subspace of the compact Hausdorff product,
hence locally compact. -/
instance weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace ThomasPlank :=
  have := (isClosed_singleton (x := ((∞, ∞) : OnePoint (WithDiscreteTopology ℝ) × OnePoint ℕ)))
    |>.isOpen_compl.locallyCompactSpace
  inferInstance

/-- The plank is scattered, as a subspace of a product of two scattered spaces (each a Fort space,
which is almost discrete). -/
theorem scatteredSpace : ScatteredSpace ThomasPlank :=
  have : AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) := FortSpaces.almostDiscreteSpace
  have : AlmostDiscreteSpace (OnePoint ℕ) := FortSpaces.almostDiscreteSpace
  .of_injective Subtype.val_injective continuous_subtypeVal

/-- Each column `k ↦ (x, k)`, for a real `x`, is continuous. -/
theorem continuous_mkCoe (x : WithDiscreteTopology ℝ) :
    Continuous fun k : OnePoint ℕ ↦
      (⟨((x : OnePoint (WithDiscreteTopology ℝ)), k), by simp⟩ : ThomasPlank) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Each row is an open embedding of the Fort space on `ℝ` into the plank. -/
theorem isOpenEmbedding_mkNat (n : ℕ) : IsOpenEmbedding fun z ↦ mkNat z n := by
  refine ⟨IsEmbedding.of_comp (continuous_mkNat n) (continuous_fst.comp continuous_subtypeVal)
    IsEmbedding.id, ?_⟩
  have : range (fun z ↦ mkNat z n) = {d : ThomasPlank | d.val.2 = (n : OnePoint ℕ)} := by
    ext ⟨⟨z, k⟩, hp⟩
    simp only [mem_range, mem_ofPred_eq]
    constructor
    · rintro ⟨w, hw⟩
      cases hw
      rfl
    · rintro rfl
      exact ⟨z, rfl⟩
  rw [this]
  exact (FortSpaces.isOpen_singleton_coe n).preimage (continuous_snd.comp continuous_subtypeVal)

/-- Each column over a real `x` is an open embedding of `[0, ω]` into the plank. -/
theorem isOpenEmbedding_mkCoe (x : WithDiscreteTopology ℝ) :
    IsOpenEmbedding fun k : OnePoint ℕ ↦
      (⟨((x : OnePoint (WithDiscreteTopology ℝ)), k), by simp⟩ : ThomasPlank) := by
  refine ⟨IsEmbedding.of_comp (continuous_mkCoe x) (continuous_snd.comp continuous_subtypeVal)
    IsEmbedding.id, ?_⟩
  have : range (fun k : OnePoint ℕ ↦
      (⟨((x : OnePoint (WithDiscreteTopology ℝ)), k), by simp⟩ : ThomasPlank)) =
      {d : ThomasPlank | d.val.1 = (x : OnePoint (WithDiscreteTopology ℝ))} := by
    ext ⟨⟨z, k⟩, hp⟩
    simp only [mem_range, mem_ofPred_eq]
    constructor
    · rintro ⟨w, hw⟩
      cases hw
      rfl
    · rintro rfl
      exact ⟨k, rfl⟩
  rw [this]
  exact (FortSpaces.isOpen_singleton_coe x).preimage (continuous_fst.comp continuous_subtypeVal)

/-- **The plank is Fréchet–Urysohn.** Every point lies in an open row, a copy of the Fort space on
`ℝ`, or (on the top edge) in an open column, a copy of `[0, ω]`; both are Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace ThomasPlank := by
  have : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) := FortSpaces.frechetUrysohnSpace
  have : FrechetUrysohnSpace (OnePoint ℕ) := FortSpaces.frechetUrysohnSpace
  refine ⟨fun s d hd ↦ ?_⟩
  obtain ⟨⟨a, k⟩, hp⟩ := d
  induction k using OnePoint.rec with
  | coe n => exact mem_seqClosure_of_isOpenEmbedding (isOpenEmbedding_mkNat n) (y := a) hd
  | infty =>
    induction a using OnePoint.rec with
    | infty => exact absurd rfl hp
    | coe x => exact mem_seqClosure_of_isOpenEmbedding (isOpenEmbedding_mkCoe x) (y := ∞) hd

/-- The row of `0` is an embedding of the Fort space into the plank. -/
theorem isEmbedding_mkNat_zero : IsEmbedding fun z ↦ mkNat z 0 :=
  IsEmbedding.of_comp (continuous_mkNat 0) (continuous_fst.comp continuous_subtypeVal)
    IsEmbedding.id

/-- **The plank is not first countable**: its row of `0` is a copy of the Fort space on `ℝ`, which
is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology ThomasPlank := fun _ ↦
  FortSpaces.not_firstCountableTopology (X := WithDiscreteTopology ℝ)
    isEmbedding_mkNat_zero.isInducing.firstCountableTopology

/-- **The plank does not satisfy the countable chain condition**: its projection onto the Fort
space on `ℝ` is a continuous surjection, and that Fort space does not satisfy it. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := fun h ↦
  FortSpaces.not_countableChainCondition (X := WithDiscreteTopology ℝ)
    (ccc_of_continuous_surjective (continuous_fst.comp continuous_subtypeVal)
      (fun z ↦ ⟨mkNat z 0, rfl⟩) h)

/-- **The plank is neither normal nor countably paracompact**, by the general argument for deleted
products: countably many neighbourhoods of `∞` in the Fort space on `ℝ` have a common real point,
and the natural numbers form an injective sequence converging to `∞` in `[0, ω]`. -/
theorem not_normalSpace_and_not_countablyParacompactSpace :
    ¬NormalSpace ThomasPlank ∧ ¬CountablyParacompactSpace ThomasPlank :=
  not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod
    FortSpaces.exists_ne_infty_forall_mem coe_injective (fun n ↦ coe_ne_infty n)
    TychonoffPlank.tendsto_coe_nat_infty

/-- **The plank is not normal.** -/
theorem not_normalSpace : ¬NormalSpace ThomasPlank :=
  not_normalSpace_and_not_countablyParacompactSpace.1

/-- **The plank is not countably paracompact.** -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace ThomasPlank :=
  not_normalSpace_and_not_countablyParacompactSpace.2

/-- The diagonal points `(eₘ, m)`, for an injective sequence `e` of reals. -/
noncomputable def diag (m : ℕ) : ThomasPlank :=
  mkNat ((Infinite.natEmbedding (WithDiscreteTopology ℝ) m : WithDiscreteTopology ℝ)) m

/-- The diagonal points are distinct. -/
theorem diag_injective : Injective diag := fun _ _ h ↦
  coe_injective (congrArg (fun d : ThomasPlank ↦ d.val.2) h)

/-- Each diagonal point is isolated. -/
theorem isOpen_singleton_diag (m : ℕ) : IsOpen ({diag m} : Set ThomasPlank) := by
  have h : IsOpen (({(Infinite.natEmbedding (WithDiscreteTopology ℝ) m :
      OnePoint (WithDiscreteTopology ℝ))} : Set (OnePoint (WithDiscreteTopology ℝ))) ×ˢ
      ({(m : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
    (FortSpaces.isOpen_singleton_coe _).prod (FortSpaces.isOpen_singleton_coe _)
  convert h.preimage continuous_subtypeVal using 1
  ext d
  simp only [mem_singleton_iff, mem_preimage, mem_prod]
  constructor
  · rintro rfl
    exact ⟨rfl, rfl⟩
  · intro hd
    exact Subtype.ext (Prod.ext hd.1 hd.2)

/-- The diagonal points form a closed set: each point of the plank has a neighbourhood (its row,
or for a point of the top edge its column) containing at most one of them. -/
theorem isClosed_range_diag : IsClosed (range diag) := by
  rw [← iUnion_singleton_eq_range]
  refine LocallyFinite.isClosed_iUnion (fun d ↦ ?_) fun _ ↦ isClosed_singleton
  obtain ⟨⟨a, k⟩, hd⟩ := d
  induction k using OnePoint.rec with
  | coe n =>
    refine ⟨{d' : ThomasPlank | d'.val.2 = (n : OnePoint ℕ)},
      ((FortSpaces.isOpen_singleton_coe n).preimage
        (continuous_snd.comp continuous_subtypeVal)).mem_nhds rfl, ?_⟩
    refine (finite_singleton n).subset fun m ⟨_, hm, hm'⟩ ↦ ?_
    rw [mem_singleton_iff.1 hm] at hm'
    exact coe_injective hm'
  | infty =>
    induction a using OnePoint.rec with
    | infty => exact absurd rfl hd
    | coe r =>
      refine ⟨{d' : ThomasPlank | d'.val.1 = (r : OnePoint (WithDiscreteTopology ℝ))},
        ((FortSpaces.isOpen_singleton_coe r).preimage
          (continuous_fst.comp continuous_subtypeVal)).mem_nhds rfl, ?_⟩
      refine Subsingleton.finite fun m ⟨_, hm, hm'⟩ m' ⟨_, hm₂, hm₂'⟩ ↦ ?_
      rw [mem_singleton_iff.1 hm] at hm'
      rw [mem_singleton_iff.1 hm₂] at hm₂'
      exact (Infinite.natEmbedding _).injective (coe_injective (hm'.trans hm₂'.symm))

/-- **The plank is not pseudocompact**: the function equal to `m` at the `m`-th diagonal point and
`0` elsewhere is continuous, since the diagonal points are isolated and form a closed set, and it
is unbounded. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace ThomasPlank := by
  classical
  intro h
  let g : ThomasPlank → ℝ := fun d ↦ if d ∈ range diag then (invFun diag d : ℕ) else 0
  have hg : Continuous g :=
    continuous_of_isClosed_of_isOpen_singleton isClosed_range_diag
      (by rintro _ ⟨m, rfl⟩; exact isOpen_singleton_diag m)
      fun d hd ↦ by simp only [g, hd, ↓reduceIte]
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range ⟨g, hg⟩).1
  obtain ⟨m, hm⟩ := exists_nat_gt b
  have h1 := hb ⟨diag m, rfl⟩
  have h2 : g (diag m) = m := by
    simp [g, leftInverse_invFun diag_injective m]
  change g (diag m) ≤ b at h1
  linarith

end ThomasPlank

end TopologyByExample

end

end _Consolidated_008
