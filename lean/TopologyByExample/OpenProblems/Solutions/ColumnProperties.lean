/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.SubmetrizableRadial
import Mathlib.Topology.Separation.AlexandrovDiscrete

/-!
# Consequences of the column refinement

Refining the rigid dendrite preserves its fixed point property and rigidity.
Refining the Cantor set preserves total separation. Both refinements give
submetrizable pseudocompact spaces of high weight with only finite compact sets.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.ColumnRefinement

/-- Properties common to both refinements. -/
public structure Properties (X : Type) [TopologicalSpace X] : Prop where
  card : #X = 𝔠
  submetric : SubmetrizableSpace X
  pseudo : PseudocompactSpace X
  anti : AnticompactSpace X
  meagre : IsMeagre (univ : Set X)
  tight : ¬CountablyTightSpace X
  semi : ¬SemiregularSpace X
  weight : ¬WeightAtMostContinuum X
  lindelof : ¬LindelofSpace X
  countMeta : ¬CountablyMetacompactSpace X
  ccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem properties {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [SecondCountableTopology X] [PerfectSpace X] (p : Frame X) :
    @Properties X p.topology :=
  @Properties.mk X p.topology p.cardinal_eq_continuum p.submetrizableSpace p.pseudocompactSpace
    p.anticompact p.meagre p.not_countablyTight p.not_semiregular p.not_weightAtMostContinuum
    p.not_lindelof p.not_countablyMetacompact p.not_ccc

/-- The column refinement of the rigid dendrite. -/
public theorem dendrite :
    ∃ (X : Type) (_ : TopologicalSpace X), Properties X ∧ FixedPointProperty X ∧ RigidSpace X := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.fixedPointProperty
  have := RigidDendrite.rigidSpace
  obtain ⟨p, -⟩ := Frame.rigidDendrite_frame
  exact ⟨_, p.topology, properties p, p.fixedPointProperty, p.rigidSpace⟩

/-- The column refinement of the Cantor set. -/
public theorem cantor :
    ∃ (X : Type) (_ : TopologicalSpace X), Properties X ∧ TotallySeparatedSpace X := by
  obtain ⟨p⟩ := Frame.cantor_frame
  have hid : @Continuous C C p.topology _ id := continuous_id_of_le p.finer
  exact ⟨_, p.topology, properties p,
    @totallySeparatedSpace_of_injective C C p.topology _ _ _ hid Function.injective_id⟩

namespace Properties

variable {X : Type} [TopologicalSpace X] (h : Properties X)

include h

public theorem infinite : Infinite X :=
  Cardinal.infinite_iff.mpr (h.card.symm ▸ Cardinal.aleph0_lt_continuum.le)

public theorem not_baire : ¬BaireSpace X := by
  have := h.infinite
  exact fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre

public theorem seqDiscrete : SequentiallyDiscreteSpace X := by
  have := h.submetric
  have := h.anti
  exact AnticompactSpace.sequentiallyDiscreteSpace

public theorem not_strong : ¬StronglyConnectedSpace X := by
  have := h.submetric
  have := h.infinite
  intro hs
  exact not_subsingleton X subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

public theorem not_separable : ¬SeparableSpace X := by
  intro hs
  apply h.ccc
  intro S ho hp
  exact hp.countable_of_isOpen (fun s hs ↦ (ho s hs).1) (fun s hs ↦ (ho s hs).2)

private theorem not_alex : ¬AlexandrovDiscrete X := by
  have := h.submetric
  intro _
  exact h.semi inferInstance

public theorem not_sequential : ¬SequentialSpace X := by
  have := h.anti
  exact fun _ ↦ h.not_alex alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace

public theorem not_frechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ h.not_sequential inferInstance

public theorem not_first : ¬FirstCountableTopology X :=
  fun _ ↦ h.not_frechet inferInstance

public theorem not_radial : ¬RadialSpace X := by
  have := h.submetric
  exact fun _ ↦ h.not_frechet RadialSpace.frechetUrysohn_of_submetrizable

end Properties

end TopologyByExample.ColumnRefinement
