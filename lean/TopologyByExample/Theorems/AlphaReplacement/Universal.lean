/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Size
public import TopologyByExample.Theorems.AlphaReplacement.Retracts
public import TopologyByExample.Theorems.AlphaReplacement.Exists
import Mathlib.Topology.Connected.Clopen

/-!
# One universal compactum for the five product problems

Every non-indiscrete factor can be replaced by a closed retract
of a fixed compact Hausdorff space of height at most four and size
two to the continuum. These replacements can be made simultaneously,
including in powers, with any additional factor held fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Replacement

open CompactSum

/-- The common topological bounds on the ambient space and its closed subspaces. -/
structure Bounds (K : Type) [TopologicalSpace K] : Prop where
  /-- Compactness. -/
  compact : CompactSpace K
  /-- Hausdorff separation. -/
  hausdorff : T2Space K
  /-- Size at most two to the continuum. -/
  size : #K ≤ 2 ^ 𝔠
  /-- Four derivatives suffice. -/
  height : cbDerivedSetIter 4 (univ : Set K) = ∅

variable {K : Type} [TopologicalSpace K]

/-- The universal space itself satisfies the bounds. -/
theorem carrier_bounds : Bounds Carrier :=
  ⟨inferInstance, carrier_t2, carrier_size.le, carrier_fourth⟩

/-- Every closed subspace inherits the bounds. -/
theorem of_closed {e : K → Carrier} (he : IsClosedEmbedding e) : Bounds K := by
  have := carrier_t2
  exact ⟨he.compactSpace, he.isEmbedding.t2Space,
    (mk_le_of_injective he.injective).trans carrier_size.le,
    restrict_height he.isEmbedding carrier_fourth⟩

/-- Every space in the comparison is scattered, zero-dimensional and sequential. -/
theorem Bounds.properties (h : Bounds K) :
    ScatteredSpace K ∧ ZeroDimensionalSpace K ∧ SequentialSpace K := by
  have := h.compact
  have := h.hausdorff
  have : FiniteCantorBendixsonRankSpace K := ⟨4, h.height⟩
  exact ⟨scatteredSpace_of_finiteCantorBendixsonRankSpace,
    zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank,
    compact_sequential_of_finiteRank.2⟩

/-- One bit can be read by testing membership in a single summand. -/
theorem bit :
    ∃ (e : Bool → Carrier) (r : Carrier → Bool),
      IsClosedEmbedding e ∧ Continuous r ∧ LeftInverse r e := by
  have := carrier_t2
  let a : Family := ⟨∅, fun _ ↦ nofun, fun _ ↦ nofun⟩
  let e (b : Bool) : Carrier := if b then incl (K := Piece) a ∞ else ∞
  let U := range (incl (K := Piece) a)
  have h := embedding (K := Piece) a
  have hu : IsClopen U := ⟨(isCompact_range h.continuous).isClosed, h.isOpen_range⟩
  have hr : LeftInverse U.boolIndicator e := by
    rintro (_ | _)
    · apply (U.notMem_iff_boolIndicator _).mp
      rintro ⟨x, hx⟩
      exact coe_ne_infty _ hx
    exact (U.mem_iff_boolIndicator _).mp (mem_range_self _)
  exact ⟨e, _, continuous_of_discreteTopology.isClosedEmbedding hr.injective,
    (continuous_boolIndicator_iff_isClopen _).mpr hu, hr⟩

/-- Use a closed retract of the same compactum for every non-indiscrete space.
The comparison works in arbitrary products by the simultaneous replacement theorem. -/
theorem universal (X : Type*) [TopologicalSpace X] [NontrivialTopology X] :
    ∃ (K : Type) (_ : TopologicalSpace K), NontrivialTopology K ∧ Bounds K ∧
      Replacement X K ∧ ∃ (e : K → Carrier) (r : Carrier → K),
        IsClosedEmbedding e ∧ Continuous r ∧ LeftInverse r e := by
  have := nontrivial X
  by_cases h : HasNontrivialConvergentSequence X
  · have : ∀ a, T2Space (Piece a) := hausdorff
    obtain ⟨e, r, he, hr, hh⟩ := retract Piece (codes X)
    have hb := of_closed he
    have := hb.hausdorff
    obtain ⟨a, _, ha, _⟩ := (sequence_model h).out
    have : Nontrivial (Model (codes X)) := ⟨a 0, a 1, ha.ne Nat.zero_ne_one⟩
    exact ⟨_, _, inferInstance, hb, of_sequence h, e, r, he, hr, hh⟩
  obtain ⟨e, r, he, hr, hh⟩ := bit
  exact ⟨Bool, _, inferInstance, of_closed he, of_no_sequence h, e, r, he, hr, hh⟩

/-- One closed retract gives all the answers for all powers of the original space,
even after multiplication by another space. -/
theorem all_powers (X : Type*) [TopologicalSpace X] [NontrivialTopology X] :
    ∃ (K : Type) (_ : TopologicalSpace K) (e : K → Carrier) (r : Carrier → K),
      IsClosedEmbedding e ∧ Continuous r ∧ LeftInverse r e ∧ Bounds K ∧
      ∀ (I : Type) (Z : Type*) [TopologicalSpace Z] (k : Kind),
        Space k (Z × (I → K)) ↔ Space k (Z × (I → X)) := by
  obtain ⟨K, t, hn, hb, h, e, r, he, hr, hh⟩ := universal X
  exact ⟨K, t, e, r, he, hr, hh, hb, h.powers⟩

end TopologyByExample.Alpha.Replacement
