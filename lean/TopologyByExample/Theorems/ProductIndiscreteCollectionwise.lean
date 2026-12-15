/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Theorems.Collectionwise

/-!
# Products with an indiscrete factor are collectionwise Hausdorff

If `Y` is indiscrete with at least two points, then `X × Y` has no nonempty closed discrete set:
a point `(x, y)` is inseparable from `(x, y')` for `y' ≠ y`, so every closed set containing one
contains the other, and an open set about one contains the other. Collectionwise Hausdorffness
therefore holds vacuously.

## Main statements

* `TopologyByExample.eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete`: a closed discrete subset
  of `X × Y` is empty when `Y` is indiscrete with two distinct points.
* `TopologyByExample.collectionwiseHausdorffSpace_prod_of_indiscreteTopology`: such a product is
  collectionwise Hausdorff.

## Tags

collectionwise Hausdorff, product, indiscrete

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` is indiscrete and not a subsingleton, a closed discrete subset of `X × Y` is empty. -/
theorem eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete [IndiscreteTopology Y]
    (hY : ¬Subsingleton Y) {D : Set (X × Y)} (hc : IsClosed D) (hd : IsDiscrete D) : D = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_
  obtain ⟨y', hy'⟩ : ∃ y', y' ≠ p.2 := by
    by_contra h
    push Not at h
    exact hY ⟨fun a b ↦ (h a).trans (h b).symm⟩
  have hin : Inseparable p (p.1, y') :=
    Inseparable.prod (Inseparable.refl _) (indiscrete_iff_forall_inseparable.1 ‹_› _ _)
  obtain ⟨u, hu, hus⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hd p hp
  have h1 : (p.1, y') ∈ D := (hin.mem_closed_iff hc).1 hp
  have hpu : p ∈ u := ((Set.ext_iff.1 hus p).2 rfl).1
  have h2 : (p.1, y') ∈ u := (hin.mem_open_iff hu).1 hpu
  have : (p.1, y') ∈ ({p} : Set (X × Y)) := hus ▸ ⟨h2, h1⟩
  exact hy' (congrArg Prod.snd this)

/-- A product with an indiscrete factor that has at least two points is collectionwise
Hausdorff. -/
theorem collectionwiseHausdorffSpace_prod_of_indiscreteTopology [IndiscreteTopology Y]
    (hY : ¬Subsingleton Y) : CollectionwiseHausdorffSpace (X × Y) :=
  ⟨fun D hc hd ↦ by
    have hD := eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete hY hc hd
    have : IsEmpty D := ⟨fun i ↦ by simpa [hD] using i.property⟩
    exact ⟨fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i,
      fun i ↦ isEmptyElim i⟩⟩

end TopologyByExample
