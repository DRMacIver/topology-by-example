/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedCone
public import TopologyByExample.Theorems.AttachedLinePointed
public import TopologyByExample.Theorems.AttachedLineSequences
public import TopologyByExample.Theorems.AttachedLineSymmetries
public import TopologyByExample.Spaces.RankedSupportSequences
public import TopologyByExample.Spaces.RankedSupportSize
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CountableKernels
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TinyBundle046

/-!
# Examples of cones with attached lines

The discrete natural numbers and Cantor space give two D-spaces
distinguished by local connectedness. Ranked supports and the countable
ordinals give two non-D spaces distinguished by paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.AttachedCone

variable {X : Type*} [TopologicalSpace X]

/-- For small bases a radial segment already has the full cardinality. -/
theorem cardinality_small [Nonempty X] (h : #X ≤ 𝔠) : #(Space X) = 𝔠 := by
  rw [cardinality, max_eq_right h]

/-- Sequentiality is invariant under both operations. -/
theorem sequentialSpace_iff : SequentialSpace (Space X) ↔ SequentialSpace X :=
  AttachedLines.sequentialSpace_iff.trans CompactHausdorff.uniformCone_sequential_iff

/-- Constant multiplication at the zero of the apex line has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (Space X) :=
  admitsHSpace_of_pointed_contraction _
    (AttachedLines.pointedExpansion UniformCone.pointedExpansion)

/-- Reversals of arbitrary collections of lines give the largest possible group. -/
theorem homeomorphisms [Nonempty X] : #(Space X ≃ₜ Space X) = 2 ^ #(Space X) := by
  have h : ℵ₀ ≤ #(Space X) := by
    rw [cardinality]
    exact aleph0_le_continuum.trans (le_max_right _ _)
  apply le_antisymm
  · have hf : Function.Injective (fun e : Space X ≃ₜ Space X ↦ (e : Space X → Space X)) :=
      fun _ _ he ↦ Homeomorph.ext (congrFun he)
    refine (mk_le_of_injective hf).trans_eq ?_
    rw [mk_arrow, lift_id, power_self_eq h]
  have hi := mk_le_of_injective (AttachedLines.reflections_injective (X := UniformCone X))
  rw [mk_set, UniformCone.cardinality] at hi
  rw [cardinality]
  exact hi

/-- A different point of a radial segment supplies a line to reflect. -/
theorem nontrivial_stabilizers [Nonempty X] (p : Space X) :
    ∃ e : Space X ≃ₜ Space X, e p = p ∧ e ≠ Homeomorph.refl _ := by
  have : Uncountable (UniformCone X) := UniformCone.uncountable
  exact AttachedLines.nontrivial_stabilizers p

/-- Regular Lindelöf bases give paracompact examples. -/
theorem paracompact_of_lindelof [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace (Space X) :=
  paracompactSpace_iff.mpr paracompactSpace_of_regularSpace_of_lindelofSpace

/-- Local connectedness is impossible in a non-D totally disconnected space. -/
theorem not_locallyConnected_of_not_d [TotallyDisconnectedSpace X] (h : ¬VanDouwenDSpace X) :
    ¬LocallyConnectedSpace X := by
  apply not_locallyConnectedSpace_of_not_discreteTopology
  intro hd
  have hu : IsDiscrete (univ : Set X) := by rw [isDiscrete_iff_discreteTopology]; infer_instance
  exact h fun N hn ↦ ⟨univ, isClosed_univ, hu,
    eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ⟨x, mem_univ x, (hn x).1⟩⟩

/-- A second-countable T₁ space has closed discrete kernels. -/
theorem d_of_secondCountable [SecondCountableTopology X] [T1Space X] : VanDouwenDSpace X :=
  TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1

/-- An infinite compact totally disconnected space cannot be locally connected. -/
theorem cantor_not_locallyConnected : ¬LocallyConnectedSpace (ℕ → Bool) :=
  not_locallyConnectedSpace_of_not_discreteTopology fun _ ↦
    Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ → Bool))

/-- A closed discrete kernel in the space of countable ordinals would be finite. -/
theorem omega_not_d : ¬VanDouwenDSpace OmegaOne :=
  fun h ↦ OmegaOne.not_compactSpace
    (h.compact_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)

/-- Countable compactness and paracompactness would give compactness. -/
theorem omega_not_paracompact : ¬ParacompactSpace OmegaOne :=
  fun _ ↦ OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- There are at most continuum many countable ordinals. -/
theorem omega_small : #OmegaOne ≤ 𝔠 := by
  change #(Ordinal.ToType (Ordinal.omega 1)) ≤ 𝔠
  rw [mk_toType, Ordinal.card_omega]
  exact aleph_one_le_continuum

/-- The ranked supports form a non-D subspace of a Cantor cube. -/
theorem ranked_not_locallyConnected : ¬LocallyConnectedSpace RankedSupports.Space :=
  not_locallyConnected_of_not_d RankedSupports.not_vanDouwenDSpace

end TopologyByExample.AttachedCone
