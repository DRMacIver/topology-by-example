/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Pattern
import TopologyByExample.Forcing.UniverseSpectrum.Rows.PowerBase
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.UniverseSpectrum.Signed.FillingBook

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
  refine CTM.Builds.mono builds_powerBase ?_
  rintro N ⟨hCH, hD, -⟩
  exact holds_continuumHypothesis hCH false
    (iff_of_false Bool.false_ne_true
      (not_not_intro (diamondIn_implies_existsBinarySouslinTreeIn hD)))

open NoNewReals ProperIteration TreePoset in
/-- CH without a tree via Jensen's iteration over a ground with a tree. -/
theorem uniform_ch_noTree : UniformlyPresented.{u} (continuumHypothesis true) := by
  apply CTM.Builds.single
  rintro M ⟨hg, hT⟩
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  refine CTM.Next.of_change M (csIterPoset M (iterSpec M hκ ho) (ZFSet.mem_insert _ _))
    (fun h ↦ h.souslinHypothesis.mp rfl hT) ?_
  intro G hG
  obtain ⟨-, hc, hs⟩ := iterSpec_spec (gchIn_implies_chIn hg) hκ ho hG
  exact holds_continuumHypothesis hc true (iff_of_true rfl hs)

/-- Martin's axiom for `ℵ₁` dense sets, with the cardinal bounds needed for the next step. -/
theorem builds_martin : CTM.Builds CommonGround fun N : CTM.{u} ↦
    MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
    HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) := by
  apply CTM.Builds.single
  rintro M ⟨hg, -⟩
  obtain ⟨b, hb, hbf, hhit⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hg
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  refine CTM.Next.of_change M P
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
  CTM.Builds.mono builds_martin fun _ h ↦ holds_martinAxiom h.1

/-- The iteration of σ-centred posets preserves the ground tree. -/
theorem uniform_tower_tree : UniformlyPresented.{u} (largeTowerNumber false) := by
  apply CTM.Builds.single
  rintro M ⟨hg, T, hT, hTS⟩
  obtain ⟨P, -, hP⟩ := exists_forces_sigmaCentred M hg
  refine CTM.Next.of_change M P
    (fun h ↦ Bool.false_ne_true (h.ch.mpr (gchIn_implies_chIn hg))) fun G hG ↦ ?_
  obtain ⟨hTr, -, -, hMA, hn, ht, -⟩ := hP G hG
  have hST : ExistsBinarySouslinTreeIn (M.extend P hG).carrier :=
    ⟨T, subset_genericExtension P hG.one_mem hT, hTr T hT hTS⟩
  exact holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hn)
    (fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hST) false
    (iff_of_false Bool.false_ne_true (not_not_intro hST))

/-- Posets preserving a filling family give the σ-centred axiom without a tree
while excluding the full axiom. -/
theorem uniform_tower_noTree : UniformlyPresented.{u} (largeTowerNumber true) :=
  (CTM.Builds.single fun M hg ↦ Signed.next_filling M hg.1).mono fun _ h ↦ h.profile

end TopologyByExample.Forcing.UniverseProfile.Pattern
