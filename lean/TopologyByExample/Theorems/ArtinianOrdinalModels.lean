/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinal
public import Mathlib.SetTheory.Cardinal.Regular
import TopologyByExample.Theorems.SparseTwin008

/-!
# Lower set topologies on ordinals

The order type determines the local size conditions and the Toronto property.
Cofinality determines compactness and the Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample

universe u

/-- The ordinals below `a`, with the lower set topology. -/
def LowerOrdinal (a : Ordinal.{u}) : Type u := a.ToType

namespace LowerOrdinal

variable (a : Ordinal.{u})

noncomputable instance : LinearOrder (LowerOrdinal a) := inferInstanceAs (LinearOrder a.ToType)

instance : WellFoundedLT (LowerOrdinal a) := inferInstanceAs (WellFoundedLT a.ToType)

noncomputable instance : TopologicalSpace (LowerOrdinal a) := Topology.lowerSet _

instance : Topology.IsLowerSet (LowerOrdinal a) := ⟨rfl⟩

instance : ArtinianSpace (LowerOrdinal a) := OrdinalLower.artinian

instance : HereditarilyConnectedSpace (LowerOrdinal a) := OrdinalLower.hereditarilyConnected

/-- The order type is the parameter of the space. -/
theorem type_eq : typeLT (LowerOrdinal a) = a := type_toType a

/-- The size is the cardinality of the indexing ordinal. -/
theorem cardinality : #(LowerOrdinal a) = a.card := mk_toType a

/-- Every scattered hereditarily connected space has an ordinal model. -/
theorem exists_homeomorph (X : Type u) [TopologicalSpace X]
    [HereditarilyConnectedSpace X] [ScatteredSpace X] :
    ∃ a : Ordinal.{u}, Nonempty (X ≃ₜ LowerOrdinal a) := by
  obtain ⟨_, _, _⟩ := HereditarilyConnectedSpace.exists_wellOrder (X := X)
  let b := typeLT X
  obtain ⟨f⟩ := Ordinal.type_eq.mp (show typeLT X = typeLT (LowerOrdinal b) from (type_eq b).symm)
  let e : X ≃o LowerOrdinal b := OrderIso.ofRelIsoLT f
  exact ⟨b, ⟨⟨e.toEquiv, Topology.IsLowerSet.monotone_iff_continuous.mp e.monotone,
    Topology.IsLowerSet.monotone_iff_continuous.mp e.symm.monotone⟩⟩⟩

private theorem initial_segment_bound (κ : Cardinal.{u}) :
    (∀ x : LowerOrdinal a, #(Iio x) < κ) ↔ a ≤ κ.ord := by
  constructor
  · intro h
    rw [← type_eq a]
    refine le_of_forall_lt fun b hb ↦ ?_
    obtain ⟨x, rfl⟩ := (Ordinal.mem_range_typein_iff (α := LowerOrdinal a) (· < ·)).mpr hb
    exact Cardinal.lt_ord.mpr (h x)
  · intro h x
    have ht := Ordinal.typein_lt_self (show a.ToType from x)
    exact Cardinal.lt_ord.mp (ht.trans_le h)

/-- The ordinal is initial precisely when its lower set topology is Toronto. -/
theorem toronto_iff : TorontoSpace (LowerOrdinal a) ↔ a.IsInitial := by
  rw [OrdinalLower.toronto_iff, initial_segment_bound, cardinality]
  exact ⟨fun h ↦ le_antisymm (ord_card_le _) h, fun h ↦ h.ord_card.ge⟩

/-- Least neighbourhoods are finite precisely up to and including `ω`. -/
theorem locallyFinite_iff : LocallyFiniteSpace (LowerOrdinal a) ↔ a ≤ ω := by
  rw [← ord_aleph0, ← initial_segment_bound]
  constructor
  · intro h x
    obtain ⟨U, hu, hf⟩ := h.out x
    rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
    exact lt_aleph0_iff_subtype_finite.mpr (hf.subset (Iio_subset_Iic_self.trans hu))
  · intro h
    refine ⟨fun x ↦ ⟨Iic x, ?_, ?_⟩⟩
    · rw [Topology.IsLowerSet.nhds_eq_principal_Iic]
      exact Filter.mem_principal.mpr subset_rfl
    · rw [← insert_Iio]
      exact (lt_aleph0_iff_subtype_finite.mp (h x)).insert x

/-- Least neighbourhoods are countable precisely up to and including `ω₁`. -/
theorem locallyCountable_iff : LocallyCountableSpace (LowerOrdinal a) ↔ a ≤ ω₁ := by
  rw [← ord_aleph 1, ← initial_segment_bound]
  constructor
  · intro h x
    obtain ⟨U, hu, hc⟩ := h.out x
    rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
    exact lt_aleph_one_iff.mpr (mk_le_aleph0_iff.mpr
      (hc.mono (Iio_subset_Iic_self.trans hu)).to_subtype)
  · intro h
    refine ⟨fun x ↦ ⟨Iic x, ?_, ?_⟩⟩
    · rw [Topology.IsLowerSet.nhds_eq_principal_Iic]
      exact Filter.mem_principal.mpr subset_rfl
    · rw [← insert_Iio]
      exact (mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp (h x))).to_set.insert x

