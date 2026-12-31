/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanNetworkPoints
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.GridProperties

/-!
# Closed sets and diagonals from countable fan tightness

A neighbourhood with countably compact closure turns the network test
for compact sets into a test for all closed sets. Applying it in the
square also controls the diagonal, using fan tightness in each factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness.ClosedSequences

variable {X : Type*} [TopologicalSpace X] [FanTightness .fin X]
  [SigmaLocallyFiniteNetwork X]

/-- A neighbourhood with countably compact closure suffices at each point. -/
theorem gdeltaSpace (h : ClosedSequences X)
    (hw : ∀ x : X, ∃ U ∈ 𝓝 x, IsCountablyCompact (closure U)) : GDeltaSpace X := by
  constructor
  intro S hs
  apply gdelta_network
  intro x hx D hd ht
  obtain ⟨U, hu, hc⟩ := hw x
  obtain ⟨n, hn⟩ := (ht U hu).exists
  obtain ⟨m, hm⟩ := h.avoid
    (hc.of_isClosed_subset (hs.inter isClosed_closure) inter_subset_right)
    (fun h' ↦ hx h'.1) hd ht
  exact ⟨max n m, disjoint_left.mpr fun y hy hy' ↦
    disjoint_left.mp hm (closure_mono (hd (le_max_right n m)) hy)
      ⟨hy', closure_mono ((hd (le_max_left n m)).trans hn) hy⟩⟩

omit [SigmaLocallyFiniteNetwork X] in
private theorem limit_of_image (h : ClosedSequences X)
    {Y : Type*} [TopologicalSpace Y] {f : Y → X} (hf : Continuous f)
    {s : ℕ → Set Y} {y : Y} (ht : ∀ U ∈ 𝓝 y, ∀ᶠ n in atTop, s n ⊆ U)
    {x : X} (hc : ∀ n, x ∈ closure (f '' s n)) : x = f y := by
  apply h.mem_closures _ hc
  exact fun U hu ↦ (ht _ (hf.continuousAt.preimage_mem_nhds hu)).mono
    fun _ hs ↦ image_subset_iff.mpr hs

/-- The argument for the diagonal only uses fan tightness in the original space. -/
theorem diagonal (h : ClosedSequences X)
    (hw : ∀ x : X, ∃ U ∈ 𝓝 x, IsCountablyCompact (closure U)) : IsGδ (Set.diagonal X) := by
  have : SigmaLocallyFiniteNetwork (X × X) := NetworkPairs.prod
  apply gdelta_network
  rintro ⟨x, y⟩ hne D hd ht
  by_contra! hn
  have hm (n) : ∃ z, (z, z) ∈ closure (D n) := by
    obtain ⟨⟨a, b⟩, ha, he⟩ := not_disjoint_iff.mp (hn n)
    exact ⟨a, (show a = b from he).symm ▸ ha⟩
  choose z hz using hm
  obtain ⟨V, hv, hc⟩ := hw x
  have he : ∀ᶠ n in atTop, z n ∈ closure V := by
    filter_upwards [ht (Prod.fst ⁻¹' V) (continuous_fst.continuousAt.preimage_mem_nhds hv)]
      with n hn'
    exact closure_minimal (hn'.trans (preimage_mono subset_closure))
      (isClosed_closure.preimage continuous_fst) (hz n)
  obtain ⟨p, -, hp⟩ := hc.seq_clusterPt z he
  have hproj (f : X × X → X) (hf : Continuous f) (hf' : ∀ a, f (a, a) = a) :
      p = f (x, y) := by
    apply h.limit_of_image hf ht
    intro n
    apply isClosed_closure.mem_of_mapClusterPt hp
    filter_upwards [eventually_ge_atTop n] with i hi
    have hi' := image_closure_subset_closure_image hf
      (mem_image_of_mem f (closure_mono (hd hi) (hz i)))
    rwa [hf'] at hi'
  exact hne ((hproj Prod.fst continuous_fst (fun _ ↦ rfl)).symm.trans
    (hproj Prod.snd continuous_snd (fun _ ↦ rfl)))

/-- A convenient pair of conclusions for spaces with closed compact neighbourhoods. -/
theorem local_compact (h : ClosedSequences X) [LocallyRelativelyCompactSpace X] :
    GDeltaSpace X ∧ IsGδ (Set.diagonal X) := by
  have hw (x : X) : ∃ U ∈ 𝓝 x, IsCountablyCompact (closure U) := by
    obtain ⟨U, hu, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    exact ⟨U, hu.mem_nhds hx, hc.isCountablyCompact⟩
  exact ⟨h.gdeltaSpace hw, h.diagonal hw⟩

end TopologyByExample.FanTightness.ClosedSequences
