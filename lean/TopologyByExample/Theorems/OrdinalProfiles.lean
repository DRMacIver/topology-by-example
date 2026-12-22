/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle019
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.SmallPropertySetWitnesses
public import TopologyByExample.Theorems.OrdinalFirstCountable
public import TopologyByExample.Theorems.OrdinalSums
public import TopologyByExample.Theorems.LargeCardinalSpaces
public import TopologyByExample.Theorems.SizeTwoGapResolutions
import all TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Spaces.SmallPropertySetWitnesses

/-!
# Ordinal spaces of every size

For the initial ordinals of `ℵ₁`, `ℵ₂`, `𝔠`, `2 ^ 𝔠` and `(2 ^ 𝔠)⁺`, and above a measurable cardinal
when there is one, the closed ordinal, its double, its sum with the naturals, its product with the
naturals and the initial ordinal itself show the possible combinations of compactness, the
Lindelöf property and the homeomorphism fixed-point property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

universe u v

namespace InitialOrdinal

/-- An initial ordinal of an infinite cardinal is nonempty. -/
theorem nonempty_of_infinite {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : Nonempty (InitialOrdinal κ) :=
  mk_ne_zero_iff.mp (cardinality.trans_ne (aleph0_pos.trans_le hκ).ne')

/-! ### Cofinalities -/

/-- The second uncountable cardinal has uncountable cofinality. -/
theorem aleph_two_cof : ℵ₀ < (aleph 2 : Cardinal.{0}).ord.cof := by
  have h : (aleph 2 : Cardinal.{0}).IsRegular := by
    have := isRegular_aleph_add_one (1 : Ordinal.{0})
    rwa [one_add_one_eq_two] at this
  rw [h.cof_ord]
  exact aleph0_lt_aleph.mpr two_pos

/-- The continuum has uncountable cofinality. -/
theorem continuum_cof : ℵ₀ < (𝔠 : Cardinal.{0}).ord.cof := by
  rw [← two_power_aleph0]
  exact lt_cof_ord_power le_rfl one_lt_two

/-- The cardinal of the power set of the reals has uncountable cofinality. -/
theorem power_cof : ℵ₀ < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof :=
  aleph0_le_continuum.trans_lt (lt_cof_ord_power aleph0_le_continuum one_lt_two)

/-- The successor of the cardinal of the power set of the reals has uncountable cofinality. -/
theorem successor_cof : ℵ₀ < (Order.succ ((2 : Cardinal.{0}) ^ 𝔠)).ord.cof := by
  have h : ℵ₀ < (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans_lt (Cardinal.cantor _)
  rw [(isRegular_succ h.le).cof_ord]
  exact h.trans (Order.lt_succ _)

private theorem infinite_of_cof {κ : Cardinal.{0}} (h : ℵ₀ < κ.ord.cof) : ℵ₀ ≤ κ :=
  h.le.trans (Ordinal.cof_ord_le κ)

/-! ### Values at the named cardinals -/

/-- The initial ordinal of `ℵ₂` is nonempty. -/
theorem aleph_two_nonempty : Nonempty (InitialOrdinal (aleph 2)) :=
  nonempty_of_infinite (infinite_of_cof aleph_two_cof)

/-- The initial ordinal of the continuum is nonempty. -/
theorem continuum_nonempty : Nonempty (InitialOrdinal 𝔠) := nonempty_of_infinite aleph0_le_continuum

/-- The initial ordinal of `ℵ₂` is not Lindelöf. -/
theorem aleph_two_not_lindelof : ¬ LindelofSpace (InitialOrdinal (aleph 2)) :=
  not_lindelof aleph_two_cof

/-- The initial ordinal of the continuum is not Lindelöf. -/
theorem continuum_not_lindelof : ¬ LindelofSpace (InitialOrdinal 𝔠) := not_lindelof continuum_cof

/-- The initial ordinal of `2 ^ 𝔠` is not Lindelöf. -/
theorem power_not_lindelof : ¬ LindelofSpace (InitialOrdinal (2 ^ 𝔠)) := not_lindelof power_cof

/-- The initial ordinal of `(2 ^ 𝔠)⁺` is not Lindelöf. -/
theorem successor_not_lindelof : ¬ LindelofSpace (InitialOrdinal (Order.succ (2 ^ 𝔠))) :=
  not_lindelof successor_cof

/-- The closed ordinal of `ℵ₂` has the homeomorphism fixed-point property. -/
theorem aleph_two_hfpp : HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal (aleph 2))) :=
  onePoint_hfpp (infinite_of_cof aleph_two_cof)

/-- The closed ordinal of the continuum has the homeomorphism fixed-point property. -/
theorem continuum_hfpp : HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal 𝔠)) :=
  onePoint_hfpp aleph0_le_continuum

/-- The closed ordinal of `2 ^ 𝔠` has the homeomorphism fixed-point property. -/
theorem power_hfpp : HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal (2 ^ 𝔠))) :=
  onePoint_hfpp (infinite_of_cof power_cof)

/-- The closed ordinal of `(2 ^ 𝔠)⁺` has the homeomorphism fixed-point property. -/
theorem successor_hfpp :
    HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal (Order.succ (2 ^ 𝔠)))) :=
  onePoint_hfpp (infinite_of_cof successor_cof)

/-- The fixed-point property persists for `ω₂ + ω`. -/
theorem aleph_two_sum_hfpp :
    HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal (aleph 2)) ⊕ ℕ) :=
  sum_naturals_hfpp (infinite_of_cof aleph_two_cof)

/-- The fixed-point property persists after the closed ordinal of the continuum. -/
theorem continuum_sum_hfpp :
    HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal 𝔠) ⊕ ℕ) :=
  sum_naturals_hfpp aleph0_le_continuum

/-- The fixed-point property persists after the closed ordinal of `2 ^ 𝔠`. -/
theorem power_sum_hfpp :
    HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal (2 ^ 𝔠)) ⊕ ℕ) :=
  sum_naturals_hfpp (infinite_of_cof power_cof)

/-- The fixed-point property persists after the closed ordinal of `(2 ^ 𝔠)⁺`. -/
theorem successor_sum_hfpp :
    HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal (Order.succ (2 ^ 𝔠))) ⊕ ℕ) :=
  sum_naturals_hfpp (infinite_of_cof successor_cof)

/-- The cardinals `ℵ₁` and `ℵ₂` differ. -/
theorem aleph_two_ne_aleph_one : #(InitialOrdinal (aleph 2)) ≠ ℵ₁ := by
  rw [cardinality]
  exact (aleph_lt_aleph.mpr one_lt_two).ne'

private theorem two_le_of_aleph_one_lt {a : Cardinal.{0}} (h : ℵ₁ < a) : aleph 2 ≤ a := by
  rw [← one_add_one_eq_two, ← succ_aleph]
  exact Order.succ_le_of_lt h

/-- The cardinal `ℵ₂` is at most `2 ^ 𝔠`. -/
theorem aleph_two_le_power : #(InitialOrdinal (aleph 2)) ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact two_le_of_aleph_one_lt (aleph_one_le_continuum.trans_lt (Cardinal.cantor _))

/-- The strict bound by the continuum is the axiom `ℵ₂ < 𝔠`. -/
theorem aleph_two_lt (h : (aleph 2 : Cardinal.{0}) < 𝔠) : #(InitialOrdinal (aleph 2)) < 𝔠 := by
  rwa [cardinality]

/-- The strict bound by the continuum fails if `𝔠 ≤ ℵ₂`. -/
theorem aleph_two_not_lt (h : ¬ (aleph 2 : Cardinal.{0}) < 𝔠) :
    ¬ #(InitialOrdinal (aleph 2)) < 𝔠 := by
  rwa [cardinality]

/-- Under the continuum hypothesis `ℵ₂` exceeds the continuum. -/
theorem aleph_two_not_le_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ #(InitialOrdinal (aleph 2)) ≤ 𝔠 := by
  rw [cardinality, h]
  exact (aleph_lt_aleph.mpr one_lt_two).not_ge

/-- If the continuum hypothesis fails, then `ℵ₂` is at most the continuum. -/
theorem aleph_two_le_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    #(InitialOrdinal (aleph 2)) ≤ 𝔠 := by
  rw [cardinality]
  exact two_le_of_aleph_one_lt (aleph_one_le_continuum.lt_of_ne' h)

/-- Under the generalized continuum hypothesis `2 ^ 𝔠 = ℵ₂`. -/
theorem aleph_two_not_lt_of_gch (h : Cardinals.GCH.{u}) :
    ¬ #(InitialOrdinal (aleph 2)) < 2 ^ 𝔠 := by
  have hc : (𝔠 : Cardinal.{u}) = ℵ₁ := by
    rw [← two_power_aleph0, h _ le_rfl, succ_aleph0]
  have hp : (2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u}) = aleph 2 := by
    rw [h _ aleph0_le_continuum, hc, succ_aleph, one_add_one_eq_two]
  rw [cardinality, ← lift_lt.{0, u}]
  simp [hp]

