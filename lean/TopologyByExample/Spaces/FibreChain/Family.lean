/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Dimension
public import TopologyByExample.Spaces.FibreChain.Local
public import TopologyByExample.Spaces.FibreChain.Order
public import TopologyByExample.Spaces.FibreChain.Separation
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dense families of finite chains over metrizable spaces

Give distinct positive labels to a countable dense subset and label every
other point zero. The label prescribes the number of new elements of the
chain. The bottom section exhibits the base as a deformation retract.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace Set Cardinal

namespace TopologyByExample.FibreChain

variable {X : Type} [TopologicalSpace X] (n : X → ℕ)

/-- The bottom section and the projection are homotopy inverses. -/
def equiv : ContinuousMap.HomotopyEquiv (Space n) X := by
  let f : C(Space n, X) := ⟨Space.base, continuous_base⟩
  let g : C(X, Space n) := ⟨bottom n, continuous_bottom⟩
  exact ⟨f, g, (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id _) (g := g.comp f) specializes_bottom).symm,
    ContinuousMap.Homotopic.refl _⟩

/-- The inverse image of a countable cover by compact sets suffices. -/
theorem sigmaCompactSpace [SigmaCompactSpace X] : SigmaCompactSpace (Space n) := by
  obtain ⟨s, h, hu⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  exact ⟨fun i ↦ Space.base ⁻¹' s i, fun i ↦ isCompact_preimage_base_iff.mpr (h i), by
    rw [← preimage_iUnion, hu, preimage_univ]⟩

/-- Coding the level by a natural number suffices for the cardinal bound. -/
theorem card [SecondCountableTopology X] [T0Space X] : #(Space n) ≤ 𝔠 := by
  refine (mk_le_of_injective (f := fun z : Space n ↦ (z.base, z.level.val)) ?_).trans
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
  rintro ⟨x, i⟩ ⟨y, j⟩ h
  obtain rfl : x = y := congrArg Prod.fst h
  obtain rfl : i = j := Fin.ext (congrArg Prod.snd h)
  rfl

/-- Parameters for the family of densely labelled spaces. -/
structure Data where
  /-- The space to be labelled. -/
  carrier : Type
  /-- Its topology. -/
  [topology : TopologicalSpace carrier]
  /-- The base has more than one point. -/
  nontrivial : Nontrivial carrier
  /-- The base is connected. -/
  connected : ConnectedSpace carrier
  /-- The base is locally connected. -/
  localConn : LocallyConnectedSpace carrier
  /-- The topology is metrizable. -/
  metric : MetrizableSpace carrier
  /-- The base is separable. -/
  separable : SeparableSpace carrier
  /-- Countably many compact sets cover the base. -/
  sigma : SigmaCompactSpace carrier
  /-- Deleting a countable set leaves a totally disconnected space. -/
  dispersion : HasCountableDispersionSet carrier
  /-- The number of points to add above each base point. -/
  label : carrier → ℕ
  /-- The points with nonzero labels are dense. -/
  dense : Dense {x | 0 < label x}
  /-- Positive labels distinguish their points. -/
  inj : InjOn label {x | 0 < label x}

attribute [instance] Data.topology Data.nontrivial Data.connected Data.localConn Data.metric
  Data.separable Data.sigma Data.dispersion

variable (A : Data)

/-- The family member determined by the parameters. -/
abbrev Modified := Space A.label

instance : Nontrivial (Modified A) :=
  Function.Injective.nontrivial (f := bottom A.label) fun _ _ h ↦ congrArg Space.base h

/-- No isolated points can occur in a connected nontrivial Hausdorff base. -/
theorem no_isolated : ¬HasIsolatedPoint (Modified A) := by
  intro h
  have := hasIsolatedPoint_iff.mp h
  have : Subsingleton A.carrier := PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton
  exact not_nontrivial_iff_subsingleton.mpr this inferInstance

/-- Coherence lifts from the Hausdorff base. -/
theorem coherent : CoherentSpace (Modified A) :=
  coherentSpace_iff.mpr ⟨fun _ _ h _ k _ ↦ h.inter_right k.isClosed⟩

/-- Separability and complete regularity give cozero complements on the base. -/
theorem cozero : CozeroComplementedSpace (Modified A) :=
  @cozeroComplementedSpace _ _ A.label
    (by exact completelyRegular_ccc_cozeroComplemented countableChainCondition_of_separableSpace)

end TopologyByExample.FibreChain
