/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionWitness
public import TopologyByExample.Spaces.OrbitRepetitionCountability
public import TopologyByExample.Spaces.OrbitRepetitionPaths
public import TopologyByExample.Spaces.OrbitRepetitionMenger
public import TopologyByExample.Spaces.OrbitRepetitionShift
public import TopologyByExample.Spaces.OrbitRepetitionFanCardinality
public import TopologyByExample.Spaces.OrbitRepetitionFanSeparable
public import TopologyByExample.Spaces.OrbitRepetitionFanTightness
public import TopologyByExample.Spaces.OrbitRepetitionCircle
public import TopologyByExample.Spaces.OrbitRepetitionDichotomy
public import TopologyByExample.Spaces.OrbitRepetitionFanAnalytic
public import TopologyByExample.Spaces.OrbitRepetitionChainCondition
import TopologyByExample.Theorems.SparseTwin022

/-!
# Orbit repetitions of compact spaces

Examples include the fan on each infinite binary cube and the circle
with one isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Cardinal

variable {X : Type} [TopologicalSpace X]

/-- Countably many orbits can all be repeated. -/
theorem nonempty [Nonempty X] [Countable (Orbit X)] : Nonempty (Space X) :=
  inferInstance

/-- A varying coordinate distinguishes two repetitions. -/
theorem nontrivial [Nontrivial X] [Nonempty (Space X)] : Nontrivial (Space X) := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact (embedding_line x 0).injective.nontrivial

/-- The repetition space over a compact Hausdorff space is completely regular. -/
theorem completelyRegular [CompactSpace X] [T2Space X] : CompletelyRegularSpace (Space X) :=
  inferInstance

/-- A nontrivial connected subset in the factor gives one in each coordinate line. -/
theorem not_totallyDisconnected [Nonempty (Space X)] (h : ¬ TotallyDisconnectedSpace X) :
    ¬ TotallyDisconnectedSpace (Space X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact h ((embedding_line x 0).isTotallyDisconnected_range.mp
    (isTotallyDisconnected_of_totallyDisconnectedSpace _))

/-- The Baire side of the compact metric dichotomy gives complete metrizability. -/
theorem complete_of_open [CompactSpace X] [MetrizableSpace X] [Nonempty (Space X)]
    (h : OpenOrbitsSpace X) : IsCompletelyMetrizableSpace (Space X) := by
  have := polish_iff.mpr h
  infer_instance

/-- The apex is fixed although the whole fan has more than one point. -/
theorem fan_nonhomogeneous (J : Type) [Infinite J] : ¬HomogeneousSpace (Fan J) :=
  not_homogeneous_of_fixed fixes_tip

/-- The orbit of the apex witnesses meagreness. -/
theorem fan_meagreOrbit (J : Type) [Infinite J] : HasMeagreOrbit (Fan J) :=
  meagreOrbit_of_fixed fixes_tip

/-- A countable base separates the points of the augmented circle. -/
theorem augmentedCircle_cardinality : #AugmentedCircle ≤ 𝔠 :=
  cardinal_mk_le_continuum_of_secondCountable_t0

/-- The disjoint sum is metrizable. -/
theorem augmentedCircle_metrizable : MetrizableSpace AugmentedCircle := inferInstance

/-- The disjoint sum has a countable base. -/
theorem augmentedCircle_secondCountable : SecondCountableTopology AugmentedCircle := inferInstance

/-- The three tests for contracting a repetition space. -/
theorem contractions [Nonempty (Space X)] :
    (ContractibleSpace (Space X) ↔ ContractibleSpace X) ∧
      (LocalHomotopy.SemiContractible (Space X) ↔ ContractibleSpace X) ∧
      (LocalHomotopy.WeakContractible (Space X) ↔ LocalHomotopy.WeakContractible X) :=
  ⟨contractible_iff, semi_iff, weakContractible_iff⟩

/-- Countable bases, countable neighbourhood bases, metrization and Hausdorff separation. -/
theorem inherited [Nonempty (Space X)] :
    (FirstCountableTopology (Space X) ↔ FirstCountableTopology X) ∧
      (SecondCountableTopology (Space X) ↔ SecondCountableTopology X) ∧
      (MetrizableSpace (Space X) ↔ MetrizableSpace X) ∧ (T2Space (Space X) ↔ T2Space X) :=
  ⟨firstCountable_iff, secondCountable_iff, metrizable_iff, hausdorff_iff⟩

/-- Openness of the orbits in a compact metrizable factor detects whether
the repetition space is Polish, Baire or meagre. -/
theorem dichotomy [CompactSpace X] [MetrizableSpace X] [Nonempty (Space X)] :
    (PolishSpace (Space X) ↔ OpenOrbitsSpace X) ∧
      (BaireSpace (Space X) ↔ OpenOrbitsSpace X) ∧
      (IsMeagre (univ : Set (Space X)) ↔ ¬ OpenOrbitsSpace X) :=
  ⟨polish_iff, baire_iff, meagre_iff⟩

/-- Basic properties of the cone used in the three fan examples. -/
theorem cone (J : Type) [Infinite J] :
    CompactSpace (Fan J) ∧ T2Space (Fan J) ∧ ContractibleSpace (Fan J) ∧
      ¬LocallyConnectedSpace (Fan J) ∧ ¬HomogeneousSpace (Fan J) ∧
      HasMeagreOrbit (Fan J) ∧ FsigmaOrbits (Fan J) ∧ FinitelyManyOrbitsSpace (Fan J) :=
  ⟨inferInstance, inferInstance, fan_contractible J, fan_not_locallyConnected J,
    fan_nonhomogeneous J, fan_meagreOrbit J, fan_FsigmaOrbits J, CantorFan.few J false⟩

end TopologyByExample.OrbitRepetition
