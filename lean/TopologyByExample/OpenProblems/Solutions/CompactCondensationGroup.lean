/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# A discrete group condensing onto a compactum but not onto a compact group

The integers with the discrete topology form a Hausdorff topological group that condenses
(admits a continuous bijection) onto a compact Hausdorff space, namely its one-point
compactification, which is countable. But they admit no continuous bijection onto a compact
Hausdorff group: such a group would be countable, so by the Baire category theorem one of its
points, and then by homogeneity every point, would be isolated; a compact discrete group is
finite, while the integers are infinite.

The compact case of a question of Arhangel'skii and Buzyakova, `TBE-OP-0466` of the
open-problems catalogue,
`TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup`,
was answered negatively by Juhász, van Mill and Soukup (Section 4.3 of the paper cited below) by
this cardinality argument, with a discrete group of size `ℵ_ω`. They remark that the intended
question presumably concerned groups of suitable cardinality, and for those too they give
counterexamples, of every cardinality `2^κ`. This file formalises the argument with `ℤ`.

## Main results

* `finite_of_countable_compactGroup`: a countable compact Hausdorff group is finite.
* `not_arhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup`: the catalogued statement is
  false.

## References

* I. Juhász, J. van Mill and L. Soukup, arXiv:2511.13850, Section 4.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions

/-- A countable compact Hausdorff group is finite: by the Baire category theorem some singleton
is open, hence by homogeneity the group is discrete, and a compact discrete space is finite. -/
theorem finite_of_countable_compactGroup (H : Type*) [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [CompactSpace H] [T2Space H] [Countable H] : Finite H := by
  obtain ⟨y, z, hz⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun y : H ↦ ({y} : Set H)) (fun _ ↦ isClosed_singleton) (Set.iUnion_of_singleton H)
  obtain rfl : z = y := Set.mem_singleton_iff.mp (interior_subset hz)
  have hy : IsOpen ({z} : Set H) := by
    rw [← Set.Subset.antisymm interior_subset (Set.singleton_subset_iff.mpr hz)]
    exact isOpen_interior
  have hone : IsOpen ({1} : Set H) := by
    simpa using (Homeomorph.mulRight z⁻¹).isOpenMap {z} hy
  have : DiscreteTopology H := discreteTopology_of_isOpen_singleton_one hone
  exact finite_of_compact_of_discrete

/-- `TBE-OP-0466` is false: the discrete group of integers condenses onto its one-point
compactification, a compact Hausdorff space, but onto no compact Hausdorff group. -/
theorem not_arhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup :
    ¬ QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup := by
  intro h
  have : Countable (Multiplicative ℤ) := (inferInstance : Countable ℤ)
  have : Infinite (Multiplicative ℤ) := (inferInstance : Infinite ℤ)
  have : Countable (OnePoint (Multiplicative ℤ)) :=
    (inferInstance : Countable (Option (Multiplicative ℤ)))
  have : Infinite (OnePoint (Multiplicative ℤ)) :=
    (inferInstance : Infinite (Option (Multiplicative ℤ)))
  obtain ⟨e⟩ : Nonempty (Multiplicative ℤ ≃ OnePoint (Multiplicative ℤ)) :=
    nonempty_equiv_of_countable
  obtain ⟨H, _, _, g, _, _, _, -, hg⟩ := h (Multiplicative ℤ) inferInstance inferInstance
    ⟨OnePoint (Multiplicative ℤ), inferInstance, e, inferInstance, inferInstance,
      continuous_of_discreteTopology, e.bijective⟩
  have : Countable H := hg.2.countable
  have : Finite H := finite_of_countable_compactGroup H
  have : Finite (Multiplicative ℤ) := Finite.of_injective g hg.1
  exact not_finite (Multiplicative ℤ)

end TopologyByExample.OpenProblems.Solutions
