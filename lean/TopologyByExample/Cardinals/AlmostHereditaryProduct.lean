/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.AlmostHereditaryDegree
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# Almost hereditary Lindelöf degree of a product

For each member of a network in the second factor take the largest
open horizontal part of a rectangle contained in each given open set.
Select by closures in the first factor for each network member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

/-- A product estimate using only the network weight of the second factor. -/
theorem almostHereditaryLindelof_prod_le (X Y : Type u) [TopologicalSpace X]
    [TopologicalSpace Y] : almostHereditaryLindelof (X × Y) ≤
      max (almostHereditaryLindelof X) (networkWeight Y) := by
  have hκ := (aleph0_le_almostHereditaryLindelof X).trans (le_max_left _ (networkWeight Y))
  refine (almostHereditaryLindelof_le_iff hκ).mpr fun U ho ↦ ?_
  obtain ⟨N, hn, hm⟩ := exists_network_mk_le_networkWeight Y
  let V (n : N) (i : U) := interior {x : X | ∀ y ∈ n.val, (x, y) ∈ i.val}
  choose A ha hc using fun n : N ↦
    almostHereditaryLindelof_select (V n) (fun _ ↦ isOpen_interior)
  refine ⟨Subtype.val '' (⋃ n, A n), image_subset_iff.mpr (fun i _ ↦ i.property),
    mk_image_le.trans (mk_iUnion_le_of_bounds hκ (hm.trans (le_max_right ..))
      (fun n ↦ (ha n).trans (le_max_left ..))), ?_⟩
  rintro ⟨x, y⟩ hp
  obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp hp
  obtain ⟨s, hs, t, ht, hst⟩ := mem_nhds_prod_iff.mp ((ho u hu).mem_nhds hpu)
  obtain ⟨v, hv, hy, hvt⟩ := hn y _ isOpen_interior (mem_interior_iff_mem_nhds.mpr ht)
  let n : N := ⟨v, hv⟩
  have hx : x ∈ V n ⟨u, hu⟩ := mem_interior_iff_mem_nhds.mpr
    (Filter.mem_of_superset hs fun a ha b hb ↦ hst (show (a, b) ∈ s ×ˢ t from
      ⟨ha, interior_subset (hvt hb)⟩))
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc n (mem_iUnion.mpr ⟨⟨u, hu⟩, hx⟩))
  refine mem_iUnion₂.mpr ⟨i.val, mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hi⟩), ?_⟩
  have hs : V n i ×ˢ n.val ⊆ i.val := fun p hp ↦ interior_subset hp.1 p.2 hp.2
  apply closure_mono hs
  rw [closure_prod_eq]
  exact ⟨hxi, subset_closure hy⟩

end TopologyByExample.Cardinals
