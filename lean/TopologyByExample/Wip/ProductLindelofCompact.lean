/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Lindelöf products with a compact factor, and the factors of a product

The product of a Lindelöf space and a compact space is Lindelöf, by the tube lemma: for each
`x`, finitely many members of an open cover cover the compact slice `{x} ×ˢ univ`, hence a tube
`u ×ˢ univ` around it, and countably many of the open sets `u` cover the Lindelöf factor. No
separation axiom is assumed.

Conversely, Lindelöfness and extremal disconnectedness pass from a product to each factor whose
companion is nonempty, since the projection onto that factor is then a continuous open surjection,
and both properties are preserved by continuous open surjections (Lindelöfness by any continuous
surjection).

These lemmas are to move to `TopologyByExample/Operators/ProductTransfers.lean` (the extremal
disconnectedness lemma along open maps may instead go to
`TopologyByExample/Theorems/Disconnectedness.lean`).

## Main statements

* `TopologyByExample.lindelofSpace_prod_of_compactSpace`,
  `TopologyByExample.lindelofSpace_prod_of_compactSpace_left`;
* `TopologyByExample.lindelofSpace_of_prod_left`, `TopologyByExample.lindelofSpace_of_prod_right`;
* `IsOpenMap.extremallyDisconnected_of_surjective`;
* `TopologyByExample.extremallyDisconnected_of_prod_left`,
  `TopologyByExample.extremallyDisconnected_of_prod_right`.

## Tags

product, Lindelöf, compact, tube lemma, extremally disconnected, open map

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function

/-! ### Extremal disconnectedness along open maps -/

-- Final home: `TopologyByExample/Theorems/Disconnectedness.lean` (or `Operators/ProductTransfers`).
/-- The image of an extremally disconnected space under a continuous open surjection is
extremally disconnected: the closure of an open set `U` is the image of the closure of its
preimage, which is open. -/
theorem IsOpenMap.extremallyDisconnected_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [ExtremallyDisconnected X] {f : X → Y} (hfo : IsOpenMap f)
    (hfc : Continuous f) (hfs : Surjective f) : ExtremallyDisconnected Y where
  open_closure U hU := by
    rw [← image_preimage_eq (closure U) hfs, hfo.preimage_closure_eq_closure_preimage hfc]
    exact hfo _ (ExtremallyDisconnected.open_closure _ (hU.preimage hfc))

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Lindelöf times compact -/

-- Final home: `TopologyByExample/Operators/ProductTransfers.lean`.
/-- The product of a Lindelöf space and a compact space is Lindelöf (the tube lemma). -/
instance lindelofSpace_prod_of_compactSpace [LindelofSpace X] [CompactSpace Y] :
    LindelofSpace (X × Y) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hUo hU ↦ ?_⟩
  have hfin : ∀ x : X, ∃ t : Finset ι, ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃ i ∈ t, U i :=
    fun x ↦ (isCompact_singleton.prod isCompact_univ).elim_finite_subcover U hUo
      fun p _ ↦ hU (mem_univ p)
  choose t ht using hfin
  have htube : ∀ x : X, ∃ u : Set X, IsOpen u ∧ x ∈ u ∧
      u ×ˢ (univ : Set Y) ⊆ ⋃ i ∈ t x, U i := fun x ↦ by
    obtain ⟨u, v, hu, -, hxu, hv, huv⟩ := generalized_tube_lemma isCompact_singleton
      isCompact_univ (isOpen_biUnion fun i _ ↦ hUo i) (ht x)
    exact ⟨u, hu, hxu (mem_singleton x), (prod_mono subset_rfl hv).trans huv⟩
  choose u hu hxu hut using htube
  obtain ⟨s, hs, hsu⟩ := countable_cover_nhds fun x ↦ (hu x).mem_nhds (hxu x)
  refine ⟨⋃ x ∈ s, (t x : Set ι), hs.biUnion fun x _ ↦ (t x).countable_toSet, ?_⟩
  rintro ⟨a, b⟩ -
  obtain ⟨x, hx, hax⟩ := mem_iUnion₂.1 (hsu.symm ▸ mem_univ a : a ∈ ⋃ x ∈ s, u x)
  obtain ⟨i, hi, hab⟩ := mem_iUnion₂.1 (hut x (mk_mem_prod hax (mem_univ b)))
  exact mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨x, hx, hi⟩, hab⟩

-- Final home: `TopologyByExample/Operators/ProductTransfers.lean`.
/-- The product of a compact space and a Lindelöf space is Lindelöf. -/
instance lindelofSpace_prod_of_compactSpace_left [CompactSpace X] [LindelofSpace Y] :
    LindelofSpace (X × Y) :=
  LindelofSpace.of_continuous_surjective (X := Y × X) continuous_swap Prod.swap_surjective

/-! ### The factors of a product -/

-- Final home: `TopologyByExample/Operators/ProductTransfers.lean`.
/-- If `X × Y` is Lindelöf and `Y` is nonempty, then `X` is Lindelöf. -/
theorem lindelofSpace_of_prod_left [Nonempty Y] [LindelofSpace (X × Y)] : LindelofSpace X :=
  LindelofSpace.of_continuous_surjective (X := X × Y) continuous_fst Prod.fst_surjective

-- Final home: `TopologyByExample/Operators/ProductTransfers.lean`.
/-- If `X × Y` is Lindelöf and `X` is nonempty, then `Y` is Lindelöf. -/
theorem lindelofSpace_of_prod_right [Nonempty X] [LindelofSpace (X × Y)] : LindelofSpace Y :=
  LindelofSpace.of_continuous_surjective (X := X × Y) continuous_snd Prod.snd_surjective

-- Final home: `TopologyByExample/Operators/ProductTransfers.lean`.
/-- If `X × Y` is extremally disconnected and `Y` is nonempty, then `X` is extremally
disconnected. -/
theorem extremallyDisconnected_of_prod_left [Nonempty Y] [ExtremallyDisconnected (X × Y)] :
    ExtremallyDisconnected X :=
  (isOpenMap_fst (X := X) (Y := Y)).extremallyDisconnected_of_surjective continuous_fst
    Prod.fst_surjective

-- Final home: `TopologyByExample/Operators/ProductTransfers.lean`.
/-- If `X × Y` is extremally disconnected and `X` is nonempty, then `Y` is extremally
disconnected. -/
theorem extremallyDisconnected_of_prod_right [Nonempty X] [ExtremallyDisconnected (X × Y)] :
    ExtremallyDisconnected Y :=
  (isOpenMap_snd (X := X) (Y := Y)).extremallyDisconnected_of_surjective continuous_snd
    Prod.snd_surjective

end TopologyByExample
