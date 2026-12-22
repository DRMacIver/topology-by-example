/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.DomainTheorySeedValues
import Mathlib.Tactic.TypeStar

/-!
# Generic property transfers and closures for `RightOrderOmegaOneTail` spaces

This file establishes generic topological and cardinal transfer theorems for the `ω₁` right-order
tail extension functor `TopologyByExample.RightOrderOmegaOneTail` and instantiates them for the
22 base spaces in `TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-! ## Section 1: Generic theorems for `RightOrderOmegaOneTail X` -/

namespace RightOrderOmegaOneTail

variable {X : Type*} [TopologicalSpace X]

/-- Every canonical basic open set `upTo α` is compact (in fact supercompact). -/
theorem isCompact_upTo (α : OmegaOne) : IsCompact (upTo (X := X) α) := by
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  have hmem : inr α ∈ ⋃ i, U i := hcov (le_rfl : α ≤ α)
  obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
  refine ⟨{i}, fun z hz ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
  rcases z with x | β
  · exact (hUo i).2.2 ⟨α, hi⟩ x
  · exact (hUo i).2.1 α β hz hi

/-- Every `upTo α` is the smallest open neighbourhood of `inr α`. -/
theorem upTo_subset_of_isOpen {α : OmegaOne} {U : Set (RightOrderOmegaOneTail X)}
    (hU : IsOpen U) (hα : inr α ∈ U) : upTo α ⊆ U := by
  intro z hz
  rcases z with x | β
  · exact hU.2.2 ⟨α, hα⟩ x
  · exact hU.2.1 α β hz hα

/-- `RightOrderOmegaOneTail X` is always weakly locally compact. -/
instance weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (RightOrderOmegaOneTail X) where
  exists_compact_mem_nhds z := by
    rcases z with x | α
    · exact ⟨upTo ⊥, isCompact_upTo ⊥, (isOpen_upTo ⊥).mem_nhds trivial⟩
    · exact ⟨upTo α, isCompact_upTo α, (isOpen_upTo α).mem_nhds (le_rfl : α ≤ α)⟩

/-- `RightOrderOmegaOneTail X` is never locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace (RightOrderOmegaOneTail X) := by
  intro ⟨h⟩
  obtain ⟨U, hUo, h0U, hK⟩ := h (inr ⊥)
  have huniv : closure U = univ := eq_univ_of_forall fun z ↦ by
    rcases z with x | α
    · exact subset_closure (hUo.2.2 ⟨⊥, h0U⟩ x)
    · exact closure_mono (singleton_subset_iff.2 h0U) (specializes_inr_inr bot_le).mem_closure
  rw [huniv] at hK
  exact not_compactSpace (X := X) ⟨hK⟩

/-- `RightOrderOmegaOneTail X` is never semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace (RightOrderOmegaOneTail X) := by
  intro ⟨hb⟩
  obtain ⟨V, hVreg, h0V, hVsub⟩ :=
    hb.exists_subset_of_mem_open (a := (inr ⊥ : RightOrderOmegaOneTail X))
      (le_rfl : (⊥ : OmegaOne) ≤ ⊥) (isOpen_upTo ⊥)
  have hVo : IsOpen V := by
    have hVeq : interior (closure V) = V := hVreg
    rw [← hVeq]
    exact isOpen_interior
  have hcl : closure V = univ := eq_univ_of_forall fun z ↦ by
    rcases z with x | α
    · exact subset_closure (hVo.2.2 ⟨⊥, h0V⟩ x)
    · exact closure_mono (singleton_subset_iff.2 h0V) (specializes_inr_inr bot_le).mem_closure
  have hVuniv : V = univ := by
    have hVeq : interior (closure V) = V := hVreg
    rw [hcl, interior_univ] at hVeq
    exact hVeq.symm
  obtain ⟨β, hβ⟩ := exists_gt (⊥ : OmegaOne)
  have hmem : inr β ∈ upTo (X := X) ⊥ := hVsub (hVuniv.symm ▸ mem_univ (inr β))
  exact hβ.not_ge hmem

/-- `RightOrderOmegaOneTail X` never has a countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet (RightOrderOmegaOneTail X) := by
  intro ⟨D, hDc, hDt⟩
  have hct : (inr ⁻¹' D).Countable := hDc.preimage inr_injective
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hct
  obtain ⟨α, hγα⟩ := exists_gt γ
  obtain ⟨β, hαβ⟩ := exists_gt α
  have hαD : inr α ∉ D := fun h ↦ hγα.not_ge (hγ h)
  have hβD : inr β ∉ D := fun h ↦ (hγα.trans hαβ).not_ge (hγ h)
  let S : Set (RightOrderOmegaOneTail X) := {inr α, inr β}
  have hSsub : S ⊆ Dᶜ := by
    rintro _ (rfl | rfl)
    · exact hαD
    · exact hβD
  have hSpc : IsPreconnected S := by
    have hpc : IsPathConnected S :=
      isPathConnected_iff.2 ⟨⟨inr α, Or.inl rfl⟩, fun a ha b hb ↦ by
        have h0 : ∀ z ∈ S, JoinedIn S (inr α) z := fun z hz ↦ by
          rcases hz with rfl | rfl
          · exact JoinedIn.refl (Or.inl rfl)
          · exact (specializes_inr_inr hαβ.le).joinedIn (Or.inl rfl) (Or.inr rfl)
        exact (h0 a ha).symm.trans (h0 b hb)⟩
    exact hpc.isConnected.isPreconnected
  have hsub : S.Subsingleton := hDt S hSsub hSpc
  exact hαβ.ne (inr_injective (hsub (Or.inl rfl) (Or.inr rfl)))

/-- `RightOrderOmegaOneTail X` is first countable if and only if `X` is first countable. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (RightOrderOmegaOneTail X) ↔ FirstCountableTopology X := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.isInducing.firstCountableTopology, fun _ ↦ ⟨fun z ↦ ?_⟩⟩
  rcases z with x | α
  · change IsCountablyGenerated (𝓝 (inl x))
    rw [← isOpenEmbedding_inl.map_nhds_eq x]
    infer_instance
  · change IsCountablyGenerated (𝓝 (inr α : RightOrderOmegaOneTail X))
    have hnhds : 𝓝 (inr α : RightOrderOmegaOneTail X) = 𝓟 (upTo α) := by
      refine le_antisymm ?_ ?_
      · exact le_principal_iff.2 ((isOpen_upTo α).mem_nhds (le_rfl : α ≤ α))
      · intro s hs
        obtain ⟨U, hUs, hUo, hαU⟩ := mem_nhds_iff.1 hs
        exact (upTo_subset_of_isOpen hUo hαU).trans hUs
    rw [hnhds]
    infer_instance

/-- `RightOrderOmegaOneTail X` has countable tightness iff `X` has countable tightness. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (RightOrderOmegaOneTail X) ↔ CountablyTightSpace X := by
  constructor
  · intro ⟨h⟩
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : inl x ∈ closure (inl '' A) := by
      rw [isOpenEmbedding_inl.isInducing.closure_eq_preimage_closure_image] at hx
      exact hx
    obtain ⟨C, hCA, hCc, hxC⟩ := h (inl '' A) (inl x) hx'
    refine ⟨inl ⁻¹' C, fun y hy ↦ ?_, hCc.preimage inl_injective, ?_⟩
    · obtain ⟨a, ha, hae⟩ := hCA hy
      exact inl_injective hae ▸ ha
    · rw [isOpenEmbedding_inl.isInducing.closure_eq_preimage_closure_image]
      have himg : inl '' (inl ⁻¹' C) = C := by
        ext z
        simp only [mem_image, mem_preimage]
        refine ⟨fun ⟨y, hy, hyz⟩ ↦ hyz ▸ hy, fun hz ↦ ?_⟩
        obtain ⟨a, _, rfl⟩ := hCA hz
        exact ⟨a, hz, rfl⟩
      rwa [himg]
  · intro ⟨h⟩
    refine ⟨fun A z hz ↦ ?_⟩
    rcases z with x | α
    · change inl x ∈ closure A at hz
      have hx : x ∈ closure (inl ⁻¹' A) := by
        rw [mem_closure_iff] at hz ⊢
        intro U hUo hxU
        obtain ⟨w, hwU, hwA⟩ := hz (inl '' U) (isOpenEmbedding_inl.isOpenMap U hUo) ⟨x, hxU, rfl⟩
        obtain ⟨y, hyU, rfl⟩ := hwU
        exact ⟨y, hyU, hwA⟩
      obtain ⟨C, hCA, hCc, hxC⟩ := h (inl ⁻¹' A) x hx
      refine ⟨inl '' C, image_subset_iff.2 hCA, hCc.image inl, ?_⟩
      change inl x ∈ closure (inl '' C)
      rw [isOpenEmbedding_inl.isInducing.closure_eq_preimage_closure_image] at hxC
      exact hxC
    · change inr α ∈ closure A at hz
      obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.1 hz (upTo α) (isOpen_upTo α) (le_rfl : α ≤ α)
      refine ⟨{w}, singleton_subset_iff.2 hwA, countable_singleton w, ?_⟩
      change inr α ∈ closure ({w} : Set (RightOrderOmegaOneTail X))
      rw [mem_closure_iff]
      intro U hUo hαU
      exact ⟨w, upTo_subset_of_isOpen hUo hαU hwU, rfl⟩

/-- `RightOrderOmegaOneTail X` is Fréchet–Urysohn if and only if `X` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (RightOrderOmegaOneTail X) ↔ FrechetUrysohnSpace X := by
  constructor
  · intro _
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : inl x ∈ closure (inl '' A) := by
      rw [isOpenEmbedding_inl.isInducing.closure_eq_preimage_closure_image] at hx
      exact hx
    obtain ⟨u, huA, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (inl '' A) hx'
    choose v hvA hveq using huA
    refine ⟨v, hvA, ?_⟩
    rw [isOpenEmbedding_inl.isInducing.tendsto_nhds_iff]
    have hcomp : (inl ∘ v) = u := funext hveq
    rwa [hcomp]
  · intro _
    refine ⟨fun A z hz ↦ ?_⟩
    rcases z with x | α
    · change inl x ∈ closure A at hz
      have hx : x ∈ closure (inl ⁻¹' A) := by
        rw [mem_closure_iff] at hz ⊢
        intro U hUo hxU
        obtain ⟨w, hwU, hwA⟩ := hz (inl '' U) (isOpenEmbedding_inl.isOpenMap U hUo) ⟨x, hxU, rfl⟩
        obtain ⟨y, hyU, rfl⟩ := hwU
        exact ⟨y, hyU, hwA⟩
      obtain ⟨u, huA, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (inl ⁻¹' A) hx
      refine ⟨inl ∘ u, fun n ↦ huA n, ?_⟩
      change Tendsto (inl ∘ u) atTop (𝓝 (inl x))
      exact continuous_inl.continuousAt.tendsto.comp hlim
    · change inr α ∈ closure A at hz
      obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.1 hz (upTo α) (isOpen_upTo α) (le_rfl : α ≤ α)
      refine ⟨fun _ ↦ w, fun _ ↦ hwA, ?_⟩
      change Tendsto (fun _ : ℕ ↦ w) atTop (𝓝 (inr α))
      rw [tendsto_nhds]
      intro U hUo hαU
      exact Filter.Eventually.of_forall fun _ ↦ upTo_subset_of_isOpen hUo hαU hwU

/-- `RightOrderOmegaOneTail X` is sequential if and only if `X` is sequential. -/
theorem sequentialSpace_iff :
    SequentialSpace (RightOrderOmegaOneTail X) ↔ SequentialSpace X := by
  constructor
  · intro _
    refine ⟨fun s hs ↦ ?_⟩
    rw [← isOpen_compl_iff]
    have hcl : IsSeqClosed (inl '' sᶜ)ᶜ := by
      intro u z hu hlim
      by_contra hz
      rw [mem_compl_iff, not_not] at hz
      obtain ⟨x, hx, rfl⟩ := hz
      have hopen : IsOpen (range (inl : X → RightOrderOmegaOneTail X)) :=
        isOpenEmbedding_inl.isOpen_range
      have hev : ∀ᶠ n in atTop, u n ∈ range (inl : X → RightOrderOmegaOneTail X) :=
        hlim (hopen.mem_nhds ⟨x, rfl⟩)
      rw [eventually_atTop] at hev
      obtain ⟨N, hN⟩ := hev
      choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left N n)
      have hv_mem : ∀ n, v n ∈ s := fun n ↦ by
        have hnot := hu (n + N)
        rw [mem_compl_iff] at hnot
        by_contra hvs
        exact hnot ⟨v n, hvs, hv n⟩
      have hv_lim : Tendsto v atTop (𝓝 x) := by
        rw [isOpenEmbedding_inl.isInducing.tendsto_nhds_iff]
        have hcomp : (inl ∘ v) = fun n ↦ u (n + N) := funext hv
        rw [hcomp]
        exact hlim.comp (tendsto_add_atTop_nat N)
      exact hx (hs hv_mem hv_lim)
    have hopen : IsOpen (inl '' sᶜ) := by
      rw [← isClosed_compl_iff]
      exact hcl.isClosed
    have hpre : inl ⁻¹' (inl '' sᶜ) = sᶜ := preimage_image_eq _ inl_injective
    rw [← hpre]
    exact hopen.preimage continuous_inl
  · intro _
    refine ⟨fun F hF ↦ ?_⟩
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_compl, isOpen_compl_iff]
      refine IsSeqClosed.isClosed fun u x hu hlim ↦ ?_
      exact hF (x := inl ∘ u) hu (continuous_inl.continuousAt.tendsto.comp hlim)
    · intro α β hβα hαF hβF
      have hlim : Tendsto (fun _ : ℕ ↦ (inr β : RightOrderOmegaOneTail X)) atTop (𝓝 (inr α)) := by
        rw [tendsto_nhds]
        intro U hUo hαU
        exact Filter.Eventually.of_forall fun _ ↦ hUo.2.1 α β hβα hαU
      exact hαF (hF (fun _ ↦ hβF) hlim)
    · rintro ⟨α, hαF⟩ x hxF
      have hlim : Tendsto (fun _ : ℕ ↦ (inl x : RightOrderOmegaOneTail X)) atTop (𝓝 (inr α)) := by
        rw [tendsto_nhds]
        intro U hUo hαU
        exact Filter.Eventually.of_forall fun _ ↦ hUo.2.2 ⟨α, hαU⟩ x
      exact hαF (hF (fun _ ↦ hxF) hlim)

/-- For nonempty `X`, `RightOrderOmegaOneTail X` is separable iff `X` is separable. -/
theorem separableSpace_iff [Nonempty X] :
    SeparableSpace (RightOrderOmegaOneTail X) ↔ SeparableSpace X := by
  constructor
  · intro ⟨D, hDc, hDd⟩
    refine ⟨inl ⁻¹' D, hDc.preimage inl_injective, ?_⟩
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    obtain ⟨w, hwU, hwD⟩ := hDd.inter_open_nonempty (inl '' U)
      (isOpenEmbedding_inl.isOpenMap U hUo) ⟨inl x, x, hxU, rfl⟩
    obtain ⟨y, hyU, rfl⟩ := hwU
    exact ⟨y, hyU, hwD⟩
  · intro ⟨D, hDc, hDd⟩
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨d₀, hd₀D⟩ := hDd.inter_open_nonempty univ isOpen_univ ⟨x₀, trivial⟩
    refine ⟨inl '' D, hDc.image inl, ?_⟩
    rw [dense_iff_inter_open]
    intro U hUo ⟨z, hzU⟩
    rcases z with x | α
    · obtain ⟨y, hyU, hyD⟩ := hDd.inter_open_nonempty (inl ⁻¹' U) hUo.1 ⟨x, hzU⟩
      exact ⟨inl y, hyU, y, hyD, rfl⟩
    · exact ⟨inl d₀, hUo.2.2 ⟨α, hzU⟩ d₀, d₀, hd₀D.2, rfl⟩

/-- `RightOrderOmegaOneTail X` satisfies the countable chain condition iff `X` does. -/
theorem ccc_iff :
    (∀ S : Set (Set (RightOrderOmegaOneTail X)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  constructor
  · intro h S hSo hSd
    let S' : Set (Set (RightOrderOmegaOneTail X)) := (fun U ↦ inl '' U) '' S
    have hS'c : S'.Countable := by
      refine h S' ?_ ?_
      · rintro _ ⟨U, hUS, rfl⟩
        exact ⟨isOpenEmbedding_inl.isOpenMap U (hSo U hUS).1, (hSo U hUS).2.image inl⟩
      · rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
        have hUV : U ≠ V := fun heq ↦ hne (heq ▸ rfl)
        exact disjoint_image_of_injective inl_injective (hSd hUS hVS hUV)
    have hinj : Function.Injective (fun U : Set X ↦ inl '' U) := image_injective.2 inl_injective
    exact (hS'c.preimage hinj).mono (subset_preimage_image _ _)
  · intro h S hSo hSd
    let S₁ : Set (Set (RightOrderOmegaOneTail X)) := {U ∈ S | ∃ α : OmegaOne, inr α ∈ U}
    let S₂ : Set (Set (RightOrderOmegaOneTail X)) := {U ∈ S | ∀ α : OmegaOne, inr α ∉ U}
    have hsub : S ⊆ S₁ ∪ S₂ := fun U hUS ↦ by
      by_cases h1 : ∃ α : OmegaOne, inr α ∈ U
      · exact Or.inl ⟨hUS, h1⟩
      · push Not at h1
        exact Or.inr ⟨hUS, h1⟩
    have hS₁ : S₁.Countable := by
      refine Set.Subsingleton.countable fun U hU V hV ↦ ?_
      by_contra hne
      have hdisj := hSd hU.1 hV.1 hne
      obtain ⟨α, hαU⟩ := hU.2
      obtain ⟨β, hβV⟩ := hV.2
      exact disjoint_left.1 hdisj ((hSo U hU.1).1.2.1 α ⊥ bot_le hαU)
        ((hSo V hV.1).1.2.1 β ⊥ bot_le hβV)
    have hS₂ : S₂.Countable := by
      let T : Set (Set X) := (fun U ↦ inl ⁻¹' U) '' S₂
      have hTc : T.Countable := by
        refine h T ?_ ?_
        · rintro _ ⟨U, hU, rfl⟩
          refine ⟨(hSo U hU.1).1.1, ?_⟩
          obtain ⟨z, hzU⟩ := (hSo U hU.1).2
          rcases z with x | α
          · exact ⟨x, hzU⟩
          · exact (hU.2 α hzU).elim
        · rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
          have hUV : U ≠ V := fun heq ↦ hne (heq ▸ rfl)
          exact (hSd hU.1 hV.1 hUV).preimage inl
      have hS₂_eq : S₂ = (fun W : Set X ↦ inl '' W) '' T := by
        ext U
        simp only [mem_image, T]
        constructor
        · intro hU
          refine ⟨inl ⁻¹' U, ⟨U, hU, rfl⟩, ?_⟩
          ext z
          rcases z with x | α
          · exact ⟨fun ⟨y, hy, hyx⟩ ↦ inl_injective hyx ▸ hy, fun hx ↦ ⟨x, hx, rfl⟩⟩
          · exact ⟨fun ⟨y, _, hy⟩ ↦ (inl_ne_inr y α hy).elim, fun h ↦ (hU.2 α h).elim⟩
        · rintro ⟨_, ⟨V, hV, rfl⟩, rfl⟩
          have hVeq : inl '' (inl ⁻¹' V) = V := by
            ext z
            rcases z with x | α
            · exact ⟨fun ⟨y, hy, hyx⟩ ↦ inl_injective hyx ▸ hy, fun hx ↦ ⟨x, hx, rfl⟩⟩
            · exact ⟨fun ⟨y, _, hy⟩ ↦ (inl_ne_inr y α hy).elim, fun h ↦ (hV.2 α h).elim⟩
          rwa [hVeq]
      rw [hS₂_eq]
      exact hTc.image _
    exact (hS₁.union hS₂).mono hsub

/-- `RightOrderOmegaOneTail X` is hyperconnected (`PreirreducibleSpace`) iff `X` is. -/
theorem preirreducibleSpace_iff :
    PreirreducibleSpace (RightOrderOmegaOneTail X) ↔ PreirreducibleSpace X := by
  constructor
  · intro ⟨h⟩
    refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
    rw [univ_inter] at hUne hVne ⊢
    obtain ⟨w, -, hwU, hwV⟩ := h (inl '' U) (inl '' V) (isOpenEmbedding_inl.isOpenMap U hUo)
      (isOpenEmbedding_inl.isOpenMap V hVo) (by simpa using hUne.image inl)
      (by simpa only [subset_univ, inf_of_le_right, image_nonempty] using hVne.image inl)
    obtain ⟨x, hxU, rfl⟩ := hwU
    obtain ⟨y, hyV, hyx⟩ := hwV
    exact ⟨x, hxU, inl_injective hyx ▸ hyV⟩
  · intro ⟨h⟩
    refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
    rw [univ_inter] at hUne hVne ⊢
    obtain ⟨z₁, hz₁⟩ := hUne
    obtain ⟨z₂, hz₂⟩ := hVne
    rcases z₁ with x₁ | α₁ <;> rcases z₂ with x₂ | α₂
    · obtain ⟨x, -, hxU, hxV⟩ := h (inl ⁻¹' U) (inl ⁻¹' V) hUo.1 hVo.1
        ⟨x₁, trivial, hz₁⟩ ⟨x₂, trivial, hz₂⟩
      exact ⟨inl x, hxU, hxV⟩
    · exact ⟨inl x₁, hz₁, hVo.2.2 ⟨α₂, hz₂⟩ x₁⟩
    · exact ⟨inl x₂, hUo.2.2 ⟨α₁, hz₁⟩ x₂, hz₂⟩
    · exact ⟨inr ⊥, hUo.2.1 α₁ ⊥ bot_le hz₁, hVo.2.1 α₂ ⊥ bot_le hz₂⟩

/-- `RightOrderOmegaOneTail X` is extremally disconnected iff `X` is hyperconnected. -/
theorem extremallyDisconnected_iff :
    ExtremallyDisconnected (RightOrderOmegaOneTail X) ↔ PreirreducibleSpace X := by
  constructor
  · intro hED
    refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
    rw [univ_inter] at hUne hVne ⊢
    obtain ⟨x, hxU⟩ := hUne
    obtain ⟨y, hyV⟩ := hVne
    by_contra hdisj
    rw [Set.not_nonempty_iff_eq_empty] at hdisj
    have hcl_open : IsOpen (closure (inl '' U)) :=
      hED.open_closure (inl '' U) (isOpenEmbedding_inl.isOpenMap U hUo)
    have h0 : inr ⊥ ∈ closure (inl '' U) :=
      closure_mono (singleton_subset_iff.2 (show inl x ∈ inl '' U from ⟨x, hxU, rfl⟩))
        (specializes_inl_inr x ⊥).mem_closure
    have hy_cl : inl y ∈ closure (inl '' U) := hcl_open.2.2 ⟨⊥, h0⟩ y
    obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.1 hy_cl (inl '' V)
      (isOpenEmbedding_inl.isOpenMap V hVo) ⟨y, hyV, rfl⟩
    obtain ⟨a, haV, rfl⟩ := hwV
    obtain ⟨b, hbU, hba⟩ := hwU
    have : a ∈ U ∩ V := ⟨inl_injective hba ▸ hbU, haV⟩
    rw [hdisj] at this
    exact this
  · intro hP
    let _ : PreirreducibleSpace (RightOrderOmegaOneTail X) := preirreducibleSpace_iff.2 hP
    infer_instance

/-- `RightOrderOmegaOneTail X` is locally compact iff `X` is locally compact. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (RightOrderOmegaOneTail X) ↔ LocallyCompactSpace X := by
  constructor
  · intro _
    exact isOpenEmbedding_inl.locallyCompactSpace
  · intro _
    refine ⟨fun z s hs ↦ ?_⟩
    rcases z with x | α
    · change s ∈ 𝓝 (inl x) at hs
      have hpre : inl ⁻¹' s ∈ 𝓝 x := continuous_inl.continuousAt hs
      obtain ⟨K, hKnhds, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds x (inl ⁻¹' s) hpre
      refine ⟨inl '' K, ?_, image_subset_iff.2 hKsub, hKc.image continuous_inl⟩
      change inl '' K ∈ 𝓝 (inl x)
      rw [← isOpenEmbedding_inl.map_nhds_eq x]
      exact Filter.image_mem_map hKnhds
    · change s ∈ 𝓝 (inr α) at hs
      obtain ⟨U, hUs, hUo, hαU⟩ := mem_nhds_iff.1 hs
      exact ⟨upTo α, (isOpen_upTo α).mem_nhds (le_rfl : α ≤ α),
        (upTo_subset_of_isOpen hUo hαU).trans hUs, isCompact_upTo α⟩

/-- Every compact saturated subset of `RightOrderOmegaOneTail X` meeting `range inr` equals
`upTo α` for some `α : OmegaOne`. -/
private theorem eq_upTo_of_isCompact_isSaturated {K : Set (RightOrderOmegaOneTail X)}
    (hKc : IsCompact K) (hKs : IsSaturated K) (hmeet : ∃ α : OmegaOne, inr α ∈ K) :
    ∃ α : OmegaOne, K = upTo α := by
  have hdown : ∀ α β : OmegaOne, β ≤ α → inr α ∈ K → inr β ∈ K := fun α β hβα hαK ↦
    isSaturated_iff_forall_specLE.1 hKs (inr α) hαK (inr β)
      (specLE_iff_specializes.2 (specializes_inr_inr hβα))
  have hinl : ∀ x : X, inl x ∈ K := fun x ↦ by
    obtain ⟨α, hαK⟩ := hmeet
    exact isSaturated_iff_forall_specLE.1 hKs (inr α) hαK (inl x)
      (specLE_iff_specializes.2 (specializes_inl_inr x α))
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun β : inr ⁻¹' K ↦ upTo (X := X) β.val)
    (fun β ↦ isOpen_upTo β.val) (fun z hz ↦ by
      rcases z with x | γ
      · obtain ⟨α, hαK⟩ := hmeet
        exact mem_iUnion.2 ⟨⟨α, hαK⟩, trivial⟩
      · exact mem_iUnion.2 ⟨⟨γ, hz⟩, (le_rfl : γ ≤ γ)⟩)
  have htne : t.Nonempty := by
    by_contra hemp
    rw [Finset.not_nonempty_iff_eq_empty] at hemp
    obtain ⟨α, hαK⟩ := hmeet
    have hmem := ht hαK
    simp only [hemp, Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
        mem_empty_iff_false] at hmem
  let α : OmegaOne := (t.image Subtype.val).max' (htne.image Subtype.val)
  have hαmem : α ∈ t.image Subtype.val := Finset.max'_mem _ _
  obtain ⟨⟨α', hα'K⟩, _, hαeq⟩ := Finset.mem_image.1 hαmem
  refine ⟨α', Subset.antisymm (fun z hz ↦ ?_) (fun z hz ↦ ?_)⟩
  · rcases z with x | γ
    · trivial
    · obtain ⟨β, hβt, hγβ⟩ := mem_iUnion₂.1 (ht hz)
      have hβle : β.val ≤ α' := by
        change α' = α at hαeq
        rw [hαeq]
        exact Finset.le_max' (t.image Subtype.val) β.val (Finset.mem_image.2 ⟨β, hβt, rfl⟩)
      exact (show γ ≤ β.val from hγβ).trans hβle
  · rcases z with x | γ
    · exact hinl x
    · exact hdown α' γ hz hα'K

/-- `RightOrderOmegaOneTail X` is coherent iff `X` is coherent. -/
theorem coherentSpace_iff :
    CoherentSpace (RightOrderOmegaOneTail X) ↔ CoherentSpace X := by
  constructor
  · intro ⟨h⟩
    refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
    have hsat : ∀ K : Set X, IsSaturated K → IsSaturated (inl '' K) := fun K hKs ↦
      isSaturated_iff_forall_specLE.2 fun z₁ hz₁ z₂ hle ↦ by
        obtain ⟨x₁, hx₁K, rfl⟩ := hz₁
        have hopen : IsOpen (range (inl : X → RightOrderOmegaOneTail X)) :=
          isOpenEmbedding_inl.isOpen_range
        obtain ⟨x₂, rfl⟩ := specLE_iff_forall_isOpen.1 hle _ hopen ⟨x₁, rfl⟩
        refine ⟨x₂, isSaturated_iff_forall_specLE.1 hKs x₁ hx₁K x₂ ?_, rfl⟩
        rw [specLE_iff_forall_isOpen]
        intro U hUo hx₁U
        have hmem := specLE_iff_forall_isOpen.1 hle (inl '' U)
          (isOpenEmbedding_inl.isOpenMap U hUo) ⟨x₁, hx₁U, rfl⟩
        obtain ⟨y, hyU, hyx₂⟩ := hmem
        exact inl_injective hyx₂ ▸ hyU
    have hinter : IsCompact (inl '' K₁ ∩ inl '' K₂) :=
      h (inl '' K₁) (inl '' K₂) (hK₁c.image continuous_inl) (hsat K₁ hK₁s)
        (hK₂c.image continuous_inl) (hsat K₂ hK₂s)
    rw [← image_inter inl_injective] at hinter
    exact isOpenEmbedding_inl.isInducing.isCompact_iff.2 hinter
  · intro ⟨h⟩
    refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
    by_cases h1 : ∃ α : OmegaOne, inr α ∈ K₁
    · obtain ⟨α₁, rfl⟩ := eq_upTo_of_isCompact_isSaturated hK₁c hK₁s h1
      by_cases h2 : ∃ α : OmegaOne, inr α ∈ K₂
      · obtain ⟨α₂, rfl⟩ := eq_upTo_of_isCompact_isSaturated hK₂c hK₂s h2
        have heq : upTo (X := X) α₁ ∩ upTo α₂ = upTo (min α₁ α₂) := by
          ext z
          rcases z with x | β
          · exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨trivial, trivial⟩⟩
          · change β ≤ α₁ ∧ β ≤ α₂ ↔ β ≤ min α₁ α₂
            exact le_min_iff.symm
        rw [heq]
        exact isCompact_upTo (min α₁ α₂)
      · push Not at h2
        have hsub : K₂ ⊆ upTo α₁ := fun z hz ↦ by
          rcases z with x | β
          · trivial
          · exact (h2 β hz).elim
        rwa [inter_eq_right.2 hsub]
    · push Not at h1
      by_cases h2 : ∃ α : OmegaOne, inr α ∈ K₂
      · obtain ⟨α₂, rfl⟩ := eq_upTo_of_isCompact_isSaturated hK₂c hK₂s h2
        have hsub : K₁ ⊆ upTo α₂ := fun z hz ↦ by
          rcases z with x | β
          · trivial
          · exact (h1 β hz).elim
        rwa [inter_eq_left.2 hsub]
      · push Not at h2
        have hpre_eq : ∀ K : Set (RightOrderOmegaOneTail X), (∀ α, inr α ∉ K) →
            inl '' (inl ⁻¹' K) = K := fun K hK ↦ by
          ext z
          rcases z with x | α
          · exact ⟨fun ⟨y, hy, hyx⟩ ↦ inl_injective hyx ▸ hy, fun hx ↦ ⟨x, hx, rfl⟩⟩
          · exact ⟨fun ⟨y, _, hy⟩ ↦ (inl_ne_inr y α hy).elim, fun h ↦ (hK α h).elim⟩
        have hsat_pre : ∀ K : Set (RightOrderOmegaOneTail X), IsSaturated K →
            IsSaturated (inl ⁻¹' K) := fun K hKs ↦
          isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦
            isSaturated_iff_forall_specLE.1 hKs (inl x) hx (inl y) (hxy.map continuous_inl)
        have hK₁p : IsCompact (inl ⁻¹' K₁) :=
          isOpenEmbedding_inl.isInducing.isCompact_iff.2 (by rwa [hpre_eq K₁ h1])
        have hK₂p : IsCompact (inl ⁻¹' K₂) :=
          isOpenEmbedding_inl.isInducing.isCompact_iff.2 (by rwa [hpre_eq K₂ h2])
        have hinter : IsCompact (inl ⁻¹' K₁ ∩ inl ⁻¹' K₂) :=
          h _ _ hK₁p (hsat_pre K₁ hK₁s) hK₂p (hsat_pre K₂ hK₂s)
        have heq : K₁ ∩ K₂ = inl '' (inl ⁻¹' K₁ ∩ inl ⁻¹' K₂) := by
          rw [image_inter inl_injective, hpre_eq K₁ h1, hpre_eq K₂ h2]
        rw [heq]
        exact hinter.image continuous_inl

/-- For nonempty `X`, `RightOrderOmegaOneTail X` is meagre (first category) iff `X` is meagre. -/
theorem isMeagre_univ_iff [Nonempty X] :
    IsMeagre (univ : Set (RightOrderOmegaOneTail X)) ↔ IsMeagre (univ : Set X) := by
  have hpre_nwd : ∀ T : Set (RightOrderOmegaOneTail X),
      IsNowhereDense T → IsNowhereDense (inl ⁻¹' T) := fun T hT ↦ by
    rw [IsNowhereDense] at hT ⊢
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    have hmem : inl x ∈ interior (closure T) := by
      refine mem_interior.2 ⟨inl '' interior (closure (inl ⁻¹' T)), ?_,
        isOpenEmbedding_inl.isOpenMap _ isOpen_interior, ⟨x, hx, rfl⟩⟩
      rintro _ ⟨y, hy, rfl⟩
      exact continuous_inl.closure_preimage_subset T (interior_subset hy)
    rw [hT] at hmem
    exact hmem
  have himg_nwd : ∀ S : Set X, IsNowhereDense S → IsNowhereDense (inl '' S) := fun S hS ↦ by
    rw [IsNowhereDense] at hS ⊢
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨U, hUsub, hUo, hzU⟩ := mem_interior.1 hz
    have hUpre : inl ⁻¹' U ⊆ closure S := fun x hxU ↦ by
      have hcl := hUsub hxU
      rw [isOpenEmbedding_inl.isInducing.closure_eq_preimage_closure_image]
      exact hcl
    rcases z with x | α
    · have : x ∈ interior (closure S) := mem_interior.2 ⟨inl ⁻¹' U, hUpre, hUo.1, hzU⟩
      rw [hS] at this
      exact this
    · obtain ⟨x₀⟩ := ‹Nonempty X›
      have : x₀ ∈ interior (closure S) :=
        mem_interior.2 ⟨inl ⁻¹' U, hUpre, hUo.1, hUo.2.2 ⟨α, hzU⟩ x₀⟩
      rw [hS] at this
      exact this
  have hrange_nwd : IsNowhereDense (range (inr : OmegaOne → RightOrderOmegaOneTail X)) := by
    have hcl : IsClosed (range (inr : OmegaOne → RightOrderOmegaOneTail X)) := by
      have heq : (range (inr : OmegaOne → RightOrderOmegaOneTail X))ᶜ =
          range (inl : X → RightOrderOmegaOneTail X) := by
        ext z
        rcases z with x | α
        · exact ⟨fun _ ↦ ⟨x, rfl⟩, fun _ ⟨β, hβ⟩ ↦ inl_ne_inr x β hβ.symm⟩
        · exact ⟨fun h ↦ (h ⟨α, rfl⟩).elim, fun ⟨x, hx⟩ _ ↦ inl_ne_inr x α hx⟩
      rw [← isOpen_compl_iff, heq]
      exact isOpenEmbedding_inl.isOpen_range
    rw [IsNowhereDense, hcl.closure_eq]
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨U, hUsub, hUo, hzU⟩ := mem_interior.1 hz
    obtain ⟨α, rfl⟩ := hUsub hzU
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨β, hβ⟩ := hUsub (hUo.2.2 ⟨α, hzU⟩ x₀)
    exact inl_ne_inr x₀ β hβ.symm
  constructor
  · intro hM
    rw [isMeagre_iff_countable_union_isNowhereDense] at hM ⊢
    obtain ⟨S, hSnwd, hSc, huniv⟩ := hM
    refine ⟨(fun T ↦ inl ⁻¹' T) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨T, hTS, rfl⟩
      exact hpre_nwd T (hSnwd T hTS)
    · intro x _
      obtain ⟨T, hTS, hxT⟩ := mem_sUnion.1 (huniv (mem_univ (inl x)))
      exact mem_sUnion.2 ⟨inl ⁻¹' T, ⟨T, hTS, rfl⟩, hxT⟩
  · intro hM
    rw [isMeagre_iff_countable_union_isNowhereDense] at hM ⊢
    obtain ⟨S, hSnwd, hSc, huniv⟩ := hM
    refine ⟨insert (range inr) ((fun A ↦ inl '' A) '' S), ?_, (hSc.image _).insert _, ?_⟩
    · rintro T (rfl | ⟨A, hAS, rfl⟩)
      · exact hrange_nwd
      · exact himg_nwd A (hSnwd A hAS)
    · intro z _
      rcases z with x | α
      · obtain ⟨A, hAS, hxA⟩ := mem_sUnion.1 (huniv (mem_univ x))
        exact mem_sUnion.2 ⟨inl '' A, Or.inr ⟨A, hAS, rfl⟩, x, hxA, rfl⟩
      · exact mem_sUnion.2 ⟨range inr, Or.inl rfl, α, rfl⟩

/-! ### Cardinality of `RightOrderOmegaOneTail X` -/

/-- If `#X ≤ ℵ₁`, then `#(RightOrderOmegaOneTail X) = ℵ₁`. -/
theorem cardinal_eq_aleph_one {X : Type} (hX : #X ≤ Cardinal.aleph 1) :
    #(RightOrderOmegaOneTail X) = Cardinal.aleph 1 := by
  change #(X ⊕ OmegaOne) = Cardinal.aleph 1
  rw [Cardinal.mk_sum]
  simp only [Cardinal.lift_uzero]
  rw [OrdinalCardinalities.omegaOne]
  have hinf : ℵ₀ ≤ Cardinal.aleph 1 := by
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_le_aleph.2 zero_le_one
  exact Cardinal.add_eq_right hinf hX

/-- If `#X = 𝔠`, then `#(RightOrderOmegaOneTail X) = 𝔠`. -/
theorem cardinal_eq_continuum {X : Type} (hX : #X = 𝔠) :
    #(RightOrderOmegaOneTail X) = 𝔠 := by
  change #(X ⊕ OmegaOne) = 𝔠
  rw [Cardinal.mk_sum]
  simp only [Cardinal.lift_uzero]
  rw [hX, OrdinalCardinalities.omegaOne]
  have h1 : Cardinal.aleph 1 ≤ 𝔠 := by
    rw [Cardinal.aleph_one_le_iff]
    exact Cardinal.aleph0_lt_continuum
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum h1

/-- If `#X ≤ 2 ^ 𝔠`, then `#(RightOrderOmegaOneTail X) ≤ 2 ^ 𝔠`. -/
theorem cardinal_le_two_to_continuum {X : Type} (hX : #X ≤ 2 ^ 𝔠) :
    #(RightOrderOmegaOneTail X) ≤ 2 ^ 𝔠 := by
  change #(X ⊕ OmegaOne) ≤ 2 ^ 𝔠
  rw [Cardinal.mk_sum]
  simp only [Cardinal.lift_uzero]
  rw [OrdinalCardinalities.omegaOne]
  have h1 : Cardinal.aleph 1 ≤ 2 ^ 𝔠 :=
    (Cardinal.aleph_one_le_iff.2 Cardinal.aleph0_lt_continuum).trans (Cardinal.cantor 𝔠).le
  have hinf : ℵ₀ ≤ (2 : Cardinal) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  exact (add_le_add hX h1).trans (Cardinal.add_eq_self hinf).le

/-- If `#X = ℵ₁`, then `#X ≤ 2 ^ 𝔠`. -/
theorem cardinal_le_two_to_continuum_of_aleph_one {X : Type} (hX : #X = Cardinal.aleph 1) :
    #X ≤ 2 ^ 𝔠 := by
  rw [hX]
  exact (Cardinal.aleph_one_le_iff.2 Cardinal.aleph0_lt_continuum).trans (Cardinal.cantor 𝔠).le

/-- If `𝔠 < #X`, then `#(RightOrderOmegaOneTail X) ≠ 𝔠`. -/
theorem not_cardinal_eq_continuum_of_lt {X : Type} (hX : 𝔠 < #X) :
    #(RightOrderOmegaOneTail X) ≠ 𝔠 := by
  have hle : #X ≤ #(RightOrderOmegaOneTail X) := Cardinal.mk_le_of_injective inl_injective
  exact (hX.trans_le hle).ne'

/-- If `𝔠 ≤ #X`, then `¬ #(RightOrderOmegaOneTail X) < 𝔠`. -/
theorem not_cardinal_lt_continuum_of_le {X : Type} (hX : 𝔠 ≤ #X) :
    ¬(#(RightOrderOmegaOneTail X) < 𝔠) :=
  not_lt.2 (hX.trans (Cardinal.mk_le_of_injective inl_injective))

end RightOrderOmegaOneTail

/-! ## Section 2: Helper transfer lemmas for products, sums, and blow-ups -/

section Helpers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space with a nonempty open Baire subspace is second category (not meagre). -/
theorem not_isMeagre_univ_of_open_baire {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty)
    [BaireSpace U] : ¬IsMeagre (univ : Set X) := by
  intro hM
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM
  obtain ⟨S, hSnwd, hSc, huniv⟩ := hM
  have hsub : ∀ T : Set X, IsNowhereDense T →
      IsNowhereDense ((Subtype.val : U → X) ⁻¹' T) := fun T hT ↦ by
    rw [IsNowhereDense] at hT ⊢
    ext ⟨x, hxU⟩
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    have hmem : x ∈ interior (closure T) := by
      refine mem_interior.2 ⟨Subtype.val '' interior (closure ((Subtype.val : U → X) ⁻¹' T)), ?_,
        hUo.isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_interior, ⟨⟨x, hxU⟩, hx, rfl⟩⟩
      rintro _ ⟨⟨y, hyU⟩, hy, rfl⟩
      exact continuous_subtypeVal.closure_preimage_subset T (interior_subset hy)
    rw [hT] at hmem
    exact hmem
  have hMeagreU : IsMeagre (univ : Set U) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun T ↦ (Subtype.val : U → X) ⁻¹' T) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨T, hTS, rfl⟩
      exact hsub T (hSnwd T hTS)
    · intro x _
      obtain ⟨T, hTS, hxT⟩ := mem_sUnion.1 (huniv (mem_univ x.val))
      exact mem_sUnion.2 ⟨(Subtype.val : U → X) ⁻¹' T, ⟨T, hTS, rfl⟩, hxT⟩
  let _ : Nonempty U := hUne.to_subtype
  have hres : (∅ : Set U) ∈ residual U := by
    simpa only [IsMeagre, compl_univ] using hMeagreU
  exact (dense_of_mem_residual hres).nonempty.ne_empty rfl

/-- Every Hausdorff space is coherent. -/
theorem coherentSpace_of_t2Space [T2Space X] : CoherentSpace X where
  isCompact_inter _ _ hK₁ _ hK₂ _ := hK₁.inter_right hK₂.isClosed

/-- A countable T₁ space with no isolated points is meagre. -/
theorem isMeagre_univ_of_countable_t1_noIsolated [Countable X] [T1Space X]
    (hno : ∀ x : X, ¬IsOpen ({x} : Set X)) : IsMeagre (univ : Set X) := by
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨(fun x : X ↦ ({x} : Set X)) '' univ, ?_, countable_univ.image _, ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    ext y
    simp only [mem_empty_iff_false, iff_false]
    intro hy
    obtain ⟨U, hUsub, hUo, hyU⟩ := mem_interior.1 hy
    have hUeq : U = {x} := Subset.antisymm hUsub (singleton_subset_iff.2 (hUsub hyU ▸ hyU))
    exact hno x (hUeq ▸ hUo)
  · intro x _
    exact mem_sUnion.2 ⟨{x}, ⟨x, trivial, rfl⟩, rfl⟩

private def indiscreteFalse : WithTopology Bool ⊤ :=
  (WithTopology.equiv Bool ⊤).symm false

/-- Any two points in `WithTopology Bool ⊤` are inseparable. -/
private theorem inseparable_indiscretePair (a b : WithTopology Bool ⊤) : Inseparable a b := by
  rw [inseparable_iff_forall_isOpen]
  intro U hU
  rcases (IndiscreteTopology.isOpen_iff U).1 hU with rfl | rfl <;> simp

/-- Every open subset of `X × WithTopology Bool ⊤` is a preimage under `Prod.fst`. -/
private theorem prod_indiscrete_isOpen_iff {U : Set (X × WithTopology Bool ⊤)} :
    IsOpen U ↔ ∃ V : Set X, IsOpen V ∧ U = Prod.fst ⁻¹' V := by
  constructor
  · intro hU
    refine ⟨Prod.fst '' U, isOpenMap_fst U hU, ?_⟩
    ext ⟨x, b⟩
    simp only [mem_preimage, mem_image, Prod.exists]
    refine ⟨fun h ↦ ⟨x, b, h, rfl⟩, fun ⟨x', b', h', hx⟩ ↦ ?_⟩
    subst hx
    have hinsep : Inseparable (x', b') (x', b) := by
      rw [inseparable_prod]
      exact ⟨Inseparable.refl x', inseparable_indiscretePair b' b⟩
    exact (hinsep.mem_open_iff hU).1 h'
  · rintro ⟨V, hVo, rfl⟩
    exact hVo.preimage continuous_fst

/-- `Prod.fst : X × WithTopology Bool ⊤ → X` is inducing. -/
private theorem isInducing_fst_indiscrete :
    IsInducing (Prod.fst : X × WithTopology Bool ⊤ → X) := by
  refine ⟨TopologicalSpace.ext_iff.2 fun U ↦ ?_⟩
  rw [isOpen_induced_iff]
  refine prod_indiscrete_isOpen_iff.trans ?_
  constructor
  · rintro ⟨V, hVo, rfl⟩; exact ⟨V, hVo, rfl⟩
  · rintro ⟨V, hVo, h⟩; exact ⟨V, hVo, h.symm⟩

/-- `X × WithTopology Bool ⊤` preserves and reflects `CountablyTightSpace`. -/
theorem countablyTightSpace_prod_indiscrete_iff :
    CountablyTightSpace (X × WithTopology Bool ⊤) ↔ CountablyTightSpace X := by
  constructor
  · intro ⟨h⟩
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : (x, indiscreteFalse) ∈ closure (Prod.fst ⁻¹' A) := by
      rw [isInducing_fst_indiscrete.closure_eq_preimage_closure_image,
        image_preimage_eq A Prod.fst_surjective]
      exact hx
    obtain ⟨C, hCA, hCc, hxC⟩ := h (Prod.fst ⁻¹' A) (x, indiscreteFalse) hx'
    refine ⟨Prod.fst '' C, image_subset_iff.2 hCA, hCc.image _, ?_⟩
    rw [isInducing_fst_indiscrete.closure_eq_preimage_closure_image] at hxC
    exact hxC
  · intro ⟨h⟩
    refine ⟨fun A ⟨x, b⟩ hx ↦ ?_⟩
    have hx' : x ∈ closure (Prod.fst '' A) := by
      rw [isInducing_fst_indiscrete.closure_eq_preimage_closure_image] at hx
      exact hx
    obtain ⟨C, hCA, hCc, hxC⟩ := h (Prod.fst '' A) x hx'
    choose f hf using fun c : C ↦ hCA c.property
    refine ⟨range f, fun _ ⟨c, hc⟩ ↦ hc ▸ (hf c).1, ?_, ?_⟩
    · let _ : Countable C := hCc.to_subtype
      exact countable_range f
    · rw [isInducing_fst_indiscrete.closure_eq_preimage_closure_image]
      have hsub : C ⊆ Prod.fst '' range f := fun c hc ↦ ⟨f ⟨c, hc⟩, ⟨⟨c, hc⟩, rfl⟩, (hf ⟨c, hc⟩).2⟩
      exact closure_mono hsub hxC

/-- `X × WithTopology Bool ⊤` preserves and reflects `LocallyCompactSpace`. -/
theorem locallyCompactSpace_prod_indiscrete_iff :
    LocallyCompactSpace (X × WithTopology Bool ⊤) ↔ LocallyCompactSpace X := by
  constructor
  · intro _
    refine ⟨fun x s hs ↦ ?_⟩
    obtain ⟨K, hKnhds, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds
      (x, indiscreteFalse) (Prod.fst ⁻¹' s) (continuous_fst.continuousAt hs)
    refine ⟨Prod.fst '' K, ?_, image_subset_iff.2 hKsub, hKc.image continuous_fst⟩
    obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKnhds
    exact mem_of_superset ((isOpenMap_fst U hUo).mem_nhds ⟨(x, indiscreteFalse), hxU, rfl⟩)
      (image_mono hUK)
  · intro _
    let _ : CompactSpace (WithTopology Bool ⊤) := Finite.compactSpace
    infer_instance

/-- `X × WithTopology Bool ⊤` preserves and reflects `CoherentSpace`. -/
theorem coherentSpace_prod_indiscrete_iff :
    CoherentSpace (X × WithTopology Bool ⊤) ↔ CoherentSpace X := by
  have hsat_iff : ∀ K : Set (X × WithTopology Bool ⊤), IsSaturated K ↔
      IsSaturated (Prod.fst '' K) ∧ K = Prod.fst ⁻¹' (Prod.fst '' K) := fun K ↦ by
    constructor
    · intro hKs
      have heq : K = Prod.fst ⁻¹' (Prod.fst '' K) := by
        ext ⟨x, b⟩
        simp only [mem_preimage, mem_image, Prod.exists]
        refine ⟨fun h ↦ ⟨x, b, h, rfl⟩, fun ⟨x', b', h', hx⟩ ↦ ?_⟩
        subst hx
        have hsp : SpecLE (x', b') (x', b) :=
          specLE_iff_specializes.2
            (inseparable_prod.2 ⟨Inseparable.refl x',
              inseparable_indiscretePair b' b⟩).symm.specializes
        exact isSaturated_iff_forall_specLE.1 hKs _ h' _ hsp
      refine ⟨isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_, heq⟩
      obtain ⟨⟨x', b'⟩, h'K, rfl⟩ := hx
      have hsp : SpecLE (x', b') (y, b') := specLE_iff_forall_isOpen.2 fun U hUo h'U ↦ by
        obtain ⟨V, hVo, rfl⟩ := prod_indiscrete_isOpen_iff.1 hUo
        exact specLE_iff_forall_isOpen.1 hxy V hVo h'U
      exact ⟨(y, b'), isSaturated_iff_forall_specLE.1 hKs _ h'K _ hsp, rfl⟩
    · rintro ⟨hKs, hKeq⟩
      refine isSaturated_iff_forall_specLE.2 fun z₁ hz₁ z₂ hle ↦ ?_
      rw [hKeq] at hz₁ ⊢
      exact isSaturated_iff_forall_specLE.1 hKs _ hz₁ _ (hle.map continuous_fst)
  constructor
  · intro ⟨h⟩
    refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
    let _ : CompactSpace (WithTopology Bool ⊤) := Finite.compactSpace
    have h1c : IsCompact (K₁ ×ˢ (univ : Set (WithTopology Bool ⊤))) := hK₁c.prod isCompact_univ
    have h2c : IsCompact (K₂ ×ˢ (univ : Set (WithTopology Bool ⊤))) := hK₂c.prod isCompact_univ
    have h1s : IsSaturated (K₁ ×ˢ (univ : Set (WithTopology Bool ⊤))) := by
      rw [hsat_iff]
      have himg : Prod.fst '' (K₁ ×ˢ (univ : Set (WithTopology Bool ⊤))) = K₁ := by
        ext x; simp only [mem_image, mem_prod, mem_univ, and_true, Prod.exists, exists_const,
            exists_eq_right]
      rw [himg]
      exact ⟨hK₁s, by ext ⟨x, b⟩; simp only [mem_prod, mem_univ, and_true, mem_preimage]⟩
    have h2s : IsSaturated (K₂ ×ˢ (univ : Set (WithTopology Bool ⊤))) := by
      rw [hsat_iff]
      have himg : Prod.fst '' (K₂ ×ˢ (univ : Set (WithTopology Bool ⊤))) = K₂ := by
        ext x; simp only [mem_image, mem_prod, mem_univ, and_true, Prod.exists, exists_const,
            exists_eq_right]
      rw [himg]
      exact ⟨hK₂s, by ext ⟨x, b⟩; simp only [mem_prod, mem_univ, and_true, mem_preimage]⟩
    have hinter := (h _ _ h1c h1s h2c h2s).image continuous_fst
    have himg : Prod.fst '' ((K₁ ×ˢ (univ : Set (WithTopology Bool ⊤))) ∩
        (K₂ ×ˢ (univ : Set (WithTopology Bool ⊤)))) = K₁ ∩ K₂ := by
      ext x; simp only [mem_image, mem_inter_iff, mem_prod, mem_univ, and_true, Prod.exists,
          exists_const, exists_eq_right]
    rwa [himg] at hinter
  · intro ⟨h⟩
    refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
    obtain ⟨h1s, h1eq⟩ := (hsat_iff K₁).1 hK₁s
    obtain ⟨h2s, h2eq⟩ := (hsat_iff K₂).1 hK₂s
    have hinter : IsCompact (Prod.fst '' K₁ ∩ Prod.fst '' K₂) :=
      h _ _ (hK₁c.image continuous_fst) h1s (hK₂c.image continuous_fst) h2s
    let _ : CompactSpace (WithTopology Bool ⊤) := Finite.compactSpace
    have heq : K₁ ∩ K₂ =
        (Prod.fst '' K₁ ∩ Prod.fst '' K₂) ×ˢ (univ : Set (WithTopology Bool ⊤)) := by
      ext ⟨x, b⟩
      conv_lhs => rw [h1eq, h2eq]
      simp only [mem_inter_iff, mem_preimage, mem_image, Prod.exists, exists_and_right,
          exists_eq_right, mem_prod, mem_univ, and_true]
    rw [heq]
    exact hinter.prod isCompact_univ

/-- `X × WithTopology Bool ⊤` is meagre iff `X` is meagre. -/
theorem isMeagre_univ_prod_indiscrete_iff :
    IsMeagre (univ : Set (X × WithTopology Bool ⊤)) ↔ IsMeagre (univ : Set X) := by
  have hpre_nwd : ∀ S : Set X, IsNowhereDense S →
      IsNowhereDense (Prod.fst ⁻¹' S : Set (X × WithTopology Bool ⊤)) := fun S hS ↦ by
    rw [IsNowhereDense] at hS ⊢
    ext ⟨x, b⟩
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    obtain ⟨U, hUsub, hUo, hxU⟩ := mem_interior.1 hx
    obtain ⟨V, hVo, rfl⟩ := prod_indiscrete_isOpen_iff.1 hUo
    have hVsub : V ⊆ closure S := fun y hyV ↦ by
      have hcl : (y, b) ∈ closure (Prod.fst ⁻¹' S : Set (X × WithTopology Bool ⊤)) := hUsub hyV
      rw [isInducing_fst_indiscrete.closure_eq_preimage_closure_image,
        image_preimage_eq S Prod.fst_surjective] at hcl
      exact hcl
    have : x ∈ interior (closure S) := mem_interior.2 ⟨V, hVsub, hVo, hxU⟩
    rw [hS] at this
    exact this
  have himg_nwd : ∀ T : Set (X × WithTopology Bool ⊤), IsNowhereDense T →
      IsNowhereDense (Prod.fst '' T) := fun T hT ↦ by
    rw [IsNowhereDense] at hT ⊢
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    obtain ⟨V, hVsub, hVo, hxV⟩ := mem_interior.1 hx
    have hmem : (x, indiscreteFalse) ∈ interior (closure T) := by
      refine mem_interior.2 ⟨Prod.fst ⁻¹' V, fun ⟨y, b⟩ hy ↦ ?_, hVo.preimage continuous_fst, hxV⟩
      rw [isInducing_fst_indiscrete.closure_eq_preimage_closure_image]
      exact hVsub hy
    rw [hT] at hmem
    exact hmem
  constructor
  · intro hM
    rw [isMeagre_iff_countable_union_isNowhereDense] at hM ⊢
    obtain ⟨S, hSnwd, hSc, huniv⟩ := hM
    refine ⟨(fun T ↦ Prod.fst '' T) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨T, hTS, rfl⟩
      exact himg_nwd T (hSnwd T hTS)
    · intro x _
      obtain ⟨T, hTS, hxT⟩ := mem_sUnion.1 (huniv (mem_univ (x, indiscreteFalse)))
      exact mem_sUnion.2 ⟨Prod.fst '' T, ⟨T, hTS, rfl⟩, (x, indiscreteFalse), hxT, rfl⟩
  · intro hM
    rw [isMeagre_iff_countable_union_isNowhereDense] at hM ⊢
    obtain ⟨S, hSnwd, hSc, huniv⟩ := hM
    refine ⟨(fun A ↦ Prod.fst ⁻¹' A) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      exact hpre_nwd A (hSnwd A hAS)
    · intro ⟨x, b⟩ _
      obtain ⟨A, hAS, hxA⟩ := mem_sUnion.1 (huniv (mem_univ x))
      exact mem_sUnion.2 ⟨Prod.fst ⁻¹' A, ⟨A, hAS, rfl⟩, hxA⟩

/-- `X ⊕ Unit` preserves and reflects `CountablyTightSpace`. -/
theorem countablyTightSpace_sum_unit_iff :
    CountablyTightSpace (X ⊕ Unit) ↔ CountablyTightSpace X := by
  constructor
  · intro ⟨h⟩
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : (Sum.inl x : X ⊕ Unit) ∈ closure (Sum.inl '' A) := by
      rw [(Topology.IsOpenEmbedding.inl (X := X)
        (Y := Unit)).isInducing.closure_eq_preimage_closure_image] at hx
      exact hx
    obtain ⟨C, hCA, hCc, hxC⟩ := h (Sum.inl '' A) (Sum.inl x) hx'
    refine ⟨Sum.inl ⁻¹' C, fun y hy ↦ ?_, hCc.preimage Sum.inl_injective, ?_⟩
    · obtain ⟨a, ha, hae⟩ := hCA hy
      exact Sum.inl_injective hae ▸ ha
    · rw [(Topology.IsOpenEmbedding.inl (X := X)
        (Y := Unit)).isInducing.closure_eq_preimage_closure_image]
      have himg : Sum.inl '' (Sum.inl ⁻¹' C) = C := by
        ext z
        simp only [mem_image, mem_preimage]
        refine ⟨fun ⟨y, hy, hyz⟩ ↦ hyz ▸ hy, fun hz ↦ ?_⟩
        obtain ⟨a, _, rfl⟩ := hCA hz
        exact ⟨a, hz, rfl⟩
      rwa [himg]
  · intro ⟨h⟩
    refine ⟨fun A z hz ↦ ?_⟩
    rcases z with x | u
    · have hx : x ∈ closure (Sum.inl ⁻¹' A) := by
        rw [mem_closure_iff] at hz ⊢
        intro U hUo hxU
        obtain ⟨w, hwU, hwA⟩ := hz (Sum.inl '' U)
          (Topology.IsOpenEmbedding.inl.isOpenMap U hUo) ⟨x, hxU, rfl⟩
        obtain ⟨y, hyU, rfl⟩ := hwU
        exact ⟨y, hyU, hwA⟩
      obtain ⟨C, hCA, hCc, hxC⟩ := h (Sum.inl ⁻¹' A) x hx
      refine ⟨Sum.inl '' C, image_subset_iff.2 hCA, hCc.image _, ?_⟩
      rw [(Topology.IsOpenEmbedding.inl (X := X)
        (Y := Unit)).isInducing.closure_eq_preimage_closure_image] at hxC
      exact hxC
    · have huA : Sum.inr u ∈ A := by
        have hopen : IsOpen ({Sum.inr u} : Set (X ⊕ Unit)) := by
          have : ({Sum.inr u} : Set (X ⊕ Unit)) = Sum.inr '' {u} := by simp only [image_singleton]
          rw [this]
          exact Topology.IsOpenEmbedding.inr.isOpenMap {u} (isOpen_discrete {u})
        obtain ⟨w, hw, hwA⟩ := mem_closure_iff.1 hz {Sum.inr u} hopen rfl
        exact hw ▸ hwA
      exact ⟨{Sum.inr u}, singleton_subset_iff.2 huA, countable_singleton _, subset_closure rfl⟩

/-- `X ⊕ Unit` preserves and reflects `LocallyCompactSpace`. -/
theorem locallyCompactSpace_sum_unit_iff :
    LocallyCompactSpace (X ⊕ Unit) ↔ LocallyCompactSpace X := by
  constructor
  · intro _
    exact (Topology.IsOpenEmbedding.inl (X := X) (Y := Unit)).locallyCompactSpace
  · intro _
    infer_instance

/-- `X ⊕ Unit` preserves and reflects `CoherentSpace`. -/
theorem coherentSpace_sum_unit_iff :
    CoherentSpace (X ⊕ Unit) ↔ CoherentSpace X := by
  constructor
  · intro ⟨h⟩
    refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
    have hsat : ∀ K : Set X, IsSaturated K → IsSaturated (Sum.inl '' K : Set (X ⊕ Unit)) :=
      fun K hKs ↦ isSaturated_iff_forall_specLE.2 fun z₁ hz₁ z₂ hle ↦ by
        obtain ⟨x₁, hx₁, rfl⟩ := hz₁
        obtain ⟨x₂, rfl⟩ := specLE_iff_forall_isOpen.1 hle (range Sum.inl)
          Topology.IsOpenEmbedding.inl.isOpen_range ⟨x₁, rfl⟩
        refine ⟨x₂, isSaturated_iff_forall_specLE.1 hKs x₁ hx₁ x₂ ?_, rfl⟩
        rw [specLE_iff_forall_isOpen]
        intro U hUo hx₁U
        obtain ⟨y, hyU, hyx⟩ := specLE_iff_forall_isOpen.1 hle (Sum.inl '' U)
          (Topology.IsOpenEmbedding.inl.isOpenMap U hUo) ⟨x₁, hx₁U, rfl⟩
        exact Sum.inl_injective hyx ▸ hyU
    have hinter := h _ _ (hK₁c.image continuous_inl) (hsat K₁ hK₁s)
      (hK₂c.image continuous_inl) (hsat K₂ hK₂s)
    rw [← image_inter Sum.inl_injective] at hinter
    exact Topology.IsOpenEmbedding.inl.isInducing.isCompact_iff.2 hinter
  · intro ⟨h⟩
    refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
    have hsat_pre : ∀ K : Set (X ⊕ Unit), IsSaturated K → IsSaturated (Sum.inl ⁻¹' K) :=
      fun K hKs ↦ isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦
        isSaturated_iff_forall_specLE.1 hKs _ hx _ (hxy.map continuous_inl)
    have hcl_inl : IsClosed (range (Sum.inl : X → X ⊕ Unit)) := by
      rw [← isOpen_compl_iff]
      have : (range (Sum.inl : X → X ⊕ Unit))ᶜ = range (Sum.inr : Unit → X ⊕ Unit) := by
        ext z; cases z <;> simp
      rw [this]
      exact Topology.IsOpenEmbedding.inr.isOpen_range
    have hcomp_pre : ∀ K : Set (X ⊕ Unit), IsCompact K → IsCompact (Sum.inl ⁻¹' K) :=
      fun K hKc ↦ by
        have hsub : IsCompact (K ∩ range Sum.inl) := hKc.inter_right hcl_inl
        have heq : Sum.inl '' (Sum.inl ⁻¹' K) = K ∩ range Sum.inl := by
          ext z; cases z <;> simp
        rw [← heq] at hsub
        exact Topology.IsOpenEmbedding.inl.isInducing.isCompact_iff.2 hsub
    have hinterX : IsCompact (Sum.inl ⁻¹' K₁ ∩ Sum.inl ⁻¹' K₂) :=
      h _ _ (hcomp_pre K₁ hK₁c) (hsat_pre K₁ hK₁s) (hcomp_pre K₂ hK₂c) (hsat_pre K₂ hK₂s)
    have hpart1 : IsCompact ((K₁ ∩ K₂) ∩ range (Sum.inl : X → X ⊕ Unit)) := by
      have heq : (K₁ ∩ K₂) ∩ range (Sum.inl : X → X ⊕ Unit) =
          Sum.inl '' (Sum.inl ⁻¹' K₁ ∩ Sum.inl ⁻¹' K₂) := by
        ext z; cases z <;> simp
      rw [heq]
      exact hinterX.image continuous_inl
    have hpart2 : IsCompact ((K₁ ∩ K₂) ∩ range (Sum.inr : Unit → X ⊕ Unit)) :=
      (Set.finite_range _).subset inter_subset_right |>.isCompact
    have hunion : K₁ ∩ K₂ = ((K₁ ∩ K₂) ∩ range Sum.inl) ∪ ((K₁ ∩ K₂) ∩ range Sum.inr) := by
      ext z; cases z <;> simp
    rw [hunion]
    exact hpart1.union hpart2

/-- `X ⊕ Unit` is never hyperconnected when `X` is nonempty. -/
theorem not_preirreducibleSpace_sum_unit [Nonempty X] : ¬PreirreducibleSpace (X ⊕ Unit) := by
  intro ⟨h⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨z, -, hz1, hz2⟩ := h (range Sum.inl) (range Sum.inr)
    Topology.IsOpenEmbedding.inl.isOpen_range Topology.IsOpenEmbedding.inr.isOpen_range
    ⟨Sum.inl x, trivial, x, rfl⟩ ⟨Sum.inr (), trivial, (), rfl⟩
  obtain ⟨a, ha⟩ := hz1
  obtain ⟨b, hb⟩ := hz2
  exact Sum.inl_ne_inr (ha.trans hb.symm)

/-- `PointBlowUp X p` preserves `FirstCountableTopology`. -/
theorem firstCountableTopology_pointBlowUp [FirstCountableTopology X] (p : X) :
    FirstCountableTopology (PointBlowUp X p) :=
  PointBlowUp.isInducing_retract.firstCountableTopology

/-- `PointBlowUp X p` preserves `SeparableSpace`. -/
theorem separableSpace_pointBlowUp [SeparableSpace X] (p : X) :
    SeparableSpace (PointBlowUp X p) := by
  obtain ⟨D, hDc, hDd⟩ := ‹SeparableSpace X›
  refine ⟨PointBlowUp.of '' D, hDc.image _, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  rw [PointBlowUp.isInducing_retract.isOpen_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  obtain ⟨y, hyV, hyD⟩ := hDd.inter_open_nonempty V hVo ⟨PointBlowUp.retract z, hzU⟩
  exact ⟨PointBlowUp.of y, hyV, y, hyD, rfl⟩

/-- `PointBlowUp X p` preserves `LocallyCompactSpace`. -/
theorem locallyCompactSpace_pointBlowUp [LocallyCompactSpace X] (p : X) :
    LocallyCompactSpace (PointBlowUp X p) := by
  refine ⟨fun z s hs ↦ ?_⟩
  rw [PointBlowUp.isInducing_retract.nhds_eq_comap] at hs
  obtain ⟨t, htnhds, htsub⟩ := mem_comap.1 hs
  obtain ⟨K, hKnhds, hKsub, hKc⟩ :=
    LocallyCompactSpace.local_compact_nhds (PointBlowUp.retract z) t htnhds
  refine ⟨(PointBlowUp.retract (p := p)) ⁻¹' K, ?_, (preimage_mono hKsub).trans htsub, ?_⟩
  · rw [PointBlowUp.isInducing_retract.nhds_eq_comap]
    exact preimage_mem_comap hKnhds
  · have hsub : (PointBlowUp.retract (p := p)) ⁻¹' K ⊆
        PointBlowUp.of '' K ∪ {PointBlowUp.dup} := by
      intro w hw
      cases w with
      | dup => exact Or.inr rfl
      | of x => exact Or.inl ⟨x, hw, rfl⟩
    by_cases hpK : p ∈ K
    · have heq : (PointBlowUp.retract (p := p)) ⁻¹' K =
          PointBlowUp.of '' K ∪ {PointBlowUp.dup} := by
        refine Subset.antisymm hsub (union_subset ?_ (singleton_subset_iff.2 hpK))
        rintro _ ⟨x, hx, rfl⟩
        exact hx
      rw [heq]
      exact (hKc.image PointBlowUp.continuous_of).union isCompact_singleton
    · have heq : (PointBlowUp.retract (p := p)) ⁻¹' K = PointBlowUp.of '' K := by
        ext w
        cases w with
        | dup => simp only [mem_preimage, PointBlowUp.retract_dup, hpK, mem_image, reduceCtorEq,
            and_false, exists_false]
        | of x => simp only [mem_preimage, PointBlowUp.retract_of,
            PointBlowUp.of_injective.mem_set_image]
      rw [heq]
      exact hKc.image PointBlowUp.continuous_of

/-- `PointBlowUp X p` is coherent whenever `X` is Hausdorff. -/
theorem coherentSpace_pointBlowUp_of_t2 [T2Space X] (p : X) :
    CoherentSpace (PointBlowUp X p) where
  isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s := by
    have hpre : ∀ K : Set (PointBlowUp X p), IsSaturated K →
        K = PointBlowUp.retract ⁻¹' (PointBlowUp.retract '' K) := fun K hKs ↦ by
      ext z
      refine ⟨fun hz ↦ ⟨z, hz, rfl⟩, fun ⟨w, hwK, hwz⟩ ↦ ?_⟩
      have hsp : SpecLE w z := specLE_iff_forall_isOpen.2 fun U hUo hwU ↦ by
        rw [PointBlowUp.isInducing_retract.isOpen_iff] at hUo
        obtain ⟨V, hVo, rfl⟩ := hUo
        change PointBlowUp.retract z ∈ V
        rwa [← hwz]
      exact isSaturated_iff_forall_specLE.1 hKs w hwK z hsp
    have h1 := hK₁c.image PointBlowUp.continuous_retract
    have h2 := hK₂c.image PointBlowUp.continuous_retract
    have hinter : IsCompact (PointBlowUp.retract '' K₁ ∩ PointBlowUp.retract '' K₂) :=
      h1.inter_right h2.isClosed
    have heq : K₁ ∩ K₂ = (PointBlowUp.retract (p := p)) ⁻¹'
        (PointBlowUp.retract '' K₁ ∩ PointBlowUp.retract '' K₂) := by
      conv_lhs => rw [hpre K₁ hK₁s, hpre K₂ hK₂s]
      rfl
    rw [heq]
    by_cases hp : p ∈ PointBlowUp.retract '' K₁ ∩ PointBlowUp.retract '' K₂
    · have hEq2 : (PointBlowUp.retract (p := p)) ⁻¹'
          (PointBlowUp.retract '' K₁ ∩ PointBlowUp.retract '' K₂) =
          PointBlowUp.of '' (PointBlowUp.retract '' K₁ ∩ PointBlowUp.retract '' K₂) ∪
          {PointBlowUp.dup} := by
        ext w
        cases w with
        | dup => exact ⟨fun _ ↦ Or.inr rfl, fun _ ↦ hp⟩
        | of x => simp only [preimage_inter, mem_inter_iff, mem_preimage, PointBlowUp.retract_of,
            mem_image, union_singleton, mem_insert_iff, reduceCtorEq,
            PointBlowUp.of_injective.mem_set_image, false_or]
      rw [hEq2]
      exact (hinter.image PointBlowUp.continuous_of).union isCompact_singleton
    · have hEq2 : (PointBlowUp.retract (p := p)) ⁻¹'
          (PointBlowUp.retract '' K₁ ∩ PointBlowUp.retract '' K₂) =
          PointBlowUp.of '' (PointBlowUp.retract '' K₁ ∩ PointBlowUp.retract '' K₂) := by
        ext w
        cases w with
        | dup => exact ⟨fun h ↦ (hp h).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
        | of x => simp only [preimage_inter, mem_inter_iff, mem_preimage, PointBlowUp.retract_of,
            mem_image, PointBlowUp.of_injective.mem_set_image]
      rw [hEq2]
      exact hinter.image PointBlowUp.continuous_of

/-- `PointBlowUp X p` is not meagre whenever `X` is not meagre. -/
theorem not_isMeagre_univ_pointBlowUp (hX : ¬IsMeagre (univ : Set X)) (p : X) :
    ¬IsMeagre (univ : Set (PointBlowUp X p)) := by
  intro hM
  apply hX
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM ⊢
  obtain ⟨S, hSnwd, hSc, huniv⟩ := hM
  refine ⟨(fun T ↦ PointBlowUp.retract '' T) '' S, ?_, hSc.image _, ?_⟩
  · rintro _ ⟨T, hTS, rfl⟩
    have hT := hSnwd T hTS
    rw [IsNowhereDense] at hT ⊢
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    obtain ⟨V, hVsub, hVo, hxV⟩ := mem_interior.1 hx
    have hmem : PointBlowUp.of x ∈ interior (closure T) := by
      refine mem_interior.2 ⟨PointBlowUp.retract ⁻¹' V, fun w hw ↦ ?_,
        hVo.preimage PointBlowUp.continuous_retract, hxV⟩
      rw [PointBlowUp.isInducing_retract.closure_eq_preimage_closure_image]
      exact hVsub hw
    rw [hT] at hmem
    exact hmem
  · intro x _
    obtain ⟨T, hTS, hxT⟩ := mem_sUnion.1 (huniv (mem_univ (PointBlowUp.of x)))
    exact mem_sUnion.2 ⟨PointBlowUp.retract '' T, ⟨T, hTS, rfl⟩, PointBlowUp.of x, hxT, rfl⟩

/-- `PointBlowUp X p` is not hyperconnected when `X` is not hyperconnected. -/
theorem not_preirreducibleSpace_pointBlowUp (hX : ¬PreirreducibleSpace X) (p : X) :
    ¬PreirreducibleSpace (PointBlowUp X p) := by
  intro ⟨h⟩
  apply hX
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  rw [univ_inter] at hUne hVne ⊢
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨y, hyV⟩ := hVne
  obtain ⟨w, -, hwU, hwV⟩ := h (PointBlowUp.retract ⁻¹' U) (PointBlowUp.retract ⁻¹' V)
    (hUo.preimage PointBlowUp.continuous_retract) (hVo.preimage PointBlowUp.continuous_retract)
    ⟨PointBlowUp.of x, trivial, hxU⟩ ⟨PointBlowUp.of y, trivial, hyV⟩
  exact ⟨PointBlowUp.retract w, hwU, hwV⟩

/-- Homeomorphism invariance of meagreness of `univ`. -/
theorem isMeagre_univ_of_homeomorph (e : X ≃ₜ Y) (h : IsMeagre (univ : Set X)) :
    IsMeagre (univ : Set Y) := by
  have hmap_nwd : ∀ S : Set X, IsNowhereDense S → IsNowhereDense (e '' S) := fun S hS ↦ by
    rw [IsNowhereDense] at hS ⊢
    ext y
    simp only [mem_empty_iff_false, iff_false]
    intro hy
    obtain ⟨U, hUsub, hUo, hyU⟩ := mem_interior.1 hy
    have hmem : e.symm y ∈ interior (closure S) := by
      refine mem_interior.2 ⟨e ⁻¹' U, fun x hx ↦ ?_, hUo.preimage e.continuous, by simpa using hyU⟩
      have hcl : e x ∈ closure (e '' S) := hUsub hx
      rw [e.isInducing.closure_eq_preimage_closure_image]
      exact hcl
    rw [hS] at hmem
    exact hmem
  rw [isMeagre_iff_countable_union_isNowhereDense] at h ⊢
  obtain ⟨S, hSnwd, hSc, huniv⟩ := h
  refine ⟨(fun A ↦ e '' A) '' S, ?_, hSc.image _, ?_⟩
  · rintro _ ⟨A, hAS, rfl⟩
    exact hmap_nwd A (hSnwd A hAS)
  · intro y _
    obtain ⟨A, hAS, hxA⟩ := mem_sUnion.1 (huniv (mem_univ (e.symm y)))
    exact mem_sUnion.2 ⟨e '' A, ⟨A, hAS, rfl⟩, e.symm y, hxA, e.apply_symm_apply y⟩

/-- Homeomorphism invariance of `PreirreducibleSpace`. -/
theorem preirreducibleSpace_of_homeomorph (e : X ≃ₜ Y) (h : PreirreducibleSpace X) :
    PreirreducibleSpace Y := by
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  rw [univ_inter] at hUne hVne ⊢
  obtain ⟨y₁, hy₁⟩ := hUne
  obtain ⟨y₂, hy₂⟩ := hVne
  obtain ⟨x, -, hxU, hxV⟩ := h.isPreirreducible_univ (e ⁻¹' U) (e ⁻¹' V)
    (hUo.preimage e.continuous) (hVo.preimage e.continuous)
    ⟨e.symm y₁, trivial, by simpa using hy₁⟩ ⟨e.symm y₂, trivial, by simpa using hy₂⟩
  exact ⟨e x, hxU, hxV⟩

/-- Homeomorphism invariance of `SeparableSpace`. -/
theorem separableSpace_of_homeomorph (e : X ≃ₜ Y) (h : SeparableSpace X) :
    SeparableSpace Y := by
  obtain ⟨D, hDc, hDd⟩ := h
  refine ⟨e '' D, hDc.image _, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  obtain ⟨x, hxU, hxD⟩ := hDd.inter_open_nonempty (e ⁻¹' U) (hUo.preimage e.continuous)
    ⟨e.symm y, by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hyU⟩
  exact ⟨e x, hxU, x, hxD, rfl⟩

/-- Homeomorphism invariance of `FrechetUrysohnSpace`. -/
theorem frechetUrysohnSpace_of_homeomorph (e : X ≃ₜ Y) (h : FrechetUrysohnSpace X) :
    FrechetUrysohnSpace Y := by
  refine ⟨fun A y hy ↦ ?_⟩
  have hy' : e.symm y ∈ closure (e ⁻¹' A) := by
    have hcl : closure (e '' (e ⁻¹' A)) = closure A := by rw [e.image_preimage]
    rw [e.isInducing.closure_eq_preimage_closure_image, hcl]
    simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hy
  obtain ⟨u, huA, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (e ⁻¹' A) hy'
  exact ⟨e ∘ u, fun n ↦ huA n, by simpa using e.continuous.continuousAt.tendsto.comp hlim⟩

end Helpers

/-! ## Section 3: Component space lemmas -/

section ComponentSpaces

/-- `Circle` has cardinality `𝔠`. -/
theorem cardinal_circle : #Circle = 𝔠 := by
  apply le_antisymm
  · calc #Circle ≤ #ℂ := Cardinal.mk_subtype_le _
      _ = #(ℝ × ℝ) := Cardinal.mk_congr Complex.equivRealProd
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real]
        simp only [Cardinal.lift_uzero]
        exact Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · have hinj : Function.Injective (fun t : Ioo (0 : ℝ) 1 ↦ Circle.exp t.val) := fun a b h ↦ by
      have harg := congrArg (fun z : Circle ↦ Complex.arg (z : ℂ)) h
      have ha : Complex.arg (Circle.exp a.val : ℂ) = a.val := by
        rw [Circle.coe_exp, Complex.arg_exp_mul_I]
        exact (toIocMod_eq_self Real.two_pi_pos).2 ⟨by linarith [a.property.1, Real.pi_pos],
          by linarith [a.property.2, Real.two_le_pi]⟩
      have hb : Complex.arg (Circle.exp b.val : ℂ) = b.val := by
        rw [Circle.coe_exp, Complex.arg_exp_mul_I]
        exact (toIocMod_eq_self Real.two_pi_pos).2 ⟨by linarith [b.property.1, Real.pi_pos],
          by linarith [b.property.2, Real.two_le_pi]⟩
      exact Subtype.ext (ha.symm.trans (harg.trans hb))
    calc 𝔠 = #(Ioo (0 : ℝ) 1) := (Cardinal.mk_Ioo_real zero_lt_one).symm
      _ ≤ #Circle := Cardinal.mk_le_of_injective hinj

/-- `CombSpace` has cardinality `𝔠`. -/
theorem cardinal_combSpace : #CombSpace = 𝔠 := by
  apply le_antisymm
  · calc #CombSpace ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real]
        simp only [Cardinal.lift_uzero]
        exact Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · have hinj : Function.Injective (fun t : unitInterval ↦
        (⟨(t.val, 0), Or.inl ⟨t.property, rfl⟩⟩ : CombSpace)) := fun a b h ↦
      Subtype.ext (congrArg (fun p : CombSpace ↦ p.val.1) h)
    calc 𝔠 = #unitInterval := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #CombSpace := Cardinal.mk_le_of_injective hinj

/-- `OnePoint OpenLongRay` (the long circle) has cardinality `𝔠`. -/
theorem cardinal_longCircle : #(OnePoint OpenLongRay) = 𝔠 := by
  have hOLR : #OpenLongRay = 𝔠 := by
    apply le_antisymm
    · have hinj : Function.Injective (fun p : OpenLongRay ↦ (p.val.1, p.val.2)) := fun a b h ↦
        Subtype.ext (Prod.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
      calc #OpenLongRay ≤ #(OmegaOne × Ico (0 : ℝ) 1) := Cardinal.mk_le_of_injective hinj
        _ = 𝔠 := by
          rw [Cardinal.mk_prod]
          simp only [Cardinal.lift_uzero]
          rw [OrdinalCardinalities.omegaOne, Cardinal.mk_Ico_real zero_lt_one]
          have h1 : Cardinal.aleph 1 ≤ 𝔠 :=
            Cardinal.aleph_one_le_iff.2 Cardinal.aleph0_lt_continuum
          have hne : Cardinal.aleph 1 ≠ 0 := (Cardinal.aleph_pos 1).ne'
          exact Cardinal.mul_eq_right Cardinal.aleph0_le_continuum h1 hne
    · have hinj : Function.Injective (fun t : Ioo (0 : ℝ) 1 ↦
          (⟨(⊥, ⟨t.val, t.property.1.le, t.property.2⟩), by
            change (⊥ : LongRay) < (⊥, ⟨t.val, t.property.1.le, t.property.2⟩)
            exact Prod.Lex.right _ (Subtype.mk_lt_mk.2 t.property.1)⟩ : OpenLongRay)) :=
        fun a b h ↦ Subtype.ext (congrArg (fun p : OpenLongRay ↦ p.val.2.val) h)
      calc 𝔠 = #(Ioo (0 : ℝ) 1) := (Cardinal.mk_Ioo_real zero_lt_one).symm
        _ ≤ #OpenLongRay := Cardinal.mk_le_of_injective hinj
  change #(Option OpenLongRay) = 𝔠
  rw [Cardinal.mk_option, hOLR]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)

/-- `OnePoint OpenLongRay` does not satisfy the countable chain condition. -/
theorem not_ccc_longCircle :
    ¬(∀ S : Set (Set (OnePoint OpenLongRay)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let a : OmegaOne → OpenLongRay := fun α ↦
    ⟨(α, ⟨1 / 4, by norm_num, by norm_num⟩), by
      change (⊥ : LongRay) < _
      rcases eq_or_ne α ⊥ with rfl | hne
      · exact Prod.Lex.right _ (Subtype.mk_lt_mk.2 (by norm_num))
      · exact Prod.Lex.left _ _ (bot_lt_iff_ne_bot.2 hne)⟩
  let b : OmegaOne → OpenLongRay := fun α ↦
    ⟨(α, ⟨3 / 4, by norm_num, by norm_num⟩), by
      change (⊥ : LongRay) < _
      rcases eq_or_ne α ⊥ with rfl | hne
      · exact Prod.Lex.right _ (Subtype.mk_lt_mk.2 (by norm_num))
      · exact Prod.Lex.left _ _ (bot_lt_iff_ne_bot.2 hne)⟩
  let m : OmegaOne → OpenLongRay := fun α ↦
    ⟨(α, ⟨1 / 2, by norm_num, by norm_num⟩), by
      change (⊥ : LongRay) < _
      rcases eq_or_ne α ⊥ with rfl | hne
      · exact Prod.Lex.right _ (Subtype.mk_lt_mk.2 (by norm_num))
      · exact Prod.Lex.left _ _ (bot_lt_iff_ne_bot.2 hne)⟩
  let U : OmegaOne → Set (OnePoint OpenLongRay) := fun α ↦
    OnePoint.some '' Ioo (a α) (b α)
  have hU_mem : ∀ α : OmegaOne, OnePoint.some (m α) ∈ U α := fun α ↦
    ⟨m α, ⟨Prod.Lex.right _ (Subtype.mk_lt_mk.2 (by norm_num)),
           Prod.Lex.right _ (Subtype.mk_lt_mk.2 (by norm_num))⟩, rfl⟩
  have hU_fst : ∀ α (p : OpenLongRay), p ∈ Ioo (a α) (b α) → p.val.1 = α := fun α p hp ↦ by
    have h1 : α ≤ p.val.1 := by
      rcases Prod.Lex.lt_iff.1 hp.1 with hlt | ⟨heq, _⟩
      · exact hlt.le
      · exact heq.le
    have h2 : p.val.1 ≤ α := by
      rcases Prod.Lex.lt_iff.1 hp.2 with hlt | ⟨heq, _⟩
      · exact hlt.le
      · exact heq.le
    exact le_antisymm h2 h1
  have hU_inj : Function.Injective U := fun α β h ↦ by
    have hmem : OnePoint.some (m α) ∈ U β := h ▸ hU_mem α
    obtain ⟨p, hp, hpm⟩ := hmem
    have : m α = p := Option.some_injective _ hpm.symm
    exact ((hU_fst β p hp).symm.trans (congrArg (fun q : OpenLongRay ↦ q.val.1) this.symm)).symm
  have hct : (range U).Countable := by
    refine hccc (range U) ?_ ?_
    · rintro _ ⟨α, rfl⟩
      exact ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioo, ⟨_, hU_mem α⟩⟩
    · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
      change Disjoint (U α) (U β)
      rw [disjoint_left]
      rintro _ ⟨p, hpα, rfl⟩ ⟨q, hqβ, hqp⟩
      have heq : p = q := Option.some_injective _ hqp.symm
      have hαβ : α = β :=
        (hU_fst α p hpα).symm.trans
          ((congrArg (fun x : OpenLongRay ↦ x.val.1) heq).trans (hU_fst β q hqβ))
      exact hne (hαβ ▸ rfl)
  have hct_ord : (univ : Set OmegaOne).Countable := by
    have hpre : U ⁻¹' range U = univ := eq_univ_of_forall fun α ↦ ⟨α, rfl⟩
    rw [← hpre]
    exact hct.preimage hU_inj
  have hle : #OmegaOne ≤ ℵ₀ := by
    have : Countable OmegaOne := countable_univ_iff.1 hct_ord
    exact Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  have hlt : ℵ₀ < Cardinal.aleph 1 := by
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.2 zero_lt_one
  exact hlt.not_ge hle

/-- `SierpinskiCircle` has cardinality `𝔠`. -/
theorem cardinal_sierpinskiCircle : #SierpinskiCircle = 𝔠 := by
  let e : SierpinskiCircle ≃ Option Circle :=
    { toFun := fun
        | .dup => none
        | .of z => some z
      invFun := fun
        | none => .dup
        | some z => .of z
      left_inv := fun
        | .dup => rfl
        | .of _ => rfl
      right_inv := fun
        | none => rfl
        | some _ => rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_option, cardinal_circle]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)

/-- `SierpinskiCircle` is first countable. -/
theorem firstCountableTopology_sierpinskiCircle : FirstCountableTopology SierpinskiCircle := by
  constructor
  intro w
  cases w with
  | of z =>
    rw [← SierpinskiCircle.isOpenEmbedding_of.map_nhds_eq z]
    infer_instance
  | dup =>
    have hnhds : 𝓝 SierpinskiCircle.dup =
        Filter.comap SierpinskiCircle.retract (𝓝 (-1 : Circle)) := by
      refine le_antisymm ?_ ?_
      · exact SierpinskiCircle.continuous_retract.continuousAt.tendsto.le_comap
      · intro s hs
        obtain ⟨U, hUs, hUo, hdupU⟩ := mem_nhds_iff.1 hs
        refine Filter.mem_comap.2 ⟨SierpinskiCircle.of ⁻¹' U, hUo.1.mem_nhds (hUo.2 hdupU), ?_⟩
        intro y hy
        cases y with
        | dup => exact hUs hdupU
        | of z => exact hUs hy
    rw [hnhds]
    infer_instance

/-- `SierpinskiCircle` is separable. -/
theorem separableSpace_sierpinskiCircle : SeparableSpace SierpinskiCircle := by
  obtain ⟨D, hDc, hDd⟩ := (inferInstance : SeparableSpace Circle)
  refine ⟨SierpinskiCircle.of '' D, hDc.image _, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨w, hwU⟩
  have hne : (SierpinskiCircle.of ⁻¹' U).Nonempty := by
    cases w with
    | of z => exact ⟨z, hwU⟩
    | dup => exact ⟨-1, hUo.2 hwU⟩
  obtain ⟨z, hzU, hzD⟩ := hDd.inter_open_nonempty (SierpinskiCircle.of ⁻¹' U) hUo.1 hne
  exact ⟨SierpinskiCircle.of z, hzU, z, hzD, rfl⟩

/-- `SierpinskiCircle` is not hyperconnected. -/
theorem not_preirreducibleSpace_sierpinskiCircle : ¬PreirreducibleSpace SierpinskiCircle := by
  intro ⟨h⟩
  obtain ⟨U, V, hUo, hVo, h1U, hm1V, hUV⟩ :=
    t2_separation (show (1 : Circle) ≠ -1 from Circle.one_ne_neg_one)
  obtain ⟨w, -, hwU, hwV⟩ := h (SierpinskiCircle.of '' U) (SierpinskiCircle.of '' V)
    (SierpinskiCircle.isOpenEmbedding_of.isOpenMap U hUo)
    (SierpinskiCircle.isOpenEmbedding_of.isOpenMap V hVo)
    ⟨SierpinskiCircle.of 1, trivial, 1, h1U, rfl⟩
    ⟨SierpinskiCircle.of (-1), trivial, -1, hm1V, rfl⟩
  obtain ⟨a, haU, rfl⟩ := hwU
  obtain ⟨b, hbV, hba⟩ := hwV
  exact disjoint_left.1 hUV haU (SierpinskiCircle.of_injective hba ▸ hbV)

/-- `SierpinskiCircle` is locally compact. -/
theorem locallyCompactSpace_sierpinskiCircle : LocallyCompactSpace SierpinskiCircle := by
  constructor
  intro w s hs
  cases w with
  | of z =>
    obtain ⟨K, hKnhds, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds z
      (SierpinskiCircle.of ⁻¹' s) (SierpinskiCircle.continuous_of.continuousAt hs)
    refine ⟨SierpinskiCircle.of '' K, ?_, image_subset_iff.2 hKsub,
      hKc.image SierpinskiCircle.continuous_of⟩
    rw [← SierpinskiCircle.isOpenEmbedding_of.map_nhds_eq z]
    exact Filter.image_mem_map hKnhds
  | dup =>
    obtain ⟨U, hUs, hUo, hdupU⟩ := mem_nhds_iff.1 hs
    obtain ⟨K, hKnhds, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds (-1 : Circle)
      (SierpinskiCircle.of ⁻¹' U) (hUo.1.mem_nhds (hUo.2 hdupU))
    refine ⟨SierpinskiCircle.retract ⁻¹' K, ?_, ?_, ?_⟩
    · exact SierpinskiCircle.continuous_retract.continuousAt hKnhds
    · intro y hy
      cases y with
      | dup => exact hUs hdupU
      | of z => exact hUs (hKsub hy)
    · have heq : SierpinskiCircle.retract ⁻¹' K =
          SierpinskiCircle.of '' K ∪ {SierpinskiCircle.dup} := by
        ext y
        cases y with
        | dup => exact ⟨fun _ ↦ Or.inr rfl, fun _ ↦ by simpa using mem_of_mem_nhds hKnhds⟩
        | of z => simp only [mem_preimage, SierpinskiCircle.retract_of, union_singleton,
            mem_insert_iff, reduceCtorEq, SierpinskiCircle.of_injective.mem_set_image, false_or]
      rw [heq]
      exact (hKc.image SierpinskiCircle.continuous_of).union isCompact_singleton

/-- `SierpinskiCircle` is coherent. -/
theorem coherentSpace_sierpinskiCircle : CoherentSpace SierpinskiCircle := by
  have hcomp_pre : ∀ K : Set SierpinskiCircle, IsCompact K → IsSaturated K →
      IsCompact (SierpinskiCircle.of ⁻¹' K) := fun K hKc hKs ↦ by
    refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
    by_cases hdup : SierpinskiCircle.dup ∈ K
    · have hm1 : (-1 : Circle) ∈ SierpinskiCircle.of ⁻¹' K := by
        have hsp : SpecLE SierpinskiCircle.dup (SierpinskiCircle.of (-1)) :=
          specLE_iff_forall_isOpen.2 fun W hWo hW ↦ (SierpinskiCircle.isOpen_iff.1 hWo).2 hW
        exact isSaturated_iff_forall_specLE.1 hKs _ hdup _ hsp
      have hcov' : K ⊆ ⋃ i, SierpinskiCircle.retract ⁻¹' (U i) := fun y hy ↦ by
        cases y with
        | dup => simpa only [mem_iUnion, mem_preimage, SierpinskiCircle.retract_dup] using hcov hm1
        | of z => simpa only [mem_iUnion, mem_preimage, SierpinskiCircle.retract_of] using hcov hy
      obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun i ↦ SierpinskiCircle.retract ⁻¹' (U i))
        (fun i ↦ (hUo i).preimage SierpinskiCircle.continuous_retract) hcov'
      exact ⟨t, fun z hz ↦ by simpa using ht hz⟩
    · have heq : SierpinskiCircle.of '' (SierpinskiCircle.of ⁻¹' K) = K := by
        ext y
        cases y with
        | dup =>
          constructor
          · rintro ⟨_, _, h⟩; cases h
          · intro h; exact (hdup h).elim
        | of z => simp only [SierpinskiCircle.of_injective.mem_set_image, mem_preimage]
      have hKc' : IsCompact (SierpinskiCircle.of ⁻¹' K) :=
        SierpinskiCircle.isOpenEmbedding_of.isInducing.isCompact_iff.2 (by rwa [heq])
      exact hKc'.elim_finite_subcover U hUo hcov
  refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
  have h1 := hcomp_pre K₁ hK₁c hK₁s
  have h2 := hcomp_pre K₂ hK₂c hK₂s
  have hinter : IsCompact (SierpinskiCircle.of ⁻¹' (K₁ ∩ K₂)) := h1.inter_right h2.isClosed
  by_cases hdup : SierpinskiCircle.dup ∈ K₁ ∩ K₂
  · have heq : K₁ ∩ K₂ = SierpinskiCircle.of '' (SierpinskiCircle.of ⁻¹' (K₁ ∩ K₂)) ∪
        {SierpinskiCircle.dup} := by
      ext y
      cases y with
      | dup =>
        constructor
        · intro _; exact Or.inr rfl
        · intro _; exact hdup
      | of z => simp only [mem_inter_iff, preimage_inter, union_singleton, mem_insert_iff,
          reduceCtorEq, SierpinskiCircle.of_injective.mem_set_image, mem_preimage, false_or]
    rw [heq]
    exact (hinter.image SierpinskiCircle.continuous_of).union isCompact_singleton
  · have heq : K₁ ∩ K₂ = SierpinskiCircle.of '' (SierpinskiCircle.of ⁻¹' (K₁ ∩ K₂)) := by
      ext y
      cases y with
      | dup =>
        constructor
        · intro h; exact (hdup h).elim
        · rintro ⟨_, _, h⟩; cases h
      | of z => simp only [mem_inter_iff, preimage_inter,
          SierpinskiCircle.of_injective.mem_set_image, mem_preimage]
    rw [heq]
    exact hinter.image SierpinskiCircle.continuous_of

/-- `SierpinskiCircle` is second category (not meagre). -/
theorem not_isMeagre_univ_sierpinskiCircle : ¬IsMeagre (univ : Set SierpinskiCircle) := by
  let U : Set SierpinskiCircle := range SierpinskiCircle.of
  have hUo : IsOpen U := SierpinskiCircle.isOpenEmbedding_of.isOpen_range
  have hUne : U.Nonempty := ⟨SierpinskiCircle.of 1, 1, rfl⟩
  let e : Circle ≃ₜ U := SierpinskiCircle.isOpenEmbedding_of.isEmbedding.toHomeomorph
  have _ : BaireSpace U := Homeomorph.baireSpace e
  exact not_isMeagre_univ_of_open_baire hUo hUne

/-- `KhalimskyOmegaOne` has cardinality `ℵ₁`. -/
theorem cardinal_khalimskyOmegaOne : #KhalimskyOmegaOne = Cardinal.aleph 1 := by
  let e : KhalimskyOmegaOne ≃ WithTop OmegaOne :=
    { toFun := KhalimskyOmegaOne.toVal
      invFun := KhalimskyOmegaOne.mk
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e]
  change #(Option OmegaOne) = Cardinal.aleph 1
  rw [Cardinal.mk_option, OrdinalCardinalities.omegaOne]
  have hinf : ℵ₀ ≤ Cardinal.aleph 1 := by
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_le_aleph.2 zero_le_one
  exact Cardinal.add_eq_left hinf (Cardinal.one_le_aleph0.trans hinf)

/-- `KhalimskyOmegaOne` does not have countable tightness. -/
theorem not_countablyTightSpace_khalimskyOmegaOne :
    ¬CountablyTightSpace KhalimskyOmegaOne := by
  intro ⟨h⟩
  let A : Set KhalimskyOmegaOne := range KhalimskyOmegaOne.ofOrd
  have hcl : KhalimskyOmegaOne.top ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo htopU
    obtain ⟨β, hβ⟩ := (KhalimskyOmegaOne.isOpen_iff.1 hUo).1 htopU
    obtain ⟨γ, hγ⟩ := exists_gt β
    exact ⟨KhalimskyOmegaOne.ofOrd γ, hβ γ hγ, γ, rfl⟩
  obtain ⟨C, hCA, hCc, htopC⟩ := h A KhalimskyOmegaOne.top hcl
  have hct : (KhalimskyOmegaOne.ofOrd ⁻¹' C).Countable :=
    hCc.preimage KhalimskyOmegaOne.ofOrd_injective
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hct
  let δ : OmegaOne := KhalimskyOmegaOne.evenAbove β
  have hVo : IsOpen (KhalimskyOmegaOne.tail δ) :=
    KhalimskyOmegaOne.isOpen_tail_of_not_isOdd (KhalimskyOmegaOne.not_isOdd_evenAbove β)
  have htopV : KhalimskyOmegaOne.top ∈ KhalimskyOmegaOne.tail δ := by
    change KhalimskyOmegaOne.top = KhalimskyOmegaOne.top ∨ _
    exact Or.inl rfl
  obtain ⟨w, hwV, hwC⟩ := mem_closure_iff.1 htopC (KhalimskyOmegaOne.tail δ) hVo htopV
  obtain ⟨γ, rfl⟩ := hCA hwC
  rcases hwV with htop | ⟨γ', hδγ', heq⟩
  · exact KhalimskyOmegaOne.ofOrd_ne_top γ htop
  · have hγeq : γ = γ' := KhalimskyOmegaOne.ofOrd_injective heq
    subst hγeq
    have hγle : γ ≤ β := hβ hwC
    exact hδγ'.not_ge (hγle.trans (KhalimskyOmegaOne.le_evenAbove β))

/-- `KhalimskyOmegaOne` does not satisfy the countable chain condition. -/
theorem not_ccc_khalimskyOmegaOne :
    ¬(∀ S : Set (Set KhalimskyOmegaOne),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let Odds : Set OmegaOne := {α : OmegaOne | KhalimskyOmegaOne.isOdd α}
  let S : Set (Set KhalimskyOmegaOne) := (fun α : OmegaOne ↦ {KhalimskyOmegaOne.ofOrd α}) '' Odds
  have hSc : S.Countable := by
    refine hccc S ?_ ?_
    · rintro _ ⟨α, hα, rfl⟩
      exact ⟨KhalimskyOmegaOne.isOpen_singleton_of_isOdd hα, singleton_nonempty _⟩
    · rintro _ ⟨α, _, rfl⟩ _ ⟨β, _, rfl⟩ hne
      change Disjoint ({KhalimskyOmegaOne.ofOrd α} : Set KhalimskyOmegaOne)
        ({KhalimskyOmegaOne.ofOrd β} : Set KhalimskyOmegaOne)
      rw [Set.disjoint_singleton]
      intro heq
      have hαβ : α = β := KhalimskyOmegaOne.ofOrd_injective heq
      exact hne (by subst hαβ; rfl)
  have hOddc : Odds.Countable := by
    have hinj : Function.Injective (fun α : OmegaOne ↦ ({KhalimskyOmegaOne.ofOrd α} : Set _)) :=
      fun α β h ↦ KhalimskyOmegaOne.ofOrd_injective (singleton_injective h)
    exact (hSc.preimage hinj).mono (subset_preimage_image _ _)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hOddc
  obtain ⟨γ, hγ⟩ := exists_gt β
  let δ := KhalimskyOmegaOne.oddAbove γ
  have hle : δ ≤ β := hβ (KhalimskyOmegaOne.isOdd_oddAbove γ)
  exact hγ.not_ge ((KhalimskyOmegaOne.le_oddAbove γ).trans hle)

/-- `KhalimskyOmegaOne` is locally compact (via its compact open basis). -/
theorem locallyCompactSpace_khalimskyOmegaOne : LocallyCompactSpace KhalimskyOmegaOne := by
  have hP : PrespectralSpace KhalimskyOmegaOne :=
    DomainTheorySeedValues.khalimskyOmegaOne_prespectralSpace
  have hb := hP.isTopologicalBasis
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
  obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKU⟩ := hb.exists_subset_of_mem_open hxU hUo
  exact ⟨K, hKo.mem_nhds hxK, hKU.trans hUs, hKc⟩

/-! ### `IndiscreteLoopBlowUp Circle` -/
section IndiscreteLoopCircle

private local instance : HasClosedPoint Circle := circle_hasClosedPoint

private abbrev WedgeCircle : Type :=
  WedgeAt Circle Circle
    (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Circle)) (1 : Circle)

private theorem compactSpace_wedgeCircle : CompactSpace WedgeCircle := by
  have hcov : (univ : Set WedgeCircle) =
      range WedgeAt.inl ∪ range WedgeAt.inr := WedgeAt.range_inl_union_range_inr.symm
  refine ⟨?_⟩
  rw [hcov]
  exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

private theorem t2Space_wedgeCircle : T2Space WedgeCircle :=
  (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

private theorem metrizableSpace_wedgeCircle : MetrizableSpace WedgeCircle :=
  (WedgeAt.metrizableSpace_iff isClosed_singleton isClosed_singleton).2
    ⟨inferInstance, inferInstance⟩

private theorem separableSpace_wedgeCircle : SeparableSpace WedgeCircle := by
  obtain ⟨D, hDc, hDd⟩ := (inferInstance : SeparableSpace Circle)
  refine ⟨WedgeAt.inl '' D ∪ WedgeAt.inr '' D, (hDc.image _).union (hDc.image _), ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨w, hwU⟩
  have hmem : w ∈ range (WedgeAt.inl : Circle → WedgeCircle) ∪
      range (WedgeAt.inr : Circle → WedgeCircle) := by
    rw [WedgeAt.range_inl_union_range_inr]; exact mem_univ w
  rcases hmem with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty (WedgeAt.inl ⁻¹' U)
      (hUo.preimage WedgeAt.continuous_inl) ⟨x, hwU⟩
    exact ⟨WedgeAt.inl d, hdU, Or.inl ⟨d, hdD, rfl⟩⟩
  · obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty (WedgeAt.inr ⁻¹' U)
      (hUo.preimage WedgeAt.continuous_inr) ⟨y, hwU⟩
    exact ⟨WedgeAt.inr d, hdU, Or.inr ⟨d, hdD, rfl⟩⟩

private theorem not_preirreducibleSpace_wedgeCircle : ¬PreirreducibleSpace WedgeCircle := by
  let _ : Nontrivial Circle := ⟨⟨1, -1, Circle.one_ne_neg_one⟩⟩
  exact WedgeAt.not_preirreducibleSpace isClosed_singleton isClosed_singleton

private theorem cardinal_indiscreteLoopCircle : #(IndiscreteLoopBlowUp Circle) = 𝔠 := by
  classical
  let e := IndiscreteLoopBlowUp.equivBlowUp (X := Circle)
  rw [Cardinal.mk_congr e.toEquiv]
  apply le_antisymm
  · have hmem_union : ∀ w : WedgeCircle, (∃ x : Circle, WedgeAt.inl x = w) ∨
        (∃ y : Circle, WedgeAt.inr y = w) := fun w ↦ by
      have hm : w ∈ range (WedgeAt.inl : Circle → WedgeCircle) ∪
          range (WedgeAt.inr : Circle → WedgeCircle) := by
        rw [WedgeAt.range_inl_union_range_inr]; exact mem_univ w
      exact hm
    let g : PointBlowUp WedgeCircle (WedgeAt.inr (-1 : Circle)) → Option (Circle ⊕ Circle) := fun
      | .dup => none
      | .of w =>
        if h : ∃ x : Circle, WedgeAt.inl x = w then some (.inl h.choose)
        else some (.inr ((hmem_union w).resolve_left h).choose)
    have hginj : Function.Injective g := fun a b hab ↦ by
      cases a with
      | dup =>
        cases b with
        | dup => rfl
        | of w =>
          dsimp only [g] at hab
          split_ifs at hab
      | of w₁ =>
        cases b with
        | dup =>
          dsimp only [g] at hab
          split_ifs at hab
        | of w₂ =>
          dsimp only [g] at hab
          split_ifs at hab with h1 h2 h2
          · have hx : h1.choose = h2.choose := Sum.inl_injective (Option.some_injective _ hab)
            exact congrArg PointBlowUp.of
              (h1.choose_spec.symm.trans ((congrArg WedgeAt.inl hx).trans h2.choose_spec))
          · exact False.elim (by cases Option.some_injective _ hab)
          · exact False.elim (by cases Option.some_injective _ hab)
          · have hy : ((hmem_union w₁).resolve_left h1).choose =
                ((hmem_union w₂).resolve_left h2).choose :=
              Sum.inr_injective (Option.some_injective _ hab)
            exact congrArg PointBlowUp.of
              (((hmem_union w₁).resolve_left h1).choose_spec.symm.trans
                ((congrArg WedgeAt.inr hy).trans ((hmem_union w₂).resolve_left h2).choose_spec))
    calc #(PointBlowUp WedgeCircle (WedgeAt.inr (-1 : Circle)))
        ≤ #(Option (Circle ⊕ Circle)) := Cardinal.mk_le_of_injective hginj
      _ = 𝔠 := by
          rw [Cardinal.mk_option, Cardinal.mk_sum]
          simp only [Cardinal.lift_uzero]
          rw [cardinal_circle, Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum
              (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)]
  · calc 𝔠 = #Circle := cardinal_circle.symm
      _ ≤ #(PointBlowUp WedgeCircle (WedgeAt.inr (-1 : Circle))) :=
          Cardinal.mk_le_of_injective (PointBlowUp.of_injective.comp WedgeAt.inl_injective)

end IndiscreteLoopCircle

/-- `KirchSpace` is meagre (countable T₁ with no isolated points). -/
theorem isMeagre_univ_kirchSpace : IsMeagre (univ : Set KirchSpace) :=
  isMeagre_univ_of_countable_t1_noIsolated fun x hx ↦
    KirchSpace.not_hasIsolatedPoint ⟨x, hx⟩

/-- `KirchSpace` is not locally compact (a locally compact T₂ space is Baire, hence not meagre). -/
theorem not_locallyCompactSpace_kirchSpace : ¬LocallyCompactSpace KirchSpace := fun _ ↦ by
  have _ : BaireSpace KirchSpace := BaireSpace.of_t2Space_locallyCompactSpace
  exact not_isMeagre_univ_of_baireSpace isMeagre_univ_kirchSpace

/-- `BernsteinPlane.carrier` is not locally compact (T₂ + locally compact implies Baire). -/
theorem not_locallyCompactSpace_bernstein :
    ¬LocallyCompactSpace BernsteinPlane.carrier := fun _ ↦ by
  have _ : BaireSpace BernsteinPlane.carrier := BaireSpace.of_t2Space_locallyCompactSpace
  exact BernsteinPlane.not_secondCategory not_isMeagre_univ_of_baireSpace

/-- `HalfDisc` is not locally compact (T₂ + locally compact implies regular, hence semiregular). -/
theorem not_locallyCompactSpace_halfDisc : ¬LocallyCompactSpace HalfDisc := fun _ ↦
  HalfDisc.not_semiregularSpace inferInstance

/-- `HalfDisc` is not meagre (it is a Baire space). -/
theorem not_isMeagre_univ_halfDisc : ¬IsMeagre (univ : Set HalfDisc) := by
  have _ : BaireSpace HalfDisc := HalfDisc.baireSpace
  exact not_isMeagre_univ_of_baireSpace

/-- `NovakSpace.Carrier` is not locally compact. -/
theorem not_locallyCompactSpace_novak : ¬LocallyCompactSpace NovakSpace.Carrier := fun _ ↦
  NovakSpace.not_weaklyLocallyCompactSpace inferInstance

/-- `NovakSpace.Carrier` is not meagre (it has an isolated point). -/
theorem not_isMeagre_univ_novak : ¬IsMeagre (univ : Set NovakSpace.Carrier) := by
  have _ : HasIsolatedPoint NovakSpace.Carrier := NovakSpace.hasIsolatedPoint
  exact not_isMeagre_univ_of_hasIsolatedPoint

/-- `PosetTwoZeros` has an isolated point (`frac 0`), hence is not meagre. -/
theorem not_isMeagre_univ_posetTwoZeros : ¬IsMeagre (univ : Set PosetTwoZeros) := by
  have _ : HasIsolatedPoint PosetTwoZeros := ⟨PosetTwoZeros.frac 0, by
    rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro a b hab ha
    rw [mem_singleton_iff] at ha ⊢
    subst ha
    exact le_antisymm (PosetTwoZeros.le_frac_zero b) hab⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint

/-- `WithTopology Bool ⊤` is not meagre. -/
theorem not_isMeagre_univ_indiscretePair : ¬IsMeagre (univ : Set (WithTopology Bool ⊤)) := by
  intro hM
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM
  obtain ⟨S, hSnwd, -, huniv⟩ := hM
  obtain ⟨T, hTS, hxT⟩ := mem_sUnion.1 (huniv (mem_univ indiscreteFalse))
  have hT := hSnwd T hTS
  have hcl : closure T = univ := by
    have hTc : IsClosed (closure T) := isClosed_closure
    have hTo : IsOpen (closure T)ᶜ := hTc.isOpen_compl
    rcases (IndiscreteTopology.isOpen_iff (closure T)ᶜ).1 hTo with hemp | hun
    · exact compl_empty_iff.1 hemp
    · exfalso
      have : indiscreteFalse ∈ (closure T)ᶜ := hun.symm ▸ mem_univ _
      exact this (subset_closure hxT)
  rw [IsNowhereDense, hcl, interior_univ] at hT
  exact univ_nonempty.ne_empty hT

/-- `ℚ` is meagre. -/
theorem isMeagre_univ_rat : IsMeagre (univ : Set ℚ) :=
  isMeagre_univ_of_countable_t1_noIsolated fun q hq ↦ by
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.1 hq q rfl
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
    have hn_pos : (0 : ℚ) < (n : ℚ) + 1 := by positivity
    let r : ℚ := q + 1 / ((n : ℚ) + 1)
    have hdist : dist r q < ε := by
      rw [Rat.dist_eq]
      have hposR : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have hcast : ((r : ℚ) : ℝ) - ((q : ℚ) : ℝ) = 1 / ((n : ℝ) + 1) := by simp only [one_div,
          Rat.cast_add, Rat.cast_inv, Rat.cast_natCast, Rat.cast_one, add_sub_cancel_left, r]
      rw [hcast, abs_of_pos (div_pos one_pos hposR), div_lt_iff₀ hposR]
      have h1 : (1 : ℝ) < ((n : ℝ) + 1) * ε := by
        have : (1 / ε : ℝ) < (n : ℝ) + 1 := lt_trans hn (by linarith)
        rwa [div_lt_iff₀ hε] at this
      linarith
    have hrq : r = q := hsub hdist
    have : (1 / ((n : ℚ) + 1) : ℚ) = 0 := by linarith [hrq]
    exact div_ne_zero one_ne_zero hn_pos.ne' this

/-- `ℚ` is not locally compact. -/
theorem not_locallyCompactSpace_rat : ¬LocallyCompactSpace ℚ := fun _ ↦ by
  have _ : BaireSpace ℚ := BaireSpace.of_t2Space_locallyCompactSpace
  exact not_isMeagre_univ_of_baireSpace isMeagre_univ_rat

/-! ### Hewitt condensation and `OpenNatExtension` lemmas -/

section HewittAndOpenNat

/-- `BernsteinNiemytzkiCorkscrew.Space` is sequential. -/
theorem sequentialSpace_corkscrew : SequentialSpace BernsteinNiemytzkiCorkscrew.Space := by
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff]
  refine ⟨fun j ↦ ?_, fun hneg ↦ ?_, fun hpos ↦ ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    refine IsSeqClosed.isClosed fun u y hu hlim ↦ ?_
    have hcont : Continuous (BernsteinNiemytzkiCorkscrew.gluing.chart j) :=
      BernsteinNiemytzkiCorkscrew.gluing.continuous_chart j
    exact hF (x := fun n ↦ BernsteinNiemytzkiCorkscrew.gluing.chart j (u n)) hu
      (hcont.continuousAt.tendsto.comp hlim)
  · by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ j : ℤ, j ≤ -(n : ℤ) ∧ ∃ y : Niemytzki,
        BernsteinNiemytzkiCorkscrew.gluing.chart j y ∈ F := fun n ↦ by
      obtain ⟨j, hj, y, hy⟩ := hno (-(n : ℤ))
      exact ⟨j, hj, y, not_not.1 hy⟩
    choose j hj y hy using hex
    have hlim : Tendsto (fun n : ℕ ↦ BernsteinNiemytzkiCorkscrew.gluing.chart (j n) (y n))
        atTop (𝓝 DoubleJones.Space.neg) := by
      rw [tendsto_nhds]
      intro U hUo hnegU
      obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1 hUo).2.1 hnegU
      exact Filter.eventually_atTop.2 ⟨Int.toNat (-N), fun n hn ↦ hN (j n) (by
        have h1 : -N ≤ (n : ℤ) := by omega
        linarith [hj n]) (y n)⟩
    exact hneg (hF hy hlim)
  · by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ j : ℤ, (n : ℤ) ≤ j ∧ ∃ y : Niemytzki,
        BernsteinNiemytzkiCorkscrew.gluing.chart j y ∈ F := fun n ↦ by
      obtain ⟨j, hj, y, hy⟩ := hno (n : ℤ)
      exact ⟨j, hj, y, not_not.1 hy⟩
    choose j hj y hy using hex
    have hlim : Tendsto (fun n : ℕ ↦ BernsteinNiemytzkiCorkscrew.gluing.chart (j n) (y n))
        atTop (𝓝 DoubleJones.Space.pos) := by
      rw [tendsto_nhds]
      intro U hUo hposU
      obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1 hUo).2.2 hposU
      exact Filter.eventually_atTop.2 ⟨Int.toNat N, fun n hn ↦ hN (j n) (by
        have h1 : N ≤ (n : ℤ) := by omega
        linarith [hj n]) (y n)⟩
    exact hpos (hF hy hlim)

/-- Any `HewittBaseCondensation.Condensed B attach` is sequential whenever `B` is sequential. -/
theorem sequentialSpace_condensed {B : Type} [TopologicalSpace B] [SequentialSpace B]
    {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B} :
    SequentialSpace (HewittBaseCondensation.Condensed B attach) := by
  have _ : SequentialSpace BernsteinNiemytzkiCorkscrew.Space := sequentialSpace_corkscrew
  refine ⟨fun F hF ↦ ?_⟩
  rw [HewittBaseCondensation.isClosed_iff]
  refine ⟨IsSeqClosed.isClosed fun u b hu hlim ↦
      hF (x := HewittBaseCondensation.base attach ∘ u) hu
        ((HewittBaseCondensation.continuous_base (attach := attach)).continuousAt.tendsto.comp
          hlim),
    fun i ↦ IsSeqClosed.isClosed fun u t hu hlim ↦
      hF (x := HewittBaseCondensation.copy attach i ∘ u) hu
        ((HewittBaseCondensation.continuous_copy (attach := attach) i).continuousAt.tendsto.comp
          hlim)⟩

/-- `PointBlowUp X p` preserves `SequentialSpace`. -/
theorem sequentialSpace_pointBlowUp {X : Type*} [TopologicalSpace X] [SequentialSpace X] (p : X) :
    SequentialSpace (PointBlowUp X p) := by
  refine ⟨fun F hF ↦ ?_⟩
  have hsat : F = PointBlowUp.retract ⁻¹' (PointBlowUp.of ⁻¹' F) := by
    ext z
    cases z with
    | of x => rfl
    | dup =>
      constructor
      · intro hdup
        have hlim : Tendsto (fun _ : ℕ ↦ (PointBlowUp.dup : PointBlowUp X p)) atTop
            (𝓝 (PointBlowUp.of p)) := by
          rw [PointBlowUp.isInducing_retract.tendsto_nhds_iff]
          exact tendsto_const_nhds
        exact hF (fun _ ↦ hdup) hlim
      · intro hp
        have hlim : Tendsto (fun _ : ℕ ↦ (PointBlowUp.of p : PointBlowUp X p)) atTop
            (𝓝 PointBlowUp.dup) := by
          rw [PointBlowUp.isInducing_retract.tendsto_nhds_iff]
          exact tendsto_const_nhds
        exact hF (fun _ ↦ hp) hlim
  rw [hsat]
  refine IsClosed.preimage PointBlowUp.continuous_retract ?_
  refine IsSeqClosed.isClosed fun u x hu hlim ↦ ?_
  exact hF (x := PointBlowUp.of ∘ u) hu (PointBlowUp.continuous_of.continuousAt.tendsto.comp hlim)

/-- `PointBlowUp X p` reflects `FrechetUrysohnSpace`. -/
theorem not_frechetUrysohnSpace_pointBlowUp {X : Type*} [TopologicalSpace X]
    (hX : ¬FrechetUrysohnSpace X) (p : X) : ¬FrechetUrysohnSpace (PointBlowUp X p) := by
  intro _
  apply hX
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : PointBlowUp.of x ∈ closure (PointBlowUp.of '' A : Set (PointBlowUp X p)) := by
    rw [PointBlowUp.isEmbedding_of.isInducing.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨u, huA, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (PointBlowUp.of '' A) hx'
  choose v hvA hveq using huA
  refine ⟨v, hvA, ?_⟩
  rw [(PointBlowUp.isEmbedding_of (p := p)).isInducing.tendsto_nhds_iff]
  have hcomp : (PointBlowUp.of (p := p) ∘ v) = u := funext hveq
  rw [hcomp]
  exact hlim

/-- `PointBlowUp X p` reflects the countable chain condition. -/
theorem not_ccc_pointBlowUp {X : Type*} [TopologicalSpace X]
    (hX : ¬(∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
    (p : X) :
    ¬(∀ S : Set (Set (PointBlowUp X p)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro h
  apply hX
  intro S hSo hSd
  let S' : Set (Set (PointBlowUp X p)) := (fun U ↦ PointBlowUp.retract ⁻¹' U) '' S
  have hS'c : S'.Countable := by
    refine h S' ?_ ?_
    · rintro _ ⟨U, hUS, rfl⟩
      obtain ⟨x, hxU⟩ := (hSo U hUS).2
      exact ⟨(hSo U hUS).1.preimage PointBlowUp.continuous_retract, ⟨PointBlowUp.of x, hxU⟩⟩
    · rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
      change Disjoint ((PointBlowUp.retract (p := p)) ⁻¹' U) ((PointBlowUp.retract (p := p)) ⁻¹' V)
      have hUV : U ≠ V := fun heq ↦ hne (heq ▸ rfl)
      exact (hSd hUS hVS hUV).preimage (PointBlowUp.retract (p := p))
  have hinj : Function.Injective (fun U : Set X ↦ (PointBlowUp.retract (p := p)) ⁻¹' U) :=
    preimage_injective.2 PointBlowUp.retract_surjective
  exact (hS'c.preimage hinj).mono (subset_preimage_image _ _)

/-- `PointBlowUp X p` reflects `LocallyCompactSpace`. -/
theorem not_locallyCompactSpace_pointBlowUp {X : Type*} [TopologicalSpace X]
    (hX : ¬LocallyCompactSpace X) (p : X) : ¬LocallyCompactSpace (PointBlowUp X p) := by
  intro _
  apply hX
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨K, hKnhds, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds (X := PointBlowUp X p)
    (PointBlowUp.of x) ((PointBlowUp.retract (p := p)) ⁻¹' s)
    (PointBlowUp.continuous_retract.continuousAt hs)
  refine ⟨PointBlowUp.retract '' K, ?_, image_subset_iff.2 hKsub,
    hKc.image PointBlowUp.continuous_retract⟩
  obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKnhds
  rw [PointBlowUp.isInducing_retract.isOpen_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  have hVsub : V ⊆ PointBlowUp.retract '' K := fun y hyV ↦
    ⟨PointBlowUp.of y, hUK hyV, rfl⟩
  exact mem_of_superset (hVo.mem_nhds hxU) hVsub

/-- `PointBlowUp X p` preserves meagreness. -/
theorem isMeagre_univ_pointBlowUp {X : Type*} [TopologicalSpace X]
    (hX : IsMeagre (univ : Set X)) (p : X) :
    IsMeagre (univ : Set (PointBlowUp X p)) := by
  rw [isMeagre_iff_countable_union_isNowhereDense] at hX ⊢
  obtain ⟨S, hSnwd, hSc, huniv⟩ := hX
  refine ⟨(fun A ↦ PointBlowUp.retract ⁻¹' A) '' S, ?_, hSc.image _, ?_⟩
  · rintro _ ⟨A, hAS, rfl⟩
    have hA := hSnwd A hAS
    rw [IsNowhereDense] at hA ⊢
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨U, hUsub, hUo, hzU⟩ := mem_interior.1 hz
    rw [PointBlowUp.isInducing_retract.isOpen_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    have hVsub : V ⊆ closure A := fun y hyV ↦ by
      have hcl : PointBlowUp.of y ∈
          closure ((PointBlowUp.retract (p := p)) ⁻¹' A : Set (PointBlowUp X p)) :=
        hUsub hyV
      rw [PointBlowUp.isInducing_retract.closure_eq_preimage_closure_image,
        image_preimage_eq A PointBlowUp.retract_surjective] at hcl
      exact hcl
    have : PointBlowUp.retract z ∈ interior (closure A) := mem_interior.2 ⟨V, hVsub, hVo, hzU⟩
    rw [hA] at this
    exact this
  · intro z _
    obtain ⟨A, hAS, hxA⟩ := mem_sUnion.1 (huniv (mem_univ (PointBlowUp.retract z)))
    exact mem_sUnion.2 ⟨PointBlowUp.retract ⁻¹' A, ⟨A, hAS, rfl⟩, hxA⟩

/-- Every `HewittBaseCondensation.Condensed B attach` fails the countable chain condition. -/
theorem not_ccc_condensed {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B} :
    ¬(∀ S : Set (Set (HewittBaseCondensation.Condensed B attach)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  classical
  intro hccc
  let p₀ : BernsteinNiemytzkiCorkscrew.Space := .point 0 (Niemytzki.axisPt 0)
  have hp₀_neg : p₀ ≠ .neg := fun h ↦ by dsimp only [p₀] at h; cases h
  have hp₀_pos : p₀ ≠ .pos := fun h ↦ by dsimp only [p₀] at h; cases h
  have hneg_pos : (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos :=
    fun h ↦ by cases h
  obtain ⟨U₁, V₁, hU₁o, hV₁o, hp₀U₁, hnegV₁, hdisj₁⟩ := t2_separation hp₀_neg
  obtain ⟨U₂, V₂, hU₂o, hV₂o, hp₀U₂, hposV₂, hdisj₂⟩ := t2_separation hp₀_pos
  obtain ⟨V₃, V₄, hV₃o, hV₄o, hnegV₃, hposV₄, hdisj₃⟩ := t2_separation hneg_pos
  let U₀ : Set BernsteinNiemytzkiCorkscrew.Space := U₁ ∩ U₂
  let Tf : Set BernsteinNiemytzkiCorkscrew.Space := V₁ ∩ V₃
  let Tt : Set BernsteinNiemytzkiCorkscrew.Space := V₂ ∩ V₄
  have hU₀o : IsOpen U₀ := hU₁o.inter hU₂o
  have hTfo : IsOpen Tf := hV₁o.inter hV₃o
  have hTto : IsOpen Tt := hV₂o.inter hV₄o
  have hU₀_Tf : Disjoint U₀ Tf := hdisj₁.mono inter_subset_left inter_subset_left
  have hU₀_Tt : Disjoint U₀ Tt := hdisj₂.mono inter_subset_right inter_subset_left
  have hTf_Tt : Disjoint Tf Tt := hdisj₃.mono inter_subset_right inter_subset_right
  let T : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space :=
    fun _ b ↦ if b then Tt else Tf
  have htipT : ∀ i b c, HewittBaseCondensation.tip c ∈ T i b ↔ c = b := fun i b c ↦ by
    cases b <;> cases c
    · simp only [Bool.false_eq_true, ↓reduceIte, HewittBaseCondensation.tip, mem_inter_iff, hnegV₁,
        hnegV₃, and_self, T, Tf]
    · simp [T, Tf, HewittBaseCondensation.tip, disjoint_right.1 hTf_Tt ⟨hposV₂, hposV₄⟩]
    · simp [T, Tt, HewittBaseCondensation.tip, disjoint_left.1 hTf_Tt ⟨hnegV₁, hnegV₃⟩]
    · simp only [↓reduceIte, HewittBaseCondensation.tip, mem_inter_iff, hposV₂, hposV₄, and_self,
        T, Tt]
  let W : (B ⊕ ℝ) → Set (HewittBaseCondensation.Condensed B attach) := fun i ↦
    HewittBaseCondensation.grow attach ∅ (fun j ↦ if j = i then U₀ else ∅) T
  have hW_open : ∀ i, IsOpen (W i) := fun i ↦ by
    refine HewittBaseCondensation.isOpen_grow (fun j c ↦ ?_) htipT isOpen_empty
      (fun j ↦ by split_ifs <;> first | exact hU₀o | exact isOpen_empty)
      (fun _ b ↦ by cases b <;> simp [T, hTfo, hTto])
    split_ifs
    · cases c
      · exact disjoint_right.1 hU₀_Tf ⟨hnegV₁, hnegV₃⟩
      · exact disjoint_right.1 hU₀_Tt ⟨hposV₂, hposV₄⟩
    · exact notMem_empty _
  have hW_mem : ∀ i, (⟨.cork i 0 (Niemytzki.axisPt 0)⟩ :
      HewittBaseCondensation.Condensed B attach) ∈ W i := fun i ↦
    HewittBaseCondensation.Reached.corkSeed i 0 (Niemytzki.axisPt 0)
      (by simp only [↓reduceIte, mem_inter_iff, hp₀U₁, hp₀U₂, and_self, U₀, p₀])
  have hW_disj : ∀ i₁ i₂, i₁ ≠ i₂ → Disjoint (W i₁) (W i₂) := fun i₁ i₂ hne ↦ by
    rw [disjoint_left]
    refine HewittBaseCondensation.grow_subset (U := (W i₂)ᶜ) (fun _ h ↦ h.elim)
      (fun j k y hj hmem ↦ ?_) (fun j k y c ih hT hmem ↦ ?_)
    · have hji₁ : j = i₁ := by
        by_contra h
        simp only [h, ↓reduceIte, mem_empty_iff_false] at hj
      subst hji₁
      simp only [↓reduceIte] at hj
      cases (show HewittBaseCondensation.Reached attach ∅ _ T ⟨.cork j k y⟩ from hmem) with
      | corkSeed _ _ _ h2 =>
        have hji₂ : j = i₂ := by
          by_contra h
          simp only [h, ↓reduceIte, mem_empty_iff_false] at h2
        exact hne hji₂
      | child _ _ _ c _ hc =>
        cases c
        · exact disjoint_left.1 hU₀_Tf hj hc
        · exact disjoint_left.1 hU₀_Tt hj hc
    · cases (show HewittBaseCondensation.Reached attach ∅ _ T ⟨.cork j k y⟩ from hmem) with
      | corkSeed _ _ _ h2 =>
        have hU : DoubleJones.Space.point k y ∈ U₀ := by
          split_ifs at h2
          · exact h2
          · exact h2.elim
        cases c
        · exact disjoint_left.1 hU₀_Tf hU hT
        · exact disjoint_left.1 hU₀_Tt hU hT
      | child _ _ _ c' hanc' hT' =>
        have hcc' : c = c' := by
          cases c <;> cases c'
          · rfl
          · exact (disjoint_left.1 hTf_Tt hT hT').elim
          · exact (disjoint_right.1 hTf_Tt hT hT').elim
          · rfl
        subst hcc'
        exact ih hanc'
  have hW_inj : Function.Injective W := fun i₁ i₂ h ↦ by
    by_contra hne
    exact disjoint_left.1 (hW_disj i₁ i₂ hne) (hW_mem i₁) (h ▸ hW_mem i₁)
  have hct : (range W).Countable := by
    refine hccc (range W) ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact ⟨hW_open i, ⟨_, hW_mem i⟩⟩
    · rintro _ ⟨i₁, rfl⟩ _ ⟨i₂, rfl⟩ hne
      change Disjoint (W i₁) (W i₂)
      exact hW_disj i₁ i₂ fun h ↦ hne (congrArg W h)
  have hct_idx : (univ : Set (B ⊕ ℝ)).Countable := by
    have hpre : W ⁻¹' range W = univ := eq_univ_of_forall fun i ↦ ⟨i, rfl⟩
    rw [← hpre]
    exact hct.preimage hW_inj
  have hle : #(B ⊕ ℝ) ≤ ℵ₀ := by
    have _ : Countable (B ⊕ ℝ) := countable_univ_iff.1 hct_idx
    exact Cardinal.mk_le_aleph0
  have hge : 𝔠 ≤ #(B ⊕ ℝ) :=
    Cardinal.mk_real.symm.le.trans (Cardinal.mk_le_of_injective Sum.inr_injective)
  exact Cardinal.aleph0_lt_continuum.not_ge (hge.trans hle)

/-- Every `HewittBaseCondensation.Condensed B attach` is not hyperconnected. -/
theorem not_preirreducibleSpace_condensed {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B} :
    ¬PreirreducibleSpace (HewittBaseCondensation.Condensed B attach) := fun ⟨h⟩ ↦
  not_ccc_condensed (B := B) (attach := attach) fun S hSo hSd ↦
    Set.Subsingleton.countable fun U hUS V hVS ↦ by
      by_contra hne
      obtain ⟨z, -, hzU, hzV⟩ := h U V (hSo U hUS).1 (hSo V hVS).1
        (by simpa using (hSo U hUS).2) (by simpa using (hSo V hVS).2)
      exact disjoint_left.1 (hSd hUS hVS hne) hzU hzV

/-- Generic meagreness criterion for `HewittBaseCondensation.Condensed B attach`. -/
theorem isMeagre_univ_condensed {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B}
    (hbase : ∀ V : Set B, IsOpen V → V.Nonempty →
      ∃ b ∈ V, ∃ i : B ⊕ ℝ, (attach i).1 = .base b)
    (hcork : ∀ (i : B ⊕ ℝ) (k : ℤ) (y : Niemytzki),
      ∃ j : B ⊕ ℝ, (attach j).1 = .cork i k y) :
    IsMeagre (univ : Set (HewittBaseCondensation.Condensed B attach)) := by
  have hnwd_base : IsNowhereDense (range (HewittBaseCondensation.base attach)) := by
    rw [IsNowhereDense, HewittBaseCondensation.isClosedEmbedding_base.isClosed_range.closure_eq]
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨U, hUsub, hUo, hzU⟩ := mem_interior.1 hz
    obtain ⟨b₀, rfl⟩ := hUsub hzU
    obtain ⟨b, hbU, i, hi⟩ := hbase (HewittBaseCondensation.base attach ⁻¹' U)
      (HewittBaseCondensation.isOpen_iff.1 hUo).1 ⟨b₀, hzU⟩
    have hpos : DoubleJones.Space.pos ∈ HewittBaseCondensation.copy attach i ⁻¹' U := by
      change (⟨(attach i).1⟩ : HewittBaseCondensation.Condensed B attach) ∈ U
      rw [hi]
      exact hbU
    obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
      ((HewittBaseCondensation.isOpen_iff.1 hUo).2 i)).2.2 hpos
    have hmem : HewittBaseCondensation.copy attach i
        (BernsteinNiemytzkiCorkscrew.gluing.chart N (Niemytzki.axisPt 0)) ∈ U :=
      hN N le_rfl (Niemytzki.axisPt 0)
    obtain ⟨b', hb'⟩ := hUsub hmem
    have hraw := congrArg HewittBaseCondensation.Condensed.toRaw hb'
    cases hraw
  have hnwd_band : ∀ n : ℤ, IsNowhereDense (range (HewittBaseCondensation.bandMap attach n)) :=
    fun n ↦ by
      rw [IsNowhereDense,
        (HewittBaseCondensation.closedEmbedding_bandMap
          (attach := attach) n).isClosed_range.closure_eq]
      ext z
      simp only [mem_empty_iff_false, iff_false]
      intro hz
      obtain ⟨U, hUsub, hUo, hzU⟩ := mem_interior.1 hz
      obtain ⟨⟨i, y⟩, rfl⟩ := hUsub hzU
      let s := BernsteinNiemytzkiCorkscrew.gluing.slot n y
      obtain ⟨j, hj⟩ := hcork i s y
      have hpos : DoubleJones.Space.pos ∈ HewittBaseCondensation.copy attach j ⁻¹' U := by
        change (⟨(attach j).1⟩ : HewittBaseCondensation.Condensed B attach) ∈ U
        rw [hj]
        exact hzU
      obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
        ((HewittBaseCondensation.isOpen_iff.1 hUo).2 j)).2.2 hpos
      let k : ℤ := max N (n + 3)
      have hmem : HewittBaseCondensation.copy attach j
          (BernsteinNiemytzkiCorkscrew.gluing.chart k (Niemytzki.axisPt 0)) ∈ U :=
        hN k (le_max_left _ _) (Niemytzki.axisPt 0)
      obtain ⟨⟨i', y'⟩, hEq⟩ := hUsub hmem
      have hraw := congrArg HewittBaseCondensation.Condensed.toRaw hEq
      have hinj := HewittBaseCondensation.RawPoint.cork.inj hraw
      have hsl : BernsteinNiemytzkiCorkscrew.gluing.slot n (Niemytzki.axisPt 0) =
          BernsteinNiemytzkiCorkscrew.gluing.slot k (Niemytzki.axisPt 0) :=
        hinj.2.2 ▸ hinj.2.1
      have hnb := BernsteinNiemytzkiCorkscrew.gluing.nearby hsl
      linarith [le_max_right N (n + 3)]
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨insert (range (HewittBaseCondensation.base attach))
      (range (fun n : ℤ ↦ range (HewittBaseCondensation.bandMap attach n))), ?_,
      (countable_range _).insert _, ?_⟩
  · rintro S (rfl | ⟨n, rfl⟩)
    · exact hnwd_base
    · exact hnwd_band n
  · intro z _
    have hcov : z ∈ range (HewittBaseCondensation.base attach) ∪
        ⋃ n : ℤ, range (HewittBaseCondensation.bandMap attach n) := by
      rw [HewittBaseCondensation.range_base_union_iUnion_band]
      exact mem_univ z
    rcases hcov with hb | hb
    · exact mem_sUnion.2 ⟨_, Or.inl rfl, hb⟩
    · obtain ⟨n, hzn⟩ := mem_iUnion.1 hb
      exact mem_sUnion.2 ⟨_, Or.inr ⟨n, rfl⟩, hzn⟩

/-- Generic non-locally-compactness criterion for `HewittBaseCondensation.Condensed`. -/
theorem not_locallyCompactSpace_condensed {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B}
    (hbase : ∀ V : Set B, IsOpen V → V.Nonempty →
      ∃ b ∈ V, ∃ i : B ⊕ ℝ, (attach i).1 = .base b)
    (hcork : ∀ (i : B ⊕ ℝ) (k : ℤ) (y : Niemytzki),
      ∃ j : B ⊕ ℝ, (attach j).1 = .cork i k y) :
    ¬LocallyCompactSpace (HewittBaseCondensation.Condensed B attach) := by
  intro _
  obtain ⟨z₀⟩ := (inferInstance : Nonempty (HewittBaseCondensation.Condensed B attach))
  obtain ⟨K, hKnhds, -, hKc⟩ := LocallyCompactSpace.local_compact_nhds z₀ univ Filter.univ_mem
  obtain ⟨U, hUK, hUo, hz₀U⟩ := mem_nhds_iff.1 hKnhds
  have hex_cork : ∃ (i : B ⊕ ℝ) (k : ℤ) (y : Niemytzki),
      (⟨.cork i k y⟩ : HewittBaseCondensation.Condensed B attach) ∈ U := by
    cases hz : z₀.toRaw with
    | base b =>
      have hbU : b ∈ HewittBaseCondensation.base attach ⁻¹' U := by
        change (⟨.base b⟩ : HewittBaseCondensation.Condensed B attach) ∈ U
        have : z₀ = ⟨.base b⟩ := HewittBaseCondensation.Condensed.ext hz
        exact this ▸ hz₀U
      obtain ⟨b', hb'U, i, hi⟩ := hbase _ (HewittBaseCondensation.isOpen_iff.1 hUo).1 ⟨b, hbU⟩
      have hpos : DoubleJones.Space.pos ∈ HewittBaseCondensation.copy attach i ⁻¹' U := by
        change (⟨(attach i).1⟩ : HewittBaseCondensation.Condensed B attach) ∈ U
        rw [hi]; exact hb'U
      obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
        ((HewittBaseCondensation.isOpen_iff.1 hUo).2 i)).2.2 hpos
      exact ⟨i, BernsteinNiemytzkiCorkscrew.gluing.slot N (Niemytzki.axisPt 0),
        Niemytzki.axisPt 0, hN N le_rfl _⟩
    | cork i k y =>
      have : z₀ = ⟨.cork i k y⟩ := HewittBaseCondensation.Condensed.ext hz
      exact ⟨i, k, y, this ▸ hz₀U⟩
  obtain ⟨i₀, k₀, y₀, hp₀⟩ := hex_cork
  obtain ⟨j₀, hj₀⟩ := hcork i₀ k₀ y₀
  have hpos_mem : DoubleJones.Space.pos ∈ HewittBaseCondensation.copy attach j₀ ⁻¹' U := by
    change (⟨(attach j₀).1⟩ : HewittBaseCondensation.Condensed B attach) ∈ U
    rw [hj₀]; exact hp₀
  obtain ⟨N₀, hN₀⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
    ((HewittBaseCondensation.isOpen_iff.1 hUo).2 j₀)).2.2 hpos_mem
  have hstep : ∀ n : ℕ, ∃ (idx : B ⊕ ℝ) (m : ℤ) (y : Niemytzki),
      (attach idx).1 = .cork j₀
        (BernsteinNiemytzkiCorkscrew.gluing.slot (N₀ + 3 * (n : ℤ)) (Niemytzki.axisPt 0))
        (Niemytzki.axisPt 0) ∧
      (⟨.cork idx m y⟩ : HewittBaseCondensation.Condensed B attach) ∈ U := fun n ↦ by
    let sl := BernsteinNiemytzkiCorkscrew.gluing.slot (N₀ + 3 * (n : ℤ)) (Niemytzki.axisPt 0)
    obtain ⟨idx, hidx⟩ := hcork j₀ sl (Niemytzki.axisPt 0)
    have hpm : DoubleJones.Space.pos ∈ HewittBaseCondensation.copy attach idx ⁻¹' U := by
      change (⟨(attach idx).1⟩ : HewittBaseCondensation.Condensed B attach) ∈ U
      rw [hidx]
      exact hN₀ (N₀ + 3 * (n : ℤ)) (by omega) (Niemytzki.axisPt 0)
    obtain ⟨M, hM⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
      ((HewittBaseCondensation.isOpen_iff.1 hUo).2 idx)).2.2 hpm
    exact ⟨idx, BernsteinNiemytzkiCorkscrew.gluing.slot M (Niemytzki.axisPt 0),
      Niemytzki.axisPt 0, hidx, hM M le_rfl _⟩
  choose idx m y hidx hU_mem using hstep
  have hidx_inj : Function.Injective idx := fun a b hab ↦ by
    have h1 := (hidx a).symm.trans ((congrArg (fun r ↦ (attach r).1) hab).trans (hidx b))
    have h2 : BernsteinNiemytzkiCorkscrew.gluing.slot (N₀ + 3 * (a : ℤ)) (Niemytzki.axisPt 0) =
        BernsteinNiemytzkiCorkscrew.gluing.slot (N₀ + 3 * (b : ℤ)) (Niemytzki.axisPt 0) :=
      (HewittBaseCondensation.RawPoint.cork.inj h1).2.1
    have hnb := BernsteinNiemytzkiCorkscrew.gluing.nearby h2
    omega
  let pts : ℕ → HewittBaseCondensation.Condensed B attach := fun n ↦ ⟨.cork (idx n) (m n) (y n)⟩
  have hpts_inj : Function.Injective pts := fun a b hab ↦ by
    have hraw := congrArg HewittBaseCondensation.Condensed.toRaw hab
    exact hidx_inj (HewittBaseCondensation.RawPoint.cork.inj hraw).1
  have hsub_closed : ∀ S : Set (HewittBaseCondensation.Condensed B attach),
      S ⊆ range pts → IsClosed S := fun S hS ↦ by
    rw [HewittBaseCondensation.isClosed_iff]
    refine ⟨?_, fun i ↦ ?_⟩
    · have hemp : HewittBaseCondensation.base attach ⁻¹' S = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hb
        obtain ⟨n, hn⟩ := hS hb
        have hraw := congrArg HewittBaseCondensation.Condensed.toRaw hn
        cases hraw
      rw [hemp]; exact isClosed_empty
    · have hfin : (HewittBaseCondensation.copy attach i ⁻¹' S).Finite := by
        have hsub : HewittBaseCondensation.copy attach i ⁻¹' S ⊆
            {DoubleJones.Space.neg, DoubleJones.Space.pos} ∪
              {t | ∃ n, idx n = i ∧ t = .point (m n) (y n)} := fun t ht ↦ by
          cases t with
          | neg => exact Or.inl (Or.inl rfl)
          | pos => exact Or.inl (Or.inr rfl)
          | point k w =>
            obtain ⟨n, hn⟩ := hS ht
            have hraw := congrArg HewittBaseCondensation.Condensed.toRaw hn
            have h1 : idx n = i ∧ m n = k ∧ y n = w := by cases hraw; exact ⟨rfl, rfl, rfl⟩
            exact Or.inr ⟨n, h1.1, by rw [h1.2.1, h1.2.2]⟩
        refine ((Set.finite_singleton _).insert _ |>.union ?_).subset hsub
        refine Set.Subsingleton.finite fun t₁ ⟨n₁, hi₁, ht₁⟩ t₂ ⟨n₂, hi₂, ht₂⟩ ↦ ?_
        have hn : n₁ = n₂ := hidx_inj (hi₁.trans hi₂.symm)
        subst hn
        exact ht₁.trans ht₂.symm
      exact hfin.isClosed
  have hpts_sub_K : range pts ⊆ K := by
    rintro _ ⟨n, rfl⟩
    exact hUK (hU_mem n)
  let V : ℕ → Set (HewittBaseCondensation.Condensed B attach) := fun n ↦
    (range pts \ {pts n})ᶜ
  have hVo : ∀ n, IsOpen (V n) := fun n ↦ (hsub_closed _ sdiff_subset).isOpen_compl
  have hcov : range pts ⊆ ⋃ n, V n := by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
  have hcomp_pts : IsCompact (range pts) :=
    hKc.of_isClosed_subset (hsub_closed _ Subset.rfl) hpts_sub_K
  obtain ⟨t, ht⟩ := hcomp_pts.elim_finite_subcover V hVo hcov
  obtain ⟨N, hN⟩ := Infinite.exists_notMem_finset t
  obtain ⟨n, hnt, hnV⟩ := mem_iUnion₂.1 (ht ⟨N, rfl⟩)
  have hneq : pts N ≠ pts n := fun h ↦ hN (hpts_inj h ▸ hnt)
  exact hnV ⟨⟨N, rfl⟩, hneq⟩

/-- Generic non-Fréchet–Urysohn criterion for `HewittBaseCondensation.Condensed`. -/
theorem not_frechetUrysohnSpace_condensed {B : Type} [TopologicalSpace B] [T1Space B]
    {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B}
    (b₀ : B) (b : ℕ → B) (hb_ne : ∀ k, b k ≠ b₀) (hb_lim : Tendsto b atTop (𝓝 b₀))
    (idx : ℕ → B ⊕ ℝ) (hidx_inj : Function.Injective idx)
    (hidx_pos : ∀ k, (attach (idx k)).1 = .base (b k)) :
    ¬FrechetUrysohnSpace (HewittBaseCondensation.Condensed B attach) := by
  intro _
  have hneg_pos : (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos :=
    fun h ↦ by cases h
  obtain ⟨Uneg, Vpos, hUneg_o, hVpos_o, hneg_U, hpos_V, hdisj⟩ := t2_separation hneg_pos
  obtain ⟨N₀, hN₀⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1 hVpos_o).2.2 hpos_V
  let A : Set (HewittBaseCondensation.Condensed B attach) :=
    {z | ∃ (k : ℕ) (n : ℕ), z = ⟨.cork (idx k)
      (BernsteinNiemytzkiCorkscrew.gluing.slot (N₀ + (n : ℤ)) (Niemytzki.axisPt 0))
      (Niemytzki.axisPt 0)⟩}
  have hcl_k : ∀ k : ℕ, HewittBaseCondensation.base attach (b k) ∈ closure A := fun k ↦ by
    rw [mem_closure_iff]
    intro U hUo hbkU
    have hpos : DoubleJones.Space.pos ∈ HewittBaseCondensation.copy attach (idx k) ⁻¹' U := by
      change (⟨(attach (idx k)).1⟩ : HewittBaseCondensation.Condensed B attach) ∈ U
      rw [hidx_pos k]; exact hbkU
    obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
      ((HewittBaseCondensation.isOpen_iff.1 hUo).2 (idx k))).2.2 hpos
    let n : ℕ := Int.toNat (max (N - N₀) 0)
    exact ⟨HewittBaseCondensation.copy attach (idx k)
      (BernsteinNiemytzkiCorkscrew.gluing.chart (N₀ + (n : ℤ)) (Niemytzki.axisPt 0)),
      hN (N₀ + (n : ℤ)) (by omega) _, k, n, rfl⟩
  have hcl_b₀ : HewittBaseCondensation.base attach b₀ ∈ closure A := by
    have hlim : Tendsto (HewittBaseCondensation.base attach ∘ b) atTop
        (𝓝 (HewittBaseCondensation.base attach b₀)) :=
      (HewittBaseCondensation.continuous_base (attach := attach)).continuousAt.tendsto.comp hb_lim
    exact isClosed_closure.mem_of_tendsto hlim (Filter.Eventually.of_forall fun k ↦ hcl_k k)
  obtain ⟨u, huA, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure A hcl_b₀
  choose kk nn hu_eq using huA
  by_cases hfin : (range kk).Finite
  · let F : Set (HewittBaseCondensation.Condensed B attach) :=
      {z | ∃ k ∈ range kk, z = HewittBaseCondensation.base attach (b k) ∨
        ∃ (j : ℤ) (y : Niemytzki), DoubleJones.Space.point j y ∈ Unegᶜ ∧
          z = ⟨.cork (idx k) j y⟩}
    have hF_closed : IsClosed F := by
      rw [HewittBaseCondensation.isClosed_iff]
      refine ⟨?_, fun i ↦ ?_⟩
      · have hpre : HewittBaseCondensation.base attach ⁻¹' F = b '' range kk := by
          ext x
          constructor
          · rintro ⟨k, hk, h1 | ⟨j, y, _, h2⟩⟩
            · exact ⟨k, hk, (HewittBaseCondensation.base_injective h1).symm⟩
            · have hraw := congrArg HewittBaseCondensation.Condensed.toRaw h2; cases hraw
          · rintro ⟨k, hk, rfl⟩
            exact ⟨k, hk, Or.inl rfl⟩
        rw [hpre]
        exact (hfin.image b).isClosed
      · by_cases hi : ∃ k ∈ range kk, idx k = i
        · obtain ⟨k, hk, rfl⟩ := hi
          have hsub : HewittBaseCondensation.copy attach (idx k) ⁻¹' F ⊆
              Unegᶜ ∪ {DoubleJones.Space.neg, DoubleJones.Space.pos} := fun t ht ↦ by
            cases t with
            | neg => exact Or.inr (Or.inl rfl)
            | pos => exact Or.inr (Or.inr rfl)
            | point j y =>
              rcases ht with ⟨k', _, h1 | ⟨j', y', hU, h2⟩⟩
              · have hraw := congrArg HewittBaseCondensation.Condensed.toRaw h1; cases hraw
              · have hraw := congrArg HewittBaseCondensation.Condensed.toRaw h2
                have hjeq := HewittBaseCondensation.RawPoint.cork.inj hraw
                exact Or.inl (by rw [hjeq.2.1, hjeq.2.2]; exact hU)
          have hsup : Unegᶜ ⊆ HewittBaseCondensation.copy attach (idx k) ⁻¹' F := fun t ht ↦ by
            cases t with
            | neg => exact (ht hneg_U).elim
            | pos =>
              change (⟨(attach (idx k)).1⟩ : HewittBaseCondensation.Condensed B attach) ∈ F
              rw [hidx_pos k]
              exact ⟨k, hk, Or.inl rfl⟩
            | point j y => exact ⟨k, hk, Or.inr ⟨j, y, ht, rfl⟩⟩
          have hfin_diff : (HewittBaseCondensation.copy attach (idx k) ⁻¹' F \ Unegᶜ).Finite :=
            ((Set.finite_singleton _).insert _).subset fun t ⟨ht1, ht2⟩ ↦
              (hsub ht1).resolve_left ht2
          have heq : HewittBaseCondensation.copy attach (idx k) ⁻¹' F =
              Unegᶜ ∪ (HewittBaseCondensation.copy attach (idx k) ⁻¹' F \ Unegᶜ) := by
            ext t
            simp only [mem_union, Set.mem_sdiff]
            exact ⟨fun ht ↦ (em (t ∈ Unegᶜ)).elim Or.inl fun h ↦ Or.inr ⟨ht, h⟩,
              fun h ↦ h.elim (fun ht ↦ hsup ht) fun ht ↦ ht.1⟩
          rw [heq]
          exact hUneg_o.isClosed_compl.union hfin_diff.isClosed
        · have hfin_i : (HewittBaseCondensation.copy attach i ⁻¹' F).Finite := by
            refine ((Set.finite_singleton (DoubleJones.Space.pos :
                BernsteinNiemytzkiCorkscrew.Space)).insert DoubleJones.Space.neg).subset
              fun t ht ↦ ?_
            cases t with
            | neg => exact Or.inl rfl
            | pos => exact Or.inr rfl
            | point j y =>
              rcases ht with ⟨k', hk', h1 | ⟨j', y', _, h2⟩⟩
              · have hraw := congrArg HewittBaseCondensation.Condensed.toRaw h1; cases hraw
              · have hraw := congrArg HewittBaseCondensation.Condensed.toRaw h2
                have hieq : idx k' = i := by cases hraw; rfl
                exact (hi ⟨k', hk', hieq⟩).elim
          exact hfin_i.isClosed
    have hmem_F : ∀ m, u m ∈ F := fun m ↦ by
      have hV : BernsteinNiemytzkiCorkscrew.gluing.chart (N₀ + (nn m : ℤ))
          (Niemytzki.axisPt 0) ∈ Vpos := hN₀ (N₀ + (nn m : ℤ)) (by omega) _
      exact ⟨kk m, ⟨m, rfl⟩, Or.inr ⟨_, _, disjoint_right.1 hdisj hV, hu_eq m⟩⟩
    have hb₀F : HewittBaseCondensation.base attach b₀ ∈ F :=
      hF_closed.mem_of_tendsto hlim (Filter.Eventually.of_forall hmem_F)
    rcases hb₀F with ⟨k, _, h1 | ⟨_, _, _, h2⟩⟩
    · exact hb_ne k (HewittBaseCondensation.base_injective h1).symm
    · have hraw := congrArg HewittBaseCondensation.Condensed.toRaw h2; cases hraw
  · have hnext : ∀ (s : Finset ℕ) (M : ℕ), ∃ m > M, kk m ∉ s := fun s M ↦ by
      by_contra hno
      push Not at hno
      apply hfin
      have hsub : range kk ⊆ (s : Set ℕ) ∪ (Finset.range (M + 1)).image kk := by
        rintro _ ⟨m, rfl⟩
        by_cases hm : m ≤ M
        · exact Or.inr (Finset.mem_coe.2
            (Finset.mem_image.2 ⟨m, Finset.mem_range.2 (by omega), rfl⟩))
        · exact Or.inl (hno m (by omega))
      exact (s.finite_toSet.union (Finset.finite_toSet _)).subset hsub
    let seq : ℕ → ℕ × Finset ℕ :=
      Nat.rec (0, {kk 0}) fun _ p ↦
        let h := hnext p.2 p.1
        (h.choose, insert (kk h.choose) p.2)
    let ψ : ℕ → ℕ := fun n ↦ (seq n).1
    have hψ_lt : ∀ n, ψ n < ψ (n + 1) := fun n ↦ (hnext (seq n).2 (seq n).1).choose_spec.1
    have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ hψ_lt
    have hmem_set : ∀ n j, j ≤ n → kk (ψ j) ∈ (seq n).2 := fun n ↦ by
      induction n with
      | zero => intro j hj; rw [Nat.le_zero.1 hj]; exact Finset.mem_singleton_self _
      | succ n ih =>
        intro j hj
        rcases eq_or_lt_of_le hj with rfl | hlt
        · exact Finset.mem_insert_self _ _
        · exact Finset.mem_insert_of_mem (ih j (Nat.lt_succ_iff.1 hlt))
    have hkk_inj : Function.Injective (kk ∘ ψ) := fun a b hab ↦ by
      rcases lt_trichotomy a b with hlt | rfl | hgt
      · exfalso
        have hnot : kk (ψ b) ∉ (seq (b - 1)).2 := by
          have hb : b = (b - 1) + 1 := (Nat.sub_add_cancel (Nat.zero_lt_of_lt hlt)).symm
          rw [hb]
          exact (hnext (seq (b - 1)).2 (seq (b - 1)).1).choose_spec.2
        have hmem : kk (ψ a) ∈ (seq (b - 1)).2 := hmem_set (b - 1) a (by omega)
        have hEq : kk (ψ a) = kk (ψ b) := hab
        exact hnot (hEq ▸ hmem)
      · rfl
      · exfalso
        have hnot : kk (ψ a) ∉ (seq (a - 1)).2 := by
          have ha : a = (a - 1) + 1 := (Nat.sub_add_cancel (Nat.zero_lt_of_lt hgt)).symm
          rw [ha]
          exact (hnext (seq (a - 1)).2 (seq (a - 1)).1).choose_spec.2
        have hmem : kk (ψ b) ∈ (seq (a - 1)).2 := hmem_set (a - 1) b (by omega)
        have hEq : kk (ψ a) = kk (ψ b) := hab
        exact hnot (hEq.symm ▸ hmem)
    let F : Set (HewittBaseCondensation.Condensed B attach) := range (u ∘ ψ)
    have hF_closed : IsClosed F := by
      rw [HewittBaseCondensation.isClosed_iff]
      refine ⟨?_, fun i ↦ ?_⟩
      · have hemp : HewittBaseCondensation.base attach ⁻¹' F = ∅ := by
          ext x
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro ⟨m, hm⟩
          have hraw := congrArg HewittBaseCondensation.Condensed.toRaw (hm.symm.trans (hu_eq (ψ m)))
          cases hraw
        rw [hemp]; exact isClosed_empty
      · have hfin_i : (HewittBaseCondensation.copy attach i ⁻¹' F).Finite := by
          have hsub : HewittBaseCondensation.copy attach i ⁻¹' F ⊆
              {DoubleJones.Space.neg, DoubleJones.Space.pos} ∪
                {t | ∃ m, idx (kk (ψ m)) = i ∧
                  t = BernsteinNiemytzkiCorkscrew.gluing.chart
                    (N₀ + (nn (ψ m) : ℤ)) (Niemytzki.axisPt 0)} := fun t ht ↦ by
            cases t with
            | neg => exact Or.inl (Or.inl rfl)
            | pos => exact Or.inl (Or.inr rfl)
            | point j y =>
              obtain ⟨m, hm⟩ := ht
              have hraw := congrArg HewittBaseCondensation.Condensed.toRaw
                (hm.symm.trans (hu_eq (ψ m)))
              have h1 : idx (kk (ψ m)) = i ∧
                  BernsteinNiemytzkiCorkscrew.gluing.slot (N₀ + (nn (ψ m) : ℤ))
                    (Niemytzki.axisPt 0) = j ∧
                  Niemytzki.axisPt 0 = y := by
                cases hraw; exact ⟨rfl, rfl, rfl⟩
              exact Or.inr ⟨m, h1.1, by
                change DoubleJones.Space.point j y = DoubleJones.Space.point _ _
                rw [h1.2.1, h1.2.2]⟩
          refine ((Set.finite_singleton _).insert _ |>.union ?_).subset hsub
          refine Set.Subsingleton.finite fun t₁ ⟨m₁, hi₁, ht₁⟩ t₂ ⟨m₂, hi₂, ht₂⟩ ↦ ?_
          have hm : m₁ = m₂ := hkk_inj (hidx_inj (hi₁.trans hi₂.symm))
          subst hm
          exact ht₁.trans ht₂.symm
        exact hfin_i.isClosed
    have hsublim : Tendsto (u ∘ ψ) atTop (𝓝 (HewittBaseCondensation.base attach b₀)) :=
      hlim.comp hψ_strict.tendsto_atTop
    have hb₀F : HewittBaseCondensation.base attach b₀ ∈ F :=
      hF_closed.mem_of_tendsto hsublim (Filter.Eventually.of_forall fun m ↦ ⟨m, rfl⟩)
    obtain ⟨m, hm⟩ := hb₀F
    have hraw := congrArg HewittBaseCondensation.Condensed.toRaw (hm.symm.trans (hu_eq (ψ m)))
    cases hraw

/-- `CircleDoubledSequence` is first countable. -/
theorem firstCountableTopology_circleDoubledSequence :
    FirstCountableTopology CircleDoubledSequence := by
  classical
  have hproj_cont : Continuous CircleDoubledSequence.proj := by
    rw [continuous_def]
    intro U hUo
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo z hz
      exact ⟨ε, hε, fun y hy _ ↦ hball hy⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo (CircleDoubledSequence.seqPt n) hn
      exact ⟨ε, hε, fun y hy _ ↦ hball hy⟩
  constructor
  intro y
  cases y with
  | pt z =>
    let excl : Set CircleDoubledSequence :=
      {w | ∃ n, z = CircleDoubledSequence.seqPt n ∧ w = CircleDoubledSequence.twin n}
    have hexcl_closed : IsClosed excl := by
      have hsub : excl.Subsingleton := fun w₁ ⟨n₁, h1, hw₁⟩ w₂ ⟨n₂, h2, hw₂⟩ ↦ by
        have hseq : CircleDoubledSequence.seqPt n₁ = CircleDoubledSequence.seqPt n₂ :=
          h1.symm.trans h2
        have hn : n₁ = n₂ := by
          have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
          have hmem : ∀ k : ℕ, CircleDoubledSequence.seqAngle k ∈ Icc (0 : ℝ) 1 := fun k ↦
            ⟨by dsimp only [CircleDoubledSequence.seqAngle]; positivity,
             by
               dsimp only [CircleDoubledSequence.seqAngle]
               rw [div_le_one (by positivity)]; linarith⟩
          have heq := Circle.exp_injOn_Icc hlt (hmem n₁) (hmem n₂) hseq
          dsimp only [CircleDoubledSequence.seqAngle] at heq
          have hcast : (n₁ : ℝ) + 4 = (n₂ : ℝ) + 4 := by
            have := congrArg Inv.inv heq; simpa only [add_left_inj, Nat.cast_inj, one_div,
                inv_inv] using this
          exact_mod_cast (show (n₁ : ℝ) = (n₂ : ℝ) by linarith)
        subst hn
        exact hw₁.trans hw₂.symm
      exact hsub.finite.isClosed
    let B : ℕ → Set CircleDoubledSequence := fun k ↦
      (CircleDoubledSequence.proj ⁻¹' Metric.ball z (1 / ((k : ℝ) + 1))) \ excl
    have hbasis : (𝓝 (CircleDoubledSequence.pt z)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨k, _, hks⟩ ↦ ?_⟩⟩
      · obtain ⟨U, hUs, hUo, hzU⟩ := mem_nhds_iff.1 hs
        obtain ⟨ε, hε, hball⟩ := hUo.1 z hzU
        obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
        refine ⟨k, trivial, fun w hw ↦ hUs (hball w ?_ fun n hzn hwt ↦ hw.2 ⟨n, hzn, hwt⟩)⟩
        have hpos : (0 : ℝ) < (k : ℝ) + 1 := by positivity
        have hlt : 1 / ((k : ℝ) + 1) < ε := by
          rw [div_lt_iff₀ hpos]
          have h1 : 1 / ε < (k : ℝ) + 1 := hk.trans (by linarith)
          rw [div_lt_iff₀ hε] at h1
          linarith
        exact hw.1.trans hlt
      · have hBo : IsOpen (B k) :=
          (Metric.isOpen_ball.preimage hproj_cont).sdiff hexcl_closed
        have hzB : CircleDoubledSequence.pt z ∈ B k :=
          ⟨by simp only [mem_preimage, Metric.mem_ball, CircleDoubledSequence.proj, dist_self]
              positivity,
           fun ⟨n, _, h⟩ ↦ by cases h⟩
        exact mem_of_superset (hBo.mem_nhds hzB) hks
    exact hbasis.isCountablyGenerated
  | twin n =>
    let B : ℕ → Set CircleDoubledSequence := fun k ↦
      (CircleDoubledSequence.proj ⁻¹'
        Metric.ball (CircleDoubledSequence.seqPt n) (1 / ((k : ℝ) + 1))) \
        {CircleDoubledSequence.pt (CircleDoubledSequence.seqPt n)}
    have hbasis : (𝓝 (CircleDoubledSequence.twin n)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨k, _, hks⟩ ↦ ?_⟩⟩
      · obtain ⟨U, hUs, hUo, hnU⟩ := mem_nhds_iff.1 hs
        obtain ⟨ε, hε, hball⟩ := hUo.2 n hnU
        obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
        refine ⟨k, trivial, fun w hw ↦ hUs (hball w ?_ hw.2)⟩
        have hpos : (0 : ℝ) < (k : ℝ) + 1 := by positivity
        have hlt : 1 / ((k : ℝ) + 1) < ε := by
          rw [div_lt_iff₀ hpos]
          have h1 : 1 / ε < (k : ℝ) + 1 := hk.trans (by linarith)
          rw [div_lt_iff₀ hε] at h1
          linarith
        exact hw.1.trans hlt
      · have hBo : IsOpen (B k) :=
          (Metric.isOpen_ball.preimage hproj_cont).sdiff isClosed_singleton
        have hnB : CircleDoubledSequence.twin n ∈ B k :=
          ⟨by simp only [mem_preimage, Metric.mem_ball, CircleDoubledSequence.proj, dist_self]
              positivity,
           fun h ↦ by cases h⟩
        exact mem_of_superset (hBo.mem_nhds hnB) hks
    exact hbasis.isCountablyGenerated

/-- `CircleDoubledSequence` is not coherent. -/
theorem not_coherentSpace_circleDoubledSequence : ¬CoherentSpace CircleDoubledSequence := by
  classical
  intro ⟨h⟩
  have hpt_cont : Continuous CircleDoubledSequence.pt := by
    rw [continuous_def]
    intro U hUo
    rw [Metric.isOpen_iff]
    intro z hz
    obtain ⟨ε, hε, hball⟩ := hUo.1 z hz
    exact ⟨ε, hε, fun w hw ↦ hball (CircleDoubledSequence.pt w) hw fun n _ h ↦ by cases h⟩
  let f : Circle → CircleDoubledSequence := fun z ↦
    if z = CircleDoubledSequence.seqPt 0 then CircleDoubledSequence.twin 0
    else CircleDoubledSequence.pt z
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rw [Metric.isOpen_iff]
    intro z hz
    by_cases h0 : z = CircleDoubledSequence.seqPt 0
    · subst h0
      have htw : CircleDoubledSequence.twin 0 ∈ U := by simpa [f] using hz
      obtain ⟨ε, hε, hball⟩ := hUo.2 0 htw
      refine ⟨ε, hε, fun w hw ↦ ?_⟩
      change f w ∈ U
      dsimp only [f]
      split_ifs with hw0
      · exact htw
      · exact hball (CircleDoubledSequence.pt w) hw fun hEq ↦ hw0 (by cases hEq; rfl)
    · have hptz : CircleDoubledSequence.pt z ∈ U := by simpa [f, h0] using hz
      obtain ⟨ε, hε, hball⟩ := hUo.1 z hptz
      let δ : ℝ := min ε (dist z (CircleDoubledSequence.seqPt 0))
      have hδ : 0 < δ := lt_min hε (dist_pos.2 h0)
      refine ⟨δ, hδ, fun w hw ↦ ?_⟩
      have hw0 : w ≠ CircleDoubledSequence.seqPt 0 := fun heq ↦ by
        rw [heq] at hw
        have : dist (CircleDoubledSequence.seqPt 0) z < dist z (CircleDoubledSequence.seqPt 0) :=
          hw.trans_le (min_le_right _ _)
        rw [dist_comm] at this
        exact this.false
      change f w ∈ U
      simp only [f, hw0, ↓reduceIte]
      exact hball (CircleDoubledSequence.pt w) (hw.trans_le (min_le_left _ _))
        fun n _ h ↦ by cases h
  let K₁ : Set CircleDoubledSequence := range CircleDoubledSequence.pt
  let K₂ : Set CircleDoubledSequence := range f
  have hK₁c : IsCompact K₁ := isCompact_range hpt_cont
  have hK₂c : IsCompact K₂ := isCompact_range hf_cont
  have hsat : ∀ K : Set CircleDoubledSequence, IsSaturated K := fun K ↦
    isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ by
      have heq : y = x := (specLE_iff_specializes.1 hxy).eq
      exact heq ▸ hx
  have hinter : IsCompact (K₁ ∩ K₂) := h K₁ K₂ hK₁c (hsat K₁) hK₂c (hsat K₂)
  have hproj_cont : Continuous CircleDoubledSequence.proj := by
    rw [continuous_def]
    intro U hUo
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo z hz
      exact ⟨ε, hε, fun y hy _ ↦ hball hy⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo (CircleDoubledSequence.seqPt n) hn
      exact ⟨ε, hε, fun y hy _ ↦ hball hy⟩
  have himg : CircleDoubledSequence.proj '' (K₁ ∩ K₂) =
      ({CircleDoubledSequence.seqPt 0} : Set Circle)ᶜ := by
    ext z
    simp only [mem_image, mem_inter_iff, mem_compl_iff, mem_singleton_iff, K₁, K₂, mem_range]
    constructor
    · rintro ⟨_, ⟨⟨w₁, rfl⟩, ⟨w₂, hw₂⟩⟩, rfl⟩
      intro h0
      dsimp only [f] at hw₂
      by_cases hw₂0 : w₂ = CircleDoubledSequence.seqPt 0
      · simp only [hw₂0, ↓reduceIte] at hw₂
        cases hw₂
      · simp only [hw₂0, ↓reduceIte] at hw₂
        have : w₂ = w₁ := CircleDoubledSequence.pt.inj hw₂
        exact hw₂0 (this.trans h0)
    · intro hne
      refine ⟨CircleDoubledSequence.pt z, ⟨⟨z, rfl⟩, ⟨z, ?_⟩⟩, rfl⟩
      simp only [hne, ↓reduceIte, f]
  have hcl : IsClosed ({CircleDoubledSequence.seqPt 0} : Set Circle)ᶜ := by
    rw [← himg]
    exact (hinter.image hproj_cont).isClosed
  have hopen : IsOpen ({CircleDoubledSequence.seqPt 0} : Set Circle) := by
    rwa [isClosed_compl_iff] at hcl
  have hall : ({CircleDoubledSequence.seqPt 0} : Set Circle) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ (singleton_nonempty _)
  have h1 : (1 : Circle) ∈ ({CircleDoubledSequence.seqPt 0} : Set Circle) :=
    hall ▸ mem_univ (1 : Circle)
  have h2 : (-1 : Circle) ∈ ({CircleDoubledSequence.seqPt 0} : Set Circle) :=
    hall ▸ mem_univ (-1 : Circle)
  exact Circle.one_ne_neg_one (h1.trans h2.symm)

/-! ### `OpenNatExtension` transfers -/
section OpenNatTransfers

variable {B : Type*} [TopologicalSpace B]

theorem openNat_sequentialSpace [SequentialSpace B] :
    SequentialSpace (OpenNatExtension B) := by
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, OpenNatExtension.isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    refine IsSeqClosed.isClosed fun u x hu hlim ↦ ?_
    exact hF (x := OpenNatExtension.inl ∘ u) hu
      (OpenNatExtension.continuous_inl.continuousAt.tendsto.comp hlim)
  · intro n m hmn hnF hmF
    have hlim : Tendsto (fun _ : ℕ ↦ (OpenNatExtension.inr m : OpenNatExtension B)) atTop
        (𝓝 (OpenNatExtension.inr n)) := by
      rw [tendsto_nhds]
      intro U hUo hnU
      exact Filter.Eventually.of_forall fun _ ↦ hUo.2.1 n m hmn hnU
    exact hnF (hF (fun _ ↦ hmF) hlim)
  · rintro ⟨n, hnF⟩ b hbF
    have hlim : Tendsto (fun _ : ℕ ↦ (OpenNatExtension.inl b : OpenNatExtension B)) atTop
        (𝓝 (OpenNatExtension.inr n)) := by
      rw [tendsto_nhds]
      intro U hUo hnU
      exact Filter.Eventually.of_forall fun _ ↦ hUo.2.2 ⟨n, hnU⟩ b
    exact hnF (hF (fun _ ↦ hbF) hlim)

theorem openNat_not_frechetUrysohnSpace (hB : ¬FrechetUrysohnSpace B) :
    ¬FrechetUrysohnSpace (OpenNatExtension B) := by
  intro _
  apply hB
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : OpenNatExtension.inl x ∈ closure (OpenNatExtension.inl '' A) := by
    rw [OpenNatExtension.isOpenEmbedding_inl.isInducing.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨u, huA, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure
    (OpenNatExtension.inl '' A) hx'
  choose v hvA hveq using huA
  refine ⟨v, hvA, ?_⟩
  rw [OpenNatExtension.isOpenEmbedding_inl.isInducing.tendsto_nhds_iff]
  have hcomp : (OpenNatExtension.inl ∘ v) = u := funext hveq
  rwa [hcomp]

theorem openNat_not_ccc
    (hB : ¬(∀ S : Set (Set B),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :
    ¬(∀ S : Set (Set (OpenNatExtension B)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro h
  apply hB
  intro S hSo hSd
  let S' : Set (Set (OpenNatExtension B)) := (fun U ↦ OpenNatExtension.inl '' U) '' S
  have hS'c : S'.Countable := by
    refine h S' ?_ ?_
    · rintro _ ⟨U, hUS, rfl⟩
      exact ⟨OpenNatExtension.isOpenEmbedding_inl.isOpenMap U (hSo U hUS).1,
        (hSo U hUS).2.image _⟩
    · rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
      have hUV : U ≠ V := fun heq ↦ hne (heq ▸ rfl)
      exact disjoint_image_of_injective OpenNatExtension.inl_injective (hSd hUS hVS hUV)
  have hinj : Function.Injective (fun U : Set B ↦ OpenNatExtension.inl '' U) :=
    image_injective.2 OpenNatExtension.inl_injective
  exact (hS'c.preimage hinj).mono (subset_preimage_image _ _)

theorem openNat_not_preirreducibleSpace (hB : ¬PreirreducibleSpace B) :
    ¬PreirreducibleSpace (OpenNatExtension B) := by
  intro ⟨h⟩
  apply hB
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  rw [univ_inter] at hUne hVne ⊢
  obtain ⟨w, -, hwU, hwV⟩ := h (OpenNatExtension.inl '' U) (OpenNatExtension.inl '' V)
    (OpenNatExtension.isOpenEmbedding_inl.isOpenMap U hUo)
    (OpenNatExtension.isOpenEmbedding_inl.isOpenMap V hVo)
    (by simpa using hUne.image OpenNatExtension.inl)
    (by simpa using hVne.image OpenNatExtension.inl)
  obtain ⟨x, hxU, rfl⟩ := hwU
  obtain ⟨y, hyV, hyx⟩ := hwV
  exact ⟨x, hxU, OpenNatExtension.inl_injective hyx ▸ hyV⟩

theorem openNat_not_locallyCompactSpace (hB : ¬LocallyCompactSpace B) :
    ¬LocallyCompactSpace (OpenNatExtension B) := fun _ ↦
  hB OpenNatExtension.isOpenEmbedding_inl.locallyCompactSpace

theorem openNat_not_coherentSpace (hB : ¬CoherentSpace B) :
    ¬CoherentSpace (OpenNatExtension B) := by
  intro ⟨h⟩
  apply hB
  refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
  have hsat : ∀ K : Set B, IsSaturated K → IsSaturated (OpenNatExtension.inl '' K) :=
    fun K hKs ↦ isSaturated_iff_forall_specLE.2 fun z₁ hz₁ z₂ hle ↦ by
      obtain ⟨x₁, hx₁, rfl⟩ := hz₁
      obtain ⟨x₂, rfl⟩ := specLE_iff_forall_isOpen.1 hle
        (range (OpenNatExtension.inl : B → OpenNatExtension B))
        OpenNatExtension.isOpenEmbedding_inl.isOpen_range ⟨x₁, rfl⟩
      refine ⟨x₂, isSaturated_iff_forall_specLE.1 hKs x₁ hx₁ x₂ ?_, rfl⟩
      rw [specLE_iff_forall_isOpen]
      intro U hUo hx₁U
      obtain ⟨y, hyU, hyx⟩ := specLE_iff_forall_isOpen.1 hle (OpenNatExtension.inl '' U)
        (OpenNatExtension.isOpenEmbedding_inl.isOpenMap U hUo) ⟨x₁, hx₁U, rfl⟩
      exact OpenNatExtension.inl_injective hyx ▸ hyU
  have hinter := h _ _ (hK₁c.image OpenNatExtension.continuous_inl) (hsat K₁ hK₁s)
    (hK₂c.image OpenNatExtension.continuous_inl) (hsat K₂ hK₂s)
  rw [← image_inter OpenNatExtension.inl_injective] at hinter
  exact OpenNatExtension.isOpenEmbedding_inl.isInducing.isCompact_iff.2 hinter

theorem openNat_isMeagre_univ [Nonempty B] (hB : IsMeagre (univ : Set B)) :
    IsMeagre (univ : Set (OpenNatExtension B)) := by
  have himg_nwd : ∀ S : Set B, IsNowhereDense S →
      IsNowhereDense (OpenNatExtension.inl '' S) := fun S hS ↦ by
    rw [IsNowhereDense] at hS ⊢
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨U, hUsub, hUo, hzU⟩ := mem_interior.1 hz
    have hUpre : OpenNatExtension.inl ⁻¹' U ⊆ closure S := fun x hxU ↦ by
      have hcl := hUsub hxU
      rw [OpenNatExtension.isOpenEmbedding_inl.isInducing.closure_eq_preimage_closure_image]
      exact hcl
    rcases z with x | n
    · have : x ∈ interior (closure S) :=
        mem_interior.2 ⟨OpenNatExtension.inl ⁻¹' U, hUpre, hUo.1, hzU⟩
      rw [hS] at this; exact this
    · obtain ⟨b₀⟩ := ‹Nonempty B›
      have : b₀ ∈ interior (closure S) :=
        mem_interior.2 ⟨OpenNatExtension.inl ⁻¹' U, hUpre, hUo.1, hUo.2.2 ⟨n, hzU⟩ b₀⟩
      rw [hS] at this; exact this
  have hrange_nwd : IsNowhereDense (range (OpenNatExtension.inr : ℕ → OpenNatExtension B)) := by
    have hcl : IsClosed (range (OpenNatExtension.inr : ℕ → OpenNatExtension B)) := by
      have heq : (range (OpenNatExtension.inr : ℕ → OpenNatExtension B))ᶜ =
          range (OpenNatExtension.inl : B → OpenNatExtension B) := by
        ext z
        rcases z with x | n
        · exact ⟨fun _ ↦ ⟨x, rfl⟩, fun _ ⟨m, hm⟩ ↦ OpenNatExtension.inl_ne_inr x m hm.symm⟩
        · exact ⟨fun h ↦ (h ⟨n, rfl⟩).elim, fun ⟨x, hx⟩ _ ↦ OpenNatExtension.inl_ne_inr x n hx⟩
      rw [← isOpen_compl_iff, heq]
      exact OpenNatExtension.isOpenEmbedding_inl.isOpen_range
    rw [IsNowhereDense, hcl.closure_eq]
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨U, hUsub, hUo, hzU⟩ := mem_interior.1 hz
    obtain ⟨n, rfl⟩ := hUsub hzU
    obtain ⟨b₀⟩ := ‹Nonempty B›
    obtain ⟨m, hm⟩ := hUsub (hUo.2.2 ⟨n, hzU⟩ b₀)
    exact OpenNatExtension.inl_ne_inr b₀ m hm.symm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hB ⊢
  obtain ⟨S, hSnwd, hSc, huniv⟩ := hB
  refine ⟨insert (range OpenNatExtension.inr) ((fun A ↦ OpenNatExtension.inl '' A) '' S), ?_,
    (hSc.image _).insert _, ?_⟩
  · rintro T (rfl | ⟨A, hAS, rfl⟩)
    · exact hrange_nwd
    · exact himg_nwd A (hSnwd A hAS)
  · intro z _
    rcases z with x | n
    · obtain ⟨A, hAS, hxA⟩ := mem_sUnion.1 (huniv (mem_univ x))
      exact mem_sUnion.2 ⟨OpenNatExtension.inl '' A, Or.inr ⟨A, hAS, rfl⟩, x, hxA, rfl⟩
    · exact mem_sUnion.2 ⟨range OpenNatExtension.inr, Or.inl rfl, n, rfl⟩

end OpenNatTransfers

/-- Every nonempty open subset of `Circle` is infinite. -/
private theorem infinite_of_isOpen_nonempty_circle {V : Set Circle} (hVo : IsOpen V)
    (hVne : V.Nonempty) : V.Infinite := by
  obtain ⟨z, hzV⟩ := hVne
  obtain ⟨θ₀, hθ₀⟩ := Circle.exp_surjective z
  have hopen : IsOpen (Circle.exp ⁻¹' V) := hVo.preimage Circle.exp.continuous
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hopen θ₀ (by simpa [hθ₀] using hzV)
  let ε : ℝ := min (δ / 2) 1
  have hε : 0 < ε := lt_min (half_pos hδ) zero_lt_one
  let f : ℕ → Circle := fun n ↦ Circle.exp (θ₀ + ε / ((n : ℝ) + 2))
  have hf_inj : Function.Injective f := fun m n h ↦ by
    have hlt : (θ₀ + 1) - θ₀ < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hmem : ∀ k : ℕ, θ₀ + ε / ((k : ℝ) + 2) ∈ Icc θ₀ (θ₀ + 1) := fun k ↦ by
      have hle : ε / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [min_le_right (δ / 2) 1]
      exact ⟨by linarith [div_pos hε (show (0 : ℝ) < (k : ℝ) + 2 by positivity)], by linarith⟩
    have heq := Circle.exp_injOn_Icc hlt (hmem m) (hmem n) h
    have h1 : ε / ((m : ℝ) + 2) = ε / ((n : ℝ) + 2) := by linarith
    have h2 : ((m : ℝ) + 2)⁻¹ = ((n : ℝ) + 2)⁻¹ := by
      rw [div_eq_mul_inv, div_eq_mul_inv] at h1
      exact mul_left_cancel₀ hε.ne' h1
    have hcast : (m : ℝ) + 2 = (n : ℝ) + 2 := inv_injective h2
    exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)
  have hf_sub : range f ⊆ V := by
    rintro _ ⟨n, rfl⟩
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left,
      abs_of_pos (div_pos hε (by positivity))]
    have h1 : ε / ((n : ℝ) + 2) < ε := div_lt_self hε (by linarith)
    exact h1.trans ((min_le_left _ _).trans_lt (half_lt_self hδ))
  exact (Set.infinite_range_of_injective hf_inj).mono hf_sub

/-! ### `HewittStarDoubledCircle` properties -/
section HewittStarDoubledCircleProps

private theorem cardinal_hewittStarDoubledCircle : #HewittStarDoubledCircle = 𝔠 := by
  have hCDS : #CircleDoubledSequence = 𝔠 := by
    let e : CircleDoubledSequence ≃ Circle ⊕ ℕ :=
      { toFun := fun
          | .pt z => .inl z
          | .twin n => .inr n
        invFun := fun
          | .inl z => .pt z
          | .inr n => .twin n
        left_inv := fun | .pt _ => rfl | .twin _ => rfl
        right_inv := fun | .inl _ => rfl | .inr _ => rfl }
    rw [Cardinal.mk_congr e, Cardinal.mk_sum]
    simp only [Cardinal.lift_uzero]
    rw [cardinal_circle, Cardinal.mk_nat]
    exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
  let e : HewittStarDoubledCircle ≃ HewittBaseCondensation.RawPoint CircleDoubledSequence :=
    { toFun := HewittBaseCondensation.Condensed.toRaw
      invFun := HewittBaseCondensation.Condensed.mk
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e, HewittBaseCondensation.cardinal_rawPoint, Cardinal.mk_sum]
  simp only [Cardinal.lift_uzero]
  rw [hCDS, Cardinal.mk_real]
  exact Cardinal.add_eq_self Cardinal.aleph0_le_continuum

private theorem not_coherentSpace_hewittStarDoubledCircle :
    ¬CoherentSpace HewittStarDoubledCircle := by
  intro ⟨h⟩
  apply not_coherentSpace_circleDoubledSequence
  refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
  let _ : T1Space HewittStarDoubledCircle := HewittStarDoubledCircle.t1Space
  have hsat : ∀ K : Set HewittStarDoubledCircle, IsSaturated K := fun K ↦
    isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦
      (specLE_iff_specializes.1 hxy).eq ▸ hx
  let f := HewittBaseCondensation.base HewittStarDoubledCircle.starAttach
  have hinter : IsCompact (f '' K₁ ∩ f '' K₂) :=
    h _ _ (hK₁c.image HewittBaseCondensation.continuous_base) (hsat _)
      (hK₂c.image HewittBaseCondensation.continuous_base) (hsat _)
  rw [← image_inter HewittBaseCondensation.base_injective] at hinter
  exact HewittBaseCondensation.isClosedEmbedding_base.isInducing.isCompact_iff.2 hinter

private theorem hbase_hewittStarDoubledCircle :
    ∀ V : Set CircleDoubledSequence, IsOpen V → V.Nonempty →
      ∃ b ∈ V, ∃ i : CircleDoubledSequence ⊕ ℝ,
        (HewittStarDoubledCircle.starAttach i).1 = .base b := fun V hVo ⟨y, hyV⟩ ↦ by
  have hex : ∃ b ∈ V, b ≠ CircleDoubledSequence.pt (-1 : Circle) := by
    by_cases hne : y = CircleDoubledSequence.pt (-1 : Circle)
    · subst hne
      obtain ⟨ε, hε, hball⟩ := hVo.1 (-1 : Circle) hyV
      have hinf := infinite_of_isOpen_nonempty_circle Metric.isOpen_ball
        ⟨-1, Metric.mem_ball_self hε⟩
      obtain ⟨z, hz_ball, hz_ne⟩ := (hinf.sdiff (Set.finite_singleton (-1 : Circle))).nonempty
      refine ⟨CircleDoubledSequence.pt z,
        hball (CircleDoubledSequence.pt z) (Metric.mem_ball.1 hz_ball) (fun n _ h ↦ by cases h),
        fun h ↦ hz_ne (CircleDoubledSequence.pt.inj h)⟩
    · exact ⟨y, hyV, hne⟩
  obtain ⟨b, hbV, hbne⟩ := hex
  let a : HewittStarDoubledCircle.NonAnchor :=
    ⟨.base b, fun h ↦ hbne (HewittBaseCondensation.RawPoint.base.inj h)⟩
  let i := HewittStarDoubledCircle.starEnum.symm (0, a)
  exact ⟨b, hbV, i, by simp [HewittStarDoubledCircle.starAttach, i, a]⟩

private theorem hcork_hewittStarDoubledCircle :
    ∀ (i : CircleDoubledSequence ⊕ ℝ) (k : ℤ) (y : Niemytzki),
      ∃ j : CircleDoubledSequence ⊕ ℝ,
        (HewittStarDoubledCircle.starAttach j).1 = .cork i k y := fun i k y ↦ by
  let a : HewittStarDoubledCircle.NonAnchor := ⟨.cork i k y, fun h ↦ by cases h⟩
  let j := HewittStarDoubledCircle.starEnum.symm (0, a)
  exact ⟨j, by simp [HewittStarDoubledCircle.starAttach, j, a]⟩

private theorem not_frechetUrysohnSpace_hewittStarDoubledCircle :
    ¬FrechetUrysohnSpace HewittStarDoubledCircle := by
  let b : ℕ → CircleDoubledSequence := fun k ↦
    CircleDoubledSequence.pt (Circle.exp (Real.pi + 1 / ((k : ℝ) + 4)))
  have hb_ne : ∀ k, b k ≠ CircleDoubledSequence.pt (-1 : Circle) := fun k h ↦ by
    have hz : Circle.exp (Real.pi + 1 / ((k : ℝ) + 4)) = (-1 : Circle) :=
      CircleDoubledSequence.pt.inj h
    have h1 : Circle.exp Real.pi = (-1 : Circle) := by
      apply Subtype.ext; simp only [Circle.coe_exp, Complex.exp_pi_mul_I, Circle.coe_neg,
          Circle.coe_one]
    have hlt : (Real.pi + 1) - Real.pi < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 4) := by positivity
    have hle1 : 1 / ((k : ℝ) + 4) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
    have heq := Circle.exp_injOn_Icc hlt ⟨by linarith, by linarith⟩ ⟨le_rfl, by linarith⟩
      (hz.trans h1.symm)
    linarith
  have hb_inj : Function.Injective b := fun m n h ↦ by
    have hz : Circle.exp (Real.pi + 1 / ((m : ℝ) + 4)) =
        Circle.exp (Real.pi + 1 / ((n : ℝ) + 4)) := CircleDoubledSequence.pt.inj h
    have hlt : (Real.pi + 1) - Real.pi < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hmem : ∀ k : ℕ, Real.pi + 1 / ((k : ℝ) + 4) ∈ Icc Real.pi (Real.pi + 1) := fun k ↦
      ⟨by linarith [show (0 : ℝ) < 1 / ((k : ℝ) + 4) by positivity],
       by linarith [show (1 : ℝ) / ((k : ℝ) + 4) ≤ 1 by rw [div_le_one (by positivity)]; linarith]⟩
    have heq := Circle.exp_injOn_Icc hlt (hmem m) (hmem n) hz
    have h1 : (1 : ℝ) / ((m : ℝ) + 4) = 1 / ((n : ℝ) + 4) := by linarith
    have hcast : (m : ℝ) + 4 = (n : ℝ) + 4 := by
      have := congrArg Inv.inv h1; simpa only [add_left_inj, Nat.cast_inj, one_div,
          inv_inv] using this
    exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)
  have hb_lim : Tendsto b atTop (𝓝 (CircleDoubledSequence.pt (-1 : Circle))) := by
    have hpt_cont : Continuous CircleDoubledSequence.pt := by
      rw [continuous_def]
      intro U hUo
      rw [Metric.isOpen_iff]
      intro z hz
      obtain ⟨ε, hε, hball⟩ := hUo.1 z hz
      exact ⟨ε, hε, fun w hw ↦ hball (CircleDoubledSequence.pt w) hw fun n _ h ↦ by cases h⟩
    have h1 : Circle.exp Real.pi = (-1 : Circle) := by
      apply Subtype.ext; simp only [Circle.coe_exp, Complex.exp_pi_mul_I, Circle.coe_neg,
          Circle.coe_one]
    have hlim_ang : Tendsto (fun k : ℕ ↦ Real.pi + 1 / ((k : ℝ) + 4)) atTop (𝓝 Real.pi) := by
      have hinv : Tendsto (fun k : ℕ ↦ ((k : ℝ) + 4)⁻¹) atTop (𝓝 0) :=
        tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
      simpa only [one_div, add_zero] using tendsto_const_nhds.add hinv
    have hlim_c : Tendsto (fun k : ℕ ↦ Circle.exp (Real.pi + 1 / ((k : ℝ) + 4))) atTop
        (𝓝 (-1 : Circle)) := by
      rw [← h1]
      exact (Circle.exp.continuous.tendsto Real.pi).comp hlim_ang
    exact (hpt_cont.tendsto (-1 : Circle)).comp hlim_c
  let idx : ℕ → CircleDoubledSequence ⊕ ℝ := fun k ↦
    HewittStarDoubledCircle.starEnum.symm
      (0, ⟨.base (b k), fun h ↦ hb_ne k (HewittBaseCondensation.RawPoint.base.inj h)⟩)
  have hidx_inj : Function.Injective idx := fun m n h ↦ by
    have h1 := HewittStarDoubledCircle.starEnum.symm.injective h
    have h2 : (⟨.base (b m), _⟩ : HewittStarDoubledCircle.NonAnchor).val =
        (⟨.base (b n), _⟩ : HewittStarDoubledCircle.NonAnchor).val :=
      congrArg (fun p : Fin 3 × HewittStarDoubledCircle.NonAnchor ↦ p.2.val) h1
    exact hb_inj (HewittBaseCondensation.RawPoint.base.inj h2)
  exact not_frechetUrysohnSpace_condensed (CircleDoubledSequence.pt (-1 : Circle)) b hb_ne hb_lim
    idx hidx_inj (fun k ↦ by simp [HewittStarDoubledCircle.starAttach, idx])

end HewittStarDoubledCircleProps

/-! ### `HewittStarIndiscreteLoop` properties -/
section HewittStarIndiscreteLoopProps

private def equiv_hewittStarIndiscreteLoop :
    HewittStarIndiscreteLoop ≃ₜ
      PointBlowUp HewittStarIndiscreteLoop.BaseSpace HewittStarIndiscreteLoop.blownPt where
  toFun
    | .of x => .of x
    | .twin => .dup
  invFun
    | .of x => .of x
    | .dup => .twin
  left_inv := fun | .of _ => rfl | .twin => rfl
  right_inv := fun | .of _ => rfl | .dup => rfl
  continuous_toFun := by
    rw [PointBlowUp.continuous_iff_retract]
    have hcomp : (PointBlowUp.retract (p := HewittStarIndiscreteLoop.blownPt)) ∘
        (fun z : HewittStarIndiscreteLoop ↦ match z with
          | .of x => PointBlowUp.of (p := HewittStarIndiscreteLoop.blownPt) x
          | .twin => PointBlowUp.dup) = HewittStarIndiscreteLoop.proj := by
      ext z; cases z <;> rfl
    rw [hcomp]
    exact continuous_induced_dom
  continuous_invFun := by
    rw [continuous_induced_rng]
    have hcomp : HewittStarIndiscreteLoop.proj ∘
        (fun z : PointBlowUp HewittStarIndiscreteLoop.BaseSpace HewittStarIndiscreteLoop.blownPt ↦
          match z with
          | .of x => HewittStarIndiscreteLoop.of x
          | .dup => HewittStarIndiscreteLoop.twin) = PointBlowUp.retract := by
      ext z; cases z <;> rfl
    rw [hcomp]
    exact PointBlowUp.continuous_retract

private theorem cardinal_hewittStarIndiscreteLoop : #HewittStarIndiscreteLoop = 𝔠 := by
  have hBase : #HewittStarIndiscreteLoop.BaseSpace = 𝔠 := by
    let e : HewittStarIndiscreteLoop.BaseSpace ≃ HewittBaseCondensation.RawPoint Circle :=
      { toFun := HewittBaseCondensation.Condensed.toRaw
        invFun := HewittBaseCondensation.Condensed.mk
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl }
    rw [Cardinal.mk_congr e, HewittBaseCondensation.cardinal_rawPoint, Cardinal.mk_sum]
    simp only [Cardinal.lift_uzero]
    rw [cardinal_circle, Cardinal.mk_real]
    exact Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  let e : HewittStarIndiscreteLoop ≃ Option HewittStarIndiscreteLoop.BaseSpace :=
    { toFun := fun | .of x => some x | .twin => none
      invFun := fun | some x => .of x | none => .twin
      left_inv := fun | .of _ => rfl | .twin => rfl
      right_inv := fun | some _ => rfl | none => rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_option, hBase]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)

private theorem hbase_hewittStarIndiscreteLoop :
    ∀ V : Set Circle, IsOpen V → V.Nonempty →
      ∃ b ∈ V, ∃ i : Circle ⊕ ℝ,
        (HewittStarIndiscreteLoop.starAttach i).1 = .base b := fun V hVo hVne ↦ by
  have hinf := infinite_of_isOpen_nonempty_circle hVo hVne
  obtain ⟨b, hbV, hb_ne⟩ := (hinf.sdiff ((Set.finite_singleton (-1 : Circle)).insert 1)).nonempty
  have hb1 : b ≠ 1 := fun h ↦ hb_ne (Or.inl h)
  have hbm1 : b ≠ -1 := fun h ↦ hb_ne (Or.inr h)
  let a : HewittStarIndiscreteLoop.Attachable :=
    ⟨.base b, ⟨fun h ↦ hb1 (HewittBaseCondensation.RawPoint.base.inj h),
      fun h ↦ hbm1 (HewittBaseCondensation.RawPoint.base.inj h)⟩⟩
  let i := HewittStarIndiscreteLoop.starEnum.symm (0, a)
  exact ⟨b, hbV, i, by simp [HewittStarIndiscreteLoop.starAttach, i, a]⟩

private theorem hcork_hewittStarIndiscreteLoop :
    ∀ (i : Circle ⊕ ℝ) (k : ℤ) (y : Niemytzki),
      ∃ j : Circle ⊕ ℝ,
        (HewittStarIndiscreteLoop.starAttach j).1 = .cork i k y := fun i k y ↦ by
  let a : HewittStarIndiscreteLoop.Attachable :=
    ⟨.cork i k y, ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩⟩
  let j := HewittStarIndiscreteLoop.starEnum.symm (0, a)
  exact ⟨j, by simp [HewittStarIndiscreteLoop.starAttach, j, a]⟩

private theorem not_frechetUrysohnSpace_hewittStarIndiscreteLoopBase :
    ¬FrechetUrysohnSpace HewittStarIndiscreteLoop.BaseSpace := by
  let b : ℕ → Circle := fun k ↦ Circle.exp (Real.pi + 1 / ((k : ℝ) + 4))
  have hb_ne_m1 : ∀ k, b k ≠ -1 := fun k h ↦ by
    have h1 : Circle.exp Real.pi = (-1 : Circle) := by
      apply Subtype.ext; simp only [Circle.coe_exp, Complex.exp_pi_mul_I, Circle.coe_neg,
          Circle.coe_one]
    have hlt : (Real.pi + 1) - Real.pi < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 4) := by positivity
    have hle1 : 1 / ((k : ℝ) + 4) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
    have heq := Circle.exp_injOn_Icc hlt ⟨by linarith, by linarith⟩ ⟨le_rfl, by linarith⟩
      (h.trans h1.symm)
    linarith
  have hb_ne_1 : ∀ k, b k ≠ 1 := fun k h ↦ by
    have hre : ((b k : Circle) : ℂ).re = Real.cos (Real.pi + 1 / ((k : ℝ) + 4)) := by
      rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
    have hcos : Real.cos (Real.pi + 1 / ((k : ℝ) + 4)) = -Real.cos (1 / ((k : ℝ) + 4)) := by
      rw [add_comm, Real.cos_add_pi]
    have hpos : 0 < Real.cos (1 / ((k : ℝ) + 4)) := by
      apply Real.cos_pos_of_mem_Ioo
      have h1 : (1 : ℝ) / ((k : ℝ) + 4) ≤ 1 / 4 := by
        apply one_div_le_one_div_of_le (by norm_num); linarith
      have hpi : (1 : ℝ) / 4 < Real.pi / 2 := by linarith [Real.two_le_pi]
      exact ⟨by linarith [show (0 : ℝ) < 1 / ((k : ℝ) + 4) by positivity], h1.trans_lt hpi⟩
    have h1re : ((b k : Circle) : ℂ).re = 1 := by rw [h]; simp only [Circle.coe_one, Complex.one_re]
    linarith
  have hb_inj : Function.Injective b := fun m n h ↦ by
    have hlt : (Real.pi + 1) - Real.pi < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hmem : ∀ k : ℕ, Real.pi + 1 / ((k : ℝ) + 4) ∈ Icc Real.pi (Real.pi + 1) := fun k ↦
      ⟨by linarith [show (0 : ℝ) < 1 / ((k : ℝ) + 4) by positivity],
       by linarith [show (1 : ℝ) / ((k : ℝ) + 4) ≤ 1 by rw [div_le_one (by positivity)]; linarith]⟩
    have heq := Circle.exp_injOn_Icc hlt (hmem m) (hmem n) h
    have h1 : (1 : ℝ) / ((m : ℝ) + 4) = 1 / ((n : ℝ) + 4) := by linarith
    have hcast : (m : ℝ) + 4 = (n : ℝ) + 4 := by
      have := congrArg Inv.inv h1; simpa only [add_left_inj, Nat.cast_inj, one_div,
          inv_inv] using this
    exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)
  have hb_lim : Tendsto b atTop (𝓝 (-1 : Circle)) := by
    have h1 : Circle.exp Real.pi = (-1 : Circle) := by
      apply Subtype.ext; simp only [Circle.coe_exp, Complex.exp_pi_mul_I, Circle.coe_neg,
          Circle.coe_one]
    have hlim_ang : Tendsto (fun k : ℕ ↦ Real.pi + 1 / ((k : ℝ) + 4)) atTop (𝓝 Real.pi) := by
      have hinv : Tendsto (fun k : ℕ ↦ ((k : ℝ) + 4)⁻¹) atTop (𝓝 0) :=
        tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
      simpa only [one_div, add_zero] using tendsto_const_nhds.add hinv
    rw [← h1]
    exact (Circle.exp.continuous.tendsto Real.pi).comp hlim_ang
  let idx : ℕ → Circle ⊕ ℝ := fun k ↦
    HewittStarIndiscreteLoop.starEnum.symm
      (0, ⟨.base (b k), ⟨fun h ↦ hb_ne_1 k (HewittBaseCondensation.RawPoint.base.inj h),
        fun h ↦ hb_ne_m1 k (HewittBaseCondensation.RawPoint.base.inj h)⟩⟩)
  have hidx_inj : Function.Injective idx := fun m n h ↦ by
    have h1 := HewittStarIndiscreteLoop.starEnum.symm.injective h
    have h2 : HewittBaseCondensation.RawPoint.base (b m) =
        HewittBaseCondensation.RawPoint.base (b n) :=
      congrArg (fun p : Fin 3 × HewittStarIndiscreteLoop.Attachable ↦ p.2.val) h1
    exact hb_inj (HewittBaseCondensation.RawPoint.base.inj h2)
  exact not_frechetUrysohnSpace_condensed (-1 : Circle) b hb_ne_m1 hb_lim
    idx hidx_inj (fun k ↦ by simp [HewittStarIndiscreteLoop.starAttach, idx])

end HewittStarIndiscreteLoopProps

end HewittAndOpenNat

end ComponentSpaces

/-! ## Section 4: Instantiations for all 22 `omega-one-tail-*` spaces -/

namespace RightOrderOmegaOneTailClosures

/-! ### 1. `omega-one-tail-rationals` -/
namespace Rationals
theorem firstCountable : FirstCountableTopology OmegaOneTailRationals :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailRationals :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailRationals := fun h ↦
  not_locallyCompactSpace_rat (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)
theorem coherent : CoherentSpace OmegaOneTailRationals :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem not_secondCategory : ¬¬IsMeagre (univ : Set OmegaOneTailRationals) :=
  not_not.2 (RightOrderOmegaOneTail.isMeagre_univ_iff.2 isMeagre_univ_rat)
theorem cardinal_aleph_one : #OmegaOneTailRationals = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one
    (Cardinal.mk_le_aleph0.trans
      (by rw [← Cardinal.aleph_zero]; exact Cardinal.aleph_le_aleph.2 zero_le_one))
theorem card_at_most_2_to_c : #OmegaOneTailRationals ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end Rationals

/-! ### 2. `omega-one-tail-omega-one` -/
namespace TailOmegaOne
theorem firstCountable : FirstCountableTopology OmegaOneTailOmegaOne := by
  have _ : FirstCountableTopology OmegaOne := OmegaOne.instFirstCountableTopology
  exact RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem not_ccc : ¬(∀ S : Set (Set OmegaOneTailOmegaOne),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := fun h ↦
  OmegaOne.not_countableChainCondition (RightOrderOmegaOneTail.ccc_iff.1 h)
theorem locallyCompact : LocallyCompactSpace OmegaOneTailOmegaOne :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 inferInstance
theorem coherent : CoherentSpace OmegaOneTailOmegaOne :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem cardinal_aleph_one : #OmegaOneTailOmegaOne = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one OrdinalCardinalities.omegaOne.le
theorem card_at_most_2_to_c : #OmegaOneTailOmegaOne ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end TailOmegaOne

/-! ### 3. `omega-one-tail-bernstein` -/
namespace Bernstein
theorem firstCountable : FirstCountableTopology OmegaOneTailBernstein :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailBernstein :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailBernstein := fun h ↦
  not_locallyCompactSpace_bernstein (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)
theorem coherent : CoherentSpace OmegaOneTailBernstein :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem not_secondCategory : ¬¬IsMeagre (univ : Set OmegaOneTailBernstein) :=
  not_not.2 (RightOrderOmegaOneTail.isMeagre_univ_iff.2
    (not_not.1 BernsteinPlane.not_secondCategory))
theorem card_c : #OmegaOneTailBernstein = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum BernsteinPlane.cardinal_carrier
end Bernstein

/-! ### 4. `omega-one-tail-circle-plus-point` -/
namespace CirclePlusPoint
theorem firstCountable : FirstCountableTopology OmegaOneTailCirclePlusPoint :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailCirclePlusPoint :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailCirclePlusPoint := fun h ↦
  not_preirreducibleSpace_sum_unit (RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h)
theorem locallyCompact : LocallyCompactSpace OmegaOneTailCirclePlusPoint :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 inferInstance
theorem coherent : CoherentSpace OmegaOneTailCirclePlusPoint :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailCirclePlusPoint) := fun h ↦ by
  have _ : HasIsolatedPoint (Circle ⊕ Unit) := ⟨Sum.inr (), by
    have : ({Sum.inr ()} : Set (Circle ⊕ Unit)) = Sum.inr '' {()} := by simp only [image_singleton]
    rw [this]
    exact (Topology.IsOpenEmbedding.inr (X := Circle) (Y := Unit)).isOpenMap _ (isOpen_discrete _)⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailCirclePlusPoint = 𝔠 := by
  refine RightOrderOmegaOneTail.cardinal_eq_continuum ?_
  rw [Cardinal.mk_sum]
  simp only [Cardinal.lift_uzero]
  rw [cardinal_circle, Cardinal.mk_punit]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
end CirclePlusPoint

/-! ### 5. `omega-one-tail-comb` -/
namespace Comb
theorem firstCountable : FirstCountableTopology OmegaOneTailComb :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailComb :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem locallyCompact : LocallyCompactSpace OmegaOneTailComb :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 inferInstance
theorem coherent : CoherentSpace OmegaOneTailComb :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailComb) := fun h ↦ by
  have _ : BaireSpace CombSpace := BaireSpace.of_t2Space_locallyCompactSpace
  exact not_isMeagre_univ_of_baireSpace (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailComb = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum cardinal_combSpace
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace OmegaOneTailComb := inferInstance
end Comb

/-! ### 6. `omega-one-tail-long-circle` -/
namespace TailLongCircle
theorem not_countablyTight : ¬CountablyTightSpace OmegaOneTailLongCircle := fun h ↦
  CompactHausdorff.longCircle_not_countablyTight
    (RightOrderOmegaOneTail.countablyTightSpace_iff.1 h)
theorem not_ccc : ¬(∀ S : Set (Set OmegaOneTailLongCircle),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := fun h ↦
  not_ccc_longCircle (RightOrderOmegaOneTail.ccc_iff.1 h)
theorem locallyCompact : LocallyCompactSpace OmegaOneTailLongCircle :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 inferInstance
theorem coherent : CoherentSpace OmegaOneTailLongCircle :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailLongCircle) := fun h ↦ by
  have _ : BaireSpace (OnePoint OpenLongRay) := BaireSpace.of_t2Space_locallyCompactSpace
  exact not_isMeagre_univ_of_baireSpace (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailLongCircle = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum cardinal_longCircle
end TailLongCircle

/-! ### 7. `omega-one-tail-sierpinski-circle` -/
namespace TailSierpinskiCircle
theorem firstCountable : FirstCountableTopology OmegaOneTailSierpinskiCircle :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 firstCountableTopology_sierpinskiCircle
theorem separable : SeparableSpace OmegaOneTailSierpinskiCircle :=
  RightOrderOmegaOneTail.separableSpace_iff.2 separableSpace_sierpinskiCircle
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailSierpinskiCircle :=
  fun h ↦ not_preirreducibleSpace_sierpinskiCircle
    (RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h)
theorem locallyCompact : LocallyCompactSpace OmegaOneTailSierpinskiCircle :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 locallyCompactSpace_sierpinskiCircle
theorem coherent : CoherentSpace OmegaOneTailSierpinskiCircle :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_sierpinskiCircle
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailSierpinskiCircle) := fun h ↦
  not_isMeagre_univ_sierpinskiCircle (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailSierpinskiCircle = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum cardinal_sierpinskiCircle
end TailSierpinskiCircle

/-! ### 8. `omega-one-tail-circle` -/
namespace TailCircle
theorem firstCountable : FirstCountableTopology OmegaOneTailCircle :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailCircle :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailCircle := fun h ↦ by
  have ⟨hp⟩ := RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h
  obtain ⟨U, V, hUo, hVo, h1U, hm1V, hUV⟩ := t2_separation Circle.one_ne_neg_one
  obtain ⟨z, -, hzU, hzV⟩ := hp U V hUo hVo ⟨1, trivial, h1U⟩ ⟨-1, trivial, hm1V⟩
  exact disjoint_left.1 hUV hzU hzV
theorem locallyCompact : LocallyCompactSpace OmegaOneTailCircle :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 inferInstance
theorem coherent : CoherentSpace OmegaOneTailCircle :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailCircle) := fun h ↦
  not_isMeagre_univ_of_baireSpace (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailCircle = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum cardinal_circle
end TailCircle

/-! ### 9. `omega-one-tail-rationals-indiscrete` -/
namespace RationalsIndiscrete
theorem firstCountable : FirstCountableTopology OmegaOneTailRationalsIndiscrete :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailRationalsIndiscrete :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailRationalsIndiscrete := fun h ↦
  not_locallyCompactSpace_rat
    (locallyCompactSpace_prod_indiscrete_iff.1 (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h))
theorem coherent : CoherentSpace OmegaOneTailRationalsIndiscrete :=
  RightOrderOmegaOneTail.coherentSpace_iff.2
    (coherentSpace_prod_indiscrete_iff.2 coherentSpace_of_t2Space)
theorem not_secondCategory : ¬¬IsMeagre (univ : Set OmegaOneTailRationalsIndiscrete) :=
  not_not.2 (RightOrderOmegaOneTail.isMeagre_univ_iff.2
    (isMeagre_univ_prod_indiscrete_iff.2 isMeagre_univ_rat))
theorem cardinal_aleph_one : #OmegaOneTailRationalsIndiscrete = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one
    (Cardinal.mk_le_aleph0.trans
      (by rw [← Cardinal.aleph_zero]; exact Cardinal.aleph_le_aleph.2 zero_le_one))
theorem card_at_most_2_to_c : #OmegaOneTailRationalsIndiscrete ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end RationalsIndiscrete

/-! ### 10. `omega-one-tail-bernstein-indiscrete` -/
namespace BernsteinIndiscrete
theorem firstCountable : FirstCountableTopology OmegaOneTailBernsteinIndiscrete :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailBernsteinIndiscrete :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailBernsteinIndiscrete := fun h ↦
  not_locallyCompactSpace_bernstein
    (locallyCompactSpace_prod_indiscrete_iff.1
      (locallyCompactSpace_sum_unit_iff.1 (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)))
theorem coherent : CoherentSpace OmegaOneTailBernsteinIndiscrete :=
  RightOrderOmegaOneTail.coherentSpace_iff.2
    (coherentSpace_sum_unit_iff.2 (coherentSpace_prod_indiscrete_iff.2 coherentSpace_of_t2Space))
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailBernsteinIndiscrete) := fun h ↦ by
  have _ : HasIsolatedPoint ((BernsteinPlane.carrier × WithTopology Bool ⊤) ⊕ Unit) :=
    ⟨Sum.inr (), by
      have : ({Sum.inr ()} : Set ((BernsteinPlane.carrier × WithTopology Bool ⊤) ⊕ Unit)) =
          Sum.inr '' {()} := by simp only [image_singleton]
      rw [this]; exact (Topology.IsOpenEmbedding.inr
        (X := BernsteinPlane.carrier × WithTopology Bool ⊤) (Y := Unit)).isOpenMap _
        (isOpen_discrete _)⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailBernsteinIndiscrete = 𝔠 := by
  refine RightOrderOmegaOneTail.cardinal_eq_continuum ?_
  rw [Cardinal.mk_sum, Cardinal.mk_prod]
  simp only [Cardinal.lift_uzero]
  rw [BernsteinPlane.cardinal_carrier, Cardinal.mk_punit]
  have h2 : #(WithTopology Bool ⊤) = 2 := by
    rw [Cardinal.mk_congr (WithTopology.equiv Bool ⊤), Cardinal.mk_fintype]; simp only [
        Fintype.card_bool, Nat.cast_ofNat]
  have h2le : (2 : Cardinal) ≤ 𝔠 := by
    have hlt : ((2 : ℕ) : Cardinal) < ℵ₀ := Cardinal.natCast_lt_aleph0
    simpa only [ge_iff_le, Nat.cast_ofNat] using hlt.le.trans Cardinal.aleph0_le_continuum
  rw [h2, Cardinal.mul_eq_left Cardinal.aleph0_le_continuum h2le (by norm_num)]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
end BernsteinIndiscrete

/-! ### 11. `omega-one-tail-indiscrete-pair` -/
namespace TailIndiscretePair
theorem firstCountable : FirstCountableTopology OmegaOneTailIndiscretePair :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailIndiscretePair :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem hyperconnected : PreirreducibleSpace OmegaOneTailIndiscretePair :=
  RightOrderOmegaOneTail.preirreducibleSpace_iff.2 inferInstance
theorem locallyCompact : LocallyCompactSpace OmegaOneTailIndiscretePair :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 inferInstance
theorem coherent : CoherentSpace OmegaOneTailIndiscretePair := by
  refine RightOrderOmegaOneTail.coherentSpace_iff.2 ⟨fun _ _ _ _ _ _ ↦ Set.toFinite _ |>.isCompact⟩
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailIndiscretePair) := fun h ↦
  not_isMeagre_univ_indiscretePair (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem cardinal_aleph_one : #OmegaOneTailIndiscretePair = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one
    (Cardinal.mk_le_aleph0.trans
      (by rw [← Cardinal.aleph_zero]; exact Cardinal.aleph_le_aleph.2 zero_le_one))
theorem card_at_most_2_to_c : #OmegaOneTailIndiscretePair ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end TailIndiscretePair

/-! ### 12. `omega-one-tail-indiscrete-loop-circle` -/
namespace TailIndiscreteLoopCircle
private local instance : HasClosedPoint Circle := circle_hasClosedPoint

theorem firstCountable : FirstCountableTopology OmegaOneTailIndiscreteLoopCircle := by
  have _ : MetrizableSpace WedgeCircle := metrizableSpace_wedgeCircle
  have _ : FirstCountableTopology (PointBlowUp WedgeCircle (WedgeAt.inr (-1 : Circle))) :=
    firstCountableTopology_pointBlowUp _
  exact RightOrderOmegaOneTail.firstCountableTopology_iff.2
    (IndiscreteLoopBlowUp.equivBlowUp (X := Circle)).isInducing.firstCountableTopology

theorem separable : SeparableSpace OmegaOneTailIndiscreteLoopCircle := by
  have _ : SeparableSpace WedgeCircle := separableSpace_wedgeCircle
  have _ : SeparableSpace (PointBlowUp WedgeCircle (WedgeAt.inr (-1 : Circle))) :=
    separableSpace_pointBlowUp _
  exact RightOrderOmegaOneTail.separableSpace_iff.2
    (separableSpace_of_homeomorph (IndiscreteLoopBlowUp.equivBlowUp (X := Circle)).symm
      inferInstance)

theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailIndiscreteLoopCircle :=
  fun h ↦ by
    have hP : PreirreducibleSpace (IndiscreteLoopBlowUp Circle) :=
      RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h
    exact not_preirreducibleSpace_pointBlowUp not_preirreducibleSpace_wedgeCircle _
      (preirreducibleSpace_of_homeomorph (IndiscreteLoopBlowUp.equivBlowUp (X := Circle)) hP)

theorem locallyCompact : LocallyCompactSpace OmegaOneTailIndiscreteLoopCircle := by
  have _ : CompactSpace WedgeCircle := compactSpace_wedgeCircle
  have _ : T2Space WedgeCircle := t2Space_wedgeCircle
  have _ : LocallyCompactSpace (PointBlowUp WedgeCircle (WedgeAt.inr (-1 : Circle))) :=
    locallyCompactSpace_pointBlowUp _
  exact RightOrderOmegaOneTail.locallyCompactSpace_iff.2
    (IndiscreteLoopBlowUp.equivBlowUp (X := Circle)).isOpenEmbedding.locallyCompactSpace

theorem coherent : CoherentSpace OmegaOneTailIndiscreteLoopCircle := by
  have _ : T2Space WedgeCircle := t2Space_wedgeCircle
  have _ : CoherentSpace (PointBlowUp WedgeCircle (WedgeAt.inr (-1 : Circle))) :=
    coherentSpace_pointBlowUp_of_t2 _
  exact RightOrderOmegaOneTail.coherentSpace_iff.2
    ((Homeomorph.coherentSpace_iff (IndiscreteLoopBlowUp.equivBlowUp (X := Circle))).2
      inferInstance)

theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailIndiscreteLoopCircle) := fun h ↦ by
  have _ : CompactSpace WedgeCircle := compactSpace_wedgeCircle
  have _ : T2Space WedgeCircle := t2Space_wedgeCircle
  have _ : BaireSpace WedgeCircle := BaireSpace.of_t2Space_locallyCompactSpace
  have hM : IsMeagre (univ : Set (IndiscreteLoopBlowUp Circle)) :=
    RightOrderOmegaOneTail.isMeagre_univ_iff.1 h
  exact not_isMeagre_univ_pointBlowUp not_isMeagre_univ_of_baireSpace _
    (isMeagre_univ_of_homeomorph (IndiscreteLoopBlowUp.equivBlowUp (X := Circle)) hM)

theorem card_c : #OmegaOneTailIndiscreteLoopCircle = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum cardinal_indiscreteLoopCircle
end TailIndiscreteLoopCircle

/-! ### 13. `omega-one-tail-novak` -/
namespace TailNovak
theorem not_countablyTight : ¬CountablyTightSpace OmegaOneTailNovak := fun h ↦
  NovakSpace.not_countablyTightSpace (RightOrderOmegaOneTail.countablyTightSpace_iff.1 h)
theorem separable : SeparableSpace OmegaOneTailNovak :=
  RightOrderOmegaOneTail.separableSpace_iff.2 NovakSpace.separableSpace
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailNovak := fun h ↦
  not_locallyCompactSpace_novak (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)
theorem coherent : CoherentSpace OmegaOneTailNovak :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailNovak) := fun h ↦
  not_isMeagre_univ_novak (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_at_most_2_to_c : #OmegaOneTailNovak ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum NovakSpace.cardinalityAtMostTwoToContinuum
theorem not_card_c : #OmegaOneTailNovak ≠ 𝔠 := by
  have hne : #NovakSpace.Carrier ≠ 𝔠 := NovakSpace.not_cardinalityContinuum
  have hlt : 𝔠 < #NovakSpace.Carrier :=
    lt_of_le_of_ne (not_lt.1 NovakSpace.not_cardinalityLessThanContinuum) hne.symm
  exact RightOrderOmegaOneTail.not_cardinal_eq_continuum_of_lt hlt
theorem not_card_lt_c : ¬(#OmegaOneTailNovak < 𝔠) :=
  RightOrderOmegaOneTail.not_cardinal_lt_continuum_of_le
    (not_lt.1 NovakSpace.not_cardinalityLessThanContinuum)
end TailNovak

/-! ### 14. `omega-one-tail-kirch` -/
namespace TailKirch
theorem firstCountable : FirstCountableTopology OmegaOneTailKirch :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailKirch :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailKirch := fun h ↦ by
  have ⟨hp⟩ := RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h
  have hnt : Nontrivial KirchSpace := by
    by_contra h1
    rw [not_nontrivial_iff_subsingleton] at h1
    exact KirchSpace.not_t25Space inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne KirchSpace
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨z, -, hzU, hzV⟩ := hp U V hUo hVo ⟨x, trivial, hxU⟩ ⟨y, trivial, hyV⟩
  exact disjoint_left.1 hUV hzU hzV
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailKirch := fun h ↦
  not_locallyCompactSpace_kirchSpace (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)
theorem coherent : CoherentSpace OmegaOneTailKirch :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem not_secondCategory : ¬¬IsMeagre (univ : Set OmegaOneTailKirch) :=
  not_not.2 (RightOrderOmegaOneTail.isMeagre_univ_iff.2 isMeagre_univ_kirchSpace)
theorem cardinal_aleph_one : #OmegaOneTailKirch = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one
    (Cardinal.mk_le_aleph0.trans
      (by rw [← Cardinal.aleph_zero]; exact Cardinal.aleph_le_aleph.2 zero_le_one))
theorem card_at_most_2_to_c : #OmegaOneTailKirch ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end TailKirch

/-! ### 15. `omega-one-tail-khalimsky-omega-one` -/
namespace TailKhalimskyOmegaOne
theorem not_countablyTight : ¬CountablyTightSpace OmegaOneTailKhalimskyOmegaOne := fun h ↦
  not_countablyTightSpace_khalimskyOmegaOne (RightOrderOmegaOneTail.countablyTightSpace_iff.1 h)
theorem not_ccc : ¬(∀ S : Set (Set OmegaOneTailKhalimskyOmegaOne),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := fun h ↦
  not_ccc_khalimskyOmegaOne (RightOrderOmegaOneTail.ccc_iff.1 h)
theorem locallyCompact : LocallyCompactSpace OmegaOneTailKhalimskyOmegaOne :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 locallyCompactSpace_khalimskyOmegaOne
theorem coherent : CoherentSpace OmegaOneTailKhalimskyOmegaOne :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 DomainTheorySeedValues.khalimskyOmegaOne_coherentSpace
theorem cardinal_aleph_one : #OmegaOneTailKhalimskyOmegaOne = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one cardinal_khalimskyOmegaOne.le
theorem card_at_most_2_to_c : #OmegaOneTailKhalimskyOmegaOne ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end TailKhalimskyOmegaOne

/-! ### 16. `omega-one-tail-half-disc-plus-point` -/
namespace HalfDiscPlusPoint
theorem firstCountable : FirstCountableTopology OmegaOneTailHalfDiscPlusPoint := by
  have _ : FirstCountableTopology HalfDisc := HalfDisc.firstCountableTopology
  exact RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailHalfDiscPlusPoint := by
  have _ : SeparableSpace HalfDisc := HalfDisc.separableSpace
  exact RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailHalfDiscPlusPoint :=
  fun h ↦ not_preirreducibleSpace_sum_unit (RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h)
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailHalfDiscPlusPoint := fun h ↦
  not_locallyCompactSpace_halfDisc
    (locallyCompactSpace_sum_unit_iff.1 (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h))
theorem coherent : CoherentSpace OmegaOneTailHalfDiscPlusPoint :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailHalfDiscPlusPoint) := fun h ↦ by
  have _ : HasIsolatedPoint (HalfDisc ⊕ Unit) := ⟨Sum.inr (), by
    have : ({Sum.inr ()} : Set (HalfDisc ⊕ Unit)) = Sum.inr '' {()} := by simp only [
        image_singleton]
    rw [this]
    exact (Topology.IsOpenEmbedding.inr (X := HalfDisc)
      (Y := Unit)).isOpenMap _ (isOpen_discrete _)⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailHalfDiscPlusPoint = 𝔠 := by
  refine RightOrderOmegaOneTail.cardinal_eq_continuum ?_
  rw [Cardinal.mk_sum]
  simp only [Cardinal.lift_uzero]
  rw [CoordinateCardinalities.halfDisc, Cardinal.mk_punit]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
end HalfDiscPlusPoint

/-! ### 17. `omega-one-tail-open-nat-hewitt-star` -/
namespace TailOpenNatHewittStar
theorem sequential : SequentialSpace OmegaOneTailOpenNatHewittStar := by
  have _ : FirstCountableTopology CircleDoubledSequence :=
    firstCountableTopology_circleDoubledSequence
  have _ : SequentialSpace HewittStarDoubledCircle := sequentialSpace_condensed
  have _ : SequentialSpace OpenNatHewittStar := openNat_sequentialSpace
  exact RightOrderOmegaOneTail.sequentialSpace_iff.2 inferInstance
theorem not_frechetUrysohn : ¬FrechetUrysohnSpace OmegaOneTailOpenNatHewittStar := fun h ↦
  openNat_not_frechetUrysohnSpace not_frechetUrysohnSpace_hewittStarDoubledCircle
    (RightOrderOmegaOneTail.frechetUrysohnSpace_iff.1 h)
theorem not_ccc : ¬(∀ S : Set (Set OmegaOneTailOpenNatHewittStar),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := fun h ↦
  openNat_not_ccc not_ccc_condensed (RightOrderOmegaOneTail.ccc_iff.1 h)
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailOpenNatHewittStar :=
  fun h ↦ openNat_not_preirreducibleSpace not_preirreducibleSpace_condensed
    (RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h)
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailOpenNatHewittStar := fun h ↦
  openNat_not_locallyCompactSpace
    (not_locallyCompactSpace_condensed hbase_hewittStarDoubledCircle hcork_hewittStarDoubledCircle)
    (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)
theorem not_coherent : ¬CoherentSpace OmegaOneTailOpenNatHewittStar := fun h ↦
  openNat_not_coherentSpace not_coherentSpace_hewittStarDoubledCircle
    (RightOrderOmegaOneTail.coherentSpace_iff.1 h)
theorem not_secondCategory : ¬¬IsMeagre (univ : Set OmegaOneTailOpenNatHewittStar) :=
  not_not.2 (RightOrderOmegaOneTail.isMeagre_univ_iff.2
    (openNat_isMeagre_univ
      (isMeagre_univ_condensed hbase_hewittStarDoubledCircle hcork_hewittStarDoubledCircle)))
theorem card_c : #OmegaOneTailOpenNatHewittStar = 𝔠 := by
  refine RightOrderOmegaOneTail.cardinal_eq_continuum ?_
  change #(HewittStarDoubledCircle ⊕ ℕ) = 𝔠
  rw [Cardinal.mk_sum]
  simp only [Cardinal.lift_uzero]
  rw [cardinal_hewittStarDoubledCircle, Cardinal.mk_nat]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
end TailOpenNatHewittStar

/-! ### 18. `omega-one-tail-half-disc` -/
namespace TailHalfDisc
theorem firstCountable : FirstCountableTopology OmegaOneTailHalfDisc :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 HalfDisc.firstCountableTopology
theorem separable : SeparableSpace OmegaOneTailHalfDisc :=
  RightOrderOmegaOneTail.separableSpace_iff.2 HalfDisc.separableSpace
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailHalfDisc := fun h ↦ by
  have ⟨hp⟩ := RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h
  have hnt : Nontrivial HalfDisc := by
    by_contra h1; rw [not_nontrivial_iff_subsingleton] at h1
    exact HalfDisc.not_semiregularSpace inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne HalfDisc
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨z, -, hzU, hzV⟩ := hp U V hUo hVo ⟨x, trivial, hxU⟩ ⟨y, trivial, hyV⟩
  exact disjoint_left.1 hUV hzU hzV
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailHalfDisc := fun h ↦
  not_locallyCompactSpace_halfDisc (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)
theorem coherent : CoherentSpace OmegaOneTailHalfDisc :=
  RightOrderOmegaOneTail.coherentSpace_iff.2 coherentSpace_of_t2Space
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailHalfDisc) := fun h ↦
  not_isMeagre_univ_halfDisc (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_c : #OmegaOneTailHalfDisc = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum CoordinateCardinalities.halfDisc
end TailHalfDisc

/-! ### 19. `omega-one-tail-novak-indiscrete` -/
namespace NovakIndiscrete
theorem not_countablyTight : ¬CountablyTightSpace OmegaOneTailNovakIndiscrete := fun h ↦
  NovakSpace.not_countablyTightSpace
    (countablyTightSpace_prod_indiscrete_iff.1
      (countablyTightSpace_sum_unit_iff.1 (RightOrderOmegaOneTail.countablyTightSpace_iff.1 h)))
theorem separable : SeparableSpace OmegaOneTailNovakIndiscrete := by
  have _ : SeparableSpace NovakSpace.Carrier := NovakSpace.separableSpace
  exact RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailNovakIndiscrete := fun h ↦
  not_locallyCompactSpace_novak
    (locallyCompactSpace_prod_indiscrete_iff.1
      (locallyCompactSpace_sum_unit_iff.1 (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)))
theorem coherent : CoherentSpace OmegaOneTailNovakIndiscrete :=
  RightOrderOmegaOneTail.coherentSpace_iff.2
    (coherentSpace_sum_unit_iff.2 (coherentSpace_prod_indiscrete_iff.2 coherentSpace_of_t2Space))
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailNovakIndiscrete) := fun h ↦ by
  have _ : HasIsolatedPoint ((NovakSpace.Carrier × WithTopology Bool ⊤) ⊕ Unit) :=
    ⟨Sum.inr (), by
      have : ({Sum.inr ()} : Set ((NovakSpace.Carrier × WithTopology Bool ⊤) ⊕ Unit)) =
          Sum.inr '' {()} := by simp only [image_singleton]
      rw [this]; exact (Topology.IsOpenEmbedding.inr
        (X := NovakSpace.Carrier × WithTopology Bool ⊤) (Y := Unit)).isOpenMap _
        (isOpen_discrete _)⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem card_at_most_2_to_c : #OmegaOneTailNovakIndiscrete ≤ 2 ^ 𝔠 := by
  refine RightOrderOmegaOneTail.cardinal_le_two_to_continuum ?_
  rw [Cardinal.mk_sum, Cardinal.mk_prod]
  simp only [Cardinal.lift_uzero]
  rw [Cardinal.mk_punit]
  have h2 : #(WithTopology Bool ⊤) = 2 := by
    rw [Cardinal.mk_congr (WithTopology.equiv Bool ⊤), Cardinal.mk_fintype]; simp only [
        Fintype.card_bool, Nat.cast_ofNat]
  rw [h2]
  have hinf : ℵ₀ ≤ (2 : Cardinal) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have h2le : (2 : Cardinal) ≤ 2 ^ 𝔠 := by
    have hlt : ((2 : ℕ) : Cardinal) < ℵ₀ := Cardinal.natCast_lt_aleph0
    simpa only [ge_iff_le, Nat.cast_ofNat] using hlt.le.trans hinf
  have hmul : #NovakSpace.Carrier * 2 ≤ 2 ^ 𝔠 :=
    (mul_le_mul_of_nonneg_right NovakSpace.cardinalityAtMostTwoToContinuum
      (zero_le : (0 : Cardinal) ≤ 2)).trans
      (Cardinal.mul_eq_left hinf h2le (by norm_num)).le
  exact (add_le_add hmul (Cardinal.one_le_aleph0.trans hinf)).trans (Cardinal.add_eq_self hinf).le
theorem not_card_c : #OmegaOneTailNovakIndiscrete ≠ 𝔠 := by
  have hne : #NovakSpace.Carrier ≠ 𝔠 := NovakSpace.not_cardinalityContinuum
  have hlt : 𝔠 < #NovakSpace.Carrier :=
    lt_of_le_of_ne (not_lt.1 NovakSpace.not_cardinalityLessThanContinuum) hne.symm
  have hle : #NovakSpace.Carrier ≤ #((NovakSpace.Carrier × WithTopology Bool ⊤) ⊕ Unit) :=
    Cardinal.mk_le_of_injective (f := fun x ↦ Sum.inl (x, indiscreteFalse))
      fun _ _ h ↦ congrArg Prod.fst (Sum.inl_injective h)
  exact RightOrderOmegaOneTail.not_cardinal_eq_continuum_of_lt (hlt.trans_le hle)
theorem not_card_lt_c : ¬(#OmegaOneTailNovakIndiscrete < 𝔠) := by
  have hle : #NovakSpace.Carrier ≤ #((NovakSpace.Carrier × WithTopology Bool ⊤) ⊕ Unit) :=
    Cardinal.mk_le_of_injective (f := fun x ↦ Sum.inl (x, indiscreteFalse))
      fun _ _ h ↦ congrArg Prod.fst (Sum.inl_injective h)
  exact RightOrderOmegaOneTail.not_cardinal_lt_continuum_of_le
    ((not_lt.1 NovakSpace.not_cardinalityLessThanContinuum).trans hle)
end NovakIndiscrete

/-! ### 20. `omega-one-tail-kirch-indiscrete` -/
namespace KirchIndiscrete
theorem firstCountable : FirstCountableTopology OmegaOneTailKirchIndiscrete :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailKirchIndiscrete :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOneTailKirchIndiscrete :=
  fun h ↦ not_preirreducibleSpace_sum_unit (RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h)
theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailKirchIndiscrete := fun h ↦
  not_locallyCompactSpace_kirchSpace
    (locallyCompactSpace_prod_indiscrete_iff.1
      (locallyCompactSpace_sum_unit_iff.1 (RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h)))
theorem coherent : CoherentSpace OmegaOneTailKirchIndiscrete :=
  RightOrderOmegaOneTail.coherentSpace_iff.2
    (coherentSpace_sum_unit_iff.2 (coherentSpace_prod_indiscrete_iff.2 coherentSpace_of_t2Space))
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailKirchIndiscrete) := fun h ↦ by
  have _ : HasIsolatedPoint ((KirchSpace × WithTopology Bool ⊤) ⊕ Unit) :=
    ⟨Sum.inr (), by
      have : ({Sum.inr ()} : Set ((KirchSpace × WithTopology Bool ⊤) ⊕ Unit)) =
          Sum.inr '' {()} := by simp only [image_singleton]
      rw [this]; exact (Topology.IsOpenEmbedding.inr
        (X := KirchSpace × WithTopology Bool ⊤) (Y := Unit)).isOpenMap _ (isOpen_discrete _)⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h)
theorem cardinal_aleph_one : #OmegaOneTailKirchIndiscrete = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one
    (Cardinal.mk_le_aleph0.trans
      (by rw [← Cardinal.aleph_zero]; exact Cardinal.aleph_le_aleph.2 zero_le_one))
theorem card_at_most_2_to_c : #OmegaOneTailKirchIndiscrete ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end KirchIndiscrete

/-! ### 21. `omega-one-tail-poset-indiscrete` -/
namespace PosetIndiscrete
theorem firstCountable : FirstCountableTopology OmegaOneTailPosetIndiscrete :=
  RightOrderOmegaOneTail.firstCountableTopology_iff.2 inferInstance
theorem separable : SeparableSpace OmegaOneTailPosetIndiscrete :=
  RightOrderOmegaOneTail.separableSpace_iff.2 inferInstance
theorem hyperconnected : PreirreducibleSpace OmegaOneTailPosetIndiscrete := by
  have _ : PreirreducibleSpace PosetTwoZeros := PosetTwoZeros.preirreducibleSpace
  exact RightOrderOmegaOneTail.preirreducibleSpace_iff.2 inferInstance
theorem locallyCompact : LocallyCompactSpace OmegaOneTailPosetIndiscrete :=
  RightOrderOmegaOneTail.locallyCompactSpace_iff.2 inferInstance
theorem not_coherent : ¬CoherentSpace OmegaOneTailPosetIndiscrete := fun h ↦
  DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
    (coherentSpace_prod_indiscrete_iff.1 (RightOrderOmegaOneTail.coherentSpace_iff.1 h))
theorem secondCategory : ¬IsMeagre (univ : Set OmegaOneTailPosetIndiscrete) := fun h ↦
  not_isMeagre_univ_posetTwoZeros
    (isMeagre_univ_prod_indiscrete_iff.1 (RightOrderOmegaOneTail.isMeagre_univ_iff.1 h))
theorem cardinal_aleph_one : #OmegaOneTailPosetIndiscrete = Cardinal.aleph 1 :=
  RightOrderOmegaOneTail.cardinal_eq_aleph_one
    (Cardinal.mk_le_aleph0.trans
      (by rw [← Cardinal.aleph_zero]; exact Cardinal.aleph_le_aleph.2 zero_le_one))
theorem card_at_most_2_to_c : #OmegaOneTailPosetIndiscrete ≤ 2 ^ 𝔠 :=
  RightOrderOmegaOneTail.cardinal_le_two_to_continuum_of_aleph_one cardinal_aleph_one
end PosetIndiscrete

/-! ### 22. `omega-one-tail-hewitt-star-indiscrete-loop` -/
namespace TailHewittStarIndiscreteLoop
theorem sequential : SequentialSpace OmegaOneTailHewittStarIndiscreteLoop := by
  have _ : SequentialSpace HewittStarIndiscreteLoop.BaseSpace := sequentialSpace_condensed
  have _ : SequentialSpace (PointBlowUp HewittStarIndiscreteLoop.BaseSpace
      HewittStarIndiscreteLoop.blownPt) := sequentialSpace_pointBlowUp _
  have hS : SequentialSpace HewittStarIndiscreteLoop := by
    refine ⟨fun F hF ↦ ?_⟩
    let e := equiv_hewittStarIndiscreteLoop
    have hcl : IsSeqClosed (e '' F) := fun u y hu hlim ↦ by
      choose v hv hveq using hu
      have hv_lim : Tendsto v atTop (𝓝 (e.symm y)) := by
        have hcomp : v = e.symm ∘ u := funext fun n ↦ by
          rw [Function.comp_apply, ← hveq n, e.symm_apply_apply]
        rw [hcomp]
        exact e.symm.continuous.continuousAt.tendsto.comp hlim
      exact ⟨e.symm y, hF hv hv_lim, e.apply_symm_apply y⟩
    have : F = e ⁻¹' (e '' F) := (e.preimage_image F).symm
    rw [this]
    exact hcl.isClosed.preimage e.continuous
  exact RightOrderOmegaOneTail.sequentialSpace_iff.2 hS

theorem not_frechetUrysohn : ¬FrechetUrysohnSpace OmegaOneTailHewittStarIndiscreteLoop := fun h ↦ by
  have hFU : FrechetUrysohnSpace HewittStarIndiscreteLoop :=
    RightOrderOmegaOneTail.frechetUrysohnSpace_iff.1 h
  exact not_frechetUrysohnSpace_pointBlowUp not_frechetUrysohnSpace_hewittStarIndiscreteLoopBase _
    (frechetUrysohnSpace_of_homeomorph equiv_hewittStarIndiscreteLoop hFU)

theorem not_ccc : ¬(∀ S : Set (Set OmegaOneTailHewittStarIndiscreteLoop),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := fun h ↦ by
  have h1 := RightOrderOmegaOneTail.ccc_iff.1 h
  let e := equiv_hewittStarIndiscreteLoop
  refine not_ccc_pointBlowUp
    (not_ccc_condensed (B := Circle) (attach := HewittStarIndiscreteLoop.starAttach))
    HewittStarIndiscreteLoop.blownPt fun S hSo hSd ↦ ?_
  let S' : Set (Set HewittStarIndiscreteLoop) := (fun U ↦ e ⁻¹' U) '' S
  have hS'c : S'.Countable := by
    refine h1 S' ?_ ?_
    · rintro _ ⟨U, hUS, rfl⟩
      obtain ⟨y, hyU⟩ := (hSo U hUS).2
      exact ⟨(hSo U hUS).1.preimage e.continuous, ⟨e.symm y, by simpa using hyU⟩⟩
    · rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
      change Disjoint (e ⁻¹' U) (e ⁻¹' V)
      have hUV : U ≠ V := fun heq ↦ hne (heq ▸ rfl)
      exact (hSd hUS hVS hUV).preimage (e : HewittStarIndiscreteLoop → _)
  have hinj : Function.Injective (fun U : Set (PointBlowUp HewittStarIndiscreteLoop.BaseSpace
      HewittStarIndiscreteLoop.blownPt) ↦ (e : HewittStarIndiscreteLoop → _) ⁻¹' U) :=
    preimage_injective.2 e.surjective
  exact (hS'c.preimage hinj).mono (subset_preimage_image _ _)

theorem not_extremallyDisconnected :
    ¬ExtremallyDisconnected OmegaOneTailHewittStarIndiscreteLoop := fun h ↦ by
  have hP : PreirreducibleSpace HewittStarIndiscreteLoop :=
    RightOrderOmegaOneTail.extremallyDisconnected_iff.1 h
  exact not_preirreducibleSpace_pointBlowUp not_preirreducibleSpace_condensed _
    (preirreducibleSpace_of_homeomorph equiv_hewittStarIndiscreteLoop hP)

theorem not_locallyCompact : ¬LocallyCompactSpace OmegaOneTailHewittStarIndiscreteLoop := fun h ↦ by
  have _ : LocallyCompactSpace HewittStarIndiscreteLoop :=
    RightOrderOmegaOneTail.locallyCompactSpace_iff.1 h
  exact not_locallyCompactSpace_pointBlowUp
    (not_locallyCompactSpace_condensed hbase_hewittStarIndiscreteLoop
      hcork_hewittStarIndiscreteLoop)
    _ equiv_hewittStarIndiscreteLoop.symm.isOpenEmbedding.locallyCompactSpace

theorem coherent : CoherentSpace OmegaOneTailHewittStarIndiscreteLoop := by
  have _ : CoherentSpace (PointBlowUp HewittStarIndiscreteLoop.BaseSpace
      HewittStarIndiscreteLoop.blownPt) := coherentSpace_pointBlowUp_of_t2 _
  exact RightOrderOmegaOneTail.coherentSpace_iff.2
    ((Homeomorph.coherentSpace_iff equiv_hewittStarIndiscreteLoop).2 inferInstance)

theorem not_secondCategory : ¬¬IsMeagre (univ : Set OmegaOneTailHewittStarIndiscreteLoop) := by
  refine not_not.2 (RightOrderOmegaOneTail.isMeagre_univ_iff.2 ?_)
  have hM : IsMeagre (univ : Set (PointBlowUp HewittStarIndiscreteLoop.BaseSpace
      HewittStarIndiscreteLoop.blownPt)) :=
    isMeagre_univ_pointBlowUp
      (isMeagre_univ_condensed hbase_hewittStarIndiscreteLoop hcork_hewittStarIndiscreteLoop) _
  exact isMeagre_univ_of_homeomorph equiv_hewittStarIndiscreteLoop.symm hM

theorem card_c : #OmegaOneTailHewittStarIndiscreteLoop = 𝔠 :=
  RightOrderOmegaOneTail.cardinal_eq_continuum cardinal_hewittStarIndiscreteLoop
end TailHewittStarIndiscreteLoop

end RightOrderOmegaOneTailClosures

end TopologyByExample
