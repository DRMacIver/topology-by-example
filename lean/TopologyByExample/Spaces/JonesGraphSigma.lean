/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphVerticalPartition

/-!
# Sigma connectedness of Jones graphs

The first coordinates of the full verticals form disjoint closed
sets. Since they cover all but countably many real numbers, one
class contains every vertical.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open RadialMore

theorem Example.sigma_connected (A : Example) : SigmaConnected A.graph := by
  constructor
  intro f hf
  let F (i) := closure (Subtype.val '' {x : A.graph | f x = i} : Set Plane)
  have hc (i) : IsClosed (F i) := isClosed_closure
  have he (x : A.graph) (i) (hx : x.val ∈ F i) : f x = i :=
    (hf i).closure_subset (closure_subtype.mpr hx)
  have hd (i j) (x) (hx : x ∈ A.graph) (hi : x ∈ F i) (hj : x ∈ F j) : i = j :=
    (he ⟨x, hx⟩ i hi).symm.trans (he ⟨x, hx⟩ j hj)
  have hu : A.graph ⊆ ⋃ i, F i := by
    intro x hx
    exact mem_iUnion.mpr ⟨f ⟨x, hx⟩, subset_closure ⟨⟨x, hx⟩, rfl, rfl⟩⟩
  have ht (i j) (t) (hi : t ∈ fullLines F i) (hj : t ∈ fullLines F j) : i = j := by
    obtain ⟨⟨x, y⟩, hx, rfl⟩ := A.total t
    exact hd _ _ _ hx (hi y) (hj y)
  have : SigmaConnected ℝ := path
  obtain ⟨n, hn⟩ := almost_cover (fullLines F) (full_lines_closed F hc)
    ht (A.almost_full F hc hd hu)
  have hall (x : A.graph) : f x = n :=
    he x n ((show x.val.1 ∈ fullLines F n from hn.symm ▸ mem_univ _) x.val.2)
  exact fun x y ↦ (hall x).trans (hall y).symm

end TopologyByExample.JonesGraph
