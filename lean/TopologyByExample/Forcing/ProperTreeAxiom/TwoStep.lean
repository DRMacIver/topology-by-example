/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Combinatorics.PressingDown
import TopologyByExample.Forcing.Iteration.ValuationGraph

/-!
# Two-step iterations which keep a Souslin tree

An extension by a two-step iteration lies in the extension by the two generic filters which it
gives. If both steps are proper and the second one forces that `W` is a Souslin tree, then so does
the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P} {H : Set ZFSet.{u}}

/-- The part of a generic filter of a two-step iteration in the first poset. -/
abbrev fstFilter (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) (H : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  (twoStepFstEmbedding M P Q).preimage H

/-- The part of a generic filter of a two-step iteration in the second poset. -/
abbrev sndFilter (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) (H : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  {y | ∃ p ∈ fstFilter P Q H, ∃ τ, ZFSet.pair p τ ∈ H ∧ val (fstFilter P Q H) τ = y}

/-- The two parts of a generic filter of a two-step iteration determine the filter. -/
theorem pair_mem_twoStep_filter_iff (hH : IsGeneric (twoStepPoset M P Q) H) {p τ : ZFSet.{u}}
    (hx : ZFSet.pair p τ ∈ twoStepP M P Q) : ZFSet.pair p τ ∈ H ↔
      p ∈ fstFilter P Q H ∧ val (fstFilter P Q H) τ ∈ sndFilter P Q H := by
  obtain ⟨hG, -⟩ := twoStep_generic_split M P Q hH
  obtain ⟨hp, hτ, hm⟩ := mem_twoStepP.mp hx
  have hone {q} (hq : q ∈ fstFilter P Q H) : ZFSet.pair q Q.qOne ∈ H :=
    twoStepFstEmbedding_apply (Q := Q) hq.1 ▸ hq.2
  have hτM := trans Q.B_mem hτ
  have hτn := Q.B_names τ hτ
  constructor
  · intro h
    have hpG : p ∈ fstFilter P Q H := by
      refine ⟨hp, (twoStepFstEmbedding_apply (Q := Q) hp).symm ▸ hH.upward h
        (pair_one_mem_twoStepP hp) (twoStepPoset_le_iff.mpr
          ⟨hx, pair_one_mem_twoStepP hp, P.le_refl p hp, ?_⟩)⟩
      refine (forcesMem_iff_forall_generic M P hp (opairName_mem P.one_mem hτM Q.Q_one_mem)
        Q.Q_le_mem (isName_opairName P.one_mem_P hτn Q.Q_one_name)
        Q.Q_le_name).mpr fun K hK hpK ↦ ?_
      rw [val_opairName hK.one_mem, ← Q.eval_le hK, ← Q.eval_one hK]
      refine (Q.eval hK).le_one _ ?_
      rw [Q.eval_P hK]
      exact (truth_mem hK hτM Q.Q_P_mem hτn Q.Q_P_name).mpr ⟨p, hpK, hm⟩
    exact ⟨hpG, p, hpG, τ, h, rfl⟩
  · rintro ⟨hpG, q, hq, σ, hσ, he⟩
    obtain ⟨-, hσB, -⟩ := mem_twoStepP.mp (hH.subset hσ)
    have hσM := trans Q.B_mem hσB
    have hσn := Q.B_names σ hσB
    obtain ⟨s, hs, hse⟩ := (truth_eq hG hσM hτM hσn hτn).mp he
    obtain ⟨x, hxH, hxp, hxs⟩ := hH.directed (hone hpG) (hone hs)
    obtain ⟨y, hyH, hyx, hyσ⟩ := hH.directed hxH hσ
    obtain ⟨r, hr, ρ, hρ, rfl⟩ := ZFSet.mem_prod.mp
      (ZFSet.sep_subset (show y ∈ twoStepP M P Q from hH.subset hyH))
    have h₁ := twoStepPoset_le_iff.mp (hyx.trans hxp)
    have h₂ := twoStepPoset_le_iff.mp (hyx.trans hxs)
    have h₃ := twoStepPoset_le_iff.mp hyσ
    have hρM := trans Q.B_mem hρ
    have hρn := Q.B_names ρ hρ
    refine hH.upward hyH hx (twoStepPoset_le_iff.mpr ⟨h₁.1, hx, h₁.2.2.1, ?_⟩)
    refine (forcesMem_iff_forall_generic M P hr (opairName_mem P.one_mem hρM hτM)
      Q.Q_le_mem (isName_opairName P.one_mem_P hρn hτn) Q.Q_le_name).mpr fun K hK hrK ↦ ?_
    rw [val_opairName hK.one_mem, ← (truth_eq hK hσM hτM hσn hτn).mpr
      ⟨s, hK.upward hrK h₂.2.2.1.mem_right h₂.2.2.1, hse⟩, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem P.one_mem hρM hσM) Q.Q_le_mem
      (isName_opairName P.one_mem_P hρn hσn) Q.Q_le_name).mpr ⟨r, hrK, h₃.2.2.2⟩

/-- The extension by a two-step iteration lies in the extension by the two steps. -/
theorem extend_twoStep_subset (hH : IsGeneric (twoStepPoset M P Q) H)
    (hG : IsGeneric P (fstFilter P Q H)) (hK : IsGeneric (Q.eval hG) (sndFilter P Q H)) :
    (M.extend _ hH).carrier ⊆ ((M.extend P hG).extend _ hK).carrier := by
  let N₁ := M.extend P hG
  let N₂ := N₁.extend _ hK
  have hs₁ : M.carrier ⊆ N₁.carrier := subset_genericExtension P hG.one_mem
  have hs₂ : N₁.carrier ⊆ N₂.carrier := subset_genericExtension _ hK.one_mem
  have hg₁ : genericSet P (fstFilter P Q H) ∈ N₁.carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hg₂ : genericSet (Q.eval hG) (sndFilter P Q H) ∈ N₂.carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := N₂.carrier) (hs₂ hg₁)
    (fun p ↦ mem_genericSet hG.subset) (hs₂ (hs₁ Q.B_mem))
  refine genericExtension_subset_of_mem _ hH.subset (hs₁.trans hs₂) ?_
  let T (x : ZFSet.{u}) : Prop := ∃ p ∈ genericSet P (fstFilter P Q H), ∃ τ ∈ Q.B,
    x = ZFSet.pair p τ ∧ ∃ y ∈ genericSet (Q.eval hG) (sndFilter P Q H), ZFSet.pair τ y ∈ E
  have hT : Definable1 N₂.carrier T := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 1, ∃ τ ∈ ρ 2, ρ 0 = ZFSet.pair p τ ∧
        ∃ y ∈ ρ 3, ZFSet.pair τ y ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.pair_mem 1 0 7))))
    refine (h.toDefinable1 (M := N₂.carrier) [genericSet P (fstFilter P Q H), Q.B,
      genericSet (Q.eval hG) (sndFilter P Q H), E] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl
    exacts [hs₂ hg₁, hs₂ (hs₁ Q.B_mem), hg₂, hE]
  refine CSIter.genericSet_mem hH (hs₂ (hs₁ (twoStepPoset M P Q).P_mem)) hT fun x hx ↦ ?_
  obtain ⟨p, hp, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp
    (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hx))
  rw [pair_mem_twoStep_filter_iff hH hx]
  constructor
  · rintro ⟨h, h'⟩
    exact ⟨p, (mem_genericSet hG.subset).mpr h, τ, hτ, rfl, _, (mem_genericSet hK.subset).mpr h',
      (hEv τ hτ _).mpr rfl⟩
  · rintro ⟨q, hq, σ, hσ, he, y, hy, hyE⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨(mem_genericSet hG.subset).mp hq,
      (hEv _ hσ y).mp hyE ▸ (mem_genericSet hK.subset).mp hy⟩

