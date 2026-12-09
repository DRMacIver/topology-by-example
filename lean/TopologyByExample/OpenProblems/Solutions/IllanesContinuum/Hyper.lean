/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Defs

/-!
# Hyperspaces of compact metric spaces: the facts used for Illanes's continuum

General facts about hyperspaces used in the proof that the continuum `X` of A. Illanes,
*A continuum whose hyperspace of subcontinua is not its continuous image*, Proc. Amer. Math. Soc.
135 (2007), no. 12, 4019–4022, is not mapped continuously onto its hyperspace of subcontinua. The
published version was not read; the argument follows the author's preprint of the same title
(2005), which cites these facts from Nadler's *Hyperspaces of Sets* (not read by us).

* `continuous_toNC`, `exists_toNC_eq`: the hyperspace of subcontinua, with the Vietoris topology
  defined from the generating sets, maps continuously onto the connected members of Mathlib's
  `NonemptyCompacts` (whose topology is again the Vietoris topology, and in a metric space that of
  the Hausdorff metric).
* `isCompact_biUnion_nc`, `isConnected_biUnion_nc`: the union of a compact (connected) continuous
  family of compact (connected) sets is compact (connected); these are Mathlib results applied to
  the image family.
* `subset_of_chain`, `subset_thickening_of_dist_lt`, `dist_le_of_subset_thickening`: elementary
  facts about the Hausdorff distance.
* `exists_mapClusterPt_of_tendsto`: a cluster point of preimages of a convergent sequence maps to
  the limit.

The statements and proofs are standard and not claimed as new; the formulations are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

section Bridge

variable {α : Type*} [TopologicalSpace α] [CompactSpace α]

/-- A subcontinuum, as a nonempty compact set. -/
def toNC (K : SubcontinuumHyperspace α) : NonemptyCompacts α :=
  ⟨⟨K.val.val, K.val.property.1.isCompact⟩, K.val.property.2⟩

@[simp] theorem coe_toNC (K : SubcontinuumHyperspace α) : (toNC K : Set α) = K.val.val := rfl

/-- The passage from the project's Vietoris hyperspace of subcontinua to Mathlib's
`NonemptyCompacts` (with its Vietoris topology, which for a metric space is the topology of the
Hausdorff metric) is continuous. -/
theorem continuous_toNC : Continuous (toNC (α := α)) := by
  let _ := TopologicalSpace.vietoris α
  rw [NonemptyCompacts.isEmbedding_coe.continuous_iff]
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : IsOpen {F : VietorisHyperspace α | F.val ⊆ U} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal
  · have : IsOpen {F : VietorisHyperspace α | (F.val ∩ U).Nonempty} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal

/-- Every connected nonempty compact set is a subcontinuum. -/
theorem exists_toNC_eq [T2Space α] (L : NonemptyCompacts α) (hL : IsConnected (L : Set α)) :
    ∃ K, toNC K = L :=
  ⟨⟨⟨L, L.isCompact.isClosed, L.nonempty⟩, hL⟩, rfl⟩

end Bridge

section Union

variable {α : Type*} [MetricSpace α]

/-- The union of a compact family of nonempty compact sets is compact. -/
theorem isCompact_biUnion_nc {β : Type*} [TopologicalSpace β] {B : Set β} (hB : IsCompact B)
    {γ : β → NonemptyCompacts α} (hγ : ContinuousOn γ B) :
    IsCompact (⋃ y ∈ B, (γ y : Set α)) := by
  have := NonemptyCompacts.isCompact_biUnion_coe_of_isCompact (hB.image_of_continuousOn hγ)
  rwa [biUnion_image] at this

/-- The union of a connected family of connected nonempty compact sets is connected (the
preprint cites Nadler, *Hyperspaces of Sets*, Lemmas 1.43 and 1.48). -/
theorem isConnected_biUnion_nc {β : Type*} [TopologicalSpace β] {B : Set β}
    (hB : IsConnected B) {γ : β → NonemptyCompacts α} (hγ : ContinuousOn γ B)
    (hc : ∀ y ∈ B, IsConnected (γ y : Set α)) :
    IsConnected (⋃ y ∈ B, (γ y : Set α)) := by
  obtain ⟨y, hy⟩ := hB.nonempty
  refine ⟨?_, ?_⟩
  · obtain ⟨x, hx⟩ := (γ y).nonempty
    exact ⟨x, mem_biUnion hy hx⟩
  · let _ := TopologicalSpace.vietoris α
    exact vietoris.isPreconnected_biUnion hB.2
      (NonemptyCompacts.continuous_coe.comp_continuousOn hγ) ⟨y, hy, (hc y hy).2⟩

