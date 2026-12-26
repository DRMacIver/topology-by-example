/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Testing sobriety on irreducible closed subspaces

In a first-countable space an irreducible Baire subspace is directed in the
specialization preorder. Thus a first-countable d-space is sober exactly when
each irreducible closed subspace is Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {A : Set X}

/-- Every nonempty relatively open set contains the generic point. -/
theorem baireSpace_of_genericPoint {x : X} (hx : IsGenericPoint x A) : BaireSpace A where
  baire_property f ho hd := by
    let p : A := ⟨x, hx.mem⟩
    have mem {U : Set A} (hu : IsOpen U) (hn : U.Nonempty) : p ∈ U := by
      obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
      obtain ⟨y, hy⟩ := hn
      exact (hx.mem_open_set_iff hv).mpr ⟨y, y.property, hy⟩
    apply dense_iff_inter_open.mpr
    intro U hu hn
    have : Nonempty A := ⟨p⟩
    exact ⟨p, mem hu hn, mem_iInter.mpr fun i ↦ mem (ho i) (hd i).nonempty⟩

/-- Countable neighbourhood bases of any two points give countably many
dense open sets in the irreducible subspace. -/
theorem directedOn_of_irreducible_baire [FirstCountableTopology X] (hi : IsIrreducible A)
    [BaireSpace A] : DirectedOn SpecLE A := by
  have : IrreducibleSpace A := Subtype.irreducibleSpace hi
  intro x hx y hy
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
  let W (n : ℕ) : Set A := Subtype.val ⁻¹' (interior (U n) ∩ interior (V n))
  have ho (n) : IsOpen (W n) :=
    (isOpen_interior.inter isOpen_interior).preimage continuous_subtypeVal
  have hd (n) : Dense (W n) := by
    obtain ⟨z, hz, hw⟩ := hi.isPreirreducible _ _ isOpen_interior isOpen_interior
      ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hu.mem n)⟩
      ⟨y, hy, mem_interior_iff_mem_nhds.mpr (hv.mem n)⟩
    exact (ho n).dense ⟨⟨z, hz⟩, hw⟩
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  have h (n) : p.val ∈ interior (U n) ∩ interior (V n) := mem_iInter.mp hp n
  refine ⟨p, p.property, specLE_iff_forall_isOpen.mpr ?_, specLE_iff_forall_isOpen.mpr ?_⟩
  · intro O hO hxo
    obtain ⟨n, -, hs⟩ := hu.toHasBasis.mem_iff.mp (hO.mem_nhds hxo)
    exact hs (interior_subset (h n).1)
  · intro O hO hyo
    obtain ⟨n, -, hs⟩ := hv.toHasBasis.mem_iff.mp (hO.mem_nhds hyo)
    exact hs (interior_subset (h n).2)

/-- The Baire property on irreducible closed sets detects sobriety in a
first-countable d-space. -/
theorem soberSpace_iff_baireSpace_of_irreducible_closed [FirstCountableTopology X] [DSpace X] :
    SoberSpace X ↔ ∀ A : Set X, IsIrreducible A → IsClosed A → BaireSpace A := by
  constructor
  · intro _ A hi ha
    obtain ⟨x, hx⟩ := QuasiSober.sober hi ha
    exact baireSpace_of_genericPoint hx
  · intro h
    refine { toT0Space := DSpace.t0, sober := ?_ }
    intro A hi ha
    have := h A hi ha
    obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure A hi.nonempty
      (directedOn_of_irreducible_baire hi)
    exact ⟨z, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (ha.closure_subset hm)) ha)
      (fun x hx ↦ hz.1 x hx)⟩

end TopologyByExample
