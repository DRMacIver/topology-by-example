/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchExtent
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.SeparationMore

/-!
# Countability in subspaces

Countable sets have bounded closure. In a scattered space the countable
chain condition implies separability, so it implies countability here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter TopologicalSpace Topology

variable {P : System}

theorem countable_of_separable {X : Type} [TopologicalSpace X] [SeparableSpace X]
    {f : X → P.Space} (hf : Continuous f) (hi : Function.Injective f) : Countable X := by
  obtain ⟨D, hd, hde⟩ := exists_countable_dense X
  let g := Space.val ∘ f
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hd.image g)
  have hc : IsClosed (g ⁻¹' Iic b) := isClosed_Iic.preimage (continuous_val.comp hf)
  have hn : D ⊆ g ⁻¹' Iic b := fun x hx ↦ hb (mem_image_of_mem _ hx)
  have hi' : Function.Injective g := P.point.symm.injective.comp hi
  exact countable_univ_iff.mp (((OmegaOne.countable_Iic b).preimage hi').mono
    fun x _ ↦ closure_minimal hn hc (hde x))

theorem separable_iff (S : Set P.Space) : SeparableSpace S ↔ S.Countable :=
  ⟨fun _ ↦ countable_coe_iff.mp (countable_of_separable continuous_subtypeVal
    Subtype.val_injective), fun h ↦ by have := h.to_subtype; infer_instance⟩

theorem lindelof_iff (S : Set P.Space) : LindelofSpace S ↔ S.Countable := by
  have := P.locally_countable
  have : LocallyCountableSpace S := .of_embedding IsEmbedding.subtypeVal
  exact ⟨fun _ ↦ countable_coe_iff.mp LocallyCountableSpace.countable, fun h ↦ by
    have := h.to_subtype
    infer_instance⟩

theorem ccc_iff (S : Set P.Space) :
    (∀ U : Set (Set S), (∀ s ∈ U, IsOpen s ∧ s.Nonempty) →
      U.PairwiseDisjoint id → U.Countable) ↔ S.Countable := by
  have := P.scattered
  have : ScatteredSpace S := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  refine ⟨fun h ↦ (separable_iff S).mp (CompactHausdorff.scattered_ccc_separable h), fun h ↦ ?_⟩
  have := h.to_subtype
  have : CountableSpread S := ⟨fun s _ ↦ Set.to_countable s⟩
  exact ccc_of_countableSpread

theorem spread_iff (S : Set P.Space) : CountableSpread S ↔ S.Countable :=
  ⟨fun _ ↦ (ccc_iff S).mp ccc_of_countableSpread, fun h ↦ by
    have := h.to_subtype
    exact ⟨fun s _ ↦ Set.to_countable s⟩⟩

end TopologyByExample.OrdinalPatches.System