/-- If every point of `T` lies in sets `γ u` for parameters `u` arbitrarily close to `t₀`,
then `T ⊆ γ t₀`. -/
theorem subset_of_chain {γ : ℝ → NonemptyCompacts α} {I : Set ℝ} (hγ : ContinuousOn γ I)
    {t₀ : ℝ} (ht₀ : t₀ ∈ I) {T : Set α}
    (h : ∀ η > 0, ∀ x ∈ T, ∃ u ∈ I, |u - t₀| < η ∧ x ∈ (γ u : Set α)) :
    T ⊆ (γ t₀ : Set α) := by
  intro x hx
  rw [← (γ t₀).isCompact.isClosed.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨η, hη, hη'⟩ := Metric.continuousOn_iff.1 hγ t₀ ht₀ ε hε
  obtain ⟨u, hu, hut, hxu⟩ := h η hη x hx
  have hd : dist (γ u) (γ t₀) < ε := hη' u hu (by rwa [Real.dist_eq])
  rw [TopologicalSpace.NonemptyCompacts.dist_eq] at hd
  exact exists_dist_lt_of_hausdorffDist_lt hxu hd
    (hausdorffEDist_ne_top_of_nonempty_of_bounded (γ u).nonempty (γ t₀).nonempty
      (γ u).isCompact.isBounded (γ t₀).isCompact.isBounded)

/-- Sets at Hausdorff distance less than `ε` lie in each other's `ε`-thickenings. -/
theorem subset_thickening_of_dist_lt {K L : NonemptyCompacts α} {ε : ℝ} (h : dist K L < ε) :
    (K : Set α) ⊆ thickening ε (L : Set α) := by
  intro x hx
  rw [TopologicalSpace.NonemptyCompacts.dist_eq] at h
  rw [mem_thickening_iff]
  exact exists_dist_lt_of_hausdorffDist_lt hx h
    (hausdorffEDist_ne_top_of_nonempty_of_bounded K.nonempty L.nonempty
      K.isCompact.isBounded L.isCompact.isBounded)

/-- Sets lying in each other's `ε`-thickenings are at Hausdorff distance at most `ε`. -/
theorem dist_le_of_subset_thickening {K L : NonemptyCompacts α} {ε : ℝ} (hε : 0 ≤ ε)
    (h₁ : (K : Set α) ⊆ thickening ε (L : Set α)) (h₂ : (L : Set α) ⊆ thickening ε (K : Set α)) :
    dist K L ≤ ε := by
  rw [TopologicalSpace.NonemptyCompacts.dist_eq]
  refine hausdorffDist_le_of_mem_dist hε (fun x hx => ?_) (fun x hx => ?_)
  · obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 (h₁ hx)
    exact ⟨y, hy, hxy.le⟩
  · obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 (h₂ hx)
    exact ⟨y, hy, hxy.le⟩

end Union

/-- Preimages of a convergent sequence under a continuous map on a compact space have a cluster
point which is a preimage of the limit. -/
theorem exists_mapClusterPt_of_tendsto {α β : Type*} [TopologicalSpace α] [CompactSpace α]
    [TopologicalSpace β] [T2Space β] {g : α → β} (hg : Continuous g) {L : ℕ → β} {L₀ : β}
    (hL : Tendsto L atTop (𝓝 L₀)) {p : ℕ → α} (hp : ∀ k, g (p k) = L k) :
    ∃ p₀, MapClusterPt p₀ atTop p ∧ g p₀ = L₀ := by
  obtain ⟨p₀, -, hp₀⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := p)
    (by simp)
  refine ⟨p₀, hp₀, ?_⟩
  have h1 : MapClusterPt (g p₀) atTop L := by
    have := hp₀.continuousAt_comp hg.continuousAt
    have hgp : g ∘ p = L := funext hp
    rwa [hgp] at this
  have h2 : (𝓝 (g p₀) ⊓ 𝓝 L₀).NeBot := h1.neBot.mono (inf_le_inf_left _ hL)
  exact eq_of_nhds_neBot h2

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum
