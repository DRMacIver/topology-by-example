/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Cardinals.KNetworkWeight
import Mathlib.Tactic.TypeStar

/-!
# Compact open sets and k-networks

Each compact open set is a finite union of members of an arbitrary
k-network. This bounds the whole topology in a Noetherian space and
the clopen algebra in a compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

/-- Compact open sets are finite unions of members of any k-network. -/
theorem mk_compactOpens_le_kNetworkWeight (X : Type u) [TopologicalSpace X] :
    #{U : Set X | IsOpen U ∧ IsCompact U} ≤ kNetworkWeight X := by
  obtain ⟨N, hn, hm⟩ := exists_kNetwork_mk_le_kNetworkWeight X
  refine le_trans (mk_le_mk_of_subset ?_) (mk_finiteUnions_le (aleph0_le_kNetworkWeight X) hm)
  rintro U ⟨ho, hc⟩
  obtain ⟨F, hf, hfin, hsub, hU⟩ := hn U hc U ho Subset.rfl
  exact ⟨F, hf, hfin, hsub.antisymm hU⟩

/-- Noetherian spaces have as many open sets as members of a minimum k-network,
up to the infinite floor. -/
theorem openSetCount_le_kNetworkWeight (X : Type u) [TopologicalSpace X] [NoetherianSpace X] :
    openSetCount X ≤ kNetworkWeight X := by
  rw [openSetCount, mk_opens]
  refine max_le (aleph0_le_kNetworkWeight X) ?_
  refine (mk_le_mk_of_subset ?_).trans (mk_compactOpens_le_kNetworkWeight X)
  exact fun U hu ↦ ⟨hu, NoetherianSpace.isCompact U⟩

/-- Every clopen subset of a compact space is compact. -/
theorem clopenCount_le_kNetworkWeight (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    clopenCount X ≤ kNetworkWeight X := by
  refine max_le (aleph0_le_kNetworkWeight X) ?_
  refine (mk_le_mk_of_subset ?_).trans (mk_compactOpens_le_kNetworkWeight X)
  intro U hu
  change IsClopen U at hu
  exact ⟨hu.isOpen, hu.isClosed.isCompact⟩

/-- In Noetherian spaces, countable k-networks imply countability of the topology. -/
theorem countablyManyOpenSets_of_noetherian {X : Type u} [TopologicalSpace X]
    [NoetherianSpace X] [CountableKNetwork X] : CountablyManyOpenSets X :=
  openSetCount_eq_aleph0_iff.mp (le_antisymm ((openSetCount_le_kNetworkWeight X).trans_eq
    (kNetworkWeight_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_openSetCount X))

/-- A compact space with a countable k-network has countably many clopen sets. -/
theorem countablyManyClopenSets_of_compact {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [CountableKNetwork X] : CountablyManyClopenSets X :=
  clopenCount_eq_aleph0_iff.mp (le_antisymm ((clopenCount_le_kNetworkWeight X).trans_eq
    (kNetworkWeight_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_clopenCount X))

end TopologyByExample.Cardinals
