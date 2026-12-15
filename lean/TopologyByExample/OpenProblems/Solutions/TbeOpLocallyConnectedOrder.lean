/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.LocallyConnectedOrder

/-!
# Solutions to `TBE-OP-6998`, `7002`, `7391`, `7398`, `7518`, `7615`, `8033`, `8440`

Every preconnected or locally connected linearly ordered topological space is locally compact
(`TopologyByExample.locallyCompactSpace_of_preconnectedSpace_orderTopology` and
`TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology`). Since local
arc-connectedness implies local connectedness, and arc-connectedness, contractibility, and the
fixed-point property all imply preconnectedness, this refutes these frontier statements in ZFC;
for the Baire variants, a locally compact Hausdorff space is a Baire space.

The same argument gives a second proof that a contractible linearly ordered space is not meagre
in itself (`not_curated100Frontier7611`), through local compactness and the Baire category
theorem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpLocallyConnectedOrder

private theorem preconnected_of_pathPreconnected {X : Type*} [TopologicalSpace X]
    [h : PathPreconnectedSpace X] : PreconnectedSpace X := by
  by_cases hne : Nonempty X
  · have : PathConnectedSpace X := ⟨hne, h.joined⟩
    infer_instance
  · exact ⟨fun _ _ _ _ _ ⟨x, _, _⟩ _ ↦ (hne ⟨x⟩).elim⟩

private theorem locallyConnected_of_locallyInjectivelyPathConnected {X : Type*} [TopologicalSpace X]
    [LocallyInjectivelyPathConnectedSpace X] : LocallyConnectedSpace X := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_,
    fun ⟨V, ⟨hVo, hxV, _⟩, hVs⟩ ↦ Filter.mem_of_superset (hVo.mem_nhds hxV) hVs⟩⟩⟩
  rw [mem_nhds_iff] at hs
  obtain ⟨U, hUs, hUopen, hxU⟩ := hs
  obtain ⟨V, hVopen, hxV, hVU, hVarc⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open x U hUopen hxU
  have hVpre : PreconnectedSpace V := @preconnected_of_pathPreconnected V _ inferInstance
  have hVconn : IsPreconnected V := isPreconnected_iff_preconnectedSpace.mpr hVpre
  exact ⟨V, ⟨hVopen, hxV, ⟨x, hxV⟩, hVconn⟩, hVU.trans hUs⟩

private theorem preconnected_of_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [hfp : FixedPointProperty X] : PreconnectedSpace X := by
  classical
  refine ⟨fun U V hU hV hcov ⟨u, _, huU⟩ ⟨v, _, hvV⟩ ↦ ?_⟩
  by_contra hdisj
  have hUV : Disjoint U V := by
    rw [Set.disjoint_left]
    intro x hxU hxV
    exact hdisj ⟨x, trivial, hxU, hxV⟩
  let f : X → X := fun x ↦ if x ∈ U then v else u
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro s _
    by_cases hv : v ∈ s <;> by_cases hu : u ∈ s
    · have : f ⁻¹' s = univ := by
        ext x; simp only [mem_preimage, f, mem_univ, iff_true]; split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · have : f ⁻¹' s = U := by
        ext x; simp only [mem_preimage, f]; split_ifs with hx <;> simp [hx, hv, hu]
      rw [this]; exact hU
    · have : f ⁻¹' s = V := by
        ext x
        simp only [mem_preimage, f]
        split_ifs with hx
        · simp only [hv, false_iff]
          exact fun hxV ↦ Set.disjoint_left.mp hUV hx hxV
        · simp only [hu, true_iff]
          rcases hcov (mem_univ x) with h1 | h2
          · exact (hx h1).elim
          · exact h2
      rw [this]; exact hV
    · have : f ⁻¹' s = ∅ := by
        ext x; simp only [mem_preimage, f, mem_empty_iff_false, iff_false]; split_ifs <;> assumption
      rw [this]; exact isOpen_empty
  obtain ⟨x, hx⟩ := hfp.out f hf_cont
  dsimp only [f] at hx
  split_ifs at hx with hxU
  · subst hx; exact Set.disjoint_left.mp hUV hxU hvV
  · subst hx; exact hxU huU

/-- Refutation of `TBE-OP-6998`: every locally arc-connected LOTS is locally connected, hence
locally compact. -/
theorem not_curated100Frontier6998 : ¬ Curated100Frontier6998 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : LocallyConnectedSpace X := locallyConnected_of_locallyInjectivelyPathConnected
  exact hnot (@locallyCompactSpace_of_locallyConnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7002`: every arc-connected LOTS is preconnected, hence locally
compact. -/
theorem not_curated100Frontier7002 : ¬ Curated100Frontier7002 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_pathPreconnected
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7391`: every contractible LOTS is preconnected, hence locally
compact. -/
theorem not_curated100Frontier7391 : ¬ Curated100Frontier7391 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance)

/-- Refutation of `TBE-OP-7398`: every preconnected LOTS is locally compact. -/
theorem not_curated100Frontier7398 : ¬ Curated100Frontier7398 := by
  rintro ⟨X, _, hP, ⟨o, ho⟩, hnot⟩
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho hP)

/-- Refutation of `TBE-OP-8440`: every LOTS with the fixed-point property is preconnected, hence
locally compact. -/
theorem not_curated100Frontier8440 : ¬ Curated100Frontier8440 := by
  rintro ⟨X, _, hFP, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_fixedPointProperty
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7518`: every arc-connected LOTS is locally compact Hausdorff, hence
Baire. -/
theorem not_curated100Frontier7518 : ¬ Curated100Frontier7518 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_pathPreconnected
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7611`: every contractible LOTS is nonempty and locally compact Hausdorff,
hence Baire, hence non-meagre in itself. -/
theorem not_curated100Frontier7611 : ¬ Curated100Frontier7611 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance
  have : BaireSpace X := inferInstance
  exact hnot (not_isMeagre_univ_of_baireSpace (X := X))

/-- Refutation of `TBE-OP-7615`: every contractible LOTS is locally compact Hausdorff, hence
Baire. -/
theorem not_curated100Frontier7615 : ¬ Curated100Frontier7615 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8033`: every locally arc-connected LOTS is locally compact Hausdorff,
hence Baire. -/
theorem not_curated100Frontier8033 : ¬ Curated100Frontier8033 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : LocallyConnectedSpace X := locallyConnected_of_locallyInjectivelyPathConnected
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_locallyConnectedSpace_orderTopology X _ o ho _
  exact hnot inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOpLocallyConnectedOrder
