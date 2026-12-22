/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.HairyColimit
public import TopologyByExample.Spaces.ClosedLexRay
public import TopologyByExample.Spaces.GatedBetaFan
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin074
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.OrderExtra

/-!
# Concrete iterated hairy colimit spaces

This module instantiates `HairyColimit.Space` on three compact Hausdorff bases:

* `HairyLongRay`: iterated hairy colimit of the closed long ray with `[0, 1]` hairs — a
  σ-compact, non-compact, meagre, completely normal (`T₅`), non-countably tight, non-ccc,
  connected, locally connected, non-path-connected, non-totally-path-disconnected space of
  cardinality `𝔠`.
* `HairyLongLex`: iterated hairy colimit of the closed long lexicographic ray with itself as
  hairs — a σ-compact, non-compact, meagre, completely normal (`T₅`), non-countably tight,
  non-ccc, connected, locally connected, totally path-disconnected space of cardinality `𝔠`.
* `HairyGated`: iterated hairy colimit of the gated continuum with itself as hairs — a
  σ-compact, non-compact, meagre, normal, non-ccc, connected, locally connected, sequentially
  discrete space of cardinality `2^𝔠` containing `βℕ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.HairyColimitSpaces

/-! ### Helper lemmas -/

private theorem countablyTight_of_isEmbedding {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [CountablyTightSpace B] {f : A → B} (hf : IsEmbedding f) :
    CountablyTightSpace A := by
  constructor
  intro S x hx
  have hmem : f x ∈ closure (f '' S) := by
    rw [hf.isInducing.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C, hCS, hCcnt, hfxC⟩ := CountablyTightSpace.out (f '' S) (f x) hmem
  refine ⟨f ⁻¹' C, fun a ha ↦ ?_, hCcnt.preimage hf.injective, ?_⟩
  · obtain ⟨a', ha'S, ha'eq⟩ := hCS ha
    exact (hf.injective ha'eq) ▸ ha'S
  · rw [hf.isInducing.closure_eq_preimage_closure_image]
    have heq : f '' (f ⁻¹' C) = C :=
      image_preimage_eq_iff.mpr (hCS.trans (image_subset_range _ _))
    rwa [mem_preimage, heq]

private theorem not_isOpen_zero_I : ¬IsOpen ({(0 : unitInterval)} : Set unitInterval) := by
  intro ho
  have hcl : IsClopen ({(0 : unitInterval)} : Set unitInterval) := ⟨isClosed_singleton, ho⟩
  rcases isClopen_iff.mp hcl with h0 | h1
  · exact Set.eq_empty_iff_forall_notMem.mp h0 0 rfl
  · have : (1 : unitInterval) ∈ ({(0 : unitInterval)} : Set unitInterval) :=
      h1.symm ▸ mem_univ (1 : unitInterval)
    exact zero_ne_one (mem_singleton_iff.mp this).symm

private theorem closedLongRay_t5 : CompletelyNormalSpace (OnePoint LongRay) := by
  obtain ⟨o, h⟩ := ClosedLongRay.linearlyOrderable
  have : OrderTopology (OnePoint LongRay) := h
  exact OrderTopology.completelyNormalSpace

private theorem closedLongRay_locallyConnected : LocallyConnectedSpace (OnePoint LongRay) :=
  locallyConnectedSpace_of_exists_linearOrder ClosedLongRay.linearlyOrderable

private theorem closedLongRay_not_countable : ¬Countable (OnePoint LongRay) := by
  intro hcnt
  have : Countable LongRay := Function.Injective.countable (f := ((↑) : LongRay → OnePoint LongRay))
    OnePoint.coe_injective
  have : Countable OmegaOne := Function.Injective.countable LongRay.strictMono_ofOmegaOne.injective
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact not_lt_of_ge hle aleph0_lt_aleph_one

private theorem closedLongRay_card : #(OnePoint LongRay) = 𝔠 := by
  apply le_antisymm
  · change #(Option LongRay) ≤ 𝔠
    rw [mk_option]
    have hL : #LongRay ≤ 𝔠 := by
      change #(OmegaOne × Ico (0 : ℝ) 1) ≤ 𝔠
      rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne]
      have hI : #(Ico (0 : ℝ) 1) ≤ 𝔠 := (mk_subtype_le _).trans mk_real.le
      exact mul_le_of_le aleph0_le_continuum aleph_one_le_continuum hI
    exact add_le_of_le aleph0_le_continuum hL (one_le_aleph0.trans aleph0_le_continuum)
  · have hinj : Function.Injective (fun t : Ico (0 : ℝ) 1 ↦
        ((toLex (⊥, t) : LongRay) : OnePoint LongRay)) := fun a b h ↦ by
      have h1 := OnePoint.coe_injective h
      exact congrArg Prod.snd (Equiv.injective toLex h1)
    have hI : #(Ico (0 : ℝ) 1) = 𝔠 := Cardinal.mk_Ico_real zero_lt_one
    rw [← hI]
    exact mk_le_of_injective hinj

private theorem closedLongRay_not_countablyTight : ¬CountablyTightSpace (OnePoint LongRay) := by
  intro hct
  have hmem : (OnePoint.infty : OnePoint LongRay) ∈
      closure (range ((↑) : LongRay → OnePoint LongRay)) := by
    rw [mem_closure_iff]
    intro U hUo hinf
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hUeq : U = {OnePoint.infty} := by
      ext x
      cases x with
      | infty => simp [hinf]
      | coe a =>
        simp only [mem_singleton_iff, OnePoint.coe_ne_infty, iff_false]
        intro haU
        exact Set.eq_empty_iff_forall_notMem.mp hemp (a : OnePoint LongRay) ⟨haU, ⟨a, rfl⟩⟩
    have hcl : IsClopen ({(OnePoint.infty : OnePoint LongRay)} : Set (OnePoint LongRay)) :=
      ⟨isClosed_singleton, hUeq ▸ hUo⟩
    rcases isClopen_iff.mp hcl with h0 | h1
    · exact Set.eq_empty_iff_forall_notMem.mp h0 OnePoint.infty rfl
    · have : ((toLex (⊥, ⟨0, left_mem_Ico.mpr zero_lt_one⟩) : LongRay) : OnePoint LongRay) ∈
          ({OnePoint.infty} : Set (OnePoint LongRay)) := h1.symm ▸ mem_univ _
      exact OnePoint.coe_ne_infty _ (mem_singleton_iff.mp this)
  obtain ⟨T, hTsub, hTcnt, hinfT⟩ := CountablyTightSpace.out _ _ hmem
  let S : Set LongRay := ((↑) : LongRay → OnePoint LongRay) ⁻¹' T
  have hScnt : S.Countable := hTcnt.preimage OnePoint.coe_injective
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hScnt
  let K : Set LongRay := Iic b
  have hKc : IsCompact K := by
    have heq : K = Icc (⊥ : LongRay) b := by ext x; simp [K]
    rw [heq]
    have hlt_or : (⊥ : LongRay) = b ∨ (⊥ : LongRay) < b := eq_or_lt_of_le bot_le
    rcases hlt_or with rfl | hlt
    · simp
    · obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc hlt
      exact isCompact_iff_compactSpace.mpr e.symm.compactSpace
  have hUo : IsOpen (((↑) : LongRay → OnePoint LongRay) '' K)ᶜ :=
    (hKc.image OnePoint.continuous_coe).isClosed.isOpen_compl
  have hinfU : (OnePoint.infty : OnePoint LongRay) ∈
      (((↑) : LongRay → OnePoint LongRay) '' K)ᶜ := by
    rintro ⟨a, _, ha⟩; exact OnePoint.coe_ne_infty a ha
  obtain ⟨y, hyU, hyT⟩ := mem_closure_iff.mp hinfT _ hUo hinfU
  obtain ⟨a, rfl⟩ := hTsub hyT
  exact hyU ⟨a, hb hyT, rfl⟩

private theorem longLex_t5 : CompletelyNormalSpace LongLexicographicClosedRay :=
  OrderTopology.completelyNormalSpace

private theorem longLex_locallyConnected : LocallyConnectedSpace LongLexicographicClosedRay :=
  locallyConnectedSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩

private theorem longLex_not_isOpen_top :
    ¬IsOpen ({(⊤ : LongLexicographicClosedRay)} : Set LongLexicographicClosedRay) := by
  intro ho
  have hcl : IsClopen ({(⊤ : LongLexicographicClosedRay)} : Set LongLexicographicClosedRay) :=
    ⟨isClosed_singleton, ho⟩
  rcases isClopen_iff.mp hcl with h0 | h1
  · exact Set.eq_empty_iff_forall_notMem.mp h0 ⊤ rfl
  · have : (WithTop.some (⊥ : LongLexicographicRay) : LongLexicographicClosedRay) ∈
        ({(⊤ : LongLexicographicClosedRay)} : Set LongLexicographicClosedRay) :=
      h1.symm ▸ mem_univ _
    exact (WithTop.coe_lt_top (⊥ : LongLexicographicRay)).ne (mem_singleton_iff.mp this)

private theorem longLex_not_countable : ¬Countable LongLexicographicClosedRay := by
  intro hcnt
  let emb : OmegaOne → LongLexicographicClosedRay :=
    fun α ↦ WithTop.some (toLex (α, (⊥ : LongLexicographicBlock)) : LongLexicographicRay)
  have hinj : Function.Injective emb := fun α β h ↦ by
    have h1 := WithTop.coe_injective h
    exact congrArg Prod.fst (Equiv.injective toLex h1)
  have : Countable OmegaOne := Function.Injective.countable hinj
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact not_lt_of_ge hle aleph0_lt_aleph_one

private theorem longLex_card : #LongLexicographicClosedRay = 𝔠 := by
  apply le_antisymm LongLexicographicClosedRay.cardinal_bound
  have hinj : Function.Injective (fun x : LongLexicographicBlock ↦
      (WithTop.some (toLex ((⊥ : OmegaOne), x) : LongLexicographicRay) :
        LongLexicographicClosedRay)) :=
    fun a b h ↦ by
      have h1 := WithTop.coe_injective h
      exact congrArg Prod.snd (Equiv.injective toLex h1)
  have hblock : 𝔠 ≤ #LongLexicographicBlock := by
    have htop : #(LexicographicHilbertCube) = 𝔠 := LexicographicHilbertCube.cardinality_continuum
    have h1 : #(LongLexicographicBlock) + 1 = #(LexicographicHilbertCube) := by
      have heq : Nonempty (Option LongLexicographicBlock ≃ LexicographicHilbertCube) :=
        ⟨{ toFun := fun o ↦ match o with | none => ⊤ | some x => x.val
           invFun := fun x ↦ if h : x = ⊤ then none else some ⟨x, lt_top_iff_ne_top.mpr h⟩
           left_inv := fun o ↦ by
             cases o with
             | none => simp
             | some x =>
               have hx : x.val ≠ ⊤ := ne_of_lt x.property
               simp only [hx, ↓reduceDIte]
               rfl
           right_inv := fun x ↦ by
             by_cases h : x = ⊤
             · subst h; simp
             · simp [h] }⟩
      rw [← mk_option]
      exact Cardinal.mk_congr heq.some
    by_contra hlt
    push Not at hlt
    have hsum : #LongLexicographicBlock + 1 < 𝔠 := by
      rcases lt_or_ge #LongLexicographicBlock ℵ₀ with hfin | hinf
      · exact (add_lt_aleph0 hfin one_lt_aleph0).trans aleph0_lt_continuum
      · rw [add_eq_left hinf (one_le_aleph0.trans hinf)]
        exact hlt
    rw [h1, htop] at hsum
    exact lt_irrefl 𝔠 hsum
  exact hblock.trans (mk_le_of_injective hinj)

private theorem longLex_not_countablyTight : ¬CountablyTightSpace LongLexicographicClosedRay := by
  intro hct
  let emb : LongLexicographicRay → LongLexicographicClosedRay := WithTop.some
  have hmem : (⊤ : LongLexicographicClosedRay) ∈ closure (range emb) := by
    rw [mem_closure_iff]
    intro U hUo htop
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hUeq : U = {⊤} := by
      ext x
      by_cases hx : x = ⊤
      · subst hx; simp [htop]
      · obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp hx
        change x ∈ U ↔ x = ⊤
        simp only [hx, iff_false]
        intro hxU
        exact Set.eq_empty_iff_forall_notMem.mp hemp x ⟨hxU, ⟨a, ha⟩⟩
    exact longLex_not_isOpen_top (hUeq ▸ hUo)
  obtain ⟨T, hTsub, hTcnt, htopT⟩ := CountablyTightSpace.out _ _ hmem
  let S : Set OmegaOne := (fun x : LongLexicographicRay ↦ (ofLex x).1) '' (emb ⁻¹' T)
  have hScnt : S.Countable := (hTcnt.preimage WithTop.coe_injective).image _
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hScnt
  obtain ⟨α, hβα⟩ := exists_gt β
  have hα : ∀ γ ∈ S, γ < α := fun γ hγ ↦ lt_of_le_of_lt (hβ hγ) hβα
  let cut : LongLexicographicClosedRay :=
    emb (toLex (α, (⊥ : LongLexicographicBlock)) : LongLexicographicRay)
  have hUo : IsOpen (Ioi cut) := isOpen_Ioi
  have htopU : (⊤ : LongLexicographicClosedRay) ∈ Ioi cut := WithTop.coe_lt_top _
  obtain ⟨y, hyU, hyT⟩ := mem_closure_iff.mp htopT _ hUo htopU
  obtain ⟨a, rfl⟩ := hTsub hyT
  have hlt : (toLex (α, (⊥ : LongLexicographicBlock)) : LongLexicographicRay) < a :=
    WithTop.coe_lt_coe.mp hyU
  have hmemS : (ofLex a).1 ∈ S := ⟨a, hyT, rfl⟩
  have hle : (ofLex a).1 < α := hα _ hmemS
  rcases Prod.Lex.lt_iff.mp hlt with h1 | ⟨h1, _⟩
  · exact lt_asymm hle h1
  · exact ne_of_lt hle h1.symm

/-! ### 1. `HairyLongRay` -/

/-- Iterated hairy colimit of the closed long ray with `[0, 1]` hairs. -/
abbrev HairyLongRay := HairyColimit.Space (OnePoint LongRay) unitInterval (0 : unitInterval)

theorem hairyLongRay_t5 : CompletelyNormalSpace HairyLongRay := by
  have : CompletelyNormalSpace (OnePoint LongRay) := closedLongRay_t5
  exact HairyColimit.completelyNormalSpace (0 : unitInterval)

theorem hairyLongRay_meagre : IsMeagre (Set.univ : Set HairyLongRay) :=
  HairyColimit.isMeagre not_isOpen_zero_I

theorem hairyLongRay_not_compact : ¬CompactSpace HairyLongRay :=
  HairyColimit.not_compactSpace not_isOpen_zero_I

theorem hairyLongRay_not_ccc :
    ¬(∀ S : Set (Set HairyLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  HairyColimit.not_ccc closedLongRay_not_countable

theorem hairyLongRay_connected : ConnectedSpace HairyLongRay :=
  HairyColimit.connectedSpace (0 : unitInterval)

theorem hairyLongRay_locallyConnected : LocallyConnectedSpace HairyLongRay := by
  have : LocallyConnectedSpace (OnePoint LongRay) := closedLongRay_locallyConnected
  have : LocallyConnectedSpace unitInterval :=
    locallyConnectedSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  exact HairyColimit.locallyConnectedSpace (0 : unitInterval)

theorem hairyLongRay_not_pathConnected : ¬PathPreconnectedSpace HairyLongRay := by
  intro hpc
  apply ClosedLongRay.not_pathPreconnectedSpace
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨γ⟩ := hpc.joined (HairyColimit.embedBase (0 : unitInterval) x)
    (HairyColimit.embedBase (0 : unitInterval) y)
  exact ⟨γ.map (HairyColimit.continuous_retractBase (0 : unitInterval))⟩

theorem hairyLongRay_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace HairyLongRay := by
  intro htpd
  let f : unitInterval → HairyLongRay := fun t ↦
    HairyColimit.embed (0 : unitInterval) 1 ⟨OnePoint.infty, fun _ ↦ t⟩
  have hf_cont : Continuous f := by
    let g : unitInterval → HairyColimit.Hairy (HairyColimit.Stage (OnePoint LongRay) unitInterval
        (0 : unitInterval) 0) unitInterval (0 : unitInterval) :=
      HairyColimit.hairyFiber (0 : unitInterval) ⟨OnePoint.infty, Fin.elim0⟩
    have hcomp : f = HairyColimit.embed (0 : unitInterval) 1 ∘
        (HairyColimit.stageSuccHomeomorph (0 : unitInterval) 0).symm ∘ g := by
      funext t
      refine HairyColimit.Space.ext rfl (funext fun n ↦ ?_)
      by_cases hn : n < 1
      · have hn0 : n = 0 := by omega
        subst hn0
        simp only [f, g, Function.comp_apply, HairyColimit.embed, hn, ↓reduceDIte]
        change t = Fin.lastCases t Fin.elim0 (Fin.last 0)
        rw [Fin.lastCases_last]
      · simp only [f, g, Function.comp_apply, HairyColimit.embed, hn, ↓reduceDIte]
    rw [hcomp]
    exact (HairyColimit.isClosedEmbedding_embed (0 : unitInterval) 1).continuous.comp
      ((HairyColimit.stageSuccHomeomorph (0 : unitInterval) 0).symm.continuous.comp
        (HairyColimit.isEmbedding_hairyFiber (0 : unitInterval) _).continuous)
  let γ : Path (f 0) (f 1) :=
    { toFun := f, continuous_toFun := hf_cont, source' := rfl, target' := rfl }
  have heq := TotallyPathDisconnectedSpace.eq_of_joined (f 0) (f 1) ⟨γ⟩
  have h0 : (f 0).tail 0 = (f 1).tail 0 := congrFun (congrArg HairyColimit.Space.tail heq) 0
  simp [f, HairyColimit.embed] at h0

theorem hairyLongRay_not_countablyTight : ¬CountablyTightSpace HairyLongRay := by
  intro hct
  apply closedLongRay_not_countablyTight
  exact countablyTight_of_isEmbedding
    (HairyColimit.isClosedEmbedding_embedBase (0 : unitInterval)).isEmbedding

theorem hairyLongRay_card : #HairyLongRay = 𝔠 := by
  have : Infinite (OnePoint LongRay) := by
    rw [← Cardinal.aleph0_le_mk_iff, closedLongRay_card]
    exact aleph0_le_continuum
  have hI : #(unitInterval) ≤ #(OnePoint LongRay) := by
    rw [closedLongRay_card]
    exact (mk_Icc_real zero_lt_one).le
  rw [HairyColimit.card_eq_left (0 : unitInterval) hI, closedLongRay_card]

/-! ### 2. `HairyLongLex` -/

/-- Iterated hairy colimit of the closed long lexicographic ray with itself as hairs. -/
abbrev HairyLongLex :=
  HairyColimit.Space LongLexicographicClosedRay LongLexicographicClosedRay
    (⊤ : LongLexicographicClosedRay)

theorem hairyLongLex_t5 : CompletelyNormalSpace HairyLongLex := by
  have : CompletelyNormalSpace LongLexicographicClosedRay := longLex_t5
  exact HairyColimit.completelyNormalSpace (⊤ : LongLexicographicClosedRay)

theorem hairyLongLex_meagre : IsMeagre (Set.univ : Set HairyLongLex) :=
  HairyColimit.isMeagre longLex_not_isOpen_top

theorem hairyLongLex_not_compact : ¬CompactSpace HairyLongLex :=
  HairyColimit.not_compactSpace longLex_not_isOpen_top

theorem hairyLongLex_not_ccc :
    ¬(∀ S : Set (Set HairyLongLex), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  have : Nontrivial LongLexicographicClosedRay := LongLexicographicClosedRay.nontrivial
  exact HairyColimit.not_ccc longLex_not_countable

theorem hairyLongLex_connected : ConnectedSpace HairyLongLex :=
  HairyColimit.connectedSpace (⊤ : LongLexicographicClosedRay)

theorem hairyLongLex_locallyConnected : LocallyConnectedSpace HairyLongLex := by
  have : LocallyConnectedSpace LongLexicographicClosedRay := longLex_locallyConnected
  exact HairyColimit.locallyConnectedSpace (⊤ : LongLexicographicClosedRay)

theorem hairyLongLex_totallyPathDisconnected : TotallyPathDisconnectedSpace HairyLongLex :=
  HairyColimit.totallyPathDisconnectedSpace (⊤ : LongLexicographicClosedRay)

theorem hairyLongLex_not_countablyTight : ¬CountablyTightSpace HairyLongLex := by
  intro hct
  apply longLex_not_countablyTight
  exact countablyTight_of_isEmbedding
    (HairyColimit.isClosedEmbedding_embedBase (⊤ : LongLexicographicClosedRay)).isEmbedding

theorem hairyLongLex_card : #HairyLongLex = 𝔠 := by
  have : Infinite LongLexicographicClosedRay := by
    rw [← Cardinal.aleph0_le_mk_iff, longLex_card]
    exact aleph0_le_continuum
  rw [HairyColimit.card_eq_left (⊤ : LongLexicographicClosedRay) le_rfl, longLex_card]

/-! ### 3. `HairyGated` -/

/-- Iterated hairy colimit of the gated continuum with itself as hairs. -/
abbrev HairyGated := HairyColimit.Space Gated.Space Gated.Space GatedBetaFan.baseG

theorem hairyGated_normal : NormalSpace HairyGated :=
  HairyColimit.normalSpace GatedBetaFan.baseG

theorem hairyGated_meagre : IsMeagre (Set.univ : Set HairyGated) :=
  HairyColimit.isMeagre GatedBetaFan.not_isOpen_baseG

theorem hairyGated_not_compact : ¬CompactSpace HairyGated :=
  HairyColimit.not_compactSpace GatedBetaFan.not_isOpen_baseG

theorem hairyGated_not_ccc :
    ¬(∀ S : Set (Set HairyGated), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  have hunc : ¬Countable Gated.Space := by
    intro hcnt
    have hle : #Gated.Space ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Gated.card] at hle
    exact not_lt_of_ge hle (aleph0_lt_continuum.trans (cantor 𝔠))
  exact HairyColimit.not_ccc hunc

theorem hairyGated_connected : ConnectedSpace HairyGated :=
  HairyColimit.connectedSpace GatedBetaFan.baseG

theorem hairyGated_locallyConnected : LocallyConnectedSpace HairyGated :=
  HairyColimit.locallyConnectedSpace GatedBetaFan.baseG

theorem hairyGated_sequentiallyDiscrete : SequentiallyDiscreteSpace HairyGated :=
  HairyColimit.sequentiallyDiscreteSpace GatedBetaFan.baseG

theorem hairyGated_beta : ContainsBetaNat HairyGated := by
  obtain ⟨e, he⟩ := Gated.beta
  exact ⟨HairyColimit.embedBase GatedBetaFan.baseG ∘ e,
    (HairyColimit.isClosedEmbedding_embedBase GatedBetaFan.baseG).isEmbedding.comp he⟩

theorem hairyGated_card : #HairyGated = 2 ^ 𝔠 := by
  have : Infinite Gated.Space := by
    rw [← Cardinal.aleph0_le_mk_iff, Gated.card]
    exact aleph0_le_continuum.trans (cantor 𝔠).le
  rw [HairyColimit.card_eq_left GatedBetaFan.baseG le_rfl, Gated.card]

/-! ### 4. `HairyOmegaOneCantor` -/

/-- The all-false basepoint in the Cantor space `ℕ → Bool`. -/
def cantorZero : ℕ → Bool := fun _ ↦ false

private theorem not_isOpen_cantorZero : ¬IsOpen ({cantorZero} : Set (ℕ → Bool)) := by
  intro ho
  obtain ⟨I, U, hU, hsub⟩ := isOpen_pi_iff.mp ho cantorZero rfl
  let n : ℕ := I.sup id + 1
  let g : ℕ → Bool := fun k ↦ if k = n then true else false
  have hg : g ∈ Set.pi (I : Set ℕ) U := by
    intro k hk
    have hkne : k ≠ n := by
      have hle : k ≤ I.sup id := Finset.le_sup (f := id) hk
      omega
    have heq : g k = cantorZero k := by simp [g, cantorZero, hkne]
    rw [heq]
    exact (hU k hk).2
  have hge : g = cantorZero := mem_singleton_iff.mp (hsub hg)
  have : g n = cantorZero n := congrFun hge n
  simp [g, cantorZero] at this

private theorem omegaOnePlusOne_t5 : CompletelyNormalSpace (OnePoint OmegaOne) := by
  have : OrdinalTopologySpace (OnePoint OmegaOne) := OmegaOnePlusOne.ordinalTopology
  obtain ⟨o, h⟩ := orderable_of_ordinal (X := OnePoint OmegaOne)
  have : OrderTopology (OnePoint OmegaOne) := h
  exact OrderTopology.completelyNormalSpace

private theorem omegaOnePlusOne_zd : ZeroDimensionalSpace (OnePoint OmegaOne) :=
  (Homeomorph.zeroDimensionalSpace_iff OmegaOnePlusOne.homeomorphWithTop).mpr inferInstance

private theorem omegaOnePlusOne_not_countable : ¬Countable (OnePoint OmegaOne) := by
  intro hcnt
  have : Countable OmegaOne := Function.Injective.countable OnePoint.coe_injective
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact not_lt_of_ge hle aleph0_lt_aleph_one

private theorem omegaOnePlusOne_card_le : #(OnePoint OmegaOne) ≤ 𝔠 := by
  change #(Option OmegaOne) ≤ 𝔠
  rw [mk_option, OrdinalCardinalities.omegaOne]
  exact add_le_of_le aleph0_le_continuum aleph_one_le_continuum
    (one_le_aleph0.trans aleph0_le_continuum)

private theorem omegaOnePlusOne_not_countablyTight :
    ¬CountablyTightSpace (OnePoint OmegaOne) := by
  intro hct
  have hmem : (OnePoint.infty : OnePoint OmegaOne) ∈
      closure (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
    rw [mem_closure_iff]
    intro U hUo hinf
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hUeq : U = {OnePoint.infty} := by
      ext x
      cases x with
      | infty => simp [hinf]
      | coe a =>
        simp only [mem_singleton_iff, OnePoint.coe_ne_infty, iff_false]
        intro haU
        exact Set.eq_empty_iff_forall_notMem.mp hemp (OnePoint.some a) ⟨haU, a, rfl⟩
    have hcl : IsClosed (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
      have heq : (range ((↑) : OmegaOne → OnePoint OmegaOne))ᶜ = {OnePoint.infty} := by
        ext x; cases x <;> simp
      rw [← isOpen_compl_iff, heq]
      exact hUeq ▸ hUo
    have hcomp : IsCompact (univ : Set OmegaOne) := by
      have hcr : IsCompact (range ((↑) : OmegaOne → OnePoint OmegaOne)) := hcl.isCompact
      rw [← image_univ] at hcr
      exact (OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff).mpr hcr
    exact OmegaOne.not_compactSpace (isCompact_univ_iff.mp hcomp)
  obtain ⟨C, hCsub, hCcnt, hinfC⟩ := hct.out _ _ hmem
  let A : Set OmegaOne := ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' C
  have hAcnt : A.Countable := hCcnt.preimage OnePoint.coe_injective
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hAcnt
  let K : Set (OnePoint OmegaOne) := ((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b
  have hKcl : IsClosed K :=
    ((OmegaOne.isCompact_Iic b).image OnePoint.continuous_coe).isClosed
  have hCK : C ⊆ K := by
    intro x hxC
    obtain ⟨a, rfl⟩ := hCsub hxC
    exact ⟨a, hb hxC, rfl⟩
  have hinfK : (OnePoint.infty : OnePoint OmegaOne) ∈ K := hKcl.closure_subset_iff.mpr hCK hinfC
  obtain ⟨a, _, ha⟩ := hinfK
  exact OnePoint.coe_ne_infty a ha

/-- Iterated hairy colimit of `ω₁ + 1` with Cantor-space hairs. -/
abbrev HairyOmegaOneCantor :=
  HairyColimit.Space (OnePoint OmegaOne) (ℕ → Bool) cantorZero

theorem hairyOmegaOneCantor_t5 : CompletelyNormalSpace HairyOmegaOneCantor := by
  have : CompletelyNormalSpace (OnePoint OmegaOne) := omegaOnePlusOne_t5
  exact HairyColimit.completelyNormalSpace cantorZero

theorem hairyOmegaOneCantor_meagre : IsMeagre (Set.univ : Set HairyOmegaOneCantor) :=
  HairyColimit.isMeagre not_isOpen_cantorZero

theorem hairyOmegaOneCantor_not_compact : ¬CompactSpace HairyOmegaOneCantor :=
  HairyColimit.not_compactSpace not_isOpen_cantorZero

theorem hairyOmegaOneCantor_not_ccc :
    ¬(∀ S : Set (Set HairyOmegaOneCantor), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  HairyColimit.not_ccc omegaOnePlusOne_not_countable

theorem hairyOmegaOneCantor_zd : ZeroDimensionalSpace HairyOmegaOneCantor := by
  have : ZeroDimensionalSpace (OnePoint OmegaOne) := omegaOnePlusOne_zd
  exact HairyColimit.zeroDimensionalSpace cantorZero

theorem hairyOmegaOneCantor_not_countablyTight : ¬CountablyTightSpace HairyOmegaOneCantor := by
  intro hct
  apply omegaOnePlusOne_not_countablyTight
  exact countablyTight_of_isEmbedding
    (HairyColimit.isClosedEmbedding_embedBase cantorZero).isEmbedding

theorem hairyOmegaOneCantor_card : #HairyOmegaOneCantor = 𝔠 := by
  have hcb : #(ℕ → Bool) = 𝔠 := by
    simp only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, lift_id,
      Cardinal.two_power_aleph0]
  have : Infinite (ℕ → Bool) := by
    rw [← Cardinal.aleph0_le_mk_iff, hcb]
    exact aleph0_le_continuum
  rw [HairyColimit.card_eq_right cantorZero (hcb.symm ▸ omegaOnePlusOne_card_le), hcb]

end TopologyByExample.HairyColimitSpaces
