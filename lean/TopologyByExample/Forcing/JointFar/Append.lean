/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.NamedPoset
public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.FarRelationRows.FreeForm
import TopologyByExample.Forcing.FarRelationRows.SmallCopy
import TopologyByExample.Forcing.FarRelationRows.TotallyProper
import TopologyByExample.Forcing.ProperIteration.AddTop
import TopologyByExample.Forcing.ProperIteration.TwoStep
import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep
import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Appending a step adding free sequences

A totally proper poset satisfying the isomorphism condition can be followed by
a second such poset which adds free sequences for a prescribed ground family.
Encode the family with the ground values of the first uncountable ordinal
and the set of reals. Each final extension contains an extension by the
first poset and has the desired free sequences.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel ProperIteration RowHitting NamedOrder CanjarIteration

/-- Append a second totally proper forcing with the isomorphism condition.
The two-step forcing can again be taken to have largest condition `∅`. -/
theorem append_poset {N : CTM.{u}} {P : ForcingPoset N.carrier} (h0 : P.one = ∅)
    (hp : IsPicIn N.carrier P) (ht : TotallyProper N.carrier P) (D : ForcedPosetData N P)
    (hD1 : ∀ G (hG : IsGeneric P G), IsPicIn (N.extend P hG).carrier (D.eval hG))
    (hD2 : ∀ G (hG : IsGeneric P G), TotallyProper (N.extend P hG).carrier (D.eval hG)) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q ∧
      ∀ H (hH : IsGeneric Q H), ∃ G, ∃ hG : IsGeneric P G, ∃ K, ∃ hK : IsGeneric (D.eval hG) K,
        (N.extend Q hH).carrier = ((N.extend P hG).extend _ hK).carrier := by
  have hpic : IsPicIn N.carrier (twoStepPoset N P D) := twoStep_isPicIn h0 hp hD1
  have he : ∅ ∉ (twoStepPoset N P D).P := fun h ↦ by
    obtain ⟨x, -, y, -, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset (show ∅ ∈ twoStepP N P D from h))
    exact pair_ne_empty _ _ h.symm
  refine ⟨addTop _ he, rfl, isPicIn_addTop hpic,
    totallyProper_addTop (twoStep_totallyProper ht hD2 hpic.proper), fun H hH ↦ ?_⟩
  obtain ⟨H', hH', he⟩ := exists_generic_of_addTop hH
  obtain ⟨hG, hK⟩ := twoStep_generic_split N P D hH'
  exact ⟨_, hG, _, hK, (congrArg CTM.carrier he).trans (extend_twoStep_eq hH' hG hK).symm⟩

/-- The formula for the second step. The variable `2` is a set of triples as in `HasFreeF`. -/
private def SecondF (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  PicF T (ρ 0) (ρ 1) ∧ TotF T (ρ 0) (ρ 1) ∧
    ∀ x ∈ T, x ∈ ρ 2 → ForcesFree T (ρ 0) (ρ 1) x

private theorem pure_secondF : PureFormula SecondF.{u} :=
  .and (pure_picF 0 1) (.and (pure_totF 0 1) (pure_all (.imp
    (PureDelta0.mem 0 3).toPureFormula (pure_forcesFree 1 2 0))))

/-- Add free sequences for all members of the ground family `F` after forcing by `P`. -/
theorem append_free {N : CTM.{u}} {P : ForcingPoset N.carrier} (h0 : P.one = ∅)
    (hp : IsPicIn N.carrier P) (ht : TotallyProper N.carrier P)
    {F : ZFSet.{u}} (hF : F ∈ N.carrier)
    (h : ∀ G (hG : IsGeneric P G), ∃ Q : ForcingPoset (N.extend _ hG).carrier,
      Q.one = ∅ ∧ IsPicIn (N.extend _ hG).carrier Q ∧ TotallyProper (N.extend _ hG).carrier Q ∧
        ∀ R ∈ F, ∀ H (hH : IsGeneric Q H),
          HasFreeSequenceOver N.carrier ((N.extend _ hG).extend Q hH).carrier R) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q ∧
      ∀ H (hH : IsGeneric Q H),
        (∃ G, ∃ hG : IsGeneric P G, (N.extend _ hG).carrier ⊆ (N.extend _ hH).carrier) ∧
          ∀ R ∈ F, HasFreeSequenceOver N.carrier (N.extend _ hH).carrier R := by
  let o := ZFSet.pair (aleph1In N.carrier) (realsIn N.carrier)
  have ho : o ∈ N.carrier := pair_mem aleph1In_mem realsIn_mem
  let X := ZFSet.prod {o} F
  have hX : X ∈ N.carrier := prod_mem (singleton_mem ho) hF
  obtain ⟨D, -, -, hD⟩ := exists_forcedPoset pure_secondF.{u} P (c := fun _ ↦ check P.one X)
    (fun _ ↦ check_mem P.one_mem hX) (fun _ ↦ isName_check P.one_mem_P _) fun G hG ↦ by
      obtain ⟨Q, hQo, hQ1, hQ2, hQ3⟩ := h G hG
      refine ⟨Q, hQo, (picF_iff Q).mpr hQ1, (totF_iff Q).mpr hQ2, fun x hx hxX ↦ ?_⟩
      change x ∈ val G (check P.one X) at hxX
      rw [val_check hG.one_mem] at hxX
      obtain ⟨o', ho', R, hR, rfl⟩ := ZFSet.mem_prod.mp hxX
      obtain rfl := ZFSet.mem_singleton.mp ho'
      exact (forcesFree_iff hQo (subset_genericExtension _ hG.one_mem) (trans hF hR)).mpr
        (hQ3 R hR)
  have hD1 (G) (hG : IsGeneric P G) : IsPicIn (N.extend P hG).carrier (D.eval hG) :=
    (picF_iff _).mp (hD G hG).2.1
  have hD2 (G) (hG : IsGeneric P G) : TotallyProper (N.extend P hG).carrier (D.eval hG) :=
    (totF_iff _).mp (hD G hG).2.2.1
  obtain ⟨Q, hoq, hpq, htq, hq⟩ := append_poset h0 hp ht D hD1 hD2
  refine ⟨Q, hoq, hpq, htq, fun H hH ↦ ?_⟩
  obtain ⟨G, hG, K, hK, he⟩ := hq H hH
  rw [he]
  refine ⟨⟨_, hG, subset_genericExtension _ hK.one_mem⟩, fun R hR ↦ ?_⟩
  have hsub : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hxX : ZFSet.pair o R ∈ X := ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hR⟩
  have hx := hsub (pair_mem ho (trans hF hR))
  have hf := (hD _ hG).2.2.2 _ hx (by
    change _ ∈ val _ (check P.one X)
    rwa [val_check hG.one_mem])
  exact (forcesFree_iff (hD _ hG).1 hsub (trans hF hR)).mp hf _ hK

end TopologyByExample.Forcing.FarRelationRows.Joint
