/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLevelGroups
public import TopologyByExample.Theorems.ArtinianActionEquiv
public import TopologyByExample.Theorems.ArtinianEndModels
import TopologyByExample.Theorems.ArtinianOrdinal
import TopologyByExample.Theorems.ArtinianChains

/-!
# Countable locally finite spaces with a long initial chain

Prepend a finite chain to the sequence of finite levels. This does
not change the group, and it supplies an initial chain of any requested length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample

namespace ArtinianEnds.End

variable {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]
  [ArtinianSpace Z] [ArtinianSpace T]

/-- A rigid initial summand leaves the group unchanged. -/
noncomputable def rigidPrefix [RigidSpace Z] :
    (T ≃ₜ T) ≃* (End Z T ≃ₜ End Z T) := by
  let i : (T ≃ₜ T) →* (Z ≃ₜ Z) × (T ≃ₜ T) :=
    { toFun := fun g ↦ (1, g)
      map_one' := rfl
      map_mul' := fun _ _ ↦ Prod.ext (one_mul _).symm rfl }
  have hi : Bijective i := by
    refine ⟨fun _ _ h ↦ congrArg Prod.snd h, ?_⟩
    rintro ⟨e, f⟩
    exact ⟨f, Prod.ext (RigidSpace.out e).symm rfl⟩
  exact (MulEquiv.ofBijective i hi).trans actionEquiv

end ArtinianEnds.End

namespace Levels

open ArtinianEnds HomeoGroups

/-- A finite rigid prefix in the lower set topology. -/
theorem segment (k : ℕ) :
    ∃ Z : Type, ∃ _ : TopologicalSpace Z, Finite Z ∧ T0Space Z ∧ ArtinianSpace Z ∧
      RigidSpace Z ∧ InitialChain Z k := by
  let : TopologicalSpace (Fin (k + 2)) := Topology.lowerSet _
  have : Topology.IsLowerSet (Fin (k + 2)) := ⟨rfl⟩
  have : ArtinianSpace (Fin (k + 2)) := OrdinalLower.artinian
  have : HereditarilyConnectedSpace (Fin (k + 2)) := OrdinalLower.hereditarilyConnected
  have : T0Space (Fin (k + 2)) :=
    (t0Space_iff_inseparable _).mpr fun _ _ h ↦ le_antisymm
      (Topology.IsLowerSet.specializes_iff_le.mp h.specializes)
      (Topology.IsLowerSet.specializes_iff_le.mp h.symm.specializes)
  exact ⟨Fin (k + 2), inferInstance, inferInstance, inferInstance, inferInstance,
    ArtinianSpace.rigid, id, fun _ _ ↦ Topology.IsLowerSet.specializes_iff_le,
    fun x ↦ Or.inl ⟨x, rfl⟩⟩

/-- Every pair of commutativity and torsion signs occurs with an infinite group
and an arbitrarily long initial chain in a countable, locally finite Artinian
space with directed specialization order. -/
theorem realize (k : ℕ) (a t : Bool) :
    ∃ X : Type, ∃ _ : TopologicalSpace X, Countable X ∧ Infinite X ∧
      T0Space X ∧ ArtinianSpace X ∧ UltraconnectedSpace X ∧ LocallyFiniteSpace X ∧
      InitialChain X k ∧ Infinite (X ≃ₜ X) ∧
      (AbelianHomeomorphismGroup X ↔ a = true) ∧
      (TorsionHomeomorphismGroup X ↔ t = true) := by
  obtain ⟨Z, _, _, _, _, _, h⟩ := segment k
  let T := Levels (ChainCycle.blocks a t)
  let E := End.rigidPrefix (Z := Z) (T := T)
  have : Infinite (T ≃ₜ T) := ChainCycle.infinite_actions a t
  refine ⟨End Z T, inferInstance, inferInstance,
    Infinite.of_injective (End.high (Z := Z)) (fun _ _ h ↦ End.high.inj h),
    inferInstance, inferInstance, End.ultra_iff.mpr inferInstance,
    End.locallyFinite_iff.mpr ⟨inferInstance, inferInstance⟩,
    End.initial h, Infinite.of_injective E E.injective, ?_, ?_⟩
  · exact Iff.trans ⟨abelian_of_iso E.symm, abelian_of_iso E⟩ (ChainCycle.abelian a t)
  · exact Iff.trans ⟨torsion_of_iso E.symm, torsion_of_iso E⟩ (ChainCycle.torsion a t)

end Levels

end TopologyByExample
