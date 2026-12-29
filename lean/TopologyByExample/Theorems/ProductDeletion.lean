/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PuncturedProducts
import Mathlib.Topology.Separation.Connected

/-!
# Connectedness after deleting points from a product

If the surviving set contains a full column and a dense family of full rows,
their union is preconnected and dense in the product. For two nontrivial
connected T₁ spaces this applies to every finite deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [PreconnectedSpace X] [PreconnectedSpace Y] {S : Set (X × Y)}

/-- The omitted points miss a column and a dense family of rows. -/
theorem isPreconnected_of_dense_compl_snd [Nonempty Y]
    (hx : (Prod.fst '' Sᶜ)ᶜ.Nonempty) (hy : Dense (Prod.snd '' Sᶜ)ᶜ) :
    IsPreconnected S := by
  have h := isPreconnected_prod_cross isPreconnected_univ isPreconnected_univ
    (subset_univ _) (subset_univ _) hx hy.nonempty
  refine h.subset_closure (union_subset ?_ ?_)
    (fun p _ ↦ (dense_univ.prod hy).mono subset_union_left p)
  · exact fun p hp ↦ not_not.mp fun hn ↦ hp.2 ⟨p, hn, rfl⟩
  · exact fun p hp ↦ not_not.mp fun hn ↦ hp.1 ⟨p, hn, rfl⟩

/-- Finitely many points cannot disconnect a product of two nontrivial
preconnected T₁ spaces. -/
theorem isPreconnected_of_finite_compl_prod [T1Space X] [T1Space Y]
    [Nontrivial X] [Nontrivial Y] (hs : Sᶜ.Finite) : IsPreconnected S := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : ConnectedSpace Y := ⟨inferInstance⟩
  have hx : Dense (Prod.fst '' Sᶜ)ᶜ := by
    simpa only [Set.sdiff_eq, univ_inter] using dense_univ.sdiff_finite (hs.image Prod.fst)
  apply isPreconnected_of_dense_compl_snd hx.nonempty
  simpa only [Set.sdiff_eq, univ_inter] using dense_univ.sdiff_finite (hs.image Prod.snd)

end TopologyByExample
