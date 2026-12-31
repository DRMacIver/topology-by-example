/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Suslinian
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Dispersion sets and sections with countable fibres

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ}

/-- A countable dispersion set meets every nondegenerate subcontinuum. -/
theorem suslinian_of_dispersion [HasCountableDispersionSet K] : Suslinian K := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := K)
  intro ι A ha hb
  have hm (i) : ∃ z : D, z.val.val ∈ A i := by
    obtain ⟨hs, _, hc, x, hx, y, hy, hxy⟩ := hb i
    by_contra! hn
    let C : Set K := Subtype.val ⁻¹' A i
    have hc' : IsPreconnected C := by
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      rw [image_preimage_eq_of_subset (by simpa using hs)]
      exact hc.isPreconnected
    have hsub : C ⊆ Dᶜ := fun z hz h ↦ hn ⟨z, h⟩ hz
    have hsmall := ht C hsub hc'
    exact hxy (congrArg Subtype.val
      (hsmall (show (⟨x, hs hx⟩ : K) ∈ C from hx) (show (⟨y, hs hy⟩ : K) ∈ C from hy)))
  choose z hz using hm
  let : Countable D := hd
  refine Function.Injective.countable (f := z) fun i j he ↦ ?_
  by_contra hne
  exact disjoint_left.mp (ha hne) (hz i) (he ▸ hz j)

/-- Countable dispersion suffices for a nonseparating plane continuum. -/
theorem property_of_dispersion (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) [HasCountableDispersionSet K] : FixedPointProperty K :=
  property_of_suslinian hk hc ho suslinian_of_dispersion

/-- One point and its image force every separating level of every
continuous real-valued function to have uncountable fibres. -/
theorem uncountable_levels (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hd : Dense Kᶜ) {f : K → K} (hf : Continuous f)
    (hn : ∀ x, f x ≠ x) :
    ∃ x : K, ∀ p : ℂ → ℝ, Continuous p → ∀ t ∈ Ioo (p x) (p (f x)),
      ¬(K ∩ p ⁻¹' {t}).Countable := by
  obtain ⟨x, hx⟩ := forced_crossings hk hc ho hd hf hn
  refine ⟨x, ?_⟩
  intro p hp t ht ht'
  obtain ⟨ι, hi, A, ha, hb⟩ := hx _ _ (isOpen_lt hp continuous_const)
    (isOpen_lt continuous_const hp) ht.1 ht.2
  have hex (i) : ∃ z ∈ A i, p z = t := by
    obtain ⟨_, _, hC, ⟨y, hy, hy'⟩, z, hz, hz'⟩ := hb i
    exact hC.isPreconnected.intermediate_value hy hz hp.continuousOn
      ⟨(show p y < t from hy').le, (show t < p z from hz').le⟩
  choose z hz he using hex
  let g : ι → ↥(K ∩ p ⁻¹' {t}) := fun i ↦ ⟨z i, (hb i).1 (hz i), he i⟩
  let : Countable ↥(K ∩ p ⁻¹' {t}) := ht'
  refine hi (Function.Injective.countable (f := g) fun i j hij ↦ ?_)
  by_contra hne
  have he' : z i = z j := congrArg Subtype.val hij
  exact disjoint_left.mp (ha hne) (hz i) (he' ▸ hz j)

end TopologyByExample.PlanarLipschitz
