/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.DeLaVega.Traces
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder

/-!
# Small bases for spaces defined by countable deletions and boxes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

private theorem smallSubsets {X : Type} (h : #X ≤ 𝔠) :
    #{C : Set X // C.Countable} ≤ 𝔠 := by
  have hu := OpenProblems.Solutions.TbeOp0080.mk_countable_subsets_le
    (D := (univ : Set X)) ((mk_set_le _).trans h)
  simpa using hu

/-- If every neighbourhood of every non-isolated point is cocountable, the isolated
singletons and the cocountable open sets together give a small basis. -/
theorem weightAtMostContinuum_of_isolated_or_cocountable {X : Type} [TopologicalSpace X]
    (hc : #X ≤ 𝔠) (h : ∀ (x : X) (U : Set X), x ∈ U → IsOpen U →
      IsOpen {x} ∨ Uᶜ.Countable) : WeightAtMostContinuum X := by
  let I := X ⊕ {C : Set X // C.Countable}
  let f : I → Set X := Sum.elim (fun x ↦ {x}) fun C ↦ C.valᶜ
  refine ⟨range f ∩ {U | IsOpen U}, isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ h.2) ?_, ?_⟩
  · intro x U hx ho
    rcases h x U hx ho with hi | hm
    · exact ⟨{x}, ⟨⟨.inl x, rfl⟩, hi⟩, rfl, singleton_subset_iff.mpr hx⟩
    · exact ⟨U, ⟨⟨.inr ⟨Uᶜ, hm⟩, compl_compl U⟩, ho⟩, hx, Subset.rfl⟩
  · calc
      _ ≤ #(range f) := mk_le_mk_of_subset inter_subset_left
      _ ≤ #I := mk_range_le
      _ = #X + #{C : Set X // C.Countable} := by simp [I, mk_sum]
      _ ≤ 𝔠 + 𝔠 := add_le_add hc (smallSubsets hc)
      _ = 𝔠 := add_eq_self aleph0_le_continuum

/-- The cofinite topology on the reals has weight at most the continuum. -/
theorem cofiniteReal_weightAtMostContinuum : WeightAtMostContinuum (_root_.CofiniteTopology ℝ) :=
  weightAtMostContinuum_of_isolated_or_cocountable
    ((mk_congr (WithTopology.equiv _ _)).trans mk_real).le fun x _ hx h ↦
    .inr ((_root_.CofiniteTopology.isOpen_iff.mp h ⟨x, hx⟩).countable)

/-- The cocountable topology on the reals has weight at most the continuum. -/
theorem cocountableReal_weightAtMostContinuum : WeightAtMostContinuum (CocountableTopology ℝ) :=
  weightAtMostContinuum_of_isolated_or_cocountable
    ((mk_congr (WithTopology.equiv _ _)).trans mk_real).le fun x _ hx h ↦
    .inr (CocountableTopology.isOpen_iff.mp h ⟨x, hx⟩)

/-- A Fortissimo space with at most continuum many points has weight at most continuum. -/
theorem Fortissimo.weightAtMostContinuum {X : Type} (hc : #(Fortissimo X) ≤ 𝔠) :
    WeightAtMostContinuum (Fortissimo X) := by
  refine weightAtMostContinuum_of_isolated_or_cocountable hc ?_
  intro x U hx ho
  induction x using Fortissimo.rec with
  | coe x => exact .inl (isOpen_singleton_some x)
  | point =>
    right
    have h := isOpen_iff.mp ho hx
    rw [← image_some_preimage_some (s := Uᶜ) (by simpa using hx), preimage_compl]
    exact h.image _

/-- The modified Fort space on the reals has weight at most continuum. -/
theorem ModifiedFort.weightAtMostContinuum : WeightAtMostContinuum (ModifiedFort ℝ) := by
  refine weightAtMostContinuum_of_isolated_or_cocountable ?_ ?_
  · change #(ℝ ⊕ Bool) ≤ 𝔠
    rw [mk_sum, lift_id, lift_id, mk_real, add_eq_left aleph0_le_continuum
      (mk_le_aleph0.trans aleph0_le_continuum)]
  intro x U hx ho
  induction x using ModifiedFort.rec with
  | coe x => exact .inl (isOpen_singleton_some x)
  | infty i =>
    right
    have h := ((isOpen_iff.mp ho i hx).countable.image some).union
      (countable_range (infty : Bool → ModifiedFort ℝ))
    apply h.mono
    intro y hy
    induction y using ModifiedFort.rec with
    | coe t => exact .inl ⟨t, hy, rfl⟩
    | infty b => exact .inr ⟨b, rfl⟩

/-- The ordinal Fortissimo space with an extra Sierpiński point has small weight. -/
theorem FortissimoSierpinski.weightAtMostContinuum :
    WeightAtMostContinuum FortissimoSierpinski := by
  refine weightAtMostContinuum_of_isolated_or_cocountable
    (OrdinalCardinalityRemainder.fortissimoSierpinski.trans_le aleph_one_le_continuum) ?_
  intro x U hx ho
  by_cases he : x = p
  · subst x
    obtain ⟨hq, hc⟩ := isOpen_iff.mp ho hx
    right
    apply (hc.image pt).mono
    intro y hy
    cases y with
    | pt a => exact ⟨a, hy, rfl⟩
    | p => exact (hy hx).elim
    | q => exact (hy hq).elim
  exact .inl (isOpen_singleton_of_ne he)

private theorem mk_opens_le {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    #{U : Set X // IsOpen U} ≤ 𝔠 := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis X
  let f : Set B → Set X := fun S ↦ ⋃ b ∈ S, b.val
  have hs : {U : Set X | IsOpen U} ⊆ range f := by
    intro U ho
    refine ⟨{b | b.val ⊆ U}, Subset.antisymm (iUnion₂_subset fun _ h ↦ h) ?_⟩
    intro x hx
    obtain ⟨V, hv, hxv, hsub⟩ := hb.mem_nhds_iff.mp ((show IsOpen U from ho).mem_nhds hx)
    exact mem_iUnion₂.mpr ⟨⟨V, hv⟩, hsub, hxv⟩
  exact (mk_le_mk_of_subset hs).trans (mk_range_le.trans
    (mk_set.trans_le ((power_le_power_left two_ne_zero
      (le_aleph0_iff_set_countable.mpr hc)).trans_eq two_power_aleph0)))

private theorem weight_of_few_opens {X : Type} [TopologicalSpace X]
    (h : #{U : Set X // IsOpen U} ≤ 𝔠) : WeightAtMostContinuum X :=
  ⟨{U : Set X | IsOpen U}, isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ h) (fun _ U hx ho ↦ ⟨U, ho, hx, Subset.rfl⟩), h⟩

/-- Every open set is determined by its open trace and whether it contains the new point. -/
theorem RealsCocountablePoint.weightAtMostContinuum :
    WeightAtMostContinuum RealsCocountablePoint := by
  let f : {U : Set RealsCocountablePoint // IsOpen U} → {V : Set ℝ // IsOpen V} × Prop :=
    fun U ↦ (⟨ofReal ⁻¹' U.val, (isOpen_iff.mp U.property).1⟩, infty ∈ U.val)
  have hi : Function.Injective f := by
    intro U V h
    have h₁ : ofReal ⁻¹' U.val = ofReal ⁻¹' V.val := congrArg (fun p ↦ p.1.val) h
    have h₂ : (infty ∈ U.val) = (infty ∈ V.val) := congrArg Prod.snd h
    apply Subtype.ext
    ext x
    rcases eq_infty_or_exists x with rfl | ⟨t, rfl⟩
    · exact iff_of_eq h₂
    · exact Set.ext_iff.mp h₁ t
  apply weight_of_few_opens
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' mk_opens_le (mk_le_aleph0.trans aleph0_le_continuum)).trans_eq
    continuum_mul_self

/-- The open sets are differences of usual open sets and countable sets. -/
theorem CountableComplementExtension.weightAtMostContinuum :
    WeightAtMostContinuum CountableComplementExtension := by
  let f : {V : Set ℝ // IsOpen V} × {C : Set ℝ // C.Countable} →
      Set CountableComplementExtension := fun p ↦ toReal ⁻¹' (p.1.val \ p.2.val)
  have hs : {U : Set CountableComplementExtension | IsOpen U} ⊆ range f := by
    intro U ho
    obtain ⟨V, hv, C, hc, rfl⟩ := isOpen_iff.mp ho
    exact ⟨(⟨V, hv⟩, ⟨C, hc⟩), rfl⟩
  apply weight_of_few_opens
  refine (mk_le_mk_of_subset hs).trans ((mk_range_le (f := f)).trans ?_)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' mk_opens_le (smallSubsets mk_real.le)).trans_eq continuum_mul_self

/-- A basic box is determined by a sequence of open subsets of the line. -/
theorem BoxRealPower.weightAtMostContinuum : WeightAtMostContinuum Space := by
  let f : (ℕ → {V : Set ℝ // IsOpen V}) → Set Space := fun u ↦ box fun n ↦ (u n).val
  have hs : boxes ⊆ range f := by
    rintro _ ⟨U, hU, rfl⟩
    exact ⟨fun n ↦ ⟨U n, hU n⟩, rfl⟩
  exact ⟨boxes, basis, (mk_le_mk_of_subset hs).trans (mk_range_le.trans
    (CompactHausdorff.countablePower_cardinalityAtMostContinuum mk_opens_le))⟩

/-- Every nonempty open set contains a tail of the countable ordinals. -/
theorem CofiniteRightRayOmegaOnePlusOne.weightAtMostContinuum :
    WeightAtMostContinuum CofiniteRightRayOmegaOnePlusOne := by
  refine weightAtMostContinuum_of_isolated_or_cocountable
    (cardinality.trans_le aleph_one_le_continuum) ?_
  intro x U hx ho
  obtain ⟨b, hb⟩ := contains_tail ho ⟨x, hx⟩
  right
  apply (((OmegaOne.countable_Iic b).image point).union (countable_singleton ⊤)).mono
  intro y hy
  obtain _ | a := (y : WithTop OmegaOne)
  · exact .inr rfl
  exact .inl ⟨a, (lt_of_not_ge (fun h ↦ hy (hb a h))).le, rfl⟩

/-- Every nonempty open set in Hart's modified cocountable space is cocountable. -/
theorem HartModifiedCocountable.weightAtMostContinuum :
    WeightAtMostContinuum HartModifiedCocountable :=
  weightAtMostContinuum_of_isolated_or_cocountable
    (show #HartModifiedCocountable = 𝔠 from cardinalityContinuum).le
    fun x _ hx ho ↦ .inr (isOpen_iff.mp ho ⟨x, hx⟩).1

/-- Restrict a small basis to a subspace. -/
theorem WeightAtMostContinuum.subspace {X : Type*} [TopologicalSpace X] (s : Set X)
    [h : WeightAtMostContinuum X] : WeightAtMostContinuum s := by
  obtain ⟨B, hB, hc⟩ := h.out
  exact ⟨_, hB.induced (Subtype.val : s → X), mk_image_le.trans hc⟩

/-- Inherit a small basis from the whole Dieudonné plank. -/
theorem DeletedDieudonnePlank.weightAtMostContinuum :
    WeightAtMostContinuum DeletedDieudonnePlank := by
  have : WeightAtMostContinuum (Fortissimo OmegaOne) := by
    apply Fortissimo.weightAtMostContinuum
    change #(Option OmegaOne) ≤ 𝔠
    rw [mk_option, OrdinalCardinalities.omegaOne, add_one_eq (aleph0_le_aleph _)]
    exact aleph_one_le_continuum
  have : WeightAtMostContinuum (OnePoint ℕ) :=
    CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
      (by change #(Option ℕ) ≤ 𝔠; exact mk_le_aleph0.trans aleph0_le_continuum)
  have : WeightAtMostContinuum (Fortissimo OmegaOne × OnePoint ℕ) :=
    CompactHausdorff.weightAtMostContinuum_prod
  exact WeightAtMostContinuum.subspace _

end TopologyByExample