/-- The extension by a two-step iteration is the extension by the two steps. -/
theorem extend_twoStep_eq {G : Set ZFSet.{u}} (hG : IsGeneric (twoStepPoset M P Q) G)
    (h₁ : IsGeneric P (fstFilter P Q G)) (h₂ : IsGeneric (Q.eval h₁) (sndFilter P Q G)) :
    ((M.extend P h₁).extend _ h₂).carrier = (M.extend _ hG).carrier := by
  refine subset_antisymm ?_ (extend_twoStep_subset hG h₁ h₂)
  have hs : (M.extend P h₁).carrier ⊆ (M.extend _ hG).carrier :=
    (twoStepFstEmbedding M P Q).genericExtension_subset G
  have hs₀ : M.carrier ⊆ (M.extend P h₁).carrier := subset_genericExtension P h₁.one_mem
  have hg₁ : genericSet P (fstFilter P Q G) ∈ (M.extend _ hG).carrier :=
    hs (genericSet_mem_genericExtension P h₁.toIsFilter)
  have hg : genericSet (twoStepPoset M P Q) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hB := hs (hs₀ Q.B_mem)
  obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := (M.extend _ hG).carrier) hg₁
    (fun p ↦ mem_genericSet h₁.subset) hB
  refine genericExtension_subset_of_mem _ h₂.subset hs ?_
  refine CSIter.genericSet_mem h₂ (hs (Q.eval h₁).P_mem)
    (Q := fun y ↦ ∃ p ∈ genericSet P (fstFilter P Q G), ∃ τ ∈ Q.B,
      ZFSet.pair p τ ∈ genericSet (twoStepPoset M P Q) G ∧ ZFSet.pair τ y ∈ E)
    (by zfdef) fun y _ ↦ ?_
  constructor
  · rintro ⟨p, hp, τ, hτ, rfl⟩
    have hτB := (mem_twoStepP.mp (hG.subset hτ)).2.1
    exact ⟨p, (mem_genericSet h₁.subset).mpr hp, τ, hτB, (mem_genericSet hG.subset).mpr hτ,
      (hEv τ hτB _).mpr rfl⟩
  · rintro ⟨p, hp, τ, hτB, hτ, hy⟩
    exact ⟨p, (mem_genericSet h₁.subset).mp hp, τ, (mem_genericSet hG.subset).mp hτ,
      ((hEv τ hτB _).mp hy).symm⟩

