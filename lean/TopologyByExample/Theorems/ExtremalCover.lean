/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PseudoExtremal
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Two consequences of clopen closures in extremally disconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- Every connected open neighbourhood in a scattered extremally disconnected
space contains a point specialising to all its members. -/
theorem locallyPathConnected_of_extremallyDisconnected_scattered_locallyConnected
    [ScatteredSpace X] [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun x U hu hx ↦ ?_
  obtain ⟨V, ⟨ho, hxv, hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hu.mem_nhds hx)
  obtain ⟨y, hy, W, hw, he⟩ := ScatteredSpace.exists_isolated hc.nonempty
  have hm : {y} ∈ 𝓝 y := mem_of_superset (inter_mem hw (ho.mem_nhds hy)) he
  have hi : IsOpen ({y} : Set X) := isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact hm)
  have hd : V ⊆ closure {y} := hc.isPreconnected.subset_isClopen
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ hi⟩ ⟨y, hy, subset_closure rfl⟩
  have hj (z : X) (hz : z ∈ V) : JoinedIn U y z :=
    (specializes_iff_mem_closure.mpr (hd hz)).joinedIn (hs hy) (hs hz)
  exact mem_of_superset (ho.mem_nhds hxv) fun z hz ↦ (hj x hxv).symm.trans (hj z hz)

/-- In an extremally disconnected countably paracompact space, pseudocompactness
forces countable compactness. -/
theorem countablyCompact_of_extremallyDisconnected_countablyParacompact_pseudocompact
    [CountablyParacompactSpace X] [PseudocompactSpace X] : CountablyCompactSpace X := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.mpr fun U ho hc ↦ ?_⟩
  let F (n : ℕ) := (⋃ i ∈ Iic n, U i)ᶜ
  have hf (n) : IsClosed (F n) := (isOpen_biUnion fun i _ ↦ ho i).isClosed_compl
  have ha : Antitone F := fun _ _ h ↦ compl_subset_compl.mpr (biUnion_subset_biUnion_left
    (Iic_subset_Iic.mpr h))
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
    exact mem_iInter.mp hx i (mem_biUnion (mem_Iic.mpr le_rfl) hi)
  obtain ⟨G, hg, hs, ham, hem⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hf ha he
  by_contra hn
  have hne (n : ℕ) : (closure (G n)).Nonempty := by
    by_contra h
    exact hn ⟨Iic n, finite_Iic _, fun x _ ↦ Classical.byContradiction fun hx ↦
      h ⟨x, subset_closure (hs n hx)⟩⟩
  exact (PseudocompactSpace.clopen_intersection (fun n ↦ closure (G n))
    (fun n ↦ ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (hg n)⟩)
    hne (fun _ _ h ↦ closure_mono (ham h))).ne_empty hem

end TopologyByExample
