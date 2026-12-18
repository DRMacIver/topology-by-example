/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicRefinement
public import TopologyByExample.Theorems.FiniteLocalCover

/-!
# Locally finite refinements on the dyadic tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

variable {F : Filter ℕ} [Fact (F ≤ Filter.cofinite)]

instance : ParacompactSpace (Tree F) := by
  classical
  refine paracompactSpace_of_finite_local_cover fun U ho hc ↦ ?_
  have cov (x : Tree F) : ∃ u ∈ U, x ∈ u := mem_sUnion.mp (hc.symm ▸ mem_univ x)
  choose f hf hx using cov
  rintro (_ | ⟨s,n⟩)
  · obtain ⟨N, hn⟩ := (ho _ (hf tip)).1 (hx tip)
    exact ⟨_, open_tailSet (N+2), tip_mem_tailSet _, {f tip}, finite_singleton _,
      singleton_subset_iff.mpr (hf _), by rw [sUnion_singleton]; exact (closure_tailSet N).trans hn⟩
  let G := (fun m ↦ f (node s m)) '' Icc (n-1) (n+1)
  have hs : G ⊆ U := image_subset_iff.mpr fun _ _ ↦ hf _
  have hb : band (⋃₀ G) s n := fun m hl hr ↦
    mem_sUnion.mpr ⟨_, ⟨m, ⟨hl, hr⟩, rfl⟩, hx _⟩
  obtain ⟨W, hw, hm, hsub⟩ := shrink_band (isOpen_sUnion fun u hu ↦ ho u (hs hu)) s n hb
  exact ⟨W, hw, hm, G, (finite_Icc _ _).image _, hs, hsub⟩

end TopologyByExample.DyadicTree
