/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Axioms.Independence.ClosedPartition.Consistency

/-!
# A nonconstant path in a small cofinite space

Partition the unit interval into ℵ₁ nonempty closed sets in a model where
ℵ₁ is below the continuum. Giving each part a distinct countable ordinal
defines a continuous map to ω₁ with its cofinite topology, since the inverse
image of any finite set is a finite union of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved

/-- A small T₁ space with a nonconstant path in the closed partition model. -/
public theorem op8907_of_closed_partition
    (h : Forcing.ClosedPartition.PartitionIn (Set.univ : Set ZFSet.{0}) ∧ ¬ continuum.{0} = ℵ₁) :
    FrontierMined.Curated100Frontier8907 := by
  have : HasCofiniteTopology (_root_.CofiniteTopology OmegaOne) := HasCofiniteTopology.canonical
  have hc := CofiniteOrdinals.omega_one_cardinality
  refine ⟨_root_.CofiniteTopology OmegaOne, inferInstance,
    hc.trans_lt (lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h.2)), inferInstance,
    HasCofiniteTopology.not_totallyPathDisconnected h.1.interval ?_⟩
  rw [← mk_le_aleph0_iff, hc]
  exact aleph0_lt_aleph_one.not_ge

end TopologyByExample.OpenProblems.Resolved
