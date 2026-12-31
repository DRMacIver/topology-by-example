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
# Interleaving real forcing with the free set orders

Use the joint iterand at the limit stages and add free sets at odd stages other
than the successors of limits. Two kinds of real forcing fill the remaining
stages. The free or bounded set principle in the final model excludes Souslin
trees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel ProperIteration StageReflect FarRelationRows UniverseProfile ProperPreservation

variable {Ψ : CTM.{u} → Prop}

/-- The final model has the specified joint principle and free or bounded sets. It has
a strict power gap and the values of the invariants given by the real forcing stages. -/
theorem exists_free (step : HasStep.{u}) {M : CTM.{u}} (hM : IsGround M.carrier true)
    (hC : HasDefinableChoice M.carrier) {J : CSIterSpec M (aleph2In M.carrier)}
    (hJ : JointIterand M J Ψ) {e r : ZFSet.{u}} (he : e ∈ M.carrier) (hr : r ∈ M.carrier)
    (ha : Admissible M.carrier e r) (A B : CSIterSpec M (aleph2In M.carrier))
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) (hreal : Supplies A AddsReal)
    {s b d c n bc part : Bool}
    (values : ∀ F : CSIterSpec M (aleph2In M.carrier),
      Supplies F (fun N Q ↦ RowPreservingOn N.carrier Q e r) →
      let S := alternate (limitMix J A) (limitSuccMix B F)
      AllPic S → ∀ G (hG : IsGeneric (full S) G),
        InvariantValues (finalModel hG).carrier s b d c n bc part) :
    ∃ N : CTM.{u}, (withoutTree true s b d c n bc part).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧ Ψ N := by
  obtain ⟨F, hF, hf, hrow⟩ := exists_spec (M := M) step hC he hr ha
  let S := alternate (limitMix J A) (limitSuccMix B F)
  have hAll : AllPic S := allPic_alternate (hJ.supplies_isPicIn hA) (supplies_limitSuccMix hB hF)
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hM.ch hG hreal.cofinally_nonlimit
  have hp := hAll.not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl)
  have hv := (values F hrow hAll G hG).cell_withoutTree true hc (iff_of_true rfl hp)
  have hfb := freeOrBoundedIn hAll hM.ch hf.cofinally_not_limitSucc hG
  exact ⟨_, holds_withoutTree hv hfb.not_existsBinarySouslinTreeIn
    (fun hQ ↦ hp hQ.powerAleph1EqContinuumIn), hc, hfb,
    hJ.last S hAll (agreesAtLimits_alternate _) G hG⟩

/-- Starting with a joint iterand for `Ψ`, the free set orders under CH suffice
to obtain the all-large profile with `Ψ` and free or bounded sets. -/
theorem exists_mathias_cohen_free (step : HasStep.{u})
    (h : ∃ M : CTM.{u}, IsGround M.carrier true ∧ HasDefinableChoice M.carrier ∧
      ∃ J, JointIterand M J Ψ) :
    ∃ N : CTM.{u}, (withoutTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧ Ψ N := by
  obtain ⟨M, hM, hC, J, hJ⟩ := h
  obtain ⟨p, hp, hc⟩ := exists_tripleCode (V := M.carrier)
  refine exists_free step hM hC hJ (intervalRows_mem hp) (shrinking_mem hp)
    (.inr ⟨p, hp, hc, rfl, rfl⟩) (mathiasIterSpec M)
    (cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias) (supplies_cohen_isPicIn M _ _)
    (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _) (fun F _ hAll G hG ↦ ?_)
  have hb := hAll.not_bounding hM.ch hG supplies_mathias_addsDominating.cofinally_nonlimit
  have hs := hAll.not_splitting hM.ch hG supplies_mathias_addsUnsplit.cofinally_nonlimit
  have hcov := hAll.not_meagreCovering hM.ch hG (supplies_cohen_addsCohen M _ _).cofinally_limitSucc
  exact .of_allLarge hs hb hcov

end TopologyByExample.Forcing.FreeBranches
