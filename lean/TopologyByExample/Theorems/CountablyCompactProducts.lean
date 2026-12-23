/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.Paracompactness

/-!
# Products of a countably compact space and a first countable paracompact space

Let `X` be a countably compact space and let `Y` be a first countable paracompact space. For every
countable open cover of the product `X × Y` each point of `Y` has a neighbourhood whose preimage is
covered by finitely many members. So the product is countably paracompact.

## Main statements

* `TopologyByExample.countablyParacompactSpace_prod_of_countablyCompactSpace`: the product of a
  countably compact space and a first countable paracompact space is countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If an increasing sequence of open sets covers the product of a countably compact space and a
first countable space, then each point of the second factor has a neighbourhood whose preimage lies
in one of the sets. -/
theorem exists_mem_nhds_univ_prod_subset [CountablyCompactSpace X] [FirstCountableTopology Y]
    {U : ℕ → Set (X × Y)} (hU : ∀ n, IsOpen (U n)) (hm : Monotone U) (hc : ⋃ n, U n = univ)
    (y : Y) : ∃ n, ∃ V ∈ 𝓝 y, univ ×ˢ V ⊆ U n := by
  by_contra! h
  obtain ⟨V, hV⟩ := (𝓝 y).exists_antitone_basis
  choose z hz hzU using fun n ↦ not_subset.1 (h n (V n) (hV.mem n))
  obtain ⟨x, -, hx⟩ := isCountablyCompact_iff_seq_clusterPt.1
    CountablyCompactSpace.isCountablyCompact_univ (fun n ↦ (z n).1) (by simp)
  obtain ⟨m, hm'⟩ := mem_iUnion.1 (hc ▸ mem_univ (x, y))
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 ((hU m).mem_nhds hm')
  obtain ⟨n, hnA, hnB, hmn⟩ := ((hx.frequently hA).and_eventually
    (((hV.tendsto fun n ↦ (hz n).2).eventually hB).and (eventually_ge_atTop m))).exists
  exact hzU n (hm hmn (hAB ⟨hnA, hnB⟩))

/-- The product of a countably compact space and a first countable paracompact space is countably
paracompact. -/
theorem countablyParacompactSpace_prod_of_countablyCompactSpace [CountablyCompactSpace X]
    [FirstCountableTopology Y] [ParacompactSpace Y] : CountablyParacompactSpace (X × Y) := by
  refine ⟨fun 𝒰 hc ho hU ↦ ?_⟩
  obtain rfl | hne := 𝒰.eq_empty_or_nonempty
  · exact ⟨∅, by simp, hU, locallyFinite_of_finite _, by simp⟩
  obtain ⟨u, rfl⟩ := hc.exists_eq_range hne
  have hu (n : ℕ) : IsOpen (u n) := ho _ ⟨n, rfl⟩
  choose n V hV hn using exists_mem_nhds_univ_prod_subset (X := X) (Y := Y)
    (U := fun n ↦ ⋃ k ≤ n, u k) (fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hu k)
    (fun m n h z hz ↦ by
      obtain ⟨k, hk, hz⟩ := mem_iUnion₂.1 hz
      exact mem_iUnion₂.2 ⟨k, hk.trans h, hz⟩) (by
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (hU ▸ mem_univ z : z ∈ ⋃₀ range u)
      exact mem_iUnion.2 ⟨k, mem_iUnion₂.2 ⟨k, le_rfl, hk⟩⟩)
  obtain ⟨W, hW, hWU, hWf, hWV⟩ := precise_refinement (fun y ↦ interior (V y))
    (fun _ ↦ isOpen_interior) (eq_univ_of_forall fun y ↦ mem_iUnion.2
      ⟨y, mem_interior_iff_mem_nhds.2 (hV y)⟩)
  let F (i : Σ y : Y, Fin (n y + 1)) : Set (X × Y) := (univ ×ˢ W i.1) ∩ u i.2
  have hF : LocallyFinite F := by
    intro z
    obtain ⟨N, hN, hfin⟩ := hWf z.2
    refine ⟨univ ×ˢ N, prod_mem_nhds univ_mem hN, ?_⟩
    refine (hfin.sigma (t := fun _ ↦ univ) fun _ _ ↦ finite_univ).subset ?_
    rintro ⟨y, k⟩ ⟨w, hw, hwN⟩
    exact ⟨⟨w.2, hw.1.2, hwN.2⟩, trivial⟩
  refine ⟨range F, ?_, ?_, hF.on_range, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (isOpen_univ.prod (hW i.1)).inter (hu _)
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨y, hy⟩ := mem_iUnion.1 (hWU ▸ mem_univ z.2)
    obtain ⟨k, hk, hz⟩ := mem_iUnion₂.1 (hn y ⟨trivial, interior_subset (hWV y hy)⟩)
    exact ⟨_, ⟨⟨y, k, Nat.lt_succ_of_le hk⟩, rfl⟩, ⟨trivial, hy⟩, hz⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, ⟨_, rfl⟩, inter_subset_right⟩

/-- Products of a countably compact space and a first countable paracompact space are countably
paracompact. -/
theorem countablyParacompactSpace_prod_of_countablyCompact_firstCountable :
    (CountablyCompactSpace X → FirstCountableTopology Y → ParacompactSpace Y →
      CountablyParacompactSpace (X × Y)) ∧
    (FirstCountableTopology X → ParacompactSpace X → CountablyCompactSpace Y →
      CountablyParacompactSpace (X × Y)) :=
  ⟨fun _ _ _ ↦ countablyParacompactSpace_prod_of_countablyCompactSpace, fun _ _ _ ↦
    have : CountablyParacompactSpace (Y × X) :=
      countablyParacompactSpace_prod_of_countablyCompactSpace
    (Homeomorph.prodComm X Y).isClosedEmbedding.countablyParacompactSpace⟩

end TopologyByExample
