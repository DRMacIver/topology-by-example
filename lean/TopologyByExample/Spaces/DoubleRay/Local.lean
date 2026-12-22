/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Local properties of the double ray construction

The neighbourhoods of a base point have a basis of bands, those of a wing
point a basis on the wing itself. At each pole the whole cap is the least
neighbourhood. Forming a band preserves both compactness and connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

private theorem band_mono {U V : Set X} (h : U ⊆ V) : band q U ⊆ band q V :=
  union_subset_union (image_mono h) (iUnion_mono fun _ ↦ image_mono (preimage_mono h))

/-- A neighbourhood basis in the original space lifts to bands at a base point. -/
theorem band_basis {x : X} {ι : Type*} {p : ι → Prop} {s : ι → Set X}
    (h : (𝓝 x).HasBasis p s) : (𝓝 (base x)).HasBasis p (fun i ↦ band q (s i)) := by
  apply hasBasis_iff.mpr
  intro W
  constructor
  · intro hw
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hw
    obtain ⟨i, hi, hs⟩ := h.mem_iff.mp (ho.1.mem_nhds hx)
    exact ⟨i, hi, (band_mono hs).trans ((band_sub ho).trans hv)⟩
  · rintro ⟨i, hi, hs⟩
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp (h.mem_of_mem hi)
    exact mem_nhds_iff.mpr ⟨_, (band_mono hv).trans hs, band_open ho, base_mem_band.mpr hx⟩

/-- A first countable base yields countable neighbourhood bases everywhere. -/
theorem firstCountable [FirstCountableTopology X] [FirstCountableTopology W] :
    FirstCountableTopology (Space q) := by
  constructor
  rintro (x | ⟨b, x⟩ | ⟨b, i⟩)
  · obtain ⟨s, hs⟩ := (𝓝 x).exists_antitone_basis
    exact (band_basis hs.toHasBasis).isCountablyGenerated
  · rw [← (wing_emb b).map_nhds_eq]
    infer_instance
  · have he : 𝓝 (pole (q := q) b i) = 𝓟 (cap b) := by
      refine le_antisymm (le_principal_iff.mpr ((cap_open b).mem_nhds (pole_mem_cap.mpr rfl))) ?_
      intro U hu
      obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
      exact (cap_sub ho hp).trans hv
    rw [he]
    exact isCountablyGenerated_principal _

/-- Every nonempty relatively closed part of a cap contains its poles. -/
theorem cap_connected (b : Bool) : IsConnected (cap (q := q) b) := by
  have hp : pole (q := q) b false ∈ cap b := pole_mem_cap.mpr rfl
  refine ⟨⟨_, hp⟩, isPreconnected_closed_iff.mpr ?_⟩
  rintro F G hf hg _ ⟨z, hz, hzf⟩ ⟨w, hw, hwg⟩
  exact ⟨_, hp, (spec_pole hz false).mem_closed hf hzf, (spec_pole hw false).mem_closed hg hwg⟩

/-- Every wing point in a band specializes to a base point of the band.
Thus a connected base subset gives a connected band. -/
theorem band_connected {U : Set X} (hu : IsConnected U) : IsConnected (band q U) := by
  have h {F : Set (Space q)} (hf : IsClosed F) (hne : (band q U ∩ F).Nonempty) :
      (U ∩ base ⁻¹' F).Nonempty := by
    obtain ⟨z, hz, hzf⟩ := hne
    cases z with
    | base x => exact ⟨x, base_mem_band.mp hz, hzf⟩
    | wing b x => exact ⟨q.map x, wing_mem_band.mp hz, (wing_base b x).mem_closed hf hzf⟩
    | pole b i => exact (pole_notMem_band hz).elim
  obtain ⟨⟨x, hx⟩, hc⟩ := hu
  refine ⟨⟨base x, base_mem_band.mpr hx⟩, isPreconnected_closed_iff.mpr ?_⟩
  intro F G hf hg hs hF hG
  obtain ⟨y, hy, hyf, hyg⟩ := isPreconnected_closed_iff.mp hc _ _
    (hf.preimage base_cont) (hg.preimage base_cont)
    (fun _ hm ↦ hs (base_mem_band.mpr hm)) (h hf hF) (h hg hG)
  exact ⟨base y, base_mem_band.mpr hy, hyf, hyg⟩

/-- Connected open neighbourhoods lift to bands and to open subsets of either wing. -/
theorem locallyConnected [LocallyConnectedSpace X] [LocallyConnectedSpace W] :
    LocallyConnectedSpace (Space q) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z W hw ↦ ?_
  cases z with
  | base x =>
    obtain ⟨U, ⟨ho, hx, hc⟩, hs⟩ :=
      (band_basis (LocallyConnectedSpace.open_connected_basis x)).mem_iff.mp hw
    exact ⟨band q U, hs, band_open ho, base_mem_band.mpr hx, band_connected hc⟩
  | wing b x =>
    obtain ⟨U, ⟨ho, hx, hc⟩, hs⟩ :=
      (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
        ((wing_cont b).continuousAt.preimage_mem_nhds hw)
    exact ⟨wing b '' U, image_subset_iff.mpr hs, wing_open b _ ho, mem_image_of_mem _ hx,
      hc.image _ (wing_cont b).continuousOn⟩
  | pole b i =>
    obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hw
    exact ⟨cap b, (cap_sub ho hp).trans hv, cap_open b, pole_mem_cap.mpr rfl, cap_connected b⟩

/-- Bands and wing subsets over compact neighbourhoods are compact,
and the least neighbourhood of a pole is compact. -/
theorem locallyCompact [LocallyCompactSpace X] [LocallyCompactSpace W] :
    LocallyCompactSpace (Space q) := by
  constructor
  intro z W hw
  cases z with
  | base x =>
    have hb := band_basis (q := q) (compact_basis_nhds x)
    obtain ⟨K, ⟨hk, hc⟩, hs⟩ := hb.mem_iff.mp hw
    exact ⟨band q K, hb.mem_of_mem ⟨hk, hc⟩, hs, (hc.image base_cont).union
      (isCompact_iUnion fun b ↦ (q.proper.isCompact_preimage hc).image (wing_cont b))⟩
  | wing b x =>
    obtain ⟨K, hk, hs, hc⟩ :=
      local_compact_nhds ((wing_cont b).continuousAt.preimage_mem_nhds hw)
    exact ⟨wing b '' K, (wing_open b).image_mem_nhds hk, image_subset_iff.mpr hs,
      hc.image (wing_cont b)⟩
  | pole b i =>
    obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hw
    exact ⟨cap b, (cap_open b).mem_nhds (pole_mem_cap.mpr rfl),
      (cap_sub ho hp).trans hv, cap_compact b⟩

end TopologyByExample.DoubleRay
