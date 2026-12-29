/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Final
public import TopologyByExample.Forcing.FreeBranches.Formula
public import TopologyByExample.Forcing.FarRelationRows.Joint
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Free or bounded sets with large splitting, bounding and covering numbers

At the limit stages we use the given joint iterand. At the other even stages
we add Mathias reals, at successors of limits we add Cohen reals, and at the
remaining odd stages we add free sets. The free or bounded set principle in
the final model excludes Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel ProperIteration StageReflect FarRelationRows UniverseProfile

/-- Starting with a joint iterand for `Ψ`, the free set orders under CH suffice
to obtain the all-large profile with `Ψ` and free or bounded sets. -/
theorem exists_mathias_cohen_free {Ψ : CTM.{u} → Prop}
    (step : ∀ N : CTM.{u}, CHIn N.carrier → ∃ P : ForcingPoset N.carrier, P.one = ∅ ∧
      IsPicIn N.carrier P ∧ AddsFree N P)
    (h : ∃ M : CTM.{u}, IsGround M.carrier true ∧ HasDefinableChoice M.carrier ∧
      ∃ J, JointIterand M J Ψ) :
    ∃ N : CTM.{u}, (withoutTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧ Ψ N := by
  obtain ⟨M, hM, hC, J, hJ⟩ := h
  obtain ⟨F, hF, hf⟩ := exists_spec (M := M) step hC
  let A := mathiasIterSpec M
  let B := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let S := alternate (limitMix J A) (limitSuccMix B F)
  have hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mathias.mono fun _ _ he ↦ he ▸ isPicIn_mathias
  have hr : Supplies A AddsReal := supplies_mathias.mono fun _ _ he ↦ he ▸ addsReal_mathias _
  have hAll : AllPic S := allPic_alternate (hJ.supplies_isPicIn hA)
    (supplies_limitSuccMix (supplies_cohen_isPicIn M _ _) hF)
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hCH := hM.ch
  have hb := hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_nonlimit
  have hs := hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_nonlimit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_limitSucc
  have hc := hAll.continuumEqAleph2In hCH hG hr.cofinally_nonlimit
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  have hv := (InvariantValues.of_allLarge hs hb hcov).cell_withoutTree true hc (iff_of_true rfl hp)
  have hfb := freeOrBoundedIn hAll hCH hf.cofinally_not_limitSucc hG
  exact ⟨_, holds_withoutTree hv hfb.not_existsBinarySouslinTreeIn
    (fun hQ ↦ hp hQ.powerAleph1EqContinuumIn), hc, hfb,
    hJ.last S hAll (agreesAtLimits_alternate _) G hG⟩

end TopologyByExample.Forcing.FreeBranches
