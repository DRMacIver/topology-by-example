/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Bounded
public import TopologyByExample.Forcing.Unpredictable.FilterMiller
public import TopologyByExample.Forcing.Unpredictable.Promise
public import TopologyByExample.Forcing.Unpredictable.Mathias
import all TopologyByExample.Forcing.Unpredictable.Swap
import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.ProperIteration.Iterands
import all TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# The unpredictability principle for iterations with three iterands

Use one iterand at the limit stages, a second one at the other even stages, and the poset destroying
Souslin trees at the odd stages. The involutions are needed only at the limit stages, so only for
the first iterand. This gives the unpredictability principle in the models of Souslin's hypothesis
which combine Mathias forcing or the forcing with big families with Cohen forcing, or the forcing
with promises with wide trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile
  LaverHitting.Successor

/-! ### Involutions of the generic filters -/

/-- An involution of a poset gives an involution of the generic filters. -/
theorem HasInvolution.hasSwap {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c e : ZFSet.{u}} (hc : c ∈ N.carrier)
    (h : HasInvolution T c e N Q) : HasSwap T c e N Q := by
  obtain ⟨f, hf, hTf, hfl, he, hi⟩ := h
  have hm {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
      moved T c N Q H = {p | p ∈ Q.P ∧ f p ∈ H} := by
    ext p
    refine and_congr_right fun hp ↦ ⟨fun ⟨q, hq, hpq⟩ ↦ ?_, fun h ↦ ?_⟩
    · exact (hTf p hp q (hH.subset hq)).mp hpq ▸ hq
    · exact ⟨f p, h, (hTf p hp _ (hf p hp).1).mpr rfl⟩
  have hg {H : Set ZFSet.{u}} (hH : IsGeneric Q H) : IsGeneric Q (moved T c N Q H) :=
    hm hH ▸ generic_image hT hc hf hTf hfl hH
  refine ⟨he, fun H hH ↦ ⟨hg hH, fun p hp ↦ ?_, fun h1 h2 ↦ ?_⟩⟩
  · rw [hm (hg hH), hm hH] at hp
    exact (hf p hp.1).2 ▸ hp.2.2
  · rw [hm hH] at h2
    exact hi (hH.toIsFilter.compat h1 h2.2)

/-! ### Invariance -/

section Mix

variable {M : CTM.{u}} {A B C : CSIterSpec M (aleph2In M.carrier)}

/-- The values of an iterand at a stage at which it agrees with a determined one. -/
private theorem exists_values {S X : CSIterSpec M (aleph2In M.carrier)} (h : IsDetermined X)
    {c : ZFSet.{u}} (hc : c ∈ aleph2In M.carrier) (h1 : S.stageQP c = X.stageQP c)
    (h2 : S.stageQle c = X.stageQle c) (h3 : S.stageQone c = X.stageQone c) :
    ∃ a b : Set ZFSet.{u} → ZFSet.{u}, ∀ K (hK : IsGeneric (stage S hc) K),
      ((csIterStageQ M S hc).eval hK).P = a (M.extend _ hK).carrier ∧
        ((csIterStageQ M S hc).eval hK).le = b (M.extend _ hK).carrier := by
  obtain ⟨a, b, h⟩ := h
  refine ⟨a, b, fun K hK ↦ h c hc _ rfl _ ?_ ?_ ?_ _ hK⟩
  · exact (csIterStageQ_QP _ hc).trans (by rw [h1]; rfl)
  · exact (csIterStageQ_Qle _ hc).trans (by rw [h2]; rfl)
  · exact (csIterStageQ_Qone _ hc).trans (by rw [h3]; rfl)

/-- An iteration with three determined iterands is invariant. -/
theorem invariant_limitMix (hA : IsDetermined A) (hB : IsDetermined B) (hC : IsDetermined C)
    (x : ZFSet.{u}) : Invariant (alternate (limitMix A B) C) x := by
  intro c hc _ K K' hK hK' h
  have hN : (M.extend _ hK).carrier = (M.extend _ hK').carrier := h
  have key : ∃ a b : Set ZFSet.{u} → ZFSet.{u},
      ∀ K (hK : IsGeneric (stage (alternate (limitMix A B) C) hc) K),
        ((csIterStageQ M _ hc).eval hK).P = a (M.extend _ hK).carrier ∧
          ((csIterStageQ M _ hc).eval hK).le = b (M.extend _ hK).carrier := by
    by_cases he : c ∈ evens (aleph2In M.carrier)
    · by_cases hs : c ∈ limits (aleph2In M.carrier)
      · refine exists_values hA hc ?_ ?_ ?_ <;>
          simp only [alternate, limitMix, mix, ite_eq_left hs, ite_eq_left he]
      · refine exists_values hB hc ?_ ?_ ?_ <;>
          simp only [alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]
    · refine exists_values hC hc ?_ ?_ ?_ <;>
        simp only [alternate, mix, ite_eq_right he]
  obtain ⟨a, b, key⟩ := key
  obtain ⟨h1, h2⟩ := key K hK
  obtain ⟨h3, h4⟩ := key K' hK'
  exact ⟨h1.trans ((congrArg a hN).trans h3.symm), h2.trans ((congrArg b hN).trans h4.symm)⟩

end Mix

/-! ### The models -/

private theorem isDetermined_cohenSpec (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) : IsDetermined (cohenSpec M hκ ho) :=
  isDetermined_spec _ _ _

/-- **The unpredictability principle in the models which combine Mathias and Cohen forcing**,
without Souslin trees, with `𝔰, 𝔟, cov(ℳ) > ℵ₁`, and with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_mathias_cohen_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  refine exists_unpredictable_of_hasSwap (exists_mathias_cohen_noTree power)
    (fun M ↦ supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
      (supplies_cohen_isPicIn M _ _))
    (fun M ↦ supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
      (supplies_cohen_addsReal M _ _))
    (fun M ↦ invariant_limitMix (isDetermined_of_eq mathiasPoset supplies_mathias)
      (isDetermined_cohenSpec M _ _) (isDetermined_treePoset _ _) ∅) fun M ↦ ?_
  have hc (N : CTM.{u}) :
      ZFSet.pair (finSeqs ZFSet.omega) ZFSet.omega ∈ N.carrier ∧ zeroCode ∈ N.carrier :=
    have := N.model
    ⟨pair_mem (finSeqs_mem_of_mem omega_mem) omega_mem, zeroCode_mem⟩
  exact ⟨IsMoved, _, zeroCode, isMoved_def, (hc M).1, (hc M).2, Supplies.atLimits_limitMix
    (supplies_mathias.mono fun N _ h ↦ h ▸ (hasInvolution_mathias N).hasSwap isMoved_def (hc N).1)⟩

/-- **The unpredictability principle in the models which combine the forcing with big families and
Cohen forcing**, without Souslin trees, with `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`, and with either value of
`2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_bigFamilies_cohen_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨T, c, e, hT, hc, hi⟩ := exists_hasSwap_fmPoset.{u}
  refine exists_unpredictable_of_hasSwap (exists_bigFamilies_cohen_noTree power)
    (fun M ↦ supplies_limitMix FilterMiller.supplies_isPicIn (supplies_cohen_isPicIn M _ _))
    (fun M ↦ supplies_limitMix (FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
      (supplies_cohen_addsReal M _ _))
    (fun M ↦ invariant_limitMix
      (isDetermined_of_eq FilterMiller.fmPoset FilterMiller.supplies_fmPoset)
      (isDetermined_cohenSpec M _ _) (isDetermined_treePoset _ _) ∅) fun M ↦ ?_
  exact ⟨T, c, e, hT, (hc _ M.model).1, (hc _ M.model).2, Supplies.atLimits_limitMix
    (FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ hi N)⟩

open PartitionPromise PartitionForcing.Different in
/-- **The unpredictability principle in the models which combine the forcing with promises and wide
trees**, without Souslin trees, with `𝔡 = ℵ₁ < non(ℳ)` and without partitions into closed sets, and
with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_promise_wide_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨T, c, e, hT, hc, hi⟩ := exists_hasSwap_promise.{u}
  refine exists_unpredictable_of_hasSwap
    (A := fun M ↦ limitMix (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
      (wideSpec M aleph2In_mem isOrdinal_aleph2In)) (exists_noPartition_uniformity_noTree power)
    (fun M ↦ supplies_limitMix (supplies_promise_isPicIn M _ _) (supplies_wide_isPicIn M _ _))
    (fun M ↦ supplies_limitMix (supplies_promise_addsReal M _ _)
      ((supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre))
    (fun M ↦ invariant_limitMix (isDetermined_of_eq promisePoset (supplies_promise M _ _))
      (isDetermined_niceSpec _ _ _) (isDetermined_treePoset _ _) ∅) fun M ↦ ?_
  exact ⟨T, c, e, hT, (hc _ M.model).1, (hc _ M.model).2, Supplies.atLimits_limitMix
    ((supplies_promise M _ _).mono fun N _ h ↦ h ▸ hi N)⟩

end TopologyByExample.Forcing.Unpredictable
