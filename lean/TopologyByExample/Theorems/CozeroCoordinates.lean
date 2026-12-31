/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.CozeroComplements

/-!
# Point-countable cozero bases give embeddings in W-groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EmbedsInWGroup

noncomputable section

open PointGames

variable {X : Type*} [TopologicalSpace X] [T0Space X]

/-- The cozero sets of a family of coordinates detect the topology.
Point-countability places the evaluation map in the Σ-product. -/
theorem of_coordinates {ι : Type*} (f : ι → C(X, ℝ))
    (hb : ∀ (x : X) (U : Set X), U ∈ 𝓝 x → ∃ i, f i x ≠ 0 ∧ {z | f i z ≠ 0} ⊆ U)
    (hc : ∀ x, {i | f i x ≠ 0}.Countable) :
    EmbedsInWGroup X := by
  let e (x : X) (i : ι) := f i x
  have he : IsInducing e := by
    have ce : Continuous e := continuous_pi fun i ↦ (f i).continuous
    refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
      (tendsto_iff_comap.mp (ce.tendsto x)) ?_
    intro s hx
    obtain ⟨i, hi, hs⟩ := hb x s hx
    exact mem_comap.mpr ⟨(fun v : ι → ℝ ↦ v i) ⁻¹' ({0}ᶜ : Set ℝ),
      (continuous_apply i).continuousAt.preimage_mem_nhds
        (isClosed_singleton.isOpen_compl.mem_nhds hi), hs⟩
  obtain ⟨g, hg⟩ := lift_sigma he.isEmbedding hc
  have := sigma_wgroup (Γ := ι)
  exact of_embedding hg

/-- In a perfectly normal space every open set is a cozero set. -/
theorem of_perfect_point_countable [PerfectlyNormalSpace X] (h : HasPointCountableBase X) :
    EmbedsInWGroup X := by
  classical
  obtain ⟨B, hb, hc⟩ := h
  have realise (b : B) : ∃ f : C(X, ℝ), ∀ x : X, f x ≠ 0 ↔ x ∈ b.val := by
    obtain ⟨f, hf, he⟩ := isZeroSet_of_closed_perfectlyNormal (hb.isOpen b.property).isClosed_compl
    refine ⟨⟨f, hf⟩, fun x ↦ ?_⟩
    have h0 : f x = 0 ↔ x ∉ b.val := Set.ext_iff.mp he _
    exact (not_congr h0).trans not_not
  choose f hf using realise
  refine of_coordinates f (fun x s hs ↦ ?_) (fun x ↦ ?_)
  · obtain ⟨b, h, hx, hbs⟩ := hb.mem_nhds_iff.mp hs
    exact ⟨⟨b, h⟩, (hf _ _).mpr hx, fun z hz ↦ hbs ((hf _ _).mp hz)⟩
  · apply ((hc x).preimage (show Function.Injective (Subtype.val : B → Set X) from
      Subtype.val_injective)).mono
    intro b h
    exact ⟨b.property, (hf b x).mp h⟩

end

end TopologyByExample.EmbedsInWGroup
