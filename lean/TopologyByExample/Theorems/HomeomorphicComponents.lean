/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Basic.Denumerable
import Mathlib.Topology.Bases
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.ContinuousOn
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# A product decomposition by homeomorphic open components

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open partition into copies of one component gives a product
with the discrete space of connected components. -/
theorem equal_components [LocallyConnectedSpace X]
    (h : ∀ x : X, Nonempty (Y ≃ₜ connectedComponent x)) :
    Nonempty (ConnectedComponents X × Y ≃ₜ X) := by
  choose x hx using ConnectedComponents.surjective_coe (α := X)
  let e (i) := (h (x i)).some
  let f : ConnectedComponents X × Y → X := fun z ↦ e z.1 z.2
  have hf (i y) : ConnectedComponents.mk (f (i, y)) = i :=
    (ConnectedComponents.coe_eq_coe'.mpr (e i y).property).trans (hx i)
  have hb : Function.Bijective f := by
    constructor
    · rintro ⟨i, y⟩ ⟨j, z⟩ he
      have hij := (hf i y).symm.trans ((congrArg ConnectedComponents.mk he).trans (hf j z))
      subst j
      exact Prod.ext rfl ((e i).injective (Subtype.ext he))
    intro z
    let i := ConnectedComponents.mk z
    have hz : z ∈ connectedComponent (x i) := ConnectedComponents.coe_eq_coe'.mp (hx i).symm
    exact ⟨(i, (e i).symm ⟨z, hz⟩), congrArg Subtype.val ((e i).apply_symm_apply _)⟩
  exact ⟨(Equiv.ofBijective f hb).toHomeomorphOfContinuousOpen
    (continuous_prod_of_discrete_left.mpr fun i ↦ continuous_subtypeVal.comp (e i).continuous)
    (isOpenMap_prod_of_discrete_left.mpr fun i ↦
      isOpen_connectedComponent.isOpenMap_subtypeVal.comp (e i).isOpenMap)⟩

/-- Infinitely many homeomorphic open components of a separable space
give a countable disjoint union of copies of their common model. -/
theorem homeomorph_nat_prod_of_infinite_components [LocallyConnectedSpace X] [SeparableSpace X]
    [Infinite (ConnectedComponents X)] (h : ∀ x : X, Nonempty (Y ≃ₜ connectedComponent x)) :
    Nonempty (X ≃ₜ ℕ × Y) := by
  obtain ⟨e⟩ := equal_components h
  have : SeparableSpace (ConnectedComponents X) :=
    ConnectedComponents.isQuotientMap_coe.separableSpace
  have : Countable (ConnectedComponents X) := separableSpace_iff_countable.mp inferInstance
  obtain ⟨d⟩ : Nonempty (ConnectedComponents X ≃ ℕ) := nonempty_equiv_of_countable
  exact ⟨e.symm.trans (d.toHomeomorphOfDiscrete.prodCongr (Homeomorph.refl Y))⟩

end TopologyByExample.HomeoGroups
