/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartWGroup.Arc
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractHoles

/-!
# A closed planar ray does not separate the plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

/-- A compact planar set has connected complement if it is contractible
or if it is both locally path connected and simply connected. -/
theorem compact_complement {K : Set ℂ} (hk : IsCompact K)
    (h : ContractibleSpace K ∨ (LocallyPathConnectedSpace K ∧ SimplyConnectedSpace K)) :
    IsConnected Kᶜ := by
  rcases h with h | ⟨h,h'⟩
  · exact isConnected_compl_of_contractibleSpace hk
  exact isConnected_compl_of_simplyConnectedSpace hk

private theorem omitted {r : Ioc (0 : ℝ) 1 → ℂ} (hr : IsEmbedding r) :
    ∃ y, y ∉ range r := by
  by_contra! hs
  let e := hr.toHomeomorphOfSurjective (show Surjective r from hs)
  let c : Ioc (0 : ℝ) 1 := ⟨1, zero_lt_one, le_rfl⟩
  obtain ⟨b, hb⟩ := exists_lt c
  obtain ⟨a, ha⟩ := exists_lt b
  have hm : IsConnected ({e b}ᶜ : Set ℂ) :=
    isConnected_compl_of_contractibleSpace isCompact_singleton
  have h := hm.isPreconnected.image e.symm e.symm.continuous.continuousOn
  have he (v) (hv : v ≠ b) : v ∈ e.symm '' ({e b}ᶜ : Set ℂ) :=
    ⟨e v, e.injective.ne hv, e.symm_apply_apply _⟩
  obtain ⟨u, hu, rfl⟩ := h.Icc_subset (he a ha.ne) (he c hb.ne')
    (show b ∈ Icc a c from ⟨ha.le,hb.le⟩)
  exact hu (e.apply_symm_apply u).symm

private theorem invert {r : Ioc (0 : ℝ) 1 → ℂ} (hr : IsClosedEmbedding r)
    {y : ℂ} (hy : y ∉ range r) : IsConnected ((range r)ᶜ ∩ {y}ᶜ) := by
  let K := insert 0 (range fun t ↦ (r t - y)⁻¹)
  obtain ⟨hk, hc⟩ := compactified_arc hr hy
  have hh : IsConnected Kᶜ := isConnected_compl_of_contractibleSpace hk
  let g (w : ℂ) := w⁻¹ + y
  have hg : ContinuousOn g Kᶜ :=
    ((show ContinuousOn id Kᶜ from continuousOn_id).inv₀ fun _ hw h ↦
      hw (.inl h)).add continuousOn_const
  have he : g '' Kᶜ = (range r)ᶜ ∩ {y}ᶜ := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩
      have hrw : (g w - y)⁻¹ = w := by simp [g]
      constructor
      · rintro ⟨t, ht⟩
        exact hw (.inr ⟨t, (congrArg (fun z ↦ (z - y)⁻¹) ht).trans hrw⟩)
      intro hz
      change g w = y at hz
      rw [hz, sub_self, inv_zero] at hrw
      exact hw (.inl hrw.symm)
    rintro ⟨hz, hy'⟩
    refine ⟨(z - y)⁻¹, ?_, by simp [g]⟩
    rintro (h | ⟨t, h⟩)
    · exact inv_ne_zero (sub_ne_zero.mpr (show z ≠ y from hy')) h
    exact hz ⟨t, sub_left_inj.mp (inv_inj.mp h)⟩
  exact he ▸ hh.image g hg

/-- The complement of a closed embedded half-open interval in the
complex plane is connected. -/
theorem ray_complement {r : Ioc (0 : ℝ) 1 → ℂ} (hr : IsClosedEmbedding r) :
    IsConnected (range r)ᶜ := by
  obtain ⟨y, hy⟩ := omitted hr.isEmbedding
  exact (invert hr hy).subset_closure inter_subset_left
    ((dense_compl_singleton y).open_subset_closure_inter hr.isClosed_range.isOpen_compl)

end TopologyByExample.ChartWGroup
