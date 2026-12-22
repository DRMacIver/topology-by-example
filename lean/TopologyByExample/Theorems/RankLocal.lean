/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankCover
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contractible neighbourhoods of bounded rank labellings

Add a labelled coordinate from the constant tail to any finite intersection
of tests around a word. This gives charts with at least one test as a local
basis. When those charts are contractible, the covering projects suitable
ones homeomorphically to a basis of contractible open sets in the orbit space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RankLabels

variable {G : Type}

private theorem chart_isOpen (T : Finset ℕ) (a : ℕ → G) : IsOpen (chart T a) := by
  have he : chart T a = ⋂ n ∈ T, slice n (a n) := by
    ext x
    simp [chart, slice]
  rw [he]
  exact isOpen_biInter_finset fun n _ ↦ open_slice n (a n)

/-- Every neighbourhood contains a chart around the word prescribing at least one label. -/
theorem chart_refinement {x : Total G} {U : Set (Total G)} (hu : U ∈ 𝓝 x) :
    ∃ (T : Finset ℕ) (a : ℕ → G), T.Nonempty ∧ x ∈ chart T a ∧ chart T a ⊆ U := by
  obtain ⟨m, b, hb⟩ := tail x
  let a (n : ℕ) := (x.val n).getD b
  have ht : (inferInstance : TopologicalSpace (Total G)) =
      generateFrom {V | ∃ n g, V = slice n g} := rfl
  obtain ⟨V, hv, hx, hs⟩ := (isTopologicalBasis_of_subbasis ht).mem_nhds_iff.mp hu
  obtain ⟨F, ⟨hf, hF⟩, rfl⟩ := hv
  have pick (W : F) : ∃ n, W.val = slice n (a n) ∧ x.val n = some (a n) := by
    obtain ⟨n, g, he⟩ := hF W.property
    have hw : x ∈ W.val := hx _ W.property
    rw [he] at hw
    have hg : x.val n = some g := hw
    exact ⟨n, by simp [a, he, hg], by simp [a, hg]⟩
  choose index hidx hlabel using pick
  have : Finite F := hf.to_subtype
  let T := insert m (finite_range index).toFinset
  refine ⟨T, a, Finset.insert_nonempty .., ?_, ?_⟩
  · intro n hn
    rcases Finset.mem_insert.mp hn with rfl | ht
    · simp [a, hb _ le_rfl]
    obtain ⟨W, rfl⟩ := (finite_range index).mem_toFinset.mp ht
    exact hlabel W
  · intro y hy
    apply hs
    intro W hw
    rw [show W = _ from hidx ⟨W, hw⟩]
    exact hy (index ⟨W, hw⟩) (Finset.mem_insert_of_mem ((finite_range index).mem_toFinset.mpr
      (mem_range_self (f := index) ⟨W, hw⟩)))

/-- Contractibility of the nonempty charts gives an open contractible basis upstairs. -/
theorem total_localContractible (h : Tiny G) : LocalHomotopy.LocalContractible (Total G) := by
  intro x U hu
  obtain ⟨T, a, ht, hx, hs⟩ := chart_refinement hu
  exact ⟨chart T a, (chart_isOpen T a).mem_nhds hx, chart_isOpen T a, hs, h T a ht ⟨x, hx⟩⟩

variable [Group G]

/-- Contractible neighbourhoods in covering sheets project homeomorphically to
contractible neighbourhoods of orbits. -/
theorem localContractible (h : Tiny G) : LocalHomotopy.LocalContractible (Space G) := by
  intro y U hu
  obtain ⟨x, rfl⟩ := quotient_covering.surjective y
  obtain ⟨e, hx, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph x
  have hn := inter_mem (e.open_source.mem_nhds hx)
    (quotient_covering.continuous.continuousAt.preimage_mem_nhds hu)
  obtain ⟨V, hv, ho, hs, hc⟩ := total_localContractible h x _ hn
  have hp := (quotient_covering (G := G)).isCoveringMap.isOpenMap
  refine ⟨project '' V, hp.image_mem_nhds hv, hp V ho,
    image_subset_iff.mpr (hs.trans inter_subset_right), ?_⟩
  exact (e.homeomorphOfImageSubsetSource (hs.trans inter_subset_left)
    (show e '' V = project '' V by rw [he])).contractibleSpace_iff.mp hc

/-- Connected open neighbourhoods form a basis. -/
theorem locallyConnected (h : Tiny G) : LocallyConnectedSpace (Space G) := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hu
  obtain ⟨V, hv, ho, hs, hc⟩ := localContractible h x U hu
  exact ⟨V, hs, ho, mem_of_mem_nhds hv, isConnected_iff_connectedSpace.mpr inferInstance⟩

/-- Each orbit has a simply connected neighbourhood. -/
theorem weakLocalSimple (h : Tiny G) : LocalHomotopy.WeakLocalSimple (Space G) :=
  LocalHomotopy.simple_of_weak (LocalHomotopy.weak_of_local (localContractible h))

/-- A contractible neighbourhood has nullhomotopic inclusion in the orbit space. -/
theorem semiContractible (h : Tiny G) : LocalHomotopy.SemiContractible (Space G) :=
  LocalHomotopy.semi_of_weak (LocalHomotopy.weak_of_local (localContractible h))

end TopologyByExample.RankLabels
