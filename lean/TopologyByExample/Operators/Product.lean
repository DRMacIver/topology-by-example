/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Separation

/-!
# Separation axioms of binary products

For the separation axioms T₀, R₀, T₁, T₂ (Hausdorff), T₂½ (Urysohn), regularity and complete
regularity, and for metrizability, the product `X × Y` of two nonempty spaces has the property if
and only if both factors do. Mathlib has every instance except T₂½, added here (also for arbitrary
products `∀ i, Z i`). Normality, complete normality and perfect normality pass from the product to
a nonempty factor's companion (a factor is a retract and a subspace of the product), but not in
general from the factors to the product.

## Main statements

* `TopologyByExample.t0Space_prod_iff`, `TopologyByExample.r0Space_prod_iff`,
  `TopologyByExample.t1Space_prod_iff`, `TopologyByExample.t2Space_prod_iff`,
  `TopologyByExample.t25Space_prod_iff`, `TopologyByExample.regularSpace_prod_iff`,
  `TopologyByExample.completelyRegularSpace_prod_iff`,
  `TopologyByExample.metrizableSpace_prod_iff`;
* `TopologyByExample.normalSpace_of_normalSpace_prod_left`,
  `TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left`,
  `TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left` and their `_right`
  forms.

## Tags

product, separation axiom, Urysohn, regular, normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### T₂½ for products -/

section T25

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of two T₂½ spaces is T₂½. -/
instance [T25Space X] [T25Space Y] : T25Space (X × Y) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun a b hab ↦ ?_
  rcases not_and_or.1 (mt Prod.ext_iff.2 hab) with h | h
  · obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure h
    refine ⟨Prod.fst ⁻¹' s, continuous_fst.continuousAt hs, Prod.fst ⁻¹' t,
      continuous_fst.continuousAt ht, ?_⟩
    exact (hst.preimage _).mono (continuous_fst.closure_preimage_subset _)
      (continuous_fst.closure_preimage_subset _)
  · obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure h
    refine ⟨Prod.snd ⁻¹' s, continuous_snd.continuousAt hs, Prod.snd ⁻¹' t,
      continuous_snd.continuousAt ht, ?_⟩
    exact (hst.preimage _).mono (continuous_snd.closure_preimage_subset _)
      (continuous_snd.closure_preimage_subset _)

/-- A product of T₂½ spaces is T₂½. -/
instance {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, T25Space (Z i)] :
    T25Space (∀ i, Z i) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun a b hab ↦ ?_
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hab
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hi
  refine ⟨Function.eval i ⁻¹' s, (continuous_apply i).continuousAt hs, Function.eval i ⁻¹' t,
    (continuous_apply i).continuousAt ht, ?_⟩
  exact (hst.preimage _).mono ((continuous_apply i).closure_preimage_subset _)
    ((continuous_apply i).closure_preimage_subset _)

end T25

/-! ### Binary products -/

section Prod

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of nonempty spaces is T₀ if and only if both factors are. -/
theorem t0Space_prod_iff [Nonempty X] [Nonempty Y] :
    T0Space (X × Y) ↔ T0Space X ∧ T0Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t0Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t0Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is R₀ if and only if both factors are. -/
theorem r0Space_prod_iff [Nonempty X] [Nonempty Y] :
    R0Space (X × Y) ↔ R0Space X ∧ R0Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.r0Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.r0Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is T₁ if and only if both factors are. -/
theorem t1Space_prod_iff [Nonempty X] [Nonempty Y] :
    T1Space (X × Y) ↔ T1Space X ∧ T1Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t1Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t1Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is Hausdorff if and only if both factors are. -/
theorem t2Space_prod_iff [Nonempty X] [Nonempty Y] :
    T2Space (X × Y) ↔ T2Space X ∧ T2Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t2Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t2Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is T₂½ if and only if both factors are. -/
theorem t25Space_prod_iff [Nonempty X] [Nonempty Y] :
    T25Space (X × Y) ↔ T25Space X ∧ T25Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t25Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t25Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is regular if and only if both factors are. -/
theorem regularSpace_prod_iff [Nonempty X] [Nonempty Y] :
    RegularSpace (X × Y) ↔ RegularSpace X ∧ RegularSpace Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.regularSpace,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.regularSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is completely regular if and only if both factors are. -/
theorem completelyRegularSpace_prod_iff [Nonempty X] [Nonempty Y] :
    CompletelyRegularSpace (X × Y) ↔ CompletelyRegularSpace X ∧ CompletelyRegularSpace Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.completelyRegularSpace,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.completelyRegularSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is metrizable if and only if both factors are. -/
theorem metrizableSpace_prod_iff [Nonempty X] [Nonempty Y] :
    MetrizableSpace (X × Y) ↔ MetrizableSpace X ∧ MetrizableSpace Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).metrizableSpace,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).metrizableSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is normal and `Y` is nonempty, then `X` is normal: it is a retract of the
product. -/
theorem normalSpace_of_normalSpace_prod_left [Nonempty Y] [NormalSpace (X × Y)] :
    NormalSpace X :=
  normalSpace_of_leftInverse (continuous_id.prodMk continuous_const) continuous_fst
    (f := fun x ↦ (x, Classical.arbitrary Y)) fun _ ↦ rfl

/-- If `X × Y` is normal and `X` is nonempty, then `Y` is normal: it is a retract of the
product. -/
theorem normalSpace_of_normalSpace_prod_right [Nonempty X] [NormalSpace (X × Y)] :
    NormalSpace Y :=
  normalSpace_of_leftInverse (continuous_const.prodMk continuous_id) continuous_snd
    (f := fun y ↦ (Classical.arbitrary X, y)) fun _ ↦ rfl

/-- If `X × Y` is completely normal and `Y` is nonempty, then `X` is completely normal. -/
theorem completelyNormalSpace_of_completelyNormalSpace_prod_left [Nonempty Y]
    [CompletelyNormalSpace (X × Y)] : CompletelyNormalSpace X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.completelyNormalSpace

/-- If `X × Y` is completely normal and `X` is nonempty, then `Y` is completely normal. -/
theorem completelyNormalSpace_of_completelyNormalSpace_prod_right [Nonempty X]
    [CompletelyNormalSpace (X × Y)] : CompletelyNormalSpace Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.completelyNormalSpace

/-- If `X × Y` is perfectly normal and `Y` is nonempty, then `X` is perfectly normal. -/
theorem perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left [Nonempty Y]
    [PerfectlyNormalSpace (X × Y)] : PerfectlyNormalSpace X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.perfectlyNormalSpace

/-- If `X × Y` is perfectly normal and `X` is nonempty, then `Y` is perfectly normal. -/
theorem perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right [Nonempty X]
    [PerfectlyNormalSpace (X × Y)] : PerfectlyNormalSpace Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.perfectlyNormalSpace

end Prod

end TopologyByExample
