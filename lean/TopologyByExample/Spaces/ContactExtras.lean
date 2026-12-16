/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ContactAction
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.TriageBatch9Theorems

/-!
# Adding isolated points to a connected translation space

A homeomorphism of this sum preserves the unique nontrivial component.
The two summands therefore act independently, including for the question
of whether the compact-open topology makes the group operations continuous.

The original sum arguments were written by Codex (OpenAI GPT-6.3 Astra) and generalized
by Codex (OpenAI GPT-6), both under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.Spaces.ContactGraph

open HomeoGroups
open Incidence (Model)

/-- Properties of a translation space with an additional discrete summand. -/
structure Extra (M : Model) (B : Type) [TopologicalSpace (V M Empty)]
    [TopologicalSpace B] : Prop where
  countable : CountableHomeomorphismGroup (V M Empty ⊕ B)
  orbits : FinitelyManyOrbitsSpace (V M Empty ⊕ B)
  comm : AbelianHomeomorphismGroup (V M Empty) ↔ AbelianHomeomorphismGroup (V M Empty ⊕ B)
  torsion : TorsionHomeomorphismGroup (V M Empty) ↔ TorsionHomeomorphismGroup (V M Empty ⊕ B)
  cog : CompactOpenHomeoGroup (V M Empty) ↔ CompactOpenHomeoGroup (V M Empty ⊕ B)
  fixed : HomeomorphismFixedPointProperty B ↔ HomeomorphismFixedPointProperty (V M Empty ⊕ B)
  haus : T2Space (V M Empty ⊕ B)
  disconnected : ¬ PreconnectedSpace (V M Empty ⊕ B)
  nonmetric : ¬ MetrizableSpace (V M Empty ⊕ B)
  not_open : ¬ OpenOrbitsSpace (V M Empty ⊕ B)

/-- Adding one or two isolated points preserves the group properties under study.
The connected summand has a fixed-point-free translation, so the fixed-point
property of the sum is decided by the isolated points. -/
theorem extra {M : Model} [TopologicalSpace (V M Empty)] (r : Realized M Empty)
    {B : Type} [TopologicalSpace B] [DiscreteTopology B] [Nonempty B] [Finite B]
    (hb : AbelianHomeomorphismGroup B) : Extra M B := by
  have : Nontrivial (V M Empty) := ⟨.pt 1, .leaf 1, by simp⟩
  have := r.conn
  have := r.haus
  have := r.countable
  have := r.orbits
  have : Countable (V M Empty) := vertices_countable
  have : FiniteHomeomorphismGroup B := finite_finiteHomeomorphismGroup
  have : CountableHomeomorphismGroup B := finiteHomeomorphismGroup_countableHomeomorphismGroup
  have : TorsionHomeomorphismGroup B := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup B := discrete_compactOpenHomeoGroup
  have : FinitelyManyOrbitsSpace B := finite_finitelyManyOrbits
  have hi := sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := V M Empty) (Y := B)
  refine ⟨sum_countableHomeo_of_inv hi, sum_finitelyManyOrbits,
    ⟨fun _ ↦ sum_abelian_of_inv hi, fun _ ↦ (sum_abelian_reflects (Y := B)).1⟩,
    ⟨fun _ ↦ sum_torsion_of_inv hi, fun _ ↦ (sum_torsion_reflects (Y := B)).1⟩,
    ⟨fun _ ↦ sum_compactOpenHomeoGroup_of_inv hi,
      fun _ ↦ sum_compactOpenHomeoGroup_reflects_left (Y := B)⟩,
    ⟨fun _ ↦ sum_hfpp_of_right_of_inv hi,
      fun h ↦ by_contra fun hn ↦ sum_not_hfpp_of_both r.free hn h⟩,
    inferInstance, not_preconnectedSpace_sum, ?_,
    fun _ ↦ r.not_open (sum_openOrbits_reflects_of_inv hi).1⟩
  intro h
  have := (metrizableSpace_sum_iff.mp h).1
  have : StronglyConnectedSpace (V M Empty) :=
    stronglyConnectedSpace_of_preconnectedSpace_of_countable
  exact not_subsingleton (V M Empty)
    subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- One isolated point supplies a fixed point. -/
theorem unitFixed : HomeomorphismFixedPointProperty Unit :=
  ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩

/-- A pair of isolated points admits a fixed-point-free swap. -/
theorem boolFree : ¬HomeomorphismFixedPointProperty Bool :=
  fun _ ↦ not_subsingleton Bool discrete_hfpp_subsingleton

end TopologyByExample.Spaces.ContactGraph
