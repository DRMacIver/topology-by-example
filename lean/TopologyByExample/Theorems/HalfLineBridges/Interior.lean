/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.CantorCopies
import TopologyByExample.Theorems.HalfLineBridges.Routes
import Mathlib.Order.Interval.Set.IsoIoo

/-!
# An open line in a nonempty space with half-line charts

Every nonempty open set in the model contains a positive open
interval. This gives a copy of the Cantor set without additional
separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bends

theorem within {a b : ℝ} (h : a < b) :
    ∃ f : ℝ → ℝ, IsOpenEmbedding f ∧ ∀ t, f t ∈ Ioo a b := by
  let e := orderIsoIooNegOneOne ℝ
  let s := stretch (show (-1 : ℝ) < 1 from lt_trans (neg_lt_zero.mpr zero_lt_one) zero_lt_one)
  let w := s.symm.trans (stretch h)
  have hw : IsOpenEmbedding w := w.toHomeomorph.isOpenEmbedding
  refine ⟨w ∘ Subtype.val ∘ e, hw.comp (isOpen_Ioo.isOpenEmbedding_subtypeVal.comp
    e.toHomeomorph.isOpenEmbedding), fun t ↦ ?_⟩
  have hw₀ : w (-1) = a := by
    have h₀ := s.symm_apply_apply 0
    rw [show s 0 = -1 from stretch_start _] at h₀
    rw [show w (-1) = stretch h (s.symm (-1)) from rfl, h₀, stretch_start]
  have hw₁ : w 1 = b := by
    have h₁ := s.symm_apply_apply 1
    rw [show s 1 = 1 from stretch_end _] at h₁
    rw [show w 1 = stretch h (s.symm 1) from rfl, h₁, stretch_end]
  exact ⟨hw₀.symm.trans_lt (w.strictMono (e t).property.1),
    (w.strictMono (e t).property.2).trans_eq hw₁⟩

variable {Y : Type*} [TopologicalSpace Y]

theorem interior_chart (h : LocalModels.Charts Y (Ici (0 : ℝ))) (x : Y) :
    ∃ f : ℝ → Y, IsOpenEmbedding f := by
  obtain ⟨e, hx⟩ := h.out x
  obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp e.open_target
  have hy : (e x : ℝ) ∈ V := show e x ∈ Subtype.val ⁻¹' V from he.symm ▸ e.map_source hx
  obtain ⟨l, b, ht, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hy)
  obtain ⟨f, hf, hsub⟩ := within ht.2
  let g : ℝ → e.target := fun t ↦
    ⟨⟨f t, (e x).property.trans (hsub t).1.le⟩, by
      rw [← he]
      exact hs ⟨ht.1.trans (hsub t).1, (hsub t).2⟩⟩
  let j : e.target → ℝ := Subtype.val ∘ Subtype.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hfg : IsOpenEmbedding (j ∘ g) := hf
  have hg : IsOpenEmbedding g := by
    refine ⟨hj.of_comp_iff.mp hfg.isEmbedding, ?_⟩
    have ho := hfg.isOpen_range.preimage hj.continuous
    rwa [range_comp, hj.injective.preimage_image] at ho
  exact ⟨_, e.open_source.isOpenEmbedding_subtypeVal.comp
    (e.toHomeomorphSourceTarget.symm.isOpenEmbedding.comp hg)⟩

theorem cantor [Nonempty Y] (h : LocalModels.Charts Y (Ici (0 : ℝ))) :
    ContainsCantorSet Y := by
  obtain ⟨f, hf⟩ := interior_chart h (Classical.arbitrary Y)
  exact (ContainsCantorSet.of_polish (X := ℝ) not_countable).embedding hf.isEmbedding

end Bends

end TopologyByExample.HalfLineBridges
