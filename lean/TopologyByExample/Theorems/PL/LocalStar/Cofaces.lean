/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Manifold.Purity
public import TopologyByExample.Theorems.PL.Local.Link
public import TopologyByExample.Theorems.PL.Realization.Subdivision

/-!
# Charts at the barycentres of cofaces

A chart at a single barycentre determines the homotopy type of the
corresponding space of directions. When chart dimensions agree on the
maximal cofaces, the simplicial link is pure in the expected dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open ContinuousMap LocalModels

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}

/-- A normed space chart at the barycentre of a face identifies its space
of directions up to homotopy. -/
theorem directions_of_at_barycentre {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (p : K.faces) [Fintype ↥(Set.Iio p ∪ Set.Ioi p)] (h : At (barycentre p) E) :
    Nonempty (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p) ≃ₕ Metric.sphere (0 : E) 1) := by
  let := Fintype.ofFinite K.faces
  apply homotopyEquiv_link_of_at
  have hx : At (subdivisionHomeomorph K (McCord.Realization.vertex p)) E := by
    rwa [subdivisionHomeomorph_vertex]
  simpa only [Homeomorph.symm_apply_apply] using hx.map (subdivisionHomeomorph K).symm

/-- The link is pure if all maximal cofaces have charts of a common
dimension at their barycentres. -/
theorem pure_link_of_barycentre_charts [DecidableEq V] {n : ℕ} {p : Finset V}
    (h : ∀ q : K.faces, p ⊆ q.val → Maximal (· ∈ K) q.val →
      At (barycentre q) (Fin n → ℝ)) :
    ∀ s ∈ link K p, ∃ t ∈ link K p, t.card = n + 1 - p.card ∧ s ⊆ t := by
  intro s hs
  obtain ⟨hne, hd, hu⟩ := mem_link.mp hs
  obtain ⟨t, hst, ht⟩ := Finite.exists_le_maximal (p := fun t ↦ t ∈ K) hu
  obtain ⟨hpt, hst'⟩ := union_subset_iff.mp hst
  let q : K.faces := ⟨t, ht.1⟩
  have hcard := card_maximal_face ht (x := barycentre q) (support_barycentre q)
    (h q hpt ht)
  have he : s ⊆ t \ p := subset_sdiff.mpr ⟨hst', hd⟩
  refine ⟨t \ p, mem_link.mpr ⟨hne.mono he, disjoint_sdiff_self_left, ?_⟩,
    (card_sdiff_of_subset hpt).trans (congrArg (· - p.card) hcard), he⟩
  rw [union_sdiff_of_subset hpt]
  exact ht.1

end TopologyByExample.PL
