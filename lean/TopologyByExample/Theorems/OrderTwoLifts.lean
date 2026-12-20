/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FundamentalGroupLifts
public import TopologyByExample.Theorems.OrderTwoTorsion
import TopologyByExample.Theorems.PerfectFundamentalGroups
import TopologyByExample.Theorems.PerfectPartialLifts
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import TopologyByExample.Theorems.CountablyParacompactRelative
import Mathlib.Tactic.TypeStar

/-!
# Local criteria for partial lifts of fundamental groups

The order-two refinement criterion applies to three covering conditions.
Each gives partial lifts on compact supports. The perfect group criterion
then detects trivial fundamental groups in finitely generated cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Partial lifts through a free group at every basepoint. -/
@[expose] def LiftedGroups (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, PartialLifts (FundamentalGroup X x)

namespace LiftedGroups

open CWComplexes TailDimension

variable {X : Type*} [TopologicalSpace X]

/-- Finite generation and vanishing first homology kill every fundamental
group admitting the partial lifts. -/
theorem trivial [h : FinitelyGeneratedFundamentalGroupSpace X] [TrivialFirstHomologySpace X]
    (hl : LiftedGroups X) (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := h.out x
  exact subsingleton_of_perfect_partial_lifts (mem_commutator_of_trivialFirstHomology x) (hl x)

/-- In particular all the fundamental groups are finite. -/
theorem finite [FinitelyGeneratedFundamentalGroupSpace X] [TrivialFirstHomologySpace X]
    (hl : LiftedGroups X) : FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := hl.trivial x
  infer_instance

/-- Local path connectedness lets us transport the contracting loops to a
common basepoint in a neighbourhood. -/
theorem path [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    SemilocallySimple X :=
  PolishSpaces.trivial_paths h

/-- Simply connected neighbourhoods give the local path condition. -/
theorem weak (h : LocalHomotopy.WeakLocalSimple X) : SemilocallySimple X :=
  SemilocallySimple.of_weak h

/-- Contractions in the ambient space give the local path condition. -/
theorem contract (h : LocalHomotopy.SemiContractible X) : SemilocallySimple X :=
  SemilocallySimple.of_semiContractible h

variable [DimAtMostOneSpace X]

/-- Compact point closures and compactness of closed countably compact sets
give the required order bound over every compact support. -/
theorem of_compact_points (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hc : ∀ {H : Set X}, IsClosed H → IsCountablyCompact H → IsCompact H)
    (hs : SemilocallySimple X) : LiftedGroups X :=
  FreeCharts.partial_lifts hs (refine_compact hp fun _ ↦ hc)

/-- In a countably metacompact meta-Lindelöf space the local path
condition gives partial lifts. -/
theorem of_meta [CountablyMetacompactSpace X] [MetaLindelofSpace X]
    (hs : SemilocallySimple X) : LiftedGroups X :=
  of_compact_points isCompact_closure_singleton_of_meta_countablyMetacompact compact_of_meta hs

/-- In a submetacompact space the local path condition gives partial lifts. -/
theorem of_submeta [SubmetacompactSpace X] (hs : SemilocallySimple X) : LiftedGroups X :=
  of_compact_points isCompact_closure_singleton_of_submetacompact compact_of_submeta hs

/-- In a van Douwen D-space the local path condition gives partial lifts. -/
theorem of_kernel (hd : VanDouwenDSpace X) (hs : SemilocallySimple X) : LiftedGroups X :=
  of_compact_points (compact_singleton_of_dSpace hd) hd.compact_of_countablyCompact hs

end LiftedGroups

end TopologyByExample
