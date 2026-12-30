/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Crossings
public import TopologyByExample.Theorems.PlanarLipschitz.Displacement
public import TopologyByExample.Theorems.PlaneFixed.Projection
public import TopologyByExample.Theorems.SubcontinuumMaps

/-!
# An abundance of disjoint crossings forced by a self-map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open scoped Function

variable {K : Set ℂ}

/-- When the complement is connected and dense, every closed subset
has connected complement. In particular all its continuous arguments
admit real lifts. -/
theorem lifts_on_subsets (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hd : Dense Kᶜ) : HasLifts K := by
  obtain ⟨C⟩ := carrier hk hc ho
  intro A ha hs u hu
  refine planar_lift_of_dense hd (hk.of_isClosed_subset ha hs) hu continuousOn_id
    (mapsTo_id _) ?_
  intro p hp
  refine (C.lift (u := bearing p) ?_).mono hs
  intro z hz
  exact (bearing_at (show z ≠ p from fun h ↦ hp (h ▸ hz))).continuousWithinAt

/-- For one point and its image, arbitrary open neighbourhoods are
joined by uncountably many disjoint subcontinua. -/
theorem forced_crossings (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hd : Dense Kᶜ) {f : K → K} (hf : Continuous f)
    (hn : ∀ x, f x ≠ x) :
    ∃ x : K, ∀ U V : Set ℂ, IsOpen U → IsOpen V → x.val ∈ U → (f x).val ∈ V →
      ∃ ι : Type, ¬Countable ι ∧ ∃ A : ι → Set ℂ, Pairwise (Disjoint on A) ∧
        ∀ i, A i ⊆ K ∧ IsCompact (A i) ∧ IsConnected (A i) ∧
          (A i ∩ U).Nonempty ∧ (A i ∩ V).Nonempty := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hc
  have hu := HasLifts.unicoherent (lifts_on_subsets hk hc ho hd)
  rcases SubcontinuumMaps.exists_fixed_or_indecomposable hu hf with
    ⟨x, hx⟩ | ⟨W, hw, hw', hnt, hi, _, ⟨x, hx, rfl⟩, hy⟩
  · exact (hn x hx).elim
  let : CompactSpace W := isCompact_iff_compactSpace.mp hw
  let : ConnectedSpace W := isConnected_iff_connectedSpace.mp hw'
  let : Nontrivial W := nontrivial_coe_sort.mpr hnt
  let e : W → ℂ := fun t ↦ t.val.val
  have he : Continuous e := continuous_subtypeVal.comp continuous_subtypeVal
  have he' : Injective e := Subtype.val_injective.comp Subtype.val_injective
  refine ⟨x, ?_⟩
  intro U V hU hV h₁ h₂
  obtain ⟨A, ha, hb⟩ := disjoint_crossings hi (hU.preimage he) (hV.preimage he)
    ⟨⟨x, hx⟩, h₁⟩ ⟨⟨f x, hy⟩, h₂⟩
  refine ⟨hi.Composants, hi.not_countable_composants, fun i ↦ e '' A i, ?_, ?_⟩
  · intro i j hij
    exact Set.disjoint_image_of_injective he' (ha hij)
  intro i
  obtain ⟨hk', hc', ⟨y, hy', hyu⟩, z, hz, hzv⟩ := hb i
  exact ⟨image_subset_iff.mpr fun t _ ↦ t.val.property, hk'.image he,
    hc'.image e he.continuousOn, ⟨_, mem_image_of_mem _ hy', hyu⟩,
    _, mem_image_of_mem _ hz, hzv⟩

end TopologyByExample.PlanarLipschitz
