/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Dispersion
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Countably many exceptional coordinate sections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {X : Type*} [TopologicalSpace X] {p q : X → ℝ} {S D : Set ℝ}

private theorem equal_of_avoiding {U : Set X} (hc : IsPreconnected U) (hp : Continuous p)
    (hd : Dense D) (h : ∀ x ∈ U, p x ∉ D) {x y} (hx : x ∈ U) (hy : y ∈ U) :
    p x = p y := by
  have hle {z w} (hz : z ∈ U) (hw : w ∈ U) : p z ≤ p w := by
    by_contra! he
    obtain ⟨t, ht, ht'⟩ := hd.inter_open_nonempty (Ioo (p w) (p z)) isOpen_Ioo
      (nonempty_Ioo.mpr he)
    obtain ⟨u, hu, hu'⟩ := hc.intermediate_value hw hz hp.continuousOn ⟨ht.1.le, ht.2.le⟩
    exact h u hu (hu' ▸ ht')
  exact le_antisymm (hle hx hy) (hle hy hx)

/-- Two continuous real coordinates determine points. If the first
has countable fibres except at countably many levels, there is a
countable dispersion set. -/
theorem dispersion_of_sections (hp : Continuous p) (hq : Continuous q)
    (hinj : ∀ x y, p x = p y → q x = q y → x = y) (hs : S.Countable)
    (ht : ∀ t ∉ S, (p ⁻¹' {t}).Countable) : HasCountableDispersionSet X := by
  obtain ⟨D, hd, hd', hd''⟩ := TopologicalSpace.exists_countable_dense_subset Sᶜ
  have hD : Dense D := fun x ↦ closure_minimal hd'' isClosed_closure
    (hs.dense_compl ℝ x)
  let A := ⋃ t ∈ D, p ⁻¹' {t}
  let B := ⋃ s ∈ S, ⋃ t ∈ D, p ⁻¹' {s} ∩ q ⁻¹' {t}
  have ha : A.Countable := hd.biUnion fun t ht' ↦ ht t (hd' ht')
  have hb : B.Countable := by
    refine hs.biUnion fun s _ ↦ hd.biUnion fun t _ ↦ Set.Subsingleton.countable ?_
    intro x hx y hy
    exact hinj _ _ ((show p x = s from hx.1).trans (show p y = s from hy.1).symm)
      ((show q x = t from hx.2).trans (show q y = t from hy.2).symm)
  refine ⟨A ∪ B, ha.union hb, ?_⟩
  intro U hu hc
  have havoid (x) (hx : x ∈ U) : p x ∉ D :=
    fun h ↦ hu hx (.inl (mem_iUnion₂.mpr ⟨p x, h, rfl⟩))
  intro x hx y hy
  have hxy := equal_of_avoiding hc hp hD havoid hx hy
  refine hinj x y hxy ?_
  by_cases h : p x ∈ S
  · refine equal_of_avoiding hc hq hD ?_ hx hy
    intro z hz hz'
    exact hu hz (.inr (mem_iUnion₂.mpr ⟨p x, h, mem_iUnion₂.mpr
      ⟨q z, hz', equal_of_avoiding hc hp hD havoid hz hx, rfl⟩⟩))
  have hsub : q '' U ⊆ q '' (p ⁻¹' {p x}) :=
    image_mono fun _ hz ↦ equal_of_avoiding hc hp hD havoid hz hx
  exact ((ht _ h).image q).isTotallyDisconnected _ hsub (hc.image _ hq.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

variable {K : Set ℂ}

/-- Arbitrary vertical sections at countably many abscissas are
allowed, with countable sections elsewhere. -/
theorem property_of_sections (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hs : S.Countable)
    (ht : ∀ t ∉ S, (K ∩ Complex.re ⁻¹' {t}).Countable) : FixedPointProperty K := by
  have h : HasCountableDispersionSet K :=
    dispersion_of_sections (Complex.continuous_re.comp continuous_subtypeVal)
      (Complex.continuous_im.comp continuous_subtypeVal)
      (fun _ _ h₁ h₂ ↦ Subtype.ext (Complex.ext h₁ h₂)) hs fun t ht' ↦ by
        refine ((ht t ht').preimage (Subtype.val_injective : Injective ((↑) : K → ℂ))).mono ?_
        intro x hx
        exact ⟨x.property, hx⟩
  exact property_of_dispersion hk hc ho

end TopologyByExample.PlanarLipschitz
