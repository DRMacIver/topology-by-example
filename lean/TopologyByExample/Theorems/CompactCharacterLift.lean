/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseTypeCriteria
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Pulling back compact witnesses with finite exceptions

Assume neighbourhoods of fibres contain the preimages of neighbourhoods
apart from finitely many points. Replacing a compact set by its saturation
then allows all the exceptions to be avoided.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {p : Y → X}

/-- A neighbourhood of a saturated preimage contains a preimage neighbourhood
if neighbourhoods of fibres contain lifts up to finite exceptions. -/
theorem nhdsSet_preimage_saturation (hc : Continuous p)
    (hf : ∀ x : X, ∀ W : Set Y, IsOpen W → p ⁻¹' {x} ⊆ W →
      ∃ U ∈ 𝓝 x, (p ⁻¹' U \ W).Finite) (K : Set X) :
    𝓝ˢ (p ⁻¹' saturation K) = comap p (𝓝ˢ K) := by
  refine le_antisymm (fun W hw ↦ ?_) (fun W hw ↦ ?_)
  · obtain ⟨U, hu, hs⟩ := mem_comap.mp hw
    obtain ⟨V, hv, hkv, hvu⟩ := mem_nhdsSet_iff_exists.mp hu
    exact mem_of_superset ((hv.preimage hc).mem_nhdsSet.mpr
      (preimage_mono (show saturation K ⊆ V from fun _ h ↦ h V ⟨hv, hkv⟩)))
        ((preimage_mono hvu).trans hs)
  obtain ⟨V, hv, hk, hs⟩ := mem_nhdsSet_iff_exists.mp hw
  refine mem_comap.mpr ⟨(p '' Vᶜ)ᶜ, mem_nhdsSet_iff_forall.mpr fun x hx ↦ ?_,
    fun y hy ↦ hs (Classical.byContradiction fun hn ↦ hy ⟨y, hn, rfl⟩)⟩
  obtain ⟨U, hu, ht⟩ := hf x V hv (preimage_mono
    (singleton_subset_iff.mpr (subset_saturation K hx)) |>.trans hk)
  let F := ⋃ y ∈ p ⁻¹' U \ V, closure ({p y} : Set X)
  have hF : IsClosed F := ht.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hx' : x ∉ F := by
    intro h
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    exact hy.2 (hk (mem_saturation_iff.mpr ⟨x, hx, hxy⟩))
  refine mem_of_superset (inter_mem hu (hF.isOpen_compl.mem_nhds hx')) ?_
  rintro _ ⟨hz, hn⟩ ⟨y, hy, rfl⟩
  exact hn (mem_iUnion₂.mpr ⟨y, ⟨hz, hy⟩, subset_closure rfl⟩)

/-- Countable type pulls back under compact-preimage maps with finitely many exceptions
to lifting neighbourhoods of fibres. -/
theorem CountableTypeSpace.preimage_finite_exceptions (h : CountableTypeSpace X)
    (hc : Continuous p) (hp : ∀ K, IsCompact K → IsCompact (p ⁻¹' K))
    (hf : ∀ x : X, ∀ W : Set Y, IsOpen W → p ⁻¹' {x} ⊆ W →
      ∃ U ∈ 𝓝 x, (p ⁻¹' U \ W).Finite) : CountableTypeSpace Y := by
  intro K hk
  obtain ⟨L, hs, hl, hb⟩ := h _ (hk.image hc)
  refine ⟨_, image_subset_iff.mp (hs.trans (subset_saturation L)),
    hp _ (IsCompact.saturation hl), ?_⟩
  rw [nhdsSet_preimage_saturation hc hf]
  infer_instance

/-- The same pullback argument applies to a compact witness through a single point. -/
theorem PointwiseCountableType.preimage_finite_exceptions (h : PointwiseCountableType X)
    (hc : Continuous p) (hp : ∀ K, IsCompact K → IsCompact (p ⁻¹' K))
    (hf : ∀ x : X, ∀ W : Set Y, IsOpen W → p ⁻¹' {x} ⊆ W →
      ∃ U ∈ 𝓝 x, (p ⁻¹' U \ W).Finite) : PointwiseCountableType Y := by
  intro y
  obtain ⟨L, hy, hl, hb⟩ := h (p y)
  refine ⟨p ⁻¹' saturation L, subset_saturation L hy, hp _ (IsCompact.saturation hl), ?_⟩
  rw [nhdsSet_preimage_saturation hc hf]
  infer_instance

end TopologyByExample
