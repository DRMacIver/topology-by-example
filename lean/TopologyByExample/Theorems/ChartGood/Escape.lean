/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartGood.Stability
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Long nets and complete uniformities

A continuous map on a conditionally complete order in which every
countable set is bounded above gives a Cauchy net for every compatible
uniformity of the target. In a Dieudonné complete target it converges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

variable {L X : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
  [OrderTopology L] [Nonempty L] (bound : ∀ S : Set L, S.Countable → BddAbove S)

include bound

/-- Every continuous map defines a Cauchy net along the order. -/
theorem long_cauchy [UniformSpace X] {f : L → X} (hf : Continuous f) : CauchySeq f := by
  refine uniformity_hasBasis_open.cauchy_iff.mpr ⟨inferInstance, ?_⟩
  intro U h
  let g (p : L × L) := (f p.1, f p.2)
  have hg : Continuous g := (hf.comp continuous_fst).prodMk (hf.comp continuous_snd)
  have hd : diagonal L ⊆ g ⁻¹' U := by
    rintro ⟨x, y⟩ (he : x = y)
    subst y
    change (f x, f x) ∈ U
    exact refl_mem_uniformity h.1
  obtain ⟨a, ha⟩ := final_square bound (h.2.preimage hg) hd
  refine ⟨f '' Ici a, image_mem_map (Ici_mem_atTop _), ?_⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact ha (show (x,y) ∈ Ici a ×ˢ Ici a from ⟨hx, hy⟩)

/-- Every continuous map from the order to a Dieudonné complete
space converges at its upper end. -/
theorem long_limit [TopologicalSpace X] [h : DieudonneCompleteSpace X] {f : L → X}
    (hf : Continuous f) : ∃ x, Tendsto f atTop (𝓝 x) := by
  obtain ⟨u, ht, hc⟩ := h.out
  cases ht
  let := u
  exact cauchySeq_tendsto_of_complete (long_cauchy bound hf)

/-- A space with a long ordered retract cannot be Dieudonné complete. -/
theorem not_complete_of_retract [NoMaxOrder L] [TopologicalSpace X]
    {i : L → X} {p : X → L} (hi : Continuous i) (hp : Continuous p) (he : LeftInverse p i) :
    ¬ DieudonneCompleteSpace X := by
  intro h
  obtain ⟨x, hx⟩ := long_limit bound hi
  obtain ⟨b, hb⟩ := exists_gt (p x)
  obtain ⟨t, ht, ht'⟩ := ((eventually_ge_atTop b).and
    (((hp.tendsto x).comp hx).eventually (gt_mem_nhds hb))).exists
  exact (ht.trans_eq (he t).symm).not_gt ht'

end TopologyByExample.ChartGood
