/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanRows.Pattern
import TopologyByExample.Wip.BooleanRows.PowerBase
import TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.MixedIteration.Model
import TopologyByExample.Forcing.NoNewReals.Main

/-!
# The five assignments outside the regular cells

A power change or destruction of trees witnesses strictness in the two CH
examples. The other three examples use finite-support iterations over GCH
and change CH. We retain the cardinal bounds of the Martin iteration, which
allow a further random extension.

The finite-support constructions also adapt proofs by Gemini (Google's AI model)
in `Forcing.Examples.MartinAxiom` and `Forcing.Examples.SigmaCentredModel7a`.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.NoNewReals.Main` and `Forcing.MixedIteration.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- CH with a tree via the common first forcing step. -/
theorem uniform_ch_tree : UniformlyPresented.{u} (continuumHypothesis false) := by
  refine ByForcing.mono byForcing_powerBase ?_
  rintro N ⟨hCH, hD, -⟩
  exact holds_continuumHypothesis hCH false
    (iff_of_false Bool.false_ne_true
      (not_not_intro (diamondIn_implies_existsBinarySouslinTreeIn hD)))

open NoNewReals ProperIteration TreePoset in
/-- CH without a tree via Jensen's iteration over a diamond ground. -/
theorem uniform_ch_noTree : UniformlyPresented.{u} (continuumHypothesis true) := by
  obtain ⟨M, -, hg, -, hD⟩ := exists_ctm_constructible.{u}
  have hT := diamondIn_implies_existsBinarySouslinTreeIn hD
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  refine ByForcing.of_change M (csIterPoset M (iterSpec M hκ ho) (ZFSet.mem_insert _ _))
    (fun h ↦ h.souslinHypothesis.mp rfl hT) ?_
  intro G hG
  obtain ⟨-, hc, hs⟩ := iterSpec_spec (gchIn_implies_chIn hg) hκ ho hG
  exact holds_continuumHypothesis hc true (iff_of_true rfl hs)

/-- Martin's axiom for `ℵ₁` dense sets, with the cardinal bounds needed for the next step. -/
theorem byForcing_martin : ByForcing fun N : CTM.{u} ↦
    MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
    HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨b, hb, hbf, hhit⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hg
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  refine ByForcing.of_change M P
    (fun h ↦ chIn_implies_not_martinAxiomAleph1In (gchIn_implies_chIn hg) h.1) ?_
  intro G hG
  have hm := fsIter_satisfies_MA_aleph1 M hb hbf hhit hG
  have hn : ¬ CHIn (M.extend P hG).carrier := fun h ↦ chIn_implies_not_martinAxiomAleph1In h hm
  obtain ⟨hc, hp, -⟩ :=
    ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2 hg hG
  exact ⟨hm, ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem hn, hc⟩, hp⟩

/-- Martin's axiom determines the whole profile. -/
theorem uniform_martin : UniformlyPresented.{u} martinAxiom :=
  ByForcing.mono byForcing_martin fun _ h ↦ holds_martinAxiom h.1

/-- The shared final calculation for the two σ-centred iterations. -/
private theorem tower_of_sigmaCentred {sh : Bool} {M : CTM.{u}}
    {P : ForcingPoset M.carrier} (hg : GCHIn M.carrier) (hccc : HasCCC M.carrier P)
    (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hsc : b3MAaleph1SigmaCentred (M.extend P hG).carrier)
    (hm : ¬ MartinAxiomAleph1In (M.extend P hG).carrier)
    (ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) :
    (largeTowerNumber sh).Holds (M.extend P hG).carrier := by
  have hn : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have hc : ContinuumEqAleph2In (M.extend P hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hn,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hP hg hG).1⟩
  have hMA := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc
  have hTC := pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
    (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA)
  exact holds_largeTowerNumber
    (fun h ↦ not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hn h hTC)
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hn) hm sh ht

/-- The iteration of σ-centred posets preserves the ground tree. -/
theorem uniform_tower_tree : UniformlyPresented.{u} (largeTowerNumber false) := by
  obtain ⟨M, -, hg, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨b, hb, hbf, hsc, hhit⟩ := b3_exists_sigmaCentred_book (M := M.carrier) hg
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  refine ByForcing.of_change M P
    (fun h ↦ Bool.false_ne_true (h.ch.mpr (gchIn_implies_chIn hg))) ?_
  intro G hG
  have hST : ExistsBinarySouslinTreeIn (M.extend P hG).carrier :=
    ⟨T, subset_genericExtension P hG.one_mem hT,
      fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
        (fun β hβ hgood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff M hb hbf
          (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hgood.1).mp
          (hsc β hβ hgood) Gβ hGβ)
        (ZFSet.mem_insert _ _) hG hT hTS⟩
  exact tower_of_sigmaCentred hg hccc hasInjectionIn_fsDomain_aleph2 hG
    (b3_fsIter_satisfies_MA_aleph1_sigmaCentred M hb hbf hhit hG)
    (fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hST)
    (iff_of_false Bool.false_ne_true (not_not_intro hST))

/-- Posets preserving a filling family give the σ-centred axiom without a tree
while excluding the full axiom. -/
theorem uniform_tower_noTree : UniformlyPresented.{u} (largeTowerNumber true) := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hg
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn hCH
  have hfi := isFunction_of_isFunc hff
  obtain ⟨book, hb, hbf, hbs, hhit⟩ :=
    FilteredBook.exists_book hg (Filling.definable_stageFills hf)
  have hs := Filling.fillsRel_fsIter hb hbf hfi hfill hbs
  let P := FilteredBook.final M hb hbf
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  refine ByForcing.of_change M P (fun h ↦ Bool.false_ne_true (h.ch.mpr hCH)) ?_
  intro G hG
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Filling.Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ Filling.fills_of_fillsRel M P aleph1In_mem hf (hs _ (ZFSet.mem_insert _ _)) hG
  have hMA (Q : ForcingPoset N.carrier) (hQ : HasInjectionIn N.carrier Q.P (aleph1In N.carrier))
      (hQf : Filling.FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le) {𝒟 : ZFSet.{u}}
      (h𝒟 : 𝒟 ∈ N.carrier) (h𝒟i : HasInjectionIn N.carrier 𝒟 (aleph1In N.carrier))
      (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) := Filling.exists_filter hb hbf hf hfi hs hhit hG Q
        (h1 ▸ hQ) (h1 ▸ hQf) h𝒟 (h1 ▸ h𝒟i) h𝒟d
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦
    hMA Q hQ (Filling.fillsRel_of_isSigmaCentredIn hNf hQs) h𝒟 h𝒟i h𝒟d
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier := by
    rintro ⟨T, hTN, hT⟩
    obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (b3SouslinTreePoset T hTN hT)
      (souslinTree_empty_and_inj hTN hT).2 (Filling.fillsRel_souslinTree N hfN hNf hTN hT)
      h𝒟 h𝒟i h𝒟d
    exact hno H hH hHT hHd hHm
  exact tower_of_sigmaCentred hg hccc hasInjectionIn_fsDomain_aleph2 hG hsc
    (Filling.not_martinAxiomAleph1In hfN hfi hNf (h1 ▸ hrec)) (iff_of_true rfl hST)

end TopologyByExample.Forcing.UniverseProfile.Pattern
