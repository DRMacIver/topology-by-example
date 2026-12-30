/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Theorems.SparseTwin083

/-!
# Cellularity and tightness control density in nodec spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Inside any prescribed open set find another open set contained
in the closure of at most t(X) points. -/
theorem patch (hn : NodecSpace X) {U : Set X} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ V : Set X, V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧
      ∃ D : Set X, #D ≤ tightness X ∧ V ⊆ closure D := by
  obtain ⟨x, hx⟩ := hu
  by_cases h : x ∈ closure (U \ {x})
  · obtain ⟨D, hs, hm, hd⟩ := (tightness_le_iff (aleph0_le_tightness X)).mp le_rfl
      (U \ {x}) x h
    have he : (interior (closure D)).Nonempty := by
      apply ne_empty_iff_nonempty.mp
      intro he
      exact (hs ((hn D he).closure_eq ▸ hd)).2 rfl
    obtain ⟨y, hy⟩ := he
    obtain ⟨z, hz, hzd⟩ := mem_closure_iff.mp (interior_subset hy)
      (interior (closure D)) isOpen_interior hy
    exact ⟨_, inter_subset_left, ho.inter isOpen_interior, ⟨z, (hs hzd).1, hz⟩, D, hm,
      inter_subset_right.trans interior_subset⟩
  refine ⟨_, inter_subset_left, ho.inter isClosed_closure.isOpen_compl, ⟨x, hx, h⟩,
    {x}, by rw [mk_singleton]; exact one_le_aleph0.trans (aleph0_le_tightness X), ?_⟩
  exact fun y hy ↦ subset_closure (by_contra fun he ↦ hy.2 (subset_closure ⟨hy.1, he⟩))

/-- A maximal cellular family of such patches gives the density bound. -/
theorem density_bound (hn : NodecSpace X) :
    density X ≤ max (cellularity X) (tightness X) := by
  let F := {V : Set X | IsOpen V ∧ V.Nonempty ∧
    ∃ D : Set X, #D ≤ tightness X ∧ V ⊆ closure D}
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hc : #M ≤ cellularity X :=
    mk_le_cellularity (fun _ h ↦ ⟨(hm h).1, (hm h).2.1⟩) hd
  choose D hD hs using fun i : M ↦ (hm i.property).2.2
  have hk : ℵ₀ ≤ max (cellularity X) (tightness X) :=
    (aleph0_le_cellularity X).trans (le_max_left _ _)
  refine (density_le_iff hk).mpr ⟨⋃ i, D i, ?_, mk_iUnion_le_of_bounds hk
    (hc.trans (le_max_left _ _)) (fun i ↦ (hD i).trans (le_max_right _ _))⟩
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  by_contra hu'
  obtain ⟨V, hv, hvo, hvn, he⟩ := patch hn ho hu
  have dis (W : Set X) (hw : W ∈ M) : Disjoint V W := by
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    obtain ⟨z, hz, hm⟩ := mem_closure_iff.mp (hs ⟨W, hw⟩ hy') U ho (hv hy)
    exact hu' ⟨z, hz, mem_iUnion.mpr ⟨_, hm⟩⟩
  have h := hmax V ⟨hvo, hvn, he⟩ dis
  exact (not_nonempty_iff_eq_empty.mpr (disjoint_self.mp (dis V h))) hvn

theorem separable [CountablyTightSpace X] (hn : NodecSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : SeparableSpace X := by
  have h := density_bound hn
  rw [cellularity_eq_aleph0_iff.mpr hc, tightness_eq_aleph0_iff.mpr inferInstance,
    max_self] at h
  exact density_eq_aleph0_iff.mp (h.antisymm (aleph0_le_density X))

end TopologyByExample.NodecDensity
