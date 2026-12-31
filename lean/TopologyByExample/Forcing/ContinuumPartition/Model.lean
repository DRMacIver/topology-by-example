/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.ChainCondition
public import TopologyByExample.Forcing.ContinuumPartition.Partition
public import TopologyByExample.Forcing.ContinuumPartition.Reals

/-!
# The continuum partition model

Force over a model with a weakly compact cardinal using the pseudo-product
of that many Cohen orders. The cardinal becomes the continuum, all smaller
powersets have size at most continuum, and the partition alternatives hold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open CohenPseudoProduct

/-- Every generic extension by the pseudo-product at a weakly compact index
satisfies the continuum partition principle. -/
theorem CohenPseudoProduct.extension {V : CTM.{u}} {κ : ZFSet.{u}}
    (w : IsWeaklyCompactIn V.carrier κ) {G : Set ZFSet.{u}} (hg : IsGeneric (poset w.mem) G) :
    ContinuumPartitionIn (V.extend (poset w.mem) hg).carrier :=
  ⟨κ, subset_genericExtension _ hg.one_mem w.mem, w.ord, reals hg,
    w.extension_powers (kappaCC w) (size w) hg w.uncountable,
    fun _ hi ↦ w.extension_powers (kappaCC w) (size w) hg hi, partition w hg⟩

/-- From a countable transitive model with a weakly compact cardinal, construct
a countable transitive model of the continuum partition principle. -/
theorem exists_ctm_continuumPartition (V : CTM.{u}) {κ : ZFSet.{u}}
    (w : IsWeaklyCompactIn V.carrier κ) : ∃ W : CTM.{u}, ContinuumPartitionIn W.carrier := by
  obtain ⟨G, hg, -⟩ := exists_generic V (poset w.mem) (poset w.mem).one_mem_P
  exact ⟨_, CohenPseudoProduct.extension w hg⟩

end TopologyByExample.Forcing
