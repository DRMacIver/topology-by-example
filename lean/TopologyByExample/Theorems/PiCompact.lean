/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.NhdsKer
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.LocalProperties

/-!
# Finite compact sets

When all compact sets are finite, compact tests detect openness of the specialization
kernel of each point. In a compactly coherent space these kernels are finite neighbourhoods.
Countability also makes the collection of finite sets a countable cofinal family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact sets are countably compact, hence finite when all countable sets are closed. -/
theorem CountableSetsClosed.anticompact [CountableSetsClosed X] : AnticompactSpace X :=
  ⟨fun _ h ↦ CountableSetsClosed.finite h.isCountablyCompact⟩

/-- Apply the finiteness criterion to the whole space. -/
theorem CountableSetsClosed.finite_space [CountableSetsClosed X] [CountablyCompactSpace X] :
    Finite X :=
  finite_univ_iff.mp (CountableSetsClosed.finite CountablyCompactSpace.isCountablyCompact_univ)

/-- A compact set is covered by finitely many finite neighbourhoods. -/
theorem LocallyFiniteSpace.anticompact [h : LocallyFiniteSpace X] : AnticompactSpace X := by
  choose U hU hfin using h.out
  constructor
  intro K hK
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover U fun x _ ↦ hU x
  exact (t.finite_toSet.biUnion fun x _ ↦ hfin x).subset ht

/-- Enumerate all finite subsets, including the empty one. -/
theorem AnticompactSpace.hemicompact [h : AnticompactSpace X] [Countable X] :
    CompactTests.Hemicompact X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset X)
  refine ⟨fun n ↦ ↑(f n), fun n ↦ (f n).finite_toSet.isCompact, fun K hK ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf (h.finite_of_isCompact K hK).toFinset
  exact ⟨n, by simp [hn]⟩

/-- On each finite compact test the specialization kernel is open. -/
theorem AnticompactSpace.locallyFinite [h : AnticompactSpace X] [CompactlyCoherentSpace X] :
    LocallyFiniteSpace X := by
  constructor
  intro x
  refine ⟨nhdsKer {x}, ?_, h.finite_of_isCompact _ isCompact_singleton.nhdsKer⟩
  suffices ho : IsOpen (nhdsKer {x}) from ho.mem_nhds (subset_nhdsKer rfl)
  apply CompactlyCoherentSpace.isOpen_iff.mpr
  intro K hK
  let : Finite K := h.finite_of_isCompact K hK
  apply isOpen_iff_forall_specializes.mpr
  intro a b hab hb
  exact mem_nhdsKer_singleton.mpr ((hab.map continuous_subtypeVal).trans
    (mem_nhdsKer_singleton.mp hb))

end TopologyByExample
