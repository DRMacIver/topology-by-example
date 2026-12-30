/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.GroupOrbits
public import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.ArtinianFiniteUnit
import TopologyByExample.Operators.KolmogorovQuotient

/-!
# An H-space unit from a point of countable character

For zero-dimensional spaces it suffices to have a countable local
base at one point. In a subspace of a W-group this follows from
pointwise countable type.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]

/-- A single point of countable character gives a multiplication with
homotopy unit in any zero-dimensional space. -/
theorem countable_character_unit (x : X) (hx : (𝓝 x).IsCountablyGenerated) :
    AdmitsHSpaceStructure X := by
  have := (KolmogorovQuotient.zeroDimensionalSpace_iff (X := X)).mpr inferInstance
  let q : X → SeparationQuotient X := SeparationQuotient.mk
  have : (𝓝 (q x)).IsCountablyGenerated := by
    unfold q
    rw [← SeparationQuotient.isOpenMap_mk.map_nhds_eq
      SeparationQuotient.continuous_mk.continuousAt]
    infer_instance
  obtain ⟨U, hu, hb⟩ := (nhds_basis_isClopen (q x)).exists_antitone_subbasis
  refine KolmogorovQuotient.admitsHSpace_iff.mp (admitsHSpace_of_clopen_sequence (q x) U
    (fun n ↦ (hu n).1) (fun n ↦ (hu n).2) ?_)
  intro y hy
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show q x ∈ ({y} : Set (SeparationQuotient X))ᶜ from hy.symm))
  exact ⟨n, fun h ↦ hn h rfl⟩

/-- A nonempty zero-dimensional subspace of a W-group of pointwise
countable type admits an H-space structure. -/
theorem wgroup_hspace [EmbedsInWGroup X] [Nonempty X] (ht : PointwiseCountableType X) :
    AdmitsHSpaceStructure X := by
  obtain ⟨x, _, hx⟩ := wgroup_countable_points ht isOpen_univ.isGδ univ_nonempty
  exact countable_character_unit x hx

end TopologyByExample.Independence
