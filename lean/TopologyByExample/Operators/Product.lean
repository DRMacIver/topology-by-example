/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Separation

/-!
# Separation axioms and connectedness properties of binary products

For the separation axioms T₀, R₀, T₁, T₂ (Hausdorff), T₂½ (Urysohn), regularity and complete
regularity, and for metrizability, the product `X × Y` of two nonempty spaces has the property if
and only if both factors do. Mathlib has every instance except T₂½, added here (also for arbitrary
products `∀ i, Z i`). Normality, complete normality and perfect normality pass from the product to
a nonempty factor's companion (a factor is a retract and a subspace of the product), but not in
general from the factors to the product.

The same holds for connectedness (`PreconnectedSpace`), path connectedness
(`TopologyByExample.PathPreconnectedSpace`), local connectedness, local path connectedness, total
disconnectedness, total separatedness, zero-dimensionality and discreteness. The direction from
the factors to the product holds for all spaces, empty or not. Mathlib has it for every property
except path preconnectedness, total separatedness and zero-dimensionality, which are added here,
also for arbitrary products `∀ i, Z i`. The direction from the product to `X` needs `Y` nonempty,
since `X × ∅` is empty and has all these properties whatever `X` is. For `Y` nonempty, the
projection `X × Y → X` is a continuous open surjection, which carries the first four properties
from the product to `X`, and `X` embeds in the product as `X × {y}`, which carries the others
(they pass to subspaces, and even back along continuous injections).

## Main statements

* `TopologyByExample.t0Space_prod_iff`, `TopologyByExample.r0Space_prod_iff`,
  `TopologyByExample.t1Space_prod_iff`, `TopologyByExample.t2Space_prod_iff`,
  `TopologyByExample.t25Space_prod_iff`, `TopologyByExample.regularSpace_prod_iff`,
  `TopologyByExample.completelyRegularSpace_prod_iff`,
  `TopologyByExample.metrizableSpace_prod_iff`;
* `TopologyByExample.normalSpace_of_normalSpace_prod_left`,
  `TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left`,
  `TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left` and their `_right`
  forms;
* `TopologyByExample.preconnectedSpace_prod_iff`,
  `TopologyByExample.pathPreconnectedSpace_prod_iff`,
  `TopologyByExample.locallyConnectedSpace_prod_iff`,
  `TopologyByExample.locallyPathConnectedSpace_prod_iff`,
  `TopologyByExample.totallyDisconnectedSpace_prod_iff`,
  `TopologyByExample.totallySeparatedSpace_prod_iff`,
  `TopologyByExample.zeroDimensionalSpace_prod_iff`, `TopologyByExample.discreteTopology_prod_iff`:
  the connectedness properties, for nonempty factors, each (but the last) with its
  one-directional forms `_of_prod_left` and `_of_prod_right`.

## Tags

product, separation axiom, Urysohn, regular, normal, connected, path connected, locally connected,
totally disconnected, totally separated, zero-dimensional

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

section Connectedness

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Connectedness properties: from the factors to the product -/

section ConnectednessInstances

/-- The product of two path preconnected spaces is path preconnected. -/
instance [PathPreconnectedSpace X] [PathPreconnectedSpace Y] :
    PathPreconnectedSpace (X × Y) :=
  ⟨fun a b ↦ (PathPreconnectedSpace.joined a.1 b.1).prod (PathPreconnectedSpace.joined a.2 b.2)⟩

/-- A product of path preconnected spaces is path preconnected. -/
instance {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, PathPreconnectedSpace (Z i)] : PathPreconnectedSpace (∀ i, Z i) :=
  ⟨fun a b ↦ Joined.pi fun i ↦ PathPreconnectedSpace.joined (a i) (b i)⟩

/-- The product of two totally separated spaces is totally separated. -/
instance [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X × Y) :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ by
    rcases not_and_or.1 (mt Prod.ext_iff.2 hab) with h | h
    · obtain ⟨U, hU, ha, hb⟩ := exists_isClopen_of_totally_separated h
      exact ⟨Prod.fst ⁻¹' U, hU.preimage continuous_fst, ha, hb⟩
    · obtain ⟨U, hU, ha, hb⟩ := exists_isClopen_of_totally_separated h
      exact ⟨Prod.snd ⁻¹' U, hU.preimage continuous_snd, ha, hb⟩

/-- A product of totally separated spaces is totally separated. -/
instance {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, TotallySeparatedSpace (Z i)] : TotallySeparatedSpace (∀ i, Z i) :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ by
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hab
    obtain ⟨U, hU, ha, hb⟩ := exists_isClopen_of_totally_separated hi
    exact ⟨Function.eval i ⁻¹' U, hU.preimage (continuous_apply i), ha, hb⟩

