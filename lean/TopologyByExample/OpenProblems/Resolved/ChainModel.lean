/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Principles.CantorTrees
public import TopologyByExample.Forcing.Principles.SparseAgreement
public import TopologyByExample.Forcing.Sentences.Cardinals
public import TopologyByExample.OpenProblems.Resolved.ChainSpace
import TopologyByExample.OpenProblems.Resolved.ChainGeneric
import TopologyByExample.OpenProblems.Resolved.CohenCovering

/-!
# A long increasing sequence modulo finite sets and a large covering number

A finite support poset adds a sequence of length `ω_ω` of subsets of `ω` that increases strictly
modulo finite sets, and it satisfies the countable chain condition. Then `ℵ_{ω+1}` Cohen reals are
added. In the resulting model the sequence still increases strictly modulo finite sets, and the
real line is not the union of `ℵ_ω` meagre sets. This certifies the consistency of the hypothesis
`TopologyByExample.OpenProblems.Resolved.LongChain.Hypothesis`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Cardinal

namespace TopologyByExample.Forcing.LongChain

open TransitiveModel PureDelta0 CichonSyntax SparseAgreementIn CardinalCharacteristics

/-- The hypothesis in a model. -/
def HypothesisIn (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  (∃ X ∈ M, IsChainOn (alephOmegaIn M) X) ∧ ¬CoveredBy M (alephOmegaIn M)

/-! ### The model -/

theorem exists_model : ∃ M : CTM.{0}, HypothesisIn M.carrier := by
  obtain ⟨M, -⟩ := exists_ctm_ch_constructible.{0}
  let κ := alephOmegaIn M.carrier
  have hκ : κ ∈ M.carrier := alephOmegaIn_mem
  let P := poset hκ isOrdinal_alephOmegaIn
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hN : alephOmegaIn N.carrier = κ := ccc_alephOmegaIn_eq M P hasCCC hG
  obtain ⟨X, hX, hchain⟩ := exists_isChainOn M hG
  have hκN : κ ∈ N.carrier := subset_genericExtension P hG.one_mem hκ
  let μ := cardSuccIn N.carrier κ
  have hμ : μ ∈ N.carrier := cardSuccIn_mem hκN
  let Q := cohenPoset N.carrier μ hμ
  obtain ⟨H, hH, -⟩ := exists_generic N Q Q.one_mem_P
  have hE : alephOmegaIn (N.extend Q hH).carrier = κ :=
    (ccc_alephOmegaIn_eq N Q (cohenPoset_hasCCC hμ) hH).trans hN
  refine ⟨N.extend Q hH, ⟨X, subset_genericExtension Q hH.one_mem hX, hE ▸ hchain⟩, ?_⟩
  rw [hE]
  exact cohenPoset_not_coveredBy N hμ hκN (hN ▸ isCardinalIn_alephOmegaIn)
    (hN ▸ alephNatIn_subset_alephOmegaIn 0) (not_hasInjectionIn_cardSuccIn hκN) hH

/-! ### The sentence -/

private abbrev Z := ZFSet.{0}

private def Inner (M : Set Z) (w κ : Z) : Prop :=
  ∃ b ∈ M, b = zfNat 2 ∧ ∃ C ∈ M, (∀ f ∈ M, f ∈ C ↔ ZFSet.IsFunc w b f) ∧
    ∃ S ∈ M, (∀ s ∈ M, s ∈ S ↔ ∃ n ∈ w, ZFSet.IsFunc n b s) ∧
      (∃ X ∈ M, ∀ α ∈ κ, ∀ β ∈ α, (∃ n ∈ w, ∀ m ∈ w, m ∉ n → ZFSet.pair β m ∈ X →
        ZFSet.pair α m ∈ X) ∧ ∀ n ∈ w, ∃ m ∈ w, m ∉ n ∧ ZFSet.pair α m ∈ X ∧ ZFSet.pair β m ∉ X) ∧
      ¬Covering M w κ C S

private theorem inner_def : PureFormula fun M ρ ↦ Inner M (ρ 1) (ρ 0) := by
  have hX : PureFormula fun (M : Set Z) ρ ↦ ∃ X ∈ M, ∀ α ∈ ρ 3, ∀ β ∈ α,
      (∃ n ∈ ρ 4, ∀ m ∈ ρ 4, m ∉ n → ZFSet.pair β m ∈ X → ZFSet.pair α m ∈ X) ∧
        ∀ n ∈ ρ 4, ∃ m ∈ ρ 4, m ∉ n ∧ ZFSet.pair α m ∈ X ∧ ZFSet.pair β m ∉ X :=
    PureFormula.ex (ball 4 (ball 0 ((bex 7 (ball 8 ((mem 0 1).not.imp
      ((pair_mem 2 0 4).imp (pair_mem 3 0 4))))).and (ball 7 (bex 8 ((mem 0 1).not.and
        ((pair_mem 3 0 4).and (pair_mem 2 0 4).not))))))).toPureFormula
  have hS := (PureFormula.all ((mem 0 1).iff (bex 5 (isFunc 0 4 1))).toPureFormula).and
    (hX.and (show PureFormula _ from covering_def).not)
  have hC := (PureFormula.all ((mem 0 1).iff (isFunc 4 2 0)).toPureFormula).and (PureFormula.ex hS)
  exact PureFormula.ex ((isNat 2 0).toPureFormula.and (PureFormula.ex hC))

private theorem inner_iff (M : Set Z) [TransitiveModel M] :
    Inner M ZFSet.omega (alephOmegaIn M) ↔ HypothesisIn M := by
  have hw : ZFSet.omega ∈ M := omega_mem
  constructor
  · rintro ⟨_, _, rfl, C, hc, ec, S, hs, es, h⟩
    have eC : C = cantorRealsIn M := by
      ext x
      rw [mem_cantorRealsIn]
      exact ⟨fun hx ↦ ⟨trans hc hx, (ec _ (trans hc hx)).mp hx⟩,
        fun ⟨hx, hf⟩ ↦ (ec _ hx).mpr hf⟩
    have eS : S = rndBinSeqs := by
      ext x
      exact ⟨fun hx ↦ mem_finSeqs.mpr ((es _ (trans hs hx)).mp hx),
        fun hx ↦ (es _ (trans rndBinSeqs_mem hx)).mpr (mem_finSeqs.mp hx)⟩
    rw [eC, eS] at h
    exact h
  · intro h
    exact ⟨_, trans hw (zfNat_mem_omega 2), rfl, _, cantorRealsIn_mem,
      fun _ hx ↦ by rw [mem_cantorRealsIn, and_iff_right hx],
      _, rndBinSeqs_mem, fun _ _ ↦ mem_finSeqs, h⟩

theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ HypothesisIn M) := by
  obtain ⟨φ, hφ⟩ := inner_def.exists_formula
  let ψ : ZFFormula := .ex (.and (.isOmega 0) (.ex (.and (.isAlephOmegaF 1 0) φ)))
  refine ⟨_, isSentence_closeAll ψ, fun M _ ↦ ?_⟩
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega ∈ M := omega_mem
  refine realize_closeAll (nonempty (M := M)) ψ.freeBound ψ (HypothesisIn M) (fun ρ hρ ↦ ?_)
    (fun _ ↦ ∅) (fun _ ↦ empty_mem M)
  have hcons {ρ : ℕ → Z} (hρ : ∀ i, ρ i ∈ M) {x : Z} (hx : x ∈ M) (i : ℕ) : envCons x ρ i ∈ M := by
    cases i
    · exact hx
    · exact hρ _
  constructor
  · rintro ⟨w, hwM, hΩ, a, haM, ha, h⟩
    rw [realize_isOmega_iff hT hwM] at hΩ
    simp only [envCons_zero] at hΩ
    subst hΩ
    rw [realize_isAlephOmegaF rfl haM] at ha
    simp only [envCons_zero] at ha
    subst ha
    exact (inner_iff M).mp ((hφ M trans _ (hcons (hcons hρ hwM) haM)).mp h)
  · intro h
    exact ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, alephOmegaIn M, alephOmegaIn_mem,
      (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl,
      (hφ M trans _ (hcons (hcons hρ hW) alephOmegaIn_mem)).mpr ((inner_iff M).mpr h)⟩

/-! ### The meaning of the sentence -/

private abbrev C := ℕ → Bool

private local instance : PolishSpace C := {}

private theorem coveredBy_iff {δ : Z} (hδ : ℵ₀ ≤ δ.card) :
    CoveredBy (Set.univ : Set Z) δ ↔ meagreCoveringNumber ≤ δ.card := by
  have e : meagreCoveringNumberOf C = meagreCoveringNumber :=
    meagreCoveringNumberOf_eq_baire _ noIsolated
  have h : CoveredBy (Set.univ : Set Z) δ ↔
      ∃ G : Set (Set C), #G ≤ δ.card ∧ (∀ B ∈ G, IsMeagre B) ∧ (Set.univ : Set C) ⊆ ⋃₀ G := by
    rw [← small_trees_iff hδ]
    unfold CoveredBy
    simp only [Set.mem_univ, true_and, hasInjectionIn_univ_iff, CantorTree.cantor.all_iff,
      forall_const]
  rw [h]
  constructor
  · rintro ⟨G, hg, hm, hcov⟩
    rw [← e]
    have hle : meagreCoveringNumberOf C ≤ #G :=
      csInf_le' ⟨G, hm, Set.univ_subset_iff.mp hcov, rfl⟩
    exact hle.trans hg
  · intro he
    have hne : {κ | ∃ G : Set (Set C), (∀ B ∈ G, IsMeagre B) ∧ ⋃₀ G = Set.univ ∧
        #G = κ}.Nonempty := by
      refine ⟨_, Set.range (fun x : C ↦ ({x} : Set C)), ?_, by ext; simp, rfl⟩
      rintro _ ⟨x, rfl⟩
      exact isMeagre_of_mk_lt_meagreUniformityNumber_polish noIsolated
        (mk_le_aleph0.trans_lt (aleph0_lt_aleph_one.trans_le aleph_one_le_meagreUniformityNumber))
    obtain ⟨G, hm, hcov, hg⟩ := csInf_mem hne
    exact ⟨G, (hg.trans e).le.trans he, hm, hcov.ge⟩

private theorem chain_iff {o : Ordinal.{0}} : (∃ X, IsChainOn o.toZFSet X) ↔
    ∃ A : Ordinal.{0} → Set ℕ, ∀ β α, β < α → α < o → (A β \ A α).Finite ∧
      (A α \ A β).Infinite := by
  constructor
  · rintro ⟨X, hX⟩
    refine ⟨fun a ↦ {m | ZFSet.pair a.toZFSet (zfNat m) ∈ X}, fun β α hβ hα ↦ ?_⟩
    have h := hX _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hα) _
      (Ordinal.toZFSet_mem_toZFSet_iff.mpr hβ)
    simp only [exists_mem_omega, forall_mem_omega, zfNat_mem_iff, not_lt] at h
    obtain ⟨⟨n, hn⟩, h⟩ := h
    refine ⟨(Set.finite_lt_nat n).subset fun m hm ↦ not_le.mp fun hnm ↦ hm.2 (hn m hnm hm.1),
      Set.infinite_of_not_bddAbove fun ⟨n, hn⟩ ↦ ?_⟩
    obtain ⟨m, hm, h₁, h₂⟩ := h (n + 1)
    exact absurd (hn ⟨h₁, h₂⟩) (by omega)
  · rintro ⟨A, hA⟩
    let X : Z := ZFSet.sep (fun z ↦ ∃ (a : Ordinal.{0}) (m : ℕ), m ∈ A a ∧
      z = ZFSet.pair a.toZFSet (zfNat m)) (ZFSet.prod o.toZFSet ZFSet.omega)
    have hX {a : Ordinal.{0}} (ha : a < o) {m : ℕ} :
        ZFSet.pair a.toZFSet (zfNat m) ∈ X ↔ m ∈ A a := by
      simp only [X, ZFSet.mem_sep, ZFSet.pair_mem_prod, zfNat_mem_omega, and_true,
        Ordinal.toZFSet_mem_toZFSet_iff, ha, true_and, ZFSet.pair_inj]
      constructor
      · rintro ⟨b, n, hn, h₁, h₂⟩
        rwa [Ordinal.toZFSet_injective h₁, zfNat_injective h₂]
      · exact fun h ↦ ⟨a, m, h, rfl, rfl⟩
    refine ⟨X, fun α hα β hβ ↦ ?_⟩
    obtain ⟨a, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
    obtain ⟨b, hb, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hβ
    obtain ⟨h₁, h₂⟩ := hA b a hb ha
    simp only [exists_mem_omega, forall_mem_omega, zfNat_mem_iff, not_lt, hX ha,
      hX (hb.trans ha)]
    constructor
    · obtain ⟨n, hn⟩ := h₁.bddAbove
      refine ⟨n + 1, fun m hm h ↦ by_contra fun h' ↦ ?_⟩
      exact absurd (hn ⟨h, h'⟩) (by omega)
    · intro n
      obtain ⟨m, hm, hnm⟩ := h₂.exists_gt n
      exact ⟨m, hnm.le, hm.1, hm.2⟩

theorem hypothesisIn_univ_iff : HypothesisIn (Set.univ : Set Z) ↔
    OpenProblems.Resolved.LongChain.Hypothesis := by
  have hδ : ℵ₀ ≤ (alephOmegaIn (Set.univ : Set Z)).card := by
    rw [card_alephOmegaIn_univ]
    exact aleph0_le_aleph _
  rw [HypothesisIn, coveredBy_iff hδ, card_alephOmegaIn_univ, not_le, alephOmegaIn_univ]
  simp only [Set.mem_univ, true_and]
  rw [chain_iff]
  exact Iff.rfl

/-- It is consistent that there is a sequence of length `ω_ω` of sets of natural numbers that
increases strictly modulo finite sets and that the real line is not the union of `ℵ_ω` meagre
sets. -/
public noncomputable def hypothesisConsistentWithZFC :
    ConsistentWithZFC OpenProblems.Resolved.LongChain.Hypothesis where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans hypothesisIn_univ_iff
  model := let ⟨M, h⟩ := exists_model
    ⟨M, (exists_sentence.choose_spec.2 M.carrier).mpr h⟩

end TopologyByExample.Forcing.LongChain
