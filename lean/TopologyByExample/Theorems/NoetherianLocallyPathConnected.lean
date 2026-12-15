/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Theorems.NoetherianWellFiltered

/-!
# Noetherian well-filtered spaces are locally path connected

A Noetherian well-filtered space is quasi-sober (`noetherian_wellFiltered_quasiSober`), and so
is each of its open subspaces. Let `U` be an open neighbourhood of `x`. The subspace `U` has
finitely many irreducible components; removing those that do not contain `x` leaves an open
neighbourhood `W` of `x`. Every point `y ∈ W` lies in a component `C` containing `x`, and the
generic point `η` of `C` lies in `W`. Both `x` and `y` lie in the closure of `η`, so each is
joined to `η` by a path that jumps to `η` immediately. Hence `W` lies in the path component of
`x` in `U`. No separation axiom is used.

Main result: `TopologyByExample.locallyPathConnectedSpace_of_noetherian_wellFiltered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A Noetherian quasi-sober space is locally path connected. -/
theorem locallyPathConnectedSpace_of_noetherian_quasiSober [NoetherianSpace X] [QuasiSober X] :
    LocallyPathConnectedSpace X := by
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x U hU hxU
  have : QuasiSober U := hU.isOpenEmbedding_subtypeVal.quasiSober
  let x' : U := ⟨x, hxU⟩
  let 𝒵 : Set (Set U) := {C | C ∈ irreducibleComponents U ∧ x' ∉ C}
  have h𝒵 : IsClosed (⋃₀ 𝒵) :=
    ((NoetherianSpace.finite_irreducibleComponents (α := U)).subset
      fun (C : Set U) (hC : C ∈ 𝒵) ↦ hC.1).isClosed_sUnion
      fun C hC ↦ isClosed_of_mem_irreducibleComponents C hC.1
  have hx' : x' ∉ ⋃₀ 𝒵 := fun ⟨_, hC, hxC⟩ ↦ hC.2 hxC
  have hWo : IsOpen (Subtype.val '' (⋃₀ 𝒵)ᶜ : Set X) :=
    hU.isOpenMap_subtypeVal _ h𝒵.isOpen_compl
  refine mem_of_superset (hWo.mem_nhds ⟨x', hx', rfl⟩) ?_
  rintro _ ⟨y, hy, rfl⟩
  set C := irreducibleComponent y
  have hC : C ∈ irreducibleComponents U := irreducibleComponent_mem_irreducibleComponents y
  have hxC : x' ∈ C := by
    by_contra h
    exact hy ⟨C, ⟨hC, h⟩, mem_irreducibleComponent⟩
  obtain ⟨η, hη⟩ := QuasiSober.sober hC.1 (isClosed_of_mem_irreducibleComponents C hC)
  have hηx : (η : X) ⤳ x := (hη.specializes hxC).map continuous_subtypeVal
  have hηy : (η : X) ⤳ y := (hη.specializes mem_irreducibleComponent).map continuous_subtypeVal
  exact (hηx.joinedIn η.property hxU).symm.trans (hηy.joinedIn η.property y.property)

/-- A Noetherian well-filtered space is locally path connected. -/
theorem locallyPathConnectedSpace_of_noetherian_wellFiltered [NoetherianSpace X]
    [WellFilteredSpace X] : LocallyPathConnectedSpace X :=
  have : QuasiSober X := noetherian_wellFiltered_quasiSober
  locallyPathConnectedSpace_of_noetherian_quasiSober

end TopologyByExample
