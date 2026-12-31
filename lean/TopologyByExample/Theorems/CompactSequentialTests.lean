/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCarrierBound
public import TopologyByExample.Theorems.SequenceCompactness
public import TopologyByExample.Theorems.AlphaCompactFirst

/-!
# Sequential compactness from small compact subspaces

Only total countable compactness is needed for the first uncountable
cardinal bound, or to use first countability on compact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CompactSplitting

universe u

variable {X : Type u} [TopologicalSpace X]


/-- At the first uncountable cardinal there is no cardinal arithmetic hypothesis. -/
theorem total_aleph (ht : TotallyCountablyCompactSpace X) (hs : #X = aleph 1) :
    SeqCompactSpace X := by
  refine (TotallyCountablyCompactSpace.iff_seqCompact_of_compact_subspaces ?_).mp ht
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  refine tower_sequential (((mk_le_of_injective Subtype.val_injective).trans_eq hs).trans_lt
    ((cantor _).trans_le ?_))
  apply power_le_power_left two_ne_zero
  simpa only [lift_aleph, Ordinal.lift_one] using
    (lift_le.mpr aleph_one_le_towerNumber :
      lift.{u, 0} (aleph 1) ≤ lift.{u, 0} towerNumber)

/-- Pseudocharacter need only be tested on the compact Hausdorff subspaces. -/
theorem total_points [CompactTests.KOneHausdorff X] (ht : TotallyCountablyCompactSpace X)
    (hp : ∀ x : X, IsGδ ({x} : Set X)) : SeqCompactSpace X := by
  refine (TotallyCountablyCompactSpace.iff_seqCompact_of_compact_subspaces ?_).mp ht
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : FirstCountableTopology K := Alpha.first_on_compact (.inl hp) K hk
  infer_instance

end TopologyByExample.CompactSplitting