/-- The product of two zero-dimensional spaces is zero-dimensional: the products of clopen sets
form a base. -/
instance [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (X × Y) :=
  .of_isTopologicalBasis (by rintro _ ⟨s, hs, t, ht, rfl⟩; exact IsClopen.prod hs ht)
    (isTopologicalBasis_isClopen.prod isTopologicalBasis_isClopen)

/-- A product of zero-dimensional spaces is zero-dimensional: the boxes over finitely many
coordinates with clopen sides form a base. -/
instance {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, ZeroDimensionalSpace (Z i)] : ZeroDimensionalSpace (∀ i, Z i) :=
  .of_isTopologicalBasis
    (by
      rintro _ ⟨U, F, hU, rfl⟩
      exact ⟨isClosed_set_pi fun i hi ↦ (hU i hi).isClosed,
        isOpen_set_pi F.finite_toSet fun i hi ↦ (hU i hi).isOpen⟩)
    (isTopologicalBasis_pi fun _ ↦ isTopologicalBasis_isClopen)

end ConnectednessInstances

/-! ### Connectedness properties: from the product to the factors -/

section ConnectednessProd

/-- If `X × Y` is preconnected and `Y` is nonempty, then `X` is preconnected. -/
theorem preconnectedSpace_of_prod_left [Nonempty Y] [PreconnectedSpace (X × Y)] :
    PreconnectedSpace X :=
  preconnectedSpace_of_surjective (f := (Prod.fst : X × Y → X)) Prod.fst_surjective
    continuous_fst

/-- If `X × Y` is preconnected and `X` is nonempty, then `Y` is preconnected. -/
theorem preconnectedSpace_of_prod_right [Nonempty X] [PreconnectedSpace (X × Y)] :
    PreconnectedSpace Y :=
  preconnectedSpace_of_surjective (f := (Prod.snd : X × Y → Y)) Prod.snd_surjective
    continuous_snd

/-- A product of nonempty spaces is preconnected if and only if both factors are. -/
theorem preconnectedSpace_prod_iff [Nonempty X] [Nonempty Y] :
    PreconnectedSpace (X × Y) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y :=
  ⟨fun _ ↦
    ⟨preconnectedSpace_of_prod_left (Y := Y), preconnectedSpace_of_prod_right (X := X)⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is path preconnected and `Y` is nonempty, then `X` is path preconnected. -/
theorem pathPreconnectedSpace_of_prod_left [Nonempty Y] [PathPreconnectedSpace (X × Y)] :
    PathPreconnectedSpace X :=
  pathPreconnectedSpace_of_surjective (f := (Prod.fst : X × Y → X)) Prod.fst_surjective
    continuous_fst

/-- If `X × Y` is path preconnected and `X` is nonempty, then `Y` is path preconnected. -/
theorem pathPreconnectedSpace_of_prod_right [Nonempty X] [PathPreconnectedSpace (X × Y)] :
    PathPreconnectedSpace Y :=
  pathPreconnectedSpace_of_surjective (f := (Prod.snd : X × Y → Y)) Prod.snd_surjective
    continuous_snd

/-- A product of nonempty spaces is path preconnected if and only if both factors are. -/
theorem pathPreconnectedSpace_prod_iff [Nonempty X] [Nonempty Y] :
    PathPreconnectedSpace (X × Y) ↔ PathPreconnectedSpace X ∧ PathPreconnectedSpace Y :=
  ⟨fun _ ↦
    ⟨pathPreconnectedSpace_of_prod_left (Y := Y), pathPreconnectedSpace_of_prod_right (X := X)⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is locally connected and `Y` is nonempty, then `X` is locally connected. -/
theorem locallyConnectedSpace_of_prod_left [Nonempty Y] [LocallyConnectedSpace (X × Y)] :
    LocallyConnectedSpace X :=
  (isQuotientMap_fst (X := X) (Y := Y)).isCoinducing.locallyConnectedSpace

/-- If `X × Y` is locally connected and `X` is nonempty, then `Y` is locally connected. -/
theorem locallyConnectedSpace_of_prod_right [Nonempty X] [LocallyConnectedSpace (X × Y)] :
    LocallyConnectedSpace Y :=
  (isQuotientMap_snd (X := X) (Y := Y)).isCoinducing.locallyConnectedSpace

/-- A product of nonempty spaces is locally connected if and only if both factors are. -/
theorem locallyConnectedSpace_prod_iff [Nonempty X] [Nonempty Y] :
    LocallyConnectedSpace (X × Y) ↔ LocallyConnectedSpace X ∧ LocallyConnectedSpace Y :=
  ⟨fun _ ↦
    ⟨locallyConnectedSpace_of_prod_left (Y := Y), locallyConnectedSpace_of_prod_right (X := X)⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is locally path connected and `Y` is nonempty, then `X` is locally path
connected. -/
theorem locallyPathConnectedSpace_of_prod_left [Nonempty Y]
    [LocallyPathConnectedSpace (X × Y)] : LocallyPathConnectedSpace X :=
  (isQuotientMap_fst (X := X) (Y := Y)).locallyPathConnectedSpace

/-- If `X × Y` is locally path connected and `X` is nonempty, then `Y` is locally path
connected. -/
theorem locallyPathConnectedSpace_of_prod_right [Nonempty X]
    [LocallyPathConnectedSpace (X × Y)] : LocallyPathConnectedSpace Y :=
  (isQuotientMap_snd (X := X) (Y := Y)).locallyPathConnectedSpace

/-- A product of nonempty spaces is locally path connected if and only if both factors are. -/
theorem locallyPathConnectedSpace_prod_iff [Nonempty X] [Nonempty Y] :
    LocallyPathConnectedSpace (X × Y) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace Y :=
  ⟨fun _ ↦
    ⟨locallyPathConnectedSpace_of_prod_left (Y := Y),
      locallyPathConnectedSpace_of_prod_right (X := X)⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is totally disconnected and `Y` is nonempty, then `X` is totally disconnected. -/
theorem totallyDisconnectedSpace_of_prod_left [Nonempty Y] [TotallyDisconnectedSpace (X × Y)] :
    TotallyDisconnectedSpace X :=
  let e := isEmbedding_prodMkLeft (X := X) (Classical.arbitrary Y)
  totallyDisconnectedSpace_of_injective e.continuous e.injective

/-- If `X × Y` is totally disconnected and `X` is nonempty, then `Y` is totally disconnected. -/
theorem totallyDisconnectedSpace_of_prod_right [Nonempty X] [TotallyDisconnectedSpace (X × Y)] :
    TotallyDisconnectedSpace Y :=
  let e := isEmbedding_prodMkRight (Y := Y) (Classical.arbitrary X)
  totallyDisconnectedSpace_of_injective e.continuous e.injective

/-- A product of nonempty spaces is totally disconnected if and only if both factors are. -/
theorem totallyDisconnectedSpace_prod_iff [Nonempty X] [Nonempty Y] :
    TotallyDisconnectedSpace (X × Y) ↔ TotallyDisconnectedSpace X ∧ TotallyDisconnectedSpace Y :=
  ⟨fun _ ↦
    ⟨totallyDisconnectedSpace_of_prod_left (Y := Y),
      totallyDisconnectedSpace_of_prod_right (X := X)⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is totally separated and `Y` is nonempty, then `X` is totally separated. -/
theorem totallySeparatedSpace_of_prod_left [Nonempty Y] [TotallySeparatedSpace (X × Y)] :
    TotallySeparatedSpace X :=
  let e := isEmbedding_prodMkLeft (X := X) (Classical.arbitrary Y)
  totallySeparatedSpace_of_injective e.continuous e.injective

/-- If `X × Y` is totally separated and `X` is nonempty, then `Y` is totally separated. -/
theorem totallySeparatedSpace_of_prod_right [Nonempty X] [TotallySeparatedSpace (X × Y)] :
    TotallySeparatedSpace Y :=
  let e := isEmbedding_prodMkRight (Y := Y) (Classical.arbitrary X)
  totallySeparatedSpace_of_injective e.continuous e.injective

/-- A product of nonempty spaces is totally separated if and only if both factors are. -/
theorem totallySeparatedSpace_prod_iff [Nonempty X] [Nonempty Y] :
    TotallySeparatedSpace (X × Y) ↔ TotallySeparatedSpace X ∧ TotallySeparatedSpace Y :=
  ⟨fun _ ↦
    ⟨totallySeparatedSpace_of_prod_left (Y := Y), totallySeparatedSpace_of_prod_right (X := X)⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is zero-dimensional and `Y` is nonempty, then `X` is zero-dimensional. -/
theorem zeroDimensionalSpace_of_prod_left [Nonempty Y] [ZeroDimensionalSpace (X × Y)] :
    ZeroDimensionalSpace X :=
  zeroDimensionalSpace_of_isInducing (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing

/-- If `X × Y` is zero-dimensional and `X` is nonempty, then `Y` is zero-dimensional. -/
theorem zeroDimensionalSpace_of_prod_right [Nonempty X] [ZeroDimensionalSpace (X × Y)] :
    ZeroDimensionalSpace Y :=
  zeroDimensionalSpace_of_isInducing (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing

/-- A product of nonempty spaces is zero-dimensional if and only if both factors are. -/
theorem zeroDimensionalSpace_prod_iff [Nonempty X] [Nonempty Y] :
    ZeroDimensionalSpace (X × Y) ↔ ZeroDimensionalSpace X ∧ ZeroDimensionalSpace Y :=
  ⟨fun _ ↦
    ⟨zeroDimensionalSpace_of_prod_left (Y := Y), zeroDimensionalSpace_of_prod_right (X := X)⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is discrete if and only if both factors are. -/
theorem discreteTopology_prod_iff [Nonempty X] [Nonempty Y] :
    DiscreteTopology (X × Y) ↔ DiscreteTopology X ∧ DiscreteTopology Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).discreteTopology,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).discreteTopology⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

end ConnectednessProd

end Connectedness

end TopologyByExample