/-- Compactness is equivalent to finite cofinality. -/
theorem compact_iff : CompactSpace (LowerOrdinal a) ↔ a.cof < ℵ₀ := by
  rw [Topology.IsLowerSet.compactSpace_iff, ← show Order.cof (LowerOrdinal a) = a.cof
    from cof_toType a]
  constructor
  · rintro ⟨S, hs, hc⟩
    exact (Order.cof_le (show IsCofinal S from hc)).trans_lt
      (lt_aleph0_iff_subtype_finite.mpr hs)
  · intro h
    obtain ⟨S, hc, he⟩ := Order.exists_cof_eq (LowerOrdinal a)
    exact ⟨S, lt_aleph0_iff_subtype_finite.mp (he.trans_lt h), hc⟩

/-- The Lindelöf property is equivalent to countable cofinality. -/
theorem lindelof_iff : LindelofSpace (LowerOrdinal a) ↔ a.cof ≤ ℵ₀ := by
  rw [Topology.IsLowerSet.lindelofSpace_iff, ← show Order.cof (LowerOrdinal a) = a.cof
    from cof_toType a]
  constructor
  · rintro ⟨S, hs, hc⟩
    exact (Order.cof_le (show IsCofinal S from hc)).trans (mk_le_aleph0_iff.mpr hs.to_subtype)
  · intro h
    obtain ⟨S, hc, he⟩ := Order.exists_cof_eq (LowerOrdinal a)
    exact ⟨S, (mk_le_aleph0_iff.mp (he.trans_le h)).to_set, hc⟩

/-- The ordinal determines the cardinality, local sizes, covering properties
and Toronto property of the lower set topology. -/
theorem properties :
    ArtinianSpace (LowerOrdinal a) ∧ T0Space (LowerOrdinal a) ∧
      HereditarilyConnectedSpace (LowerOrdinal a) ∧ #(LowerOrdinal a) = a.card ∧
      (TorontoSpace (LowerOrdinal a) ↔ a.IsInitial) ∧
      (LocallyFiniteSpace (LowerOrdinal a) ↔ a ≤ ω) ∧
      (LocallyCountableSpace (LowerOrdinal a) ↔ a ≤ ω₁) ∧
      (CompactSpace (LowerOrdinal a) ↔ a.cof < ℵ₀) ∧
      (LindelofSpace (LowerOrdinal a) ↔ a.cof ≤ ℵ₀) :=
  ⟨inferInstance, inferInstance, inferInstance, cardinality a, toronto_iff a,
    locallyFinite_iff a, locallyCountable_iff a, compact_iff a, lindelof_iff a⟩

