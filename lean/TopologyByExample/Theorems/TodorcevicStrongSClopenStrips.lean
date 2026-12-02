/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSSigmaClopenProducts
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Countable clopen coordinate strips

Restricting one coordinate to a countable clopen set gives an open and closed
copy of a product with a second-countable factor. Countable clopen unions in
the remaining power therefore give countable clopen unions for open pieces
of this strip in the full power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Open pieces of a countable clopen coordinate strip are sigma clopen in the entire power. -/
theorem sigmaClopen_open_coordinate_strip {X ι : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] [ZeroDimensionalSpace X]
    (i : ι) {C : Set X} (hCc : C.Countable) (hC : IsClopen C)
    (hsmall : ∀ V : Set ({j : ι // j ≠ i} → X), IsOpen V → IsSigmaClopen V)
    {U : Set (ι → X)} (hU : IsOpen U) :
    IsSigmaClopen (U ∩ (fun x : ι → X ↦ x i) ⁻¹' C) := by
  classical
  let : Countable C := hCc.to_subtype
  let : ZeroDimensionalSpace C :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  let J := {j : ι // j ≠ i}
  let e : (ι → X) ≃ₜ (J → X) × X :=
    (Homeomorph.funSplitAt X i).trans (Homeomorph.prodComm X (J → X))
  let q : (J → X) × C → (J → X) × X := Prod.map id Subtype.val
  have hqo : IsOpenEmbedding q :=
    IsOpenEmbedding.id.prodMap hC.isOpen.isOpenEmbedding_subtypeVal
  have hqc : IsClosedEmbedding q :=
    IsClosedEmbedding.id.prodMap hC.isClosed.isClosedEmbedding_subtypeVal
  let v : (J → X) × C → (ι → X) := e.symm ∘ q
  have hvo : IsOpenMap v := e.symm.isOpenMap.comp hqo.isOpenMap
  have hvc : IsClosedMap v := e.symm.isClosedMap.comp hqc.isClosedMap
  have hv : Continuous v := e.symm.continuous.comp hqo.continuous
  have hs : IsSigmaClopen (v ⁻¹' U) := sigmaClopen_open_prod hsmall (hU.preimage hv)
  have heq : v '' (v ⁻¹' U) = U ∩ (fun x : ι → X ↦ x i) ⁻¹' C := by
    ext x
    constructor
    · rintro ⟨⟨z, c⟩, hx, rfl⟩
      refine ⟨hx, ?_⟩
      change (Homeomorph.funSplitAt X i).symm (c.val, z) i ∈ C
      simp
    · rintro ⟨hx, hxi⟩
      let z : J → X := fun j ↦ x j.val
      have hvx : v (z, ⟨x i, hxi⟩) = x :=
        (Homeomorph.funSplitAt X i).symm_apply_apply x
      refine ⟨(z, ⟨x i, hxi⟩), ?_, hvx⟩
      change v (z, ⟨x i, hxi⟩) ∈ U
      rw [hvx]
      exact hx
  exact heq ▸ hs.image hvo hvc

end TopologyByExample
