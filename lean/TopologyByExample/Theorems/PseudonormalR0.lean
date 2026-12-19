/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Regularity from pseudonormality and countable indistinguishability classes

In an R₀ space the closure of a point consists of its topologically
indistinguishable copies. If these form countable sets, pseudonormality
can separate them from any closed set missing the original point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PseudonormalSpace

variable {X : Type*} [TopologicalSpace X] [R0Space X] [PseudonormalSpace X]

/-- Countable indistinguishability classes suffice for regularity. -/
theorem regular_of_r0_countable_classes
    (h : ∀ x : X, {y : X | Inseparable y x}.Countable) : RegularSpace X := by
  constructor
  intro s x hs hx
  have hc : (closure ({x} : Set X)).Countable :=
    (h x).mono fun _ hy ↦ (specializes_iff_mem_closure.mpr hy).inseparable.symm
  have hd : Disjoint (closure ({x} : Set X)) s := by
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    exact ((specializes_iff_mem_closure.mpr hy).symm.mem_open hs.isOpen_compl hx) hy'
  rw [← nhdsSet_singleton, ← separatedNhds_iff_disjoint]
  exact (out hc isClosed_closure hs hd).symm.mono subset_rfl subset_closure

/-- Distinct indistinguishable points in an abelian action form a two-point orbit. -/
theorem regular_of_r0_abelian [AbelianHomeomorphismGroup X] : RegularSpace X :=
  regular_of_r0_countable_classes NetworkMultiplicity.abelian

/-- An infinite class would admit a permutation of infinite order. -/
theorem regular_of_r0_torsion [TorsionHomeomorphismGroup X] : RegularSpace X :=
  regular_of_r0_countable_classes NetworkMultiplicity.torsion

/-- Permutations within a class are homeomorphisms, bounding the size of each class. -/
theorem regular_of_r0_countableHomeomorphisms [CountableHomeomorphismGroup X] : RegularSpace X :=
  regular_of_r0_countable_classes NetworkMultiplicity.countable

/-- Each indistinguishability class has at most one point outside a dispersion set. -/
theorem regular_of_r0_countableDispersion [HasCountableDispersionSet X] : RegularSpace X :=
  regular_of_r0_countable_classes NetworkMultiplicity.dispersion

end TopologyByExample.PseudonormalSpace
