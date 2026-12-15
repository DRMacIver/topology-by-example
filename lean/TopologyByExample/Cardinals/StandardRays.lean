/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cofinite rays and a reversed tail

In the cofinite left rays an infinite bounded set is dense above its bound.
In the cofinite right rays any nonempty open has countable complement.
Adding a reversed copy of the natural numbers above the closed ordinal
interval gives a countable local π-base at its last ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals.Standard

/-- An infinite subspace has a countable initial segment with infinitely many points,
and this segment is dense in the whole subspace. -/
theorem hereditaryDensity_cofiniteLeft :
    hereditaryDensity CofiniteLeftRayOmegaOne = ℵ₀ := by
  refine le_antisymm ((hereditaryDensity_le_iff le_rfl).mpr ?_) (aleph0_le_hereditaryDensity _)
  intro S
  by_cases hs : S.Finite
  · exact (density_le_card _).trans ((card_le_iff le_rfl).mpr
      (le_aleph0_iff_set_countable.mpr hs.countable))
  obtain ⟨T, ht, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hs
  obtain ⟨b, hb⟩ : BddAbove T := OmegaOne.bddAbove_of_countable htc
  let D : Set S := Subtype.val ⁻¹' Iic b
  refine (density_le_iff le_rfl).mpr ⟨D, ?_, le_aleph0_iff_set_countable.mpr ?_⟩
  · intro x
    by_cases hx : x.val ≤ b
    · exact subset_closure hx
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    refine CofiniteLeftRayOmegaOne.mem_closure_of_infinite (hti.mono ?_)
    intro y hy
    exact ⟨⟨⟨y, ht hy⟩, hb hy, rfl⟩, (hb hy).trans (le_of_not_ge hx)⟩
  · have hc : (Iic b).Countable := OmegaOne.countable_Iic b
    exact hc.preimage Subtype.val_injective

section Right

open CofiniteRightRayOmegaOnePlusOne

/-- There are only ℵ₁ possible finite sets of exceptions. -/
theorem weight_cofiniteRight : weight CofiniteRightRayOmegaOnePlusOne ≤ ℵ₁ := by
  classical
  let f (p : OmegaOne × Finset CofiniteRightRayOmegaOnePlusOne) :=
    Ici (point p.1) \ (p.2 : Set CofiniteRightRayOmegaOnePlusOne)
  have hi : basis ⊆ range f := by
    rintro _ ⟨a, F, hf, rfl⟩
    exact ⟨(a, hf.toFinset), by simp [f]⟩
  refine (weight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨_, isTopologicalBasis, (mk_le_mk_of_subset hi).trans (mk_range_le.trans ?_)⟩
  rw [mk_prod, lift_id, lift_id, mk_omegaOne]
  have : Infinite CofiniteRightRayOmegaOnePlusOne :=
    aleph0_le_mk_iff.mp (cardinality.symm ▸ aleph0_lt_aleph_one.le)
  rw [mk_finset_of_infinite, cardinality, mul_eq_self aleph0_lt_aleph_one.le]

/-- Nonempty opens contain all but countably many points. -/
theorem piCharacter_cofiniteRight : ℵ₁ ≤ piCharacter CofiniteRightRayOmegaOnePlusOne := by
  rw [← cardinality]
  apply mk_le_piCharacter ⊤
  intro U ho hu
  obtain ⟨a, ha⟩ := contains_tail ho hu
  refine (((OmegaOne.countable_Iic a).image point).union (countable_singleton ⊤)).mono ?_
  intro x hx
  by_cases he : x = ⊤
  · exact Or.inr he
  obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp
    (show (x : WithTop OmegaOne) ≠ ⊤ from he)
  have he' : point b = x := hb
  exact Or.inl ⟨b, le_of_not_ge fun h ↦ hx (he' ▸ ha _ h), he'⟩

end Right

section Reverse

open OmegaOnePlusOnePlusReverseOmega

/-- An open countable neighbourhood in a scattered space supplies countably
many isolated points accumulating at its centre. -/
theorem isolated_of_countable_open {X : Type} [TopologicalSpace X] (hs : ScatteredSpace X)
    {x : X} {U : Set X} (ho : IsOpen U) (hu : U.Countable) (hx : x ∈ U) :
    ∃ D : Set X, #D ≤ ℵ₀ ∧ (∀ d ∈ D, IsOpen ({d} : Set X)) ∧ x ∈ closure D := by
  refine ⟨{d ∈ U | IsOpen ({d} : Set X)}, le_aleph0_iff_set_countable.mpr
    (hu.mono fun _ h ↦ h.1), fun _ h ↦ h.2, mem_closure_iff.mpr ?_⟩
  intro V hv hxv
  obtain ⟨d, hd, W, hw, he⟩ := scatteredSpace_iff_exists_isolated.mp hs (V ∩ U)
    ⟨x, hxv, hx⟩
  refine ⟨d, hd.1, hd.2, (isOpen_singleton_iff_nhds_eq_pure _).mpr ?_⟩
  exact le_antisymm (le_pure_iff.mpr (mem_of_superset
    (inter_mem hw ((hv.inter ho).mem_nhds hd)) he)) (pure_le_nhds d)

/-- The reversed tail provides the isolated points at the exceptional limit. -/
theorem piCharacter_reverseOmega : piCharacter OmegaOnePlusOnePlusReverseOmega = ℵ₀ := by
  refine le_antisymm (piCharacter_le_of_closure le_rfl ?_) (aleph0_le_piCharacter _)
  intro x hx
  rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨n, rfl⟩
  · cases a using WithTop.recTopCoe with
    | top =>
      refine ⟨range ofNat, le_aleph0_iff_set_countable.mpr (countable_range _), ?_,
        mem_closure_of_tendsto tendsto_ofNat (Eventually.of_forall fun _ ↦ mem_range_self _)⟩
      rintro _ ⟨n, rfl⟩
      exact isOpen_singleton_ofNat n
    | coe a =>
      refine isolated_of_countable_open scatteredSpace (isOpen_Iic_ofTop_coe a) ?_
        (mem_Iic.mpr le_rfl)
      refine ((OmegaOne.countable_Iic a).image fun b ↦ ofTop (b : WithTop OmegaOne)).mono ?_
      intro y hy
      rcases eq_ofTop_or_eq_ofNat y with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => exact (WithTop.coe_ne_top (top_le_iff.mp (ofTop_le_ofTop.mp hy))).elim
        | coe b => exact ⟨b, WithTop.coe_le_coe.mp (ofTop_le_ofTop.mp hy), rfl⟩
      · exact (not_ofNat_le_ofTop hy).elim
  · exact (hx (isOpen_singleton_ofNat n)).elim

/-- The complete order is compact, so its cardinality bounds its weight. -/
theorem weight_reverseOmega : weight OmegaOnePlusOnePlusReverseOmega ≤ ℵ₁ := by
  obtain ⟨o, ho⟩ := exists_completeLinearOrder_orderTopology
  let := o
  have : CompactSpace OmegaOnePlusOnePlusReverseOmega := inferInstance
  exact (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff aleph0_lt_aleph_one.le).mpr OrdinalCardinalities.reverseOmega.le))

end Reverse

assert_standard_axioms hereditaryDensity_cofiniteLeft
assert_standard_axioms weight_cofiniteRight
assert_standard_axioms piCharacter_cofiniteRight
assert_standard_axioms piCharacter_reverseOmega
assert_standard_axioms weight_reverseOmega

end TopologyByExample.Cardinals.Standard
