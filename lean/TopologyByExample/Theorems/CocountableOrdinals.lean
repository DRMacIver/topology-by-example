/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Operators.ProductTransfers

/-!
# Cocountable spaces on the countable ordinals

The cofinal chain of countable initial segments gives a well-ordered
neighbourhood base at every point. Product with an indiscrete space
pulls neighbourhood filters back along the projection.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Cardinal Set Topology TopologicalSpace Filter

namespace TopologyByExample.CocountableOrdinals

private abbrev X := CocountableTopology OmegaOne

/-- Changing the topology leaves the underlying cardinal unchanged. -/
theorem cardinal : #(CocountableTopology OmegaOne) = ℵ₁ := by
  rw [← mk_congr (CocountableTopology.of (X := OmegaOne))]
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private noncomputable def tail (x : X) (a : OmegaOne) : Set X :=
  insert x (CocountableTopology.of '' Iic a)ᶜ

private theorem open_tail (x : X) (a : OmegaOne) : IsOpen (tail x a) := by
  apply CocountableTopology.isOpen_iff.mpr
  intro _
  apply ((OmegaOne.countable_Iic a).image CocountableTopology.of).mono
  exact fun _ h ↦ by_contra fun hn ↦ h (Or.inr hn)

private theorem refine_tail {x : X} {U : Set X} (hx : x ∈ U) (hu : IsOpen U) :
    ∃ a, tail x a ⊆ U := by
  have hc := (CocountableTopology.isOpen_iff.mp hu ⟨x, hx⟩).preimage
    CocountableTopology.of.injective
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
  refine ⟨a, ?_⟩
  rintro y (rfl | hy)
  · exact hx
  obtain ⟨b, rfl⟩ := CocountableTopology.of.surjective y
  exact by_contra fun h ↦ hy ⟨b, ha h, rfl⟩

/-- The initial segments are a cofinal chain among all countable exceptional sets. -/
theorem wellBased : RadialMore.WellBased (CocountableTopology OmegaOne) := by
  refine ⟨fun x ↦ RadialMore.based (B := tail x) ⟨hasBasis_iff.mpr ?_, ?_⟩⟩
  · intro U
    constructor
    · intro hu
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨a, ha⟩ := refine_tail hx ho
      exact ⟨a, trivial, ha.trans hv⟩
    rintro ⟨a, _, ha⟩
    exact mem_of_superset ((open_tail x a).mem_nhds (mem_insert _ _)) ha
  exact fun _ _ h ↦ insert_subset_insert (compl_subset_compl.mpr
    (image_mono (Iic_subset_Iic.mpr h)))

/-- At most one basic set for each pair of countable ordinals. -/
theorem weight : WeightAtMostContinuum (CocountableTopology OmegaOne) := by
  let f : X × OmegaOne → Set X := fun p ↦ tail p.1 p.2
  refine ⟨range f, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact open_tail _ _
  · intro x U hx ho
    obtain ⟨a, ha⟩ := refine_tail hx ho
    exact ⟨_, mem_range_self (f := f) (x, a), mem_insert _ _, ha⟩
  have h : #OmegaOne = ℵ₁ := (mk_congr CocountableTopology.of).trans cardinal
  rw [mk_prod, cardinal, h, lift_id, mul_eq_self aleph0_lt_aleph_one.le]
  exact aleph_one_le_continuum

/-- For an indiscrete second factor all neighbourhood filters are pulled back
along the first projection. -/
theorem wellBased_product {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [IndiscreteTopology B] [RadialMore.WellBased A] : RadialMore.WellBased (A × B) := by
  refine ⟨fun x ↦ ?_⟩
  rw [isInducing_fst_of_indiscreteTopology.nhds_eq_comap]
  exact (RadialMore.WellBased.out _).comap _

/-- The same projection computes the Lindelöf property on every subset. -/
theorem hereditary_product {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [IndiscreteTopology B] [HereditarilyLindelofSpace A] : HereditarilyLindelofSpace (A × B) := by
  refine ⟨fun s _ ↦ ?_⟩
  exact isInducing_fst_of_indiscreteTopology.isLindelof_iff.mpr
    (HereditarilyLindelofSpace.isLindelof _)

/-- The well-based transfer with the factors exchanged. -/
theorem wellBased_product_left {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [IndiscreteTopology A] [RadialMore.WellBased B] : RadialMore.WellBased (A × B) :=
  (RadialMore.well_iff (Homeomorph.prodComm A B)).mpr wellBased_product

/-- The hereditary Lindelöf transfer with the factors exchanged. -/
theorem hereditary_product_left {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [IndiscreteTopology A] [HereditarilyLindelofSpace B] : HereditarilyLindelofSpace (A × B) := by
  have : HereditarilyLindelofSpace (B × A) := hereditary_product
  refine ⟨fun s _ ↦ ?_⟩
  exact (Homeomorph.prodComm A B).isInducing.isLindelof_iff.mpr
    (HereditarilyLindelofSpace.isLindelof _)

end TopologyByExample.CocountableOrdinals
