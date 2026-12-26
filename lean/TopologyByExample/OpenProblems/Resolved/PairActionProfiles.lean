/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.PairAction.Motion
import TopologyByExample.Spaces.PairAction.Discrete
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Connected doubly transitive spaces with discrete homeomorphism groups

The two choices of action distinguish the fixed-point property for
homeomorphisms. In both cases an alternating word has infinite order,
and a finite set of colour tests determines a homeomorphism. Thus the
compact-open topology on each homeomorphism group is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open PairAction HomeoGroups

private theorem profile (b : Bool) (P : ∀ (X : Type), [TopologicalSpace X] → Prop)
    (h : let _ : PairAction.Config := ⟨b⟩
         let _ := PairAction.topology
         P PairAction.X) :
    ∃ (X : Type) (_ : TopologicalSpace X), CountableHomeomorphismGroup X ∧
      FinitelyManyOrbitsSpace X ∧ ¬ AbelianHomeomorphismGroup X ∧
      ¬ TorsionHomeomorphismGroup X ∧ CompactOpenHomeoGroup X ∧ P X ∧
      T2Space X ∧ PreconnectedSpace X ∧ StronglyTwoHomogeneousSpace X := by
  let _ : PairAction.Config := ⟨b⟩
  let _ := PairAction.topology
  have : StronglyTwoHomogeneousSpace X := strongly_two_homogeneous
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := ⟨fun a b ↦ (BihomogeneousSpace.out a b).imp fun _ h ↦ h.1⟩
  exact ⟨PairAction.X, PairAction.topology, countable_homeomorphisms,
    homogeneous_finitelyManyOrbits,
    fun _ ↦ not_torsionHomeomorphismGroup bihomogeneous_abelian_torsion,
    not_torsionHomeomorphismGroup, compact_open_group, h,
    hausdorff, preconnected, strongly_two_homogeneous⟩

/-- TBE-OP-6401 is realised by the action without reserved vertices. -/
public theorem op6401 : HomeomorphismProfiles.HomeomorphismProfile00100111101100001101000 :=
  profile false (fun X [_] ↦ ¬ HomeomorphismFixedPointProperty X)
    (not_homeomorphismFixedPointProperty (c := ⟨false⟩) rfl)

/-- TBE-OP-6402 is realised by the action with reserved vertices. -/
public theorem op6402 : HomeomorphismProfiles.HomeomorphismProfile00100111101110001101000 :=
  profile true (fun X [_] ↦ HomeomorphismFixedPointProperty X)
    (homeomorphismFixedPointProperty (c := ⟨true⟩) rfl)

end TopologyByExample.OpenProblems.Resolved