/-- If `ℵ_ω ≤ 2 ^ 𝔠`, then `ℵ₂ < 2 ^ 𝔠`. -/
theorem aleph_two_lt_power (h : aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) :
    #(InitialOrdinal (aleph 2)) < 2 ^ 𝔠 := by
  rw [cardinality]
  exact (aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 2)).trans_le h

end InitialOrdinal

namespace OmegaOne

private theorem homeomorph_initial : Nonempty (OmegaOne ≃ₜ InitialOrdinal ℵ₁) := by
  have : Uncountable (InitialOrdinal ℵ₁) := by
    rw [← not_countable_iff, ← mk_le_aleph0_iff, InitialOrdinal.cardinality, not_le]
    exact aleph0_lt_aleph_one
  refine (orderIso_of_countable_initial countable_Iic fun x ↦ ?_).map OrderIso.toHomeomorph
  rw [← le_aleph0_iff_set_countable, ← Order.lt_succ_iff, succ_aleph0]
  exact InitialOrdinal.mk_Iic_lt (aleph0_le_aleph 1) x

/-- The fixed-point property persists for `ω₁ + ω`. -/
theorem sum_naturals_hfpp : HomeomorphismFixedPointProperty (OnePoint OmegaOne ⊕ ℕ) := by
  obtain ⟨e⟩ := homeomorph_initial
  exact (Homeomorph.homeomorphismFixedPointProperty_iff
    ((e.onePointCongr).sumCongr (Homeomorph.refl ℕ))).mpr
    (InitialOrdinal.sum_naturals_hfpp (aleph0_le_aleph 1))

end OmegaOne

/-! ### Countable ordinals -/

