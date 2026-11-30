/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ConnectednessBasis

/-!
# Connectedness properties of binary products

For each of connectedness (`PreconnectedSpace`), path connectedness (`PathPreconnectedSpace`),
local connectedness, local path connectedness, total disconnectedness, total separatedness and
zero-dimensionality, the product `X × Y` of two nonempty spaces has the property if and only if
both factors do.

The direction from the factors to the product holds for all spaces, empty or not. Mathlib has it
for every property except path preconnectedness, total separatedness and zero-dimensionality,
which are added here, also for arbitrary products `∀ i, Z i`. The direction from the product to
`X` needs `Y` nonempty, since `X × ∅` is empty and has all seven properties whatever `X` is. For
`Y` nonempty, the projection `X × Y → X` is a continuous open surjection, which carries the first
four properties from the product to `X`, and `X` embeds in the product as `X × {y}`, which
carries the last three (they pass to subspaces, and even back along continuous injections).

## Main statements

* `TopologyByExample.zeroDimensionalSpace_of_isInducing`,
  `TopologyByExample.totallySeparatedSpace_of_injective`,
  `TopologyByExample.totallyDisconnectedSpace_of_injective`: zero-dimensionality passes to
  subspaces, and total separatedness and total disconnectedness pass back along continuous
  injections.
* `TopologyByExample.preconnectedSpace_of_surjective`: a continuous image of a preconnected space
  is preconnected.
* `TopologyByExample.preconnectedSpace_prod_iff`,
  `TopologyByExample.pathPreconnectedSpace_prod_iff`,
  `TopologyByExample.locallyConnectedSpace_prod_iff`,
  `TopologyByExample.locallyPathConnectedSpace_prod_iff`,
  `TopologyByExample.totallyDisconnectedSpace_prod_iff`,
  `TopologyByExample.totallySeparatedSpace_prod_iff`,
  `TopologyByExample.zeroDimensionalSpace_prod_iff`: the seven equivalences, for nonempty
  factors, each with its one-directional forms `_of_prod_left` and `_of_prod_right`.

## Tags

product, connected, path connected, locally connected, totally disconnected, totally separated,
zero-dimensional

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Transfers along maps -/

section Maps

/-- A continuous image of a preconnected space is preconnected. -/
theorem preconnectedSpace_of_surjective [PreconnectedSpace X] {f : X → Y}
    (hf : Function.Surjective f) (hf' : Continuous f) : PreconnectedSpace Y :=
  ⟨image_univ_of_surjective hf ▸ isPreconnected_univ.image f hf'.continuousOn⟩

/-- A space with at most one point is preconnected. -/
theorem preconnectedSpace_of_subsingleton [Subsingleton X] : PreconnectedSpace X :=
  ⟨(Set.subsingleton_of_subsingleton (s := univ)).isPreconnected⟩

/-- If `X` maps continuously and injectively into a totally disconnected space, then `X` is
totally disconnected. -/
theorem totallyDisconnectedSpace_of_injective [TotallyDisconnectedSpace Y] {f : X → Y}
    (hf : Continuous f) (hinj : Function.Injective f) : TotallyDisconnectedSpace X :=
  ⟨fun s _ hs ↦ subsingleton_of_image hinj s (hs.image f hf.continuousOn).subsingleton⟩

/-- If `X` maps continuously and injectively into a totally separated space, then `X` is totally
separated: the preimage of a clopen set separating the images of two points separates them. -/
theorem totallySeparatedSpace_of_injective [TotallySeparatedSpace Y] {f : X → Y}
    (hf : Continuous f) (hinj : Function.Injective f) : TotallySeparatedSpace X :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun _ _ hxy ↦
    let ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (hinj.ne hxy)
    ⟨f ⁻¹' U, hU.preimage hf, hx, hy⟩

/-- A space inducing its topology from a zero-dimensional space is zero-dimensional: the
preimages of clopen sets form a base. In particular a subspace of a zero-dimensional space is
zero-dimensional. -/
theorem zeroDimensionalSpace_of_isInducing [ZeroDimensionalSpace Y] {f : X → Y}
    (hf : IsInducing f) : ZeroDimensionalSpace X :=
  .of_isTopologicalBasis (u := preimage f '' {s | IsClopen s})
    (by rintro _ ⟨s, hs, rfl⟩; exact IsClopen.preimage hs hf.continuous)
    (hf.isTopologicalBasis isTopologicalBasis_isClopen)

/-- Zero-dimensionality is invariant under homeomorphisms. -/
theorem zeroDimensionalSpace_congr (e : X ≃ₜ Y) :
    ZeroDimensionalSpace X ↔ ZeroDimensionalSpace Y :=
  ⟨fun _ ↦ zeroDimensionalSpace_of_isInducing e.symm.isInducing,
    fun _ ↦ zeroDimensionalSpace_of_isInducing e.isInducing⟩

end Maps

/-! ### Instances for products -/

section Instances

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

end Instances

/-! ### From the product to the factors -/

section Prod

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

end Prod

end TopologyByExample
