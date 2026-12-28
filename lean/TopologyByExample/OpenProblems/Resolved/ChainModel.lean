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
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Principles.Meagre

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

open TransitiveModel FormulaMeta CardinalCharacteristics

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

/-- The set of points of the Cantor space is a uniform term. -/
private theorem term_cantorRealsIn : CaptureFormula.Term.{0} fun V _ _ ↦ cantorRealsIn V := by
  unfold cantorRealsIn
  uform_auto

theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ HypothesisIn M) :=
  HasSentence.of_uniform (by
    unfold HypothesisIn IsChainOn CoveredBy IsNowhereDenseTree InTreeBody
    uform_auto [term_cantorRealsIn])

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
