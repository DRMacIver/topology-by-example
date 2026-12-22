/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.QuotientCoverTests
import TopologyByExample.Theorems.PartitionActions
import TopologyByExample.Theorems.PartitionSingletons

/-!
# Consequences of symmetry restrictions on partition spaces

Apply the tests for the number of blocks and the number of singleton blocks to
the discrete Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace Filter Cardinal

namespace TopologyByExample.PartitionTopologySpace

universe u

variable {Y : Type u} [TopologicalSpace Y] [PartitionTopologySpace Y]

/-- Periodicity of every homeomorphism forces the topology to be finite. -/
theorem finite_opens_of_torsion [ht : TorsionHomeomorphismGroup Y] :
    Finite (Opens Y) := by
  have := QuotientCoverTests.partition_iff.mp ‹PartitionTopologySpace Y›
  have h := IndiscreteFibres.quotient Y
  apply h.finiteOpens_iff.mpr
  by_contra hf
  have := not_finite_iff_infinite.mp hf
  exact h.partition_not_torsion ht

/-- Commutativity of the homeomorphism group forces the topology to be finite. -/
theorem finite_opens_of_abelian [ha : AbelianHomeomorphismGroup Y] :
    Finite (Opens Y) := by
  have := QuotientCoverTests.partition_iff.mp ‹PartitionTopologySpace Y›
  have h := IndiscreteFibres.quotient Y
  apply h.finiteOpens_iff.mpr
  by_contra hf
  have := not_finite_iff_infinite.mp hf
  exact h.partition_not_abelian ha

/-- The unique singleton block allows no infinite set without an accumulation point. -/
theorem limitPointCompact_of_hfpp [hf : HomeomorphismFixedPointProperty Y] :
    ∀ s : Set Y, s.Infinite → ∃ y, AccPt y (𝓟 s) := by
  have := QuotientCoverTests.partition_iff.mp ‹PartitionTopologySpace Y›
  have h := IndiscreteFibres.quotient Y
  exact h.partition_lpc.mpr ((h.partition_hfpp.mp hf).trans_lt one_lt_aleph0)

end TopologyByExample.PartitionTopologySpace
