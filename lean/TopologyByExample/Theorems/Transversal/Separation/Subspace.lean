/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Network
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Network

/-!
# Separation criteria for countable cs*-character

One can either work in the subspace itself or test at each point on
the support obtained by deleting it. Removing a single point preserves
infinitude and convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X} {L : Set (Set X)}

/-- The cs*-character of a countable subspace can be tested by separation
on the support, using neighbourhoods in the ambient space. -/
theorem countableCsStar_subspace_iff (hd : D.Countable) :
    CountableCsStar D ↔ ∀ x ∈ D, CountablySeparated (converging x D) (avoiding x D) := by
  refine ⟨fun h _ hx ↦ (separated_iff_network hd).mpr (networkOn_of_subspace hx h), ?_⟩
  intro h y
  obtain ⟨M, hm, hw⟩ := network_of_separated hd (h y y.property)
  let f : D → X := Subtype.val
  refine ⟨Set.preimage f '' M, hm.image _, ?_⟩
  intro V ho hy A hi hc
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  have ha : f '' A ⊆ D := by
    rintro _ ⟨z, _, rfl⟩
    exact z.property
  obtain ⟨W, hW, hs, hin⟩ := hw U hu hy _ ha (hi.image Subtype.val_injective.injOn)
    ((converges_image_iff IsEmbedding.subtypeVal rfl _).mpr hc)
  refine ⟨f ⁻¹' W, mem_image_of_mem _ hW, preimage_mono hs, .of_image f ?_⟩
  rwa [image_preimage_inter]

/-- A network at x tested off x works on every support. -/
theorem network_of_punctured (hw : NetworkOn x ({x}ᶜ : Set X) L) (D : Set X) :
    NetworkOn x D L := by
  intro U hu hx A _ hi hc
  obtain ⟨W, hm, hs, hin⟩ := hw U hu hx (A \ {x}) (fun _ hz ↦ hz.2)
    (hi.sdiff (finite_singleton _)) (hc.subset sdiff_subset)
  exact ⟨W, hm, hs, hin.mono (inter_subset_inter Subset.rfl sdiff_subset)⟩

/-- On a countable space one may work at each point on its punctured support. -/
theorem countableCsStar_iff_punctured [Countable X] :
    CountableCsStar X ↔ ∀ x : X, CountablySeparated
      (converging x ({x}ᶜ : Set X)) (avoiding x ({x}ᶜ : Set X)) := by
  constructor
  · intro h x
    obtain ⟨M, hm, hw⟩ := h x
    exact separated_of_network hm fun U hu hx A _ hi hc ↦ hw U hu hx A hi hc
  intro h x
  obtain ⟨M, hm, hw⟩ := network_of_separated (to_countable _) (h x)
  exact ⟨M, hm, fun U hu hx A hi hc ↦ network_of_punctured hw univ
    U hu hx A (subset_univ _) hi hc⟩

end TopologyByExample.Alpha.Transversal.Separation
