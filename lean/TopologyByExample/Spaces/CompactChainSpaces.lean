/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CompactChain
public import TopologyByExample.Operators.HairyColimit
public import TopologyByExample.Spaces.GatedBetaFan

/-!
# Countable chains of gated and hairy-gated continua

This module instantiates `CompactChain.Space` on:

* `ChainGated`: countable end-to-end chain of copies of `Gated.Space` — a locally compact,
  non-compact, σ-compact, separable, connected, locally connected, sequentially discrete
  Hausdorff space of cardinality `2^𝔠` containing `βℕ`.
* `ChainGatedFan`: countable end-to-end chain of copies of `GatedBetaFan.Space` — the
  non-locally-connected counterpart.
* `ChainHairyGated`: countable end-to-end chain of copies of the compact hairy extension
  `HairyColimit.Hairy Gated.Space Gated.Space baseG` — a locally compact, non-compact,
  σ-compact, non-ccc, connected, locally connected, sequentially discrete Hausdorff space
  of cardinality `2^𝔠` containing `βℕ`.
* `ChainHairyGatedFan`: countable end-to-end chain of copies of
  `HairyColimit.Hairy GatedBetaFan.Space Gated.Space baseG` — the non-locally-connected
  non-ccc counterpart.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.CompactChainSpaces

/-! ### Glue points -/

/-- Second distinguished point of `Gated.Space`. -/
def otherG : Gated.Space := (exists_ne GatedBetaFan.baseG).choose

theorem baseG_ne_otherG : GatedBetaFan.baseG ≠ otherG :=
  (exists_ne GatedBetaFan.baseG).choose_spec.symm

/-- Second distinguished point of `GatedBetaFan.Space`. -/
def otherFan : GatedBetaFan.Space := GatedBetaFan.mkQ (otherG, pure 0)

theorem apex_ne_otherFan : GatedBetaFan.apex ≠ otherFan := fun h ↦
  baseG_ne_otherG (GatedBetaFan.mkQ_eq_apex_iff.mp h.symm).symm

/-! ### 1. `ChainGated` -/

/-- Countable end-to-end chain of copies of `Gated.Space`. -/
abbrev ChainGated := CompactChain.Space baseG_ne_otherG

theorem chainGated_not_compact : ¬CompactSpace ChainGated :=
  CompactChain.not_compactSpace baseG_ne_otherG

theorem chainGated_separable : SeparableSpace ChainGated :=
  CompactChain.separableSpace baseG_ne_otherG

theorem chainGated_connected : ConnectedSpace ChainGated :=
  CompactChain.connectedSpace baseG_ne_otherG

theorem chainGated_locallyConnected : LocallyConnectedSpace ChainGated :=
  CompactChain.locallyConnectedSpace baseG_ne_otherG

theorem chainGated_seqDiscrete : SequentiallyDiscreteSpace ChainGated :=
  CompactChain.sequentiallyDiscreteSpace baseG_ne_otherG

theorem chainGated_beta : ContainsBetaNat ChainGated :=
  CompactChain.containsBetaNat baseG_ne_otherG Gated.beta

theorem chainGated_card : #ChainGated = 2 ^ 𝔠 := by
  have : Infinite Gated.Space := by
    rw [← Cardinal.aleph0_le_mk_iff, Gated.card]
    exact aleph0_le_continuum.trans (cantor 𝔠).le
  rw [CompactChain.card_eq baseG_ne_otherG, Gated.card]

/-! ### 2. `ChainGatedFan` -/

/-- Countable end-to-end chain of copies of `GatedBetaFan.Space`. -/
abbrev ChainGatedFan := CompactChain.Space apex_ne_otherFan

theorem chainGatedFan_not_compact : ¬CompactSpace ChainGatedFan :=
  CompactChain.not_compactSpace apex_ne_otherFan

theorem chainGatedFan_separable : SeparableSpace ChainGatedFan :=
  CompactChain.separableSpace apex_ne_otherFan

theorem chainGatedFan_connected : ConnectedSpace ChainGatedFan :=
  CompactChain.connectedSpace apex_ne_otherFan

