/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Irreducible
public import TopologyByExample.Theorems.OrderJumps
public import TopologyByExample.Wip.ConnectednessBasis

/-!
# General lemmas for settling the connectedness properties on particular spaces

Three short general facts used to settle the connectedness properties of the spaces already in
the library.

* A nontrivial totally disconnected space is not preconnected. (A preconnected totally
  disconnected space has at most one point.) In particular a discrete space with two points is
  not connected.
* A space in which any two nonempty open sets meet (a preirreducible space) is locally connected:
  every open set is again preirreducible, hence preconnected, so the open sets themselves form a
  base of connected sets.
* A well-ordered set with its order topology is totally separated: if `a < b`, the least element
  `d` of `(a, b]` covers `a`, so `Set.Iic a = Set.Iio d` is clopen, contains `a` and misses `b`.

## Main statements

* `TopologyByExample.not_preconnectedSpace_of_nontrivial`: a nontrivial totally disconnected space
  is not preconnected.
* `TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace`: a preirreducible space is
  locally connected.
* `TopologyByExample.totallySeparatedSpace_of_wellFoundedLT`: a well-ordered set with its order
  topology is totally separated.

## Tags

connected, locally connected, irreducible, totally separated, well order

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A nontrivial totally disconnected space is not preconnected. -/
theorem not_preconnectedSpace_of_nontrivial [TotallyDisconnectedSpace X] [Nontrivial X] :
    ¬PreconnectedSpace X := fun _ ↦
  not_subsingleton X subsingleton_of_preconnected_totallyDisconnected

/-- A space in which any two nonempty open sets meet is locally connected: every open set is
preirreducible, hence preconnected. -/
theorem locallyConnectedSpace_of_preirreducibleSpace [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
  locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x _ hU ↦
    ⟨interior _, interior_subset, isOpen_interior, mem_interior_iff_mem_nhds.2 hU,
      ⟨x, mem_interior_iff_mem_nhds.2 hU⟩,
      (PreirreducibleSpace.isPreirreducible_univ.open_subset isOpen_interior
        (subset_univ _)).isPreconnected⟩

/-- A well-ordered set with its order topology is totally separated: for `a < b`, the least
element `d` of `(a, b]` covers `a`, and `Set.Iic a = Set.Iio d` is clopen. -/
theorem totallySeparatedSpace_of_wellFoundedLT {α : Type*} [LinearOrder α] [TopologicalSpace α]
    [OrderTopology α] [WellFoundedLT α] : TotallySeparatedSpace α :=
  totallySeparatedSpace_of_exists_covBy fun a b hab ↦ by
    obtain ⟨d, hd, hmin⟩ := wellFounded_lt.has_min (Ioc a b) ⟨b, hab, le_rfl⟩
    exact ⟨a, d, le_rfl, ⟨hd.1, fun c hac hcd ↦ hmin c ⟨hac, (hcd.trans_le hd.2).le⟩ hcd⟩, hd.2⟩

end TopologyByExample