/-- Adding a nonempty final segment of size at most the given infinite cardinal
preserves that size, destroys the Toronto property and prescribes the cofinality. -/
theorem add_tail {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) {b : Ordinal.{u}}
    (hb : b ≠ 0) (hle : b.card ≤ κ) :
    #(LowerOrdinal (κ.ord + b)) = κ ∧ ¬TorontoSpace (LowerOrdinal (κ.ord + b)) ∧
      (CompactSpace (LowerOrdinal (κ.ord + b)) ↔ b.cof < ℵ₀) ∧
      (LindelofSpace (LowerOrdinal (κ.ord + b)) ↔ b.cof ≤ ℵ₀) := by
  have hcard : (κ.ord + b).card = κ := by
    rw [card_add, card_ord, Cardinal.add_eq_left hκ hle]
  have hn : ¬(κ.ord + b).IsInitial := by
    intro h
    have he := h.ord_card
    rw [hcard] at he
    exact (lt_add_of_pos_right κ.ord (pos_of_ne_zero hb)).ne he
  rw [cardinality, hcard, toronto_iff, compact_iff, lindelof_iff, Ordinal.cof_add _ hb]
  exact ⟨rfl, hn, Iff.rfl, Iff.rfl⟩

/-- At any infinite size, the initial ordinal gives a noncompact Toronto space.
Its Lindelöf property is exactly countable cofinality of the cardinal. -/
theorem initial {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    #(LowerOrdinal κ.ord) = κ ∧ TorontoSpace (LowerOrdinal κ.ord) ∧
      ¬CompactSpace (LowerOrdinal κ.ord) ∧
      (LindelofSpace (LowerOrdinal κ.ord) ↔ κ.ord.cof = ℵ₀) := by
  have hc : ℵ₀ ≤ κ.ord.cof :=
    Ordinal.aleph0_le_cof_iff.mpr (one_lt_cof_iff.mpr (isSuccLimit_ord hκ))
  rw [cardinality, card_ord, toronto_iff, compact_iff, lindelof_iff]
  exact ⟨rfl, by rw [IsInitial, card_ord], not_lt.mpr hc, ⟨fun h ↦ h.antisymm hc, Eq.le⟩⟩

/-- Every possible choice of compactness and the Lindelöf property occurs
at a prescribed infinite cardinal in a non-Toronto lower set topology. -/
theorem exists_nonToronto {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (C L : Prop)
    (hCL : C → L) (hL : κ = ℵ₀ → L) :
    ∃ a : Ordinal.{u}, #(LowerOrdinal a) = κ ∧ ¬TorontoSpace (LowerOrdinal a) ∧
      (CompactSpace (LowerOrdinal a) ↔ C) ∧ (LindelofSpace (LowerOrdinal a) ↔ L) := by
  by_cases hc : C
  · obtain ⟨he, ht, hk, hl⟩ := add_tail hκ (b := 1) one_ne_zero
      (by rw [card_one]; exact one_lt_aleph0.le.trans hκ)
    rw [cof_one] at hk hl
    exact ⟨κ.ord + 1, he, ht, iff_of_true (hk.mpr one_lt_aleph0) hc,
      iff_of_true (hl.mpr one_lt_aleph0.le) (hCL hc)⟩
  by_cases hl : L
  · obtain ⟨he, ht, hk, h⟩ := add_tail hκ (b := ω) omega0_pos.ne' (by rwa [card_omega0])
    rw [cof_omega0] at hk h
    exact ⟨κ.ord + ω, he, ht, iff_of_false (mt hk.mp (lt_irrefl _)) hc,
      iff_of_true (h.mpr le_rfl) hl⟩
  have hκ' : ℵ₁ ≤ κ := aleph_one_le_iff.mpr (hκ.lt_of_ne (Ne.symm (mt hL hl)))
  obtain ⟨he, ht, hk, h⟩ := add_tail hκ (b := ω₁) (omega0_pos.trans omega0_lt_omega_one).ne'
    (by rwa [card_omega])
  rw [cof_omega_one] at hk h
  exact ⟨κ.ord + ω₁, he, ht, iff_of_false (mt hk.mp (not_lt.mpr aleph0_lt_aleph_one.le)) hc,
    iff_of_false (mt h.mp (not_le.mpr aleph0_lt_aleph_one)) hl⟩

end LowerOrdinal

end TopologyByExample
