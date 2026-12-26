/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.Regular

/-!
# An obstruction criterion for plane connectedness

Let A meet every vertical and every closed set whose horizontal
projection contains an interval. It is dense. In any separation the
two disjoint open sets have intersecting projections, so the closed
complement of their union projects onto a nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function

namespace TopologyByExample.VerticalPairs

theorem connected_of_hits {A : Set (ℝ × ℝ)} (hf : ∀ x, ∃ y, (x, y) ∈ A)
    (hh : ∀ F : Set (ℝ × ℝ), IsClosed F → (interior (Prod.fst '' F)).Nonempty →
      (F ∩ A).Nonempty) : IsConnected A := by
  obtain ⟨y, hy⟩ := hf 0
  refine ⟨⟨_, hy⟩, ?_⟩
  rintro U V hu hv hcov ⟨p, _, hp⟩ ⟨q, _, hq⟩
  by_contra h
  have hd : Disjoint U V := by
    refine disjoint_left.mpr fun x xu xv ↦ ?_
    obtain ⟨F, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((hu.inter hv).mem_nhds ⟨xu, xv⟩)
    have hi : (interior (Prod.fst '' F)).Nonempty :=
      ⟨x.1, interior_maximal (image_mono interior_subset) (isOpenMap_fst _ isOpen_interior)
        (mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hn))⟩
    obtain ⟨z, hz, ha⟩ := hh F hc hi
    exact h ⟨z, ha, hs hz⟩
  have hcov' : univ ⊆ (Prod.fst '' U) ∪ (Prod.fst '' V) := by
    intro x _
    obtain ⟨z, hz⟩ := hf x
    rcases hcov hz with hu' | hv'
    · exact Or.inl ⟨_, hu', rfl⟩
    exact Or.inr ⟨_, hv', rfl⟩
  have hi : (interior (Prod.fst '' (U ∪ V)ᶜ)).Nonempty := by
    obtain ⟨x, _, hx⟩ := isPreconnected_univ _ _ (isOpenMap_fst _ hu)
      (isOpenMap_fst _ hv) hcov' ⟨_, trivial, p, hp, rfl⟩ ⟨_, trivial, q, hq, rfl⟩
    refine ⟨x, interior_maximal ?_ ((isOpenMap_fst _ hu).inter (isOpenMap_fst _ hv)) hx⟩
    rintro _ ⟨⟨⟨a, b⟩, hb, rfl⟩, ⟨⟨a', c⟩, hc, he⟩⟩
    dsimp only at he ⊢
    subst a'
    let w : ℝ → ℝ × ℝ := fun t ↦ (a, t)
    have hw : Continuous w := continuous_const.prodMk continuous_id
    by_contra hn
    have hcover : univ ⊆ w ⁻¹' U ∪ w ⁻¹' V := by
      intro t _
      by_contra ht
      exact hn ⟨w t, ht, rfl⟩
    obtain ⟨t, -, ht, ht'⟩ := isPreconnected_univ _ _ (hu.preimage hw) (hv.preimage hw)
      hcover ⟨b, trivial, hb⟩ ⟨c, trivial, hc⟩
    exact disjoint_left.mp hd ht ht'
  obtain ⟨z, hz, ha⟩ := hh _ (hu.union hv).isClosed_compl hi
  exact hz (hcov ha)

end TopologyByExample.VerticalPairs
