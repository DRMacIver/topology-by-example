/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Bases
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.LocalAtTarget

/-!
# An intrinsic subspace detected by second countability

Inside the set of points with no second countable neighbourhood,
the singleton components form an invariant subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Components

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Points with no second countable neighbourhood. -/
def locus (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ U ∈ 𝓝 x, ¬SecondCountableTopology U}

/-- Points of the locus whose connected component in it is a singleton. -/
def singletons (X : Type*) [TopologicalSpace X] : Set X :=
  {x | x ∈ locus X ∧ ∀ Q ⊆ locus X, IsPreconnected Q → x ∈ Q → Q.Subsingleton}

/-- The locus is preserved by every homeomorphism. -/
theorem locus_invariant (e : X ≃ₜ Y) {x : X} (hx : x ∈ locus X) : e x ∈ locus Y := by
  intro U hu hU
  exact hx (e ⁻¹' U) ((e.continuous.tendsto x) hu)
    (e.isEmbedding.restrictPreimage U).secondCountableTopology

/-- Singleton components of the locus are intrinsic. -/
theorem invariant (e : X ≃ₜ Y) {x : X} (hx : x ∈ singletons X) : e x ∈ singletons Y := by
  refine ⟨locus_invariant e hx.1, fun Q hs hc hq ↦ ?_⟩
  have h : e.symm '' Q ⊆ locus X := image_subset_iff.mpr fun _ h ↦ locus_invariant _ (hs h)
  have hn := hx.2 _ h (hc.image _ e.symm.continuous.continuousOn)
    ⟨e x, hq, e.symm_apply_apply _⟩
  exact fun _ hp _ hq ↦ e.symm.injective (hn (mem_image_of_mem _ hp) (mem_image_of_mem _ hq))

/-- Any homeomorphism restricts to a homeomorphism of the singleton
components of the respective loci. -/
def restrict (e : X ≃ₜ Y) : singletons X ≃ₜ singletons Y :=
  e.subtype fun x ↦ ⟨invariant e, fun hx ↦ by simpa using invariant e.symm hx⟩

/-- A homeomorphism-invariant subspace inherits finiteness of the
number of orbits. -/
theorem restrict_orbits {S : Set X} (hi : ∀ e : X ≃ₜ X, ∀ x ∈ S, e x ∈ S)
    (h : FinitelyManyOrbitsSpace X) : FinitelyManyOrbitsSpace S := by
  have he (e : X ≃ₜ X) (x) : x ∈ S ↔ e x ∈ S :=
    ⟨hi e x, fun hx ↦ by simpa using hi e.symm _ hx⟩
  obtain ⟨D, hd, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective.injOn, ?_⟩
  intro x
  obtain ⟨p, hp, e, he'⟩ := hm x.val
  have hp' : p ∈ S := (he e p).mpr (he'.symm ▸ x.property)
  exact ⟨⟨p, hp'⟩, hp, e.subtype (he e), Subtype.ext he'⟩

/-- In particular the singleton components can obstruct finite orbits. -/
theorem orbits (h : FinitelyManyOrbitsSpace X) : FinitelyManyOrbitsSpace (singletons X) :=
  restrict_orbits (fun e _ hx ↦ invariant e hx) h

end Components

end TopologyByExample.LuzinResolution