private theorem mem_iter_sum {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) (x : X) : (Sum.inl x : X ⊕ Y) ∈ cbDerivedSetIter n (univ : Set (X ⊕ Y)) ↔
      x ∈ cbDerivedSetIter n (univ : Set X) := by
  induction n generalizing x with
  | zero => simp [cbDerivedSetIter]
  | succ n ih =>
    change _ ∧ _ ↔ _ ∧ _
    refine and_congr (ih x) ?_
    rw [← mem_preimage, IsOpenEmbedding.inl.isOpenMap.preimage_closure_eq_closure_preimage
      continuous_inl]
    have h : (Sum.inl ⁻¹' (cbDerivedSetIter n (univ : Set (X ⊕ Y)) \ {Sum.inl x}) : Set X) =
        cbDerivedSetIter n (univ : Set X) \ {x} := by
      ext y
      simp [ih y]
    rw [h]

/-- Suppose the points of the derived sets of positive orders in a set of orders consist of one
point. Adding a discrete space keeps the homeomorphism fixed-point property. -/
theorem hfpp_sum_discrete_of_derived {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] [DiscreteTopology Y] (S : Set ℕ) (hS : ∃ n, n + 1 ∈ S) (p : X)
    (hp : ∀ n ∈ S, p ∈ cbDerivedSetIter n (univ : Set X))
    (hq : ∀ q, (∀ n ∈ S, q ∈ cbDerivedSetIter n (univ : Set X)) → q = p) :
    HomeomorphismFixedPointProperty (X ⊕ Y) := by
  refine ⟨fun h ↦ ⟨.inl p, ?_⟩⟩
  have hm (n : ℕ) (hn : n ∈ S) :
      h (.inl p) ∈ cbDerivedSetIter n (univ : Set (X ⊕ Y)) := by
    have hi := cbDerivedSetIter_image h n univ
    rw [image_univ, h.range_coe] at hi
    rw [hi]
    exact mem_image_of_mem h ((mem_iter_sum n p).mpr (hp n hn))
  rcases he : h (.inl p) with q | y
  · exact congrArg _ (hq q fun n hn ↦ (mem_iter_sum n q).mp (he ▸ hm n hn))
  · obtain ⟨n, hn⟩ := hS
    have hc := (he ▸ hm (n + 1) hn).2
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hc (Sum.inr '' {y})
      (IsOpenEmbedding.inr.isOpenMap _ (isOpen_discrete _)) (mem_image_of_mem _ rfl)
    obtain ⟨_, rfl, rfl⟩ := hz
    exact absurd rfl hz'.2

namespace SmallPropertySetWitnesses

/-- The ordinal space `ω ^ 2 + ω` has the homeomorphism fixed-point property. -/
theorem omegaSquared_sum_naturals_hfpp :
    HomeomorphismFixedPointProperty (Iio omegaSquaredSuccessor ⊕ ℕ) := by
  refine hfpp_sum_discrete_of_derived {2} ⟨1, rfl⟩
    ⟨Ordinal.omega0 ^ (2 : Ordinal.{0}), lt_add_one_ord _⟩ (fun n hn ↦ ?_) fun q hq ↦ ?_
  · exact hn ▸ omegaSquared_cb2_eq_singleton ▸ mem_singleton _
  · exact mem_singleton_iff.mp (omegaSquared_cb2_eq_singleton ▸ hq 2 rfl)

/-- The ordinal space `ω ^ ω + ω` has the homeomorphism fixed-point property. -/
theorem omegaToOmega_sum_naturals_hfpp :
    HomeomorphismFixedPointProperty (Iio omegaToOmegaSuccessor ⊕ ℕ) := by
  refine hfpp_sum_discrete_of_derived univ ⟨0, trivial⟩
    ⟨Ordinal.omega0 ^ Ordinal.omega0, lt_add_one_ord _⟩ (fun n _ ↦ ?_) fun q hq ↦ ?_
  · exact mem_iInter.mp (omegaToOmega_iInter ▸ mem_singleton _) n
  · exact mem_singleton_iff.mp (omegaToOmega_iInter ▸ mem_iInter.mpr fun n ↦ hq n trivial)

end SmallPropertySetWitnesses

namespace IndiscreteOrdinals

/-- The set of countable ordinals has at least two points. -/
theorem omega_one_nontrivial : Nontrivial (WithTopology OmegaOne ⊤) :=
  (WithTopology.equiv OmegaOne ⊤).nontrivial

/-- The indiscrete space of countable ordinals has cardinality `ℵ₁`. -/
theorem omega_one_cardinality : #(WithTopology OmegaOne ⊤) = ℵ₁ :=
  (mk_congr (WithTopology.equiv OmegaOne ⊤)).trans <| by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem mk_eq : #(WithTopology (InitialOrdinal (aleph 2)) ⊤) =
    #(InitialOrdinal (aleph 2)) := mk_congr (WithTopology.equiv _ ⊤)

/-- The set `ω₂` has at least two points. -/
theorem aleph_two_nontrivial : Nontrivial (WithTopology (InitialOrdinal (aleph 2)) ⊤) := by
  rw [← one_lt_iff_nontrivial, mk_eq, InitialOrdinal.cardinality]
  exact one_lt_aleph0.trans_le (aleph0_le_aleph 2)

/-- The set `ω₂` is uncountable. -/
theorem aleph_two_not_countable : ¬ Countable (WithTopology (InitialOrdinal (aleph 2)) ⊤) := by
  rw [← mk_le_aleph0_iff, mk_eq, InitialOrdinal.cardinality, not_le, ← aleph_zero]
  exact aleph_lt_aleph.mpr two_pos

/-- The cardinality of the indiscrete space differs from `ℵ₁`. -/
theorem aleph_two_ne_aleph_one : #(WithTopology (InitialOrdinal (aleph 2)) ⊤) ≠ ℵ₁ :=
  mk_eq ▸ InitialOrdinal.aleph_two_ne_aleph_one

/-- The cardinality of the indiscrete space is at most `2 ^ 𝔠`. -/
theorem aleph_two_le_power : #(WithTopology (InitialOrdinal (aleph 2)) ⊤) ≤ 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_le_power

/-- The cardinality is less than the continuum if `ℵ₂ < 𝔠`. -/
theorem aleph_two_lt (h : (aleph 2 : Cardinal.{0}) < 𝔠) :
    #(WithTopology (InitialOrdinal (aleph 2)) ⊤) < 𝔠 := mk_eq ▸ InitialOrdinal.aleph_two_lt h

/-- The cardinality is not less than the continuum if `𝔠 ≤ ℵ₂`. -/
theorem aleph_two_not_lt (h : ¬ (aleph 2 : Cardinal.{0}) < 𝔠) :
    ¬ #(WithTopology (InitialOrdinal (aleph 2)) ⊤) < 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_lt h

/-- The cardinality exceeds the continuum under the continuum hypothesis. -/
theorem aleph_two_not_le_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ #(WithTopology (InitialOrdinal (aleph 2)) ⊤) ≤ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_le_of_ch h

/-- The cardinality is at most the continuum if the continuum hypothesis fails. -/
theorem aleph_two_le_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    #(WithTopology (InitialOrdinal (aleph 2)) ⊤) ≤ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_le_of_not_ch h

/-- The cardinality is `2 ^ 𝔠` under the generalized continuum hypothesis. -/
theorem aleph_two_not_lt_of_gch (h : Cardinals.GCH.{u}) :
    ¬ #(WithTopology (InitialOrdinal (aleph 2)) ⊤) < 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_lt_of_gch h

/-- The cardinality is less than `2 ^ 𝔠` if `ℵ_ω ≤ 2 ^ 𝔠`. -/
theorem aleph_two_lt_power (h : aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) :
    #(WithTopology (InitialOrdinal (aleph 2)) ⊤) < 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_lt_power h

/-- Three power sets of the naturals stay below every measurable cardinal. -/
theorem supercontinuum_below_measurable :
    BelowMeasurable (WithTopology SizeTwoGapResolutions.SuperContinuum ⊤) :=
  BelowMeasurable.double_power
    ((mk_congr (WithTopology.equiv SizeTwoGapResolutions.SuperContinuum ⊤)).trans
      (by simp [SizeTwoGapResolutions.SuperContinuum, mk_set, mk_real]))

end IndiscreteOrdinals

namespace DiscreteAlephOmega

/-- The cardinals `ℵ₁` and `ℵ_ω` differ. -/
theorem ne_aleph_one : #Space ≠ ℵ₁ := by
  rw [size]
  exact (aleph_lt_aleph.mpr Ordinal.one_lt_omega0).ne'

/-- If `ℵ_ω ≤ 𝔠`, then the inequality is strict, because the cofinalities differ. -/
theorem lt_continuum (h : aleph.{0} Ordinal.omega0 ≤ 𝔠) : #Space < 𝔠 := by
  rw [size]
  refine h.lt_of_ne fun heq ↦ ?_
  have hc := lt_cof_ord_power (le_refl ℵ₀) (one_lt_two : (1 : Cardinal.{0}) < 2)
  rw [two_power_aleph0, ← heq, ord_aleph, Ordinal.cof_omega Ordinal.isSuccLimit_omega0,
    Ordinal.cof_omega0] at hc
  exact hc.false

/-- If `ℵ_ω` exceeds the continuum, then the strict bound fails. -/
theorem not_lt_continuum (h : ¬ aleph.{0} Ordinal.omega0 ≤ 𝔠) : ¬ #Space < 𝔠 := by
  rw [size]
  exact fun hlt ↦ h hlt.le

end DiscreteAlephOmega

namespace BelowMeasurable

/-- If a measurable cardinal exists, some initial ordinal is at least as large and has uncountable
cofinality. It is not Lindelöf. The closed ordinal is compact with the homeomorphism fixed-point
property, its double is compact without this property, and its sum and product with the naturals
are Lindelöf and not compact, the first with and the second without this property. All five are
ordinal spaces above the bound. -/
theorem exists_ordinal_profiles (h : ∃ A : Type, MeasurableSize A) :
    ∃ κ : Cardinal.{0}, ∃ _ : ¬ BelowMeasurable (InitialOrdinal κ),
      (OrdinalTopologySpace (InitialOrdinal κ) ∧ ¬ LindelofSpace (InitialOrdinal κ)) ∧
      (OrdinalTopologySpace (OnePoint (InitialOrdinal κ)) ∧
        CompactSpace (OnePoint (InitialOrdinal κ)) ∧
        HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal κ)) ∧
        ¬ BelowMeasurable (OnePoint (InitialOrdinal κ))) ∧
      (OrdinalTopologySpace (OnePoint (InitialOrdinal κ) ⊕ OnePoint (InitialOrdinal κ)) ∧
        CompactSpace (OnePoint (InitialOrdinal κ) ⊕ OnePoint (InitialOrdinal κ)) ∧
        ¬ HomeomorphismFixedPointProperty
          (OnePoint (InitialOrdinal κ) ⊕ OnePoint (InitialOrdinal κ)) ∧
        ¬ BelowMeasurable (OnePoint (InitialOrdinal κ) ⊕ OnePoint (InitialOrdinal κ))) ∧
      (OrdinalTopologySpace (OnePoint (InitialOrdinal κ) ⊕ ℕ) ∧
        LindelofSpace (OnePoint (InitialOrdinal κ) ⊕ ℕ) ∧
        ¬ CompactSpace (OnePoint (InitialOrdinal κ) ⊕ ℕ) ∧
        HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal κ) ⊕ ℕ) ∧
        ¬ BelowMeasurable (OnePoint (InitialOrdinal κ) ⊕ ℕ)) ∧
      (OrdinalTopologySpace (OnePoint (InitialOrdinal κ) × ℕ) ∧
        LindelofSpace (OnePoint (InitialOrdinal κ) × ℕ) ∧
        ¬ CompactSpace (OnePoint (InitialOrdinal κ) × ℕ) ∧
        ¬ HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal κ) × ℕ) ∧
        ¬ BelowMeasurable (OnePoint (InitialOrdinal κ) × ℕ)) := by
  obtain ⟨A, hA⟩ := h
  have : Infinite A := not_finite_iff_infinite.mp fun hf ↦ hA.not_below of_countable
  have hi : ℵ₀ ≤ #A := aleph0_le_mk A
  let κ := Order.succ #A
  have hk : ℵ₀ ≤ κ := hi.trans (Order.le_succ _)
  have hcof : ℵ₀ < κ.ord.cof := by
    rw [(isRegular_succ hi).cof_ord]; exact hi.trans_lt (Order.lt_succ _)
  have hb : ¬ BelowMeasurable (InitialOrdinal κ) := fun hb ↦ hA.not_below
    (of_le ((Order.le_succ _).trans_eq InitialOrdinal.cardinality.symm) hb)
  have hb' : ¬ BelowMeasurable (OnePoint (InitialOrdinal κ)) := fun h ↦
    hb (of_injective OnePoint.coe_injective h)
  have ho := InitialOrdinal.ordinal (κ := κ)
  have ho' := OrdinalTopologySpace.onePoint ho
  have hN : OrdinalTopologySpace ℕ := OrdinalTopologySpace.of_countable_discrete
  refine ⟨κ, hb, ⟨ho, InitialOrdinal.not_lindelof hcof⟩,
    ⟨ho', inferInstance, InitialOrdinal.onePoint_hfpp hk, hb'⟩,
    ⟨.sum ho' ho', inferInstance, not_hfpp_sum_self,
      fun h ↦ hb' (of_injective Sum.inl_injective h)⟩,
    ⟨.sum ho' hN, inferInstance, fun h ↦ ?_, InitialOrdinal.sum_naturals_hfpp hk,
      fun h ↦ hb' (of_injective Sum.inl_injective h)⟩,
    ⟨.prod ho' hN, inferInstance, fun h ↦ ?_, fun h ↦ ?_,
      fun h ↦ hb' (of_injective (Prod.mk_left_injective 0) h)⟩⟩
  · exact not_compactSpace_iff.mpr inferInstance
      (IsClosedEmbedding.inr (X := OnePoint (InitialOrdinal κ)) (Y := ℕ)).compactSpace
  · have hc : IsCompact (range (Prod.snd : OnePoint (InitialOrdinal κ) × ℕ → ℕ)) :=
      isCompact_range continuous_snd
    rw [range_eq_univ.mpr Prod.snd_surjective] at hc
    exact not_compactSpace_iff.mpr inferInstance ⟨hc⟩
  · let e : ℕ ≃ₜ ℕ := (Equiv.boolProdNatEquivNat.symm.trans
      ((Equiv.prodCongr (Equiv.swap false true) (Equiv.refl ℕ)).trans
        Equiv.boolProdNatEquivNat)).toHomeomorph
        fun _ ↦ by simp [isOpen_discrete]
    obtain ⟨x, hx⟩ := h.out ((Homeomorph.refl _).prodCongr e)
    have hy : e x.2 = x.2 := congrArg Prod.snd hx
    have hz := (Equiv.symm_apply_apply Equiv.boolProdNatEquivNat _).symm.trans
      (congrArg Equiv.boolProdNatEquivNat.symm hy)
    have hs : ∀ b, Equiv.swap false true b ≠ b := by decide
    exact hs _ (congrArg Prod.fst hz)

end BelowMeasurable

end TopologyByExample