/-- **Two steps.** If a proper poset forces that a proper poset keeps the Souslin tree `W`, then
the two-step iteration keeps `W`. -/
theorem twoStep_isBinarySouslinTreeIn {W : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hP : IsProperIn M.carrier P)
    (hQ : ∀ G (hG : IsGeneric P G), IsProperIn (M.extend P hG).carrier (Q.eval hG))
    (hk : ∀ G (hG : IsGeneric P G) K (hK : IsGeneric (Q.eval hG) K),
      IsBinarySouslinTreeIn ((M.extend P hG).extend _ hK).carrier W)
    (hH : IsGeneric (twoStepPoset M P Q) H) :
    IsBinarySouslinTreeIn (M.extend _ hH).carrier W := by
  obtain ⟨hG, hK⟩ := twoStep_generic_split M P Q hH
  have hs := extend_twoStep_subset hH hG hK
  have hW' : W ∈ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem hW
  have h1 : aleph1In ((M.extend P hG).extend _ hK).carrier = aleph1In M.carrier :=
    (proper_preserves_aleph1 (M.extend P hG) _ (hQ _ hG) hK).trans
      (proper_preserves_aleph1 M P hP hG)
  have h2 : aleph1In M.carrier ⊆ aleph1In (M.extend _ hH).carrier :=
    aleph1In_subset_of_subset (N := M.carrier) (N' := (M.extend _ hH).carrier)
      (subset_genericExtension _ hH.one_mem)
  have h3 : aleph1In (M.extend _ hH).carrier ⊆
      aleph1In ((M.extend P hG).extend _ hK).carrier :=
    aleph1In_subset_of_subset (N := (M.extend _ hH).carrier)
      (N' := ((M.extend P hG).extend _ hK).carrier) hs
  refine (holds_souslinF_iff (N := (M.extend _ hH).carrier) hW').mp
    (isIterable_souslinF.down (M.extend _ hH) ((M.extend P hG).extend _ hK) W hs ?_ hW'
      ((holds_souslinF_iff (N := ((M.extend P hG).extend _ hK).carrier) (hs hW')).mpr
        (hk _ hG _ hK)))
  exact h1.trans (ZFSet.ext fun z ↦ ⟨fun h ↦ h2 h, fun h ↦ h1 ▸ h3 h⟩)

end TopologyByExample.Forcing