private theorem fan_not_locallyConnected_at_free :
    ¬LocallyConnectedSpace {q : GatedBetaFan.Space // q ≠ GatedBetaFan.apex ∧ q ≠ otherFan} := by
  intro hlc
  let u : Ultrafilter ℕ := Ultrafilter.of cofinite
  have hu_nonprinc : ∀ n : ℕ, u ≠ pure n := fun n heq ↦ by
    have hmem : ({n}ᶜ : Set ℕ) ∈ (u : Filter ℕ) :=
      Ultrafilter.of_le cofinite (mem_cofinite.mpr (by simp))
    rw [heq] at hmem
    exact hmem rfl
  let q₀ : GatedBetaFan.Space := GatedBetaFan.mkQ (otherG, u)
  have hq₀_apex : q₀ ≠ GatedBetaFan.apex := fun h ↦
    baseG_ne_otherG (GatedBetaFan.mkQ_eq_apex_iff.mp h).symm
  have hq₀_other : q₀ ≠ otherFan := fun h ↦ by
    rcases GatedBetaFan.mkQ_eq_mkQ_iff.mp h with heq | ⟨h1, _⟩
    · exact hu_nonprinc 0 (congrArg Prod.snd heq)
    · exact baseG_ne_otherG h1.symm
  let S := {q : GatedBetaFan.Space // q ≠ GatedBetaFan.apex ∧ q ≠ otherFan}
  let p₀ : S := ⟨q₀, hq₀_apex, hq₀_other⟩
  have hSo : IsOpen ({q : GatedBetaFan.Space | q ≠ GatedBetaFan.apex ∧ q ≠ otherFan}) :=
    isOpen_ne.inter isOpen_ne
  obtain ⟨V, hVn, hVconn, _⟩ :=
    (locallyConnectedSpace_iff_connected_subsets.mp hlc) p₀ Set.univ univ_mem
  obtain ⟨W, hWV, hWo, hp₀W⟩ := mem_nhds_iff.mp hVn
  let V' : Set GatedBetaFan.Space := Subtype.val '' V
  let W' : Set GatedBetaFan.Space := Subtype.val '' W
  have hW'o : IsOpen W' := hSo.isOpenMap_subtypeVal W hWo
  have hV'conn : IsPreconnected V' := hVconn.image _ continuous_subtypeVal.continuousOn
  let f : {g : Gated.Space // g ≠ GatedBetaFan.baseG} × Ultrafilter ℕ → GatedBetaFan.Space :=
    fun p ↦ GatedBetaFan.mkQ (p.1.val, p.2)
  let r₀ : {g : Gated.Space // g ≠ GatedBetaFan.baseG} × Ultrafilter ℕ :=
    (⟨otherG, baseG_ne_otherG.symm⟩, u)
  have hV'_range : V' ⊆ range f := by
    rintro _ ⟨⟨q, hqa, _⟩, _, rfl⟩
    obtain ⟨⟨g, v⟩, rfl⟩ := GatedBetaFan.mkQ_surjective q
    have hg : g ≠ GatedBetaFan.baseG := fun h ↦ hqa (GatedBetaFan.mkQ_eq_apex_iff.mpr h)
    exact ⟨(⟨g, hg⟩, v), rfl⟩
  have hpre_conn : IsPreconnected (f ⁻¹' V') := by
    have heq : f '' (f ⁻¹' V') = V' := image_preimage_eq_iff.mpr hV'_range
    exact GatedBetaFan.isOpenEmbedding_compl.isInducing.isPreconnected_image.mp (by
      change IsPreconnected (f '' (f ⁻¹' V')); rw [heq]; exact hV'conn)
  have hsnd_conn : IsPreconnected (Prod.snd '' (f ⁻¹' V')) :=
    hpre_conn.image Prod.snd continuous_snd.continuousOn
  have hu_mem : u ∈ Prod.snd '' (f ⁻¹' V') := ⟨r₀, ⟨p₀, hWV hp₀W, rfl⟩, rfl⟩
  have hsnd_nhd : Prod.snd '' (f ⁻¹' V') ∈ 𝓝 u := by
    have hpreW_o : IsOpen (f ⁻¹' W') := hW'o.preimage GatedBetaFan.isOpenEmbedding_compl.continuous
    have himg_o : IsOpen (Prod.snd '' (f ⁻¹' W')) := isOpenMap_snd _ hpreW_o
    exact Filter.mem_of_superset (himg_o.mem_nhds ⟨r₀, ⟨p₀, hp₀W, rfl⟩, rfl⟩)
      (image_mono (preimage_mono (image_mono hWV)))
  have hsnd_sub : (Prod.snd '' (f ⁻¹' V')).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hsnd_conn
  have hu_open : IsOpen ({u} : Set (Ultrafilter ℕ)) := by
    have heq : Prod.snd '' (f ⁻¹' V') = {u} :=
      subset_antisymm (fun v hv ↦ hsnd_sub hv hu_mem) (singleton_subset_iff.mpr hu_mem)
    rw [isOpen_iff_mem_nhds]
    intro v hv
    rw [mem_singleton_iff.mp hv, ← heq]
    exact hsnd_nhd
  obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hu_open ⟨u, rfl⟩
  exact hu_nonprinc n (mem_singleton_iff.mp hn).symm

theorem chainGatedFan_not_locallyConnected : ¬LocallyConnectedSpace ChainGatedFan := by
  intro hlc
  apply fan_not_locallyConnected_at_free
  exact (CompactChain.isOpenEmbedding_link_compl apex_ne_otherFan).locallyConnectedSpace

theorem chainGatedFan_seqDiscrete : SequentiallyDiscreteSpace ChainGatedFan :=
  CompactChain.sequentiallyDiscreteSpace apex_ne_otherFan

theorem chainGatedFan_beta : ContainsBetaNat ChainGatedFan :=
  CompactChain.containsBetaNat apex_ne_otherFan GatedBetaFan.containsBetaNat

theorem chainGatedFan_card : #ChainGatedFan = 2 ^ 𝔠 := by
  have : Infinite GatedBetaFan.Space := by
    rw [← Cardinal.aleph0_le_mk_iff, GatedBetaFan.card_eq]
    exact aleph0_le_continuum.trans (cantor 𝔠).le
  rw [CompactChain.card_eq apex_ne_otherFan, GatedBetaFan.card_eq]

/-! ### 3. `ChainHairyGated` -/

/-- One-step compact hairy extension of `Gated.Space`. -/
abbrev HairyGatedCompact := HairyColimit.Hairy Gated.Space Gated.Space GatedBetaFan.baseG

/-- First distinguished point of `HairyGatedCompact`. -/
def hgcPt0 : HairyGatedCompact := ⟨GatedBetaFan.baseG, GatedBetaFan.baseG⟩

/-- Second distinguished point of `HairyGatedCompact`. -/
def hgcPt1 : HairyGatedCompact := ⟨otherG, GatedBetaFan.baseG⟩

theorem hgcPt0_ne_hgcPt1 : hgcPt0 ≠ hgcPt1 := fun h ↦
  baseG_ne_otherG (congrArg HairyColimit.Hairy.fst h)

/-- Countable end-to-end chain of copies of `HairyGatedCompact`. -/
abbrev ChainHairyGated := CompactChain.Space hgcPt0_ne_hgcPt1

theorem chainHairyGated_not_compact : ¬CompactSpace ChainHairyGated :=
  CompactChain.not_compactSpace hgcPt0_ne_hgcPt1

private theorem hairyGatedCompact_not_ccc :
    ¬(∀ S : Set (Set HairyGatedCompact), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let fam (y : Gated.Space) : Set HairyGatedCompact :=
    HairyColimit.hairySlice GatedBetaFan.baseG y ({GatedBetaFan.baseG}ᶜ)
  have hfam_open : ∀ y, IsOpen (fam y) := fun y ↦
    HairyColimit.isOpen_hairySlice isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
  have hfam_ne : ∀ y, (fam y).Nonempty := fun y ↦
    ⟨⟨y, otherG⟩, rfl, baseG_ne_otherG.symm⟩
  have hfam_disj : ∀ y₁ y₂, y₁ ≠ y₂ → Disjoint (fam y₁) (fam y₂) := fun y₁ y₂ hne ↦ by
    rw [Set.disjoint_left]
    intro p h1 h2
    exact hne (h1.1.symm.trans h2.1)
  have hfam_inj : Function.Injective fam := fun y₁ y₂ h ↦ by
    by_contra hne
    obtain ⟨p, hp⟩ := hfam_ne y₁
    exact disjoint_left.mp (hfam_disj y₁ y₂ hne) hp (h ▸ hp)
  have hcnt : (range fam).Countable := hccc (range fam)
    (by rintro _ ⟨y, rfl⟩; exact ⟨hfam_open y, hfam_ne y⟩)
    (by rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hne; exact hfam_disj y₁ y₂ fun h ↦ hne (congrArg fam h))
  have hGcnt : Countable Gated.Space := Set.countable_univ_iff.mp (by
    have hpre : (fam ⁻¹' range fam).Countable := hcnt.preimage hfam_inj
    simpa [preimage_range] using hpre)
  have hle : #Gated.Space ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Gated.card] at hle
  exact not_lt_of_ge hle (aleph0_lt_continuum.trans (cantor 𝔠))

theorem chainHairyGated_not_ccc :
    ¬(∀ S : Set (Set ChainHairyGated), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  CompactChain.not_ccc hgcPt0_ne_hgcPt1 hairyGatedCompact_not_ccc

theorem chainHairyGated_connected : ConnectedSpace ChainHairyGated := by
  have : ConnectedSpace HairyGatedCompact := HairyColimit.hairy_connected GatedBetaFan.baseG
  exact CompactChain.connectedSpace hgcPt0_ne_hgcPt1

theorem chainHairyGated_locallyConnected : LocallyConnectedSpace ChainHairyGated := by
  have : LocallyConnectedSpace HairyGatedCompact :=
    HairyColimit.hairy_locallyConnected GatedBetaFan.baseG
  exact CompactChain.locallyConnectedSpace hgcPt0_ne_hgcPt1

theorem chainHairyGated_seqDiscrete : SequentiallyDiscreteSpace ChainHairyGated := by
  have : SequentiallyDiscreteSpace HairyGatedCompact :=
    HairyColimit.hairy_sequentiallyDiscrete GatedBetaFan.baseG
  exact CompactChain.sequentiallyDiscreteSpace hgcPt0_ne_hgcPt1

theorem chainHairyGated_beta : ContainsBetaNat ChainHairyGated := by
  obtain ⟨e, he⟩ := Gated.beta
  have h1 : ContainsBetaNat HairyGatedCompact :=
    ⟨HairyColimit.hairyBase GatedBetaFan.baseG ∘ e,
      (HairyColimit.isEmbedding_hairyBase GatedBetaFan.baseG).comp he⟩
  exact CompactChain.containsBetaNat hgcPt0_ne_hgcPt1 h1

theorem chainHairyGated_card : #ChainHairyGated = 2 ^ 𝔠 := by
  have hcard : #HairyGatedCompact = 2 ^ 𝔠 := by
    have heq : #HairyGatedCompact = #(Gated.Space × Gated.Space) :=
      Cardinal.mk_congr
        { toFun := fun p ↦ (p.fst, p.snd)
          invFun := fun p ↦ ⟨p.1, p.2⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
    rw [heq, mk_prod, Gated.card]
    simp only [lift_id]
    exact le_antisymm
      (mul_le_of_le (aleph0_le_continuum.trans (cantor 𝔠).le) le_rfl le_rfl)
      (le_mul_of_one_le_right' (one_le_aleph0.trans (aleph0_le_continuum.trans (cantor 𝔠).le)))
  have : Infinite HairyGatedCompact := by
    rw [← Cardinal.aleph0_le_mk_iff, hcard]
    exact aleph0_le_continuum.trans (cantor 𝔠).le
  rw [CompactChain.card_eq hgcPt0_ne_hgcPt1, hcard]

end TopologyByExample.CompactChainSpaces
