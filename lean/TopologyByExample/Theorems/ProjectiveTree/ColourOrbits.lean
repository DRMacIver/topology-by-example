/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.HomeoColours
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.ProjectiveTree.Realization

/-!
# Closed invariant sets lifted from the colour space

High extensions of the same colour accumulate at each node.
Thus the action of homeomorphisms on high cones constrains the
orbits at all points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y Z : Type} {D : Data Y} {E : Data Z}

variable [TopologicalSpace Y]

/-- Every neighbourhood of a node contains arbitrarily high points
of exactly the same colour. -/
theorem high_copy (D : Data Y) {U : Set D.Space} (ho : IsOpen U)
    {x : D.Space} (hx : x ∈ U) (a : OmegaOne) :
    ∃ z ∈ U, a ≤ D.tree.height z ∧ D.colour z = D.colour x := by
  obtain ⟨s,V,-,-,hm,hs⟩ := D.presentation.refine_open U ho x hx
  obtain ⟨t,ht,hst⟩ := D.tree.normal s (max (D.tree.height s) a) (le_max_left _ _)
  obtain ⟨z,hz,he⟩ := D.presentation.full t (D.colour x)
  have he' : D.colour z = D.colour x := he
  have htz : D.tree.Prefix t z := hz
  exact ⟨z,hs z (D.tree.prefix_trans hst htz)
    (show D.colour z ∈ V from he'.symm ▸ hm),
    (le_max_right _ _).trans (ht.ge.trans htz.1),he'⟩

variable [SecondCountableTopology Y] [PreconnectedSpace Y] [T0Space Y]
  [TopologicalSpace Z] [SecondCountableTopology Z] [PreconnectedSpace Z] [T0Space Z]

/-- A closed condition on the target colour respected by all colour
homeomorphisms is respected by all homeomorphisms of the trees. -/
theorem maps_to (e : D.Space ≃ₜ E.Space) {S : Set Y} {T : Set Z}
    (ht : IsClosed T) (hs : ∀ H : Y ≃ₜ Z, MapsTo H S T) :
    MapsTo e (D.colour ⁻¹' S) (E.colour ⁻¹' T) := by
  intro x hx
  by_contra hn
  obtain ⟨a,ha⟩ := homeomorphism_factors e
  obtain ⟨z,hz,ha',he⟩ := D.high_copy
    (ht.isOpen_compl.preimage (E.continuous_colour.comp e.continuous))
    (show x ∈ (E.colour ∘ e) ⁻¹' Tᶜ from hn) a
  obtain ⟨H,hH⟩ := ha z ha'
  apply hz
  change E.colour (e z) ∈ T
  rw [hH z (D.tree.prefix_refl _),he]
  exact hs H (show D.colour x ∈ S from hx)

/-- Open orbits on the tree force every closed invariant set
of the colour space to be open. -/
theorem open_invariant (D : Data Y) [OpenOrbitsSpace D.Space]
    {S : Set Y} (hc : IsClosed S) (hs : ∀ H : Y ≃ₜ Y, MapsTo H S S) : IsOpen S := by
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  obtain ⟨x,he⟩ := D.onto_colour y
  refine ⟨_,?_,D.presentation.open_colour _ (OpenOrbitsSpace.out x),
    x,⟨Homeomorph.refl _,rfl⟩,he⟩
  rintro _ ⟨_,⟨e,rfl⟩,rfl⟩
  exact maps_to e hc hs (show D.colour x ∈ S from he.symm ▸ hy)

end Data

end TopologyByExample.ProjectiveTree
