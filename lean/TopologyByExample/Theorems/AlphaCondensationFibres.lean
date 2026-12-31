/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakClusterAbsorb
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.SigmaDiscreteBumps
import TopologyByExample.Theorems.AlphaWeakClusterCharacter

/-!
# Weak bases and countable classes of indistinguishable points

In an R₁ space the cluster points of a neighbourhood filter form
one indistinguishability class, which is itself compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [R1Space X]

/-- Countable classes of indistinguishable points supply a countable
cs*-network at each point of a weakly first countable R₁ space. -/
theorem csStar_of_fibres (h : ∀ x : X, {y | Inseparable y x}.Countable) :
    Alpha.CountableCsStar X :=
  .of_clusterPt fun x ↦ (h x).mono fun _ hy ↦ Inseparable.of_nhds_neBot hy.1

/-- Each discrete layer contributes at most one point to each class. -/
theorem csStar_of_layers [SigmaDiscreteSpace X] : Alpha.CountableCsStar X :=
  csStar_of_fibres SigmaDiscreteSpace.countable_fibre

/-- Since the closure of a singleton consists of indistinguishable
points, it is compact and hence countable under the hypothesis. -/
theorem csStar_of_small_compact (hc : CompactSetsCountable X) : Alpha.CountableCsStar X :=
  csStar_of_fibres fun x ↦ (hc _ (isCompact_singleton (x := x)).closure).mono
    fun _ hy ↦ (show Inseparable _ _ from hy).symm.specializes.mem_closure

variable [Alpha.Space .four X]

/-- Discrete layers let the fourth α-property give the first, and
first countability in the Fréchet case. -/
theorem selection_of_r1_layers [SigmaDiscreteSpace X] :
    Alpha.Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  ⟨csStar_of_layers.alphaOne, csStar_of_layers.unrestricted.2.2⟩

/-- Countable compact sets give the same two conclusions. -/
theorem selection_of_r1_compact (hc : CompactSetsCountable X) :
    Alpha.Space .one X ∧ (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  ⟨(csStar_of_small_compact hc).alphaOne, (csStar_of_small_compact hc).unrestricted.2.2⟩

end TopologyByExample.RadialMore.Weak
