/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Last
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.LadderRows.Collapse
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.ProperIteration.Alternate

/-!
# Ladder uniformisation together with two iterands

Let `A` and `B` be iterands which satisfy the isomorphism condition. We iterate four posets, each at
cofinally many stages below `ω₂`: the iterand of `A` at limit stages, that of `B` at the other even
stages, the poset uniformising a ladder system at the successors of limit stages, and the poset
destroying Souslin trees at the other odd stages. Over a model of the diamond principle with
`2^ℵ₁ > ℵ₂` this gives a model of `𝔠 = ℵ₂ < 2^ℵ₁` without Souslin trees in which ladder
uniformisation holds. The collapse of `2^ℵ₁` gives a model with `2^ℵ₁ = 𝔠` and the same invariants.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation RowHitting UniverseProfile

namespace ProperIteration

/-- The successors of limit ordinals below `κ`. -/
noncomputable def limitSuccs (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ γ ∈ β, IsLimitOrdinal γ ∧ β = insert γ γ) κ

/-- The set of successors of limit ordinals below `κ` belongs to every model containing `κ`. -/
theorem limitSuccs_mem {V : Set ZFSet.{u}} [TransitiveModel V] {κ : ZFSet.{u}} (hκ : κ ∈ V) :
    limitSuccs κ ∈ V :=
  sep_mem_of_definable (((PureDelta0.bex 0 ((PureDelta0.isLimitOrdinal 0).and
    (PureDelta0.isSucc 0 1))).toDefinable1 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl) hκ

variable {M : CTM.{u}} {A B C : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- The iterand of `A` at successors of limit stages and that of `B` at the other stages. -/
noncomputable def limitSuccMix (A B : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix A B (limitSuccs_mem A.κ_mem)

/-- What both iterands supply is supplied by the combined one. -/
theorem supplies_limitSuccMix (hA : Supplies A Φ) (hB : Supplies B Φ) :
    Supplies (limitSuccMix A B) Φ :=
  CreatureTower.supplies_mix _ hA hB

/-- What the first iterand supplies occurs cofinally when the combined one is used at odd
stages. -/
theorem Supplies.cofinally_limitSucc (h : Supplies A Φ) :
    Cofinally (alternate C (limitSuccMix A B)) Φ := by
  intro α hα
  obtain ⟨γ, hγ, hαγ, hl⟩ := exists_limit_stage hα
  have h1 := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 γ hγ
  refine ⟨_, h1, fun x hx ↦ ZFSet.mem_insert_of_mem _ (hαγ hx), fun hβ _ hK ↦ ?_⟩
  have he : insert γ γ ∉ evens (aleph2In M.carrier) := fun h ↦
    (succ_mem_evens hγ h1).mp h (mem_evens_of_isLimitOrdinal hγ hl)
  have hs : insert γ γ ∈ limitSuccs (aleph2In M.carrier) :=
    ZFSet.mem_sep.mpr ⟨h1, γ, ZFSet.mem_insert _ _, hl, rfl⟩
  refine h _ hβ _ rfl _ ?_ ?_ ?_ _ hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [alternate, limitSuccMix, mix, ite_eq_left hs, ite_eq_right he]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [alternate, limitSuccMix, mix, ite_eq_left hs, ite_eq_right he]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [alternate, limitSuccMix, mix, ite_eq_left hs, ite_eq_right he]; rfl)

/-- What the second iterand supplies occurs cofinally when the combined one is used at odd
stages. -/
theorem Supplies.cofinally_not_limitSucc (h : Supplies B Φ) :
    Cofinally (alternate C (limitSuccMix A B)) Φ := by
  intro α hα
  obtain ⟨γ, hγ, hαγ, hl⟩ := exists_limit_stage hα
  have hsucc := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
  have h1 := hsucc γ hγ
  have h2 := hsucc _ h1
  have h3 := hsucc _ h2
  refine ⟨_, h3, fun x hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (hαγ hx))), fun hβ _ hK ↦ ?_⟩
  have he := mt (succ_mem_evens h2 h3).mp <| not_not_intro <| (succ_mem_evens h1 h2).mpr fun h ↦
    (succ_mem_evens hγ h1).mp h (mem_evens_of_isLimitOrdinal hγ hl)
  have hs : insert (insert (insert γ γ) (insert γ γ)) (insert (insert γ γ) (insert γ γ)) ∉
      limitSuccs (aleph2In M.carrier) := fun h ↦ by
    obtain ⟨-, δ, hδ, hδl, h⟩ := ZFSet.mem_sep.mp h
    have hd : insert (insert γ γ) (insert γ γ) = δ := by
      rcases ZFSet.mem_insert_iff.mp hδ with hd | hd
      · exact hd.symm
      · rcases ZFSet.mem_insert_iff.mp (h.subset (ZFSet.mem_insert _ _)) with he | he
        · exact he
        · exact (ZFSet.mem_asymm hd he).elim
    exact ZFSet.mem_irrefl _ ((hd ▸ hδl).2.2 _ (ZFSet.mem_insert _ _))
  refine h _ hβ _ rfl _ ?_ ?_ ?_ _ hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [alternate, limitSuccMix, mix, ite_eq_right hs, ite_eq_right he]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [alternate, limitSuccMix, mix, ite_eq_right hs, ite_eq_right he]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [alternate, limitSuccMix, mix, ite_eq_right hs, ite_eq_right he]; rfl)

end ProperIteration

namespace LadderPoset

variable {M : CTM.{u}} {E L T : ZFSet.{u}} {A B : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration with the iterand of `A` at limit stages, that of `B` at the other even stages, the
poset uniformising a ladder system at the successors of limit stages, and the poset destroying
Souslin trees at the other odd stages. -/
noncomputable abbrev System.mixedTwo (S : System M.carrier E L)
    (A B : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  alternate (limitMix A B)
    (limitSuccMix (S.spec A.κ_mem A.κ_ord) (TreePoset.iterSpec M A.κ_mem A.κ_ord))

/-- The mixed iteration is proper, has the `ℵ₂`-chain condition and preserves CH before the last
stage. -/
theorem System.mixedTwo_tame (S : System M.carrier E L) (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hTM : T ∈ M.carrier) (hTs : IsStationaryIn M.carrier T) (hT : ∀ δ ∈ T, δ ∉ E) :
    CHStages (S.mixedTwo A B) :=
  (picAt_alternate (supplies_limitMix (picStep_of_isPicIn hA T) (picStep_of_isPicIn hB T))
    (supplies_limitSuccMix (S.supplies_picStep _ _ hT)
      (picStep_of_isPicIn (supplies_treePoset_isPicIn _ _) T)) hTM hTs).chStages hCH

/-- What the four iterands supply holds at every stage of the mixed iteration. -/
theorem System.mixedTwo_stage (S : System M.carrier E L)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) (hB : Supplies B Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (S.mixedTwo A B) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (S.mixedTwo A B) hγ).eval hK) :=
  PartitionPromise.alternate_stage (supplies_limitMix hA hB)
    (supplies_limitSuccMix ((S.supplies_totallyProper _ _).mono h)
      ((supplies_treePoset_totallyProper _ _).mono h)) hγ hK

/-- **Ladder uniformisation in models without Souslin trees, with two iterands.** Mix the iterands
`A M` and `B M` with the posets uniformising a ladder system and destroying Souslin trees. The
invariants of the last models over models of CH give a model with the corresponding profile, in
which ladder uniformisation holds. -/
theorem exists_noTree_two {s b d c n P Q : Bool}
    (A B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hAr : ∀ M, Supplies (A M) AddsReal)
    (h : ∀ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L), CHIn M.carrier →
      CHStages (S.mixedTwo (A M) (B M)) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo (A M) (B M)) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n P Q) (power : Bool) :
    ∃ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo (A M) (B M)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}), CHIn M.carrier ∧ CHStages (S.mixedTwo (A M) (B M)) ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power s b d c n P Q).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      LadderUniformisationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hd⟩ := exists_ground hM.diamond
  have hAll := S.mixedTwo_tame hM.ch (hA M) (hB M) hTM hT hd
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (S.mixedTwo (A M) (B M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hG (hAr M).cofinally_limit
  have hS := hAll.not_existsBinarySouslinTreeIn hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys (A M).κ_mem
      (A M).κ_ord).cofinally_not_limitSucc (A := S.spec (A M).κ_mem (A M).κ_ord)
      (C := limitMix (A M) (B M)) α hα
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ h hβ _ hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  obtain ⟨N, hN, hh⟩ := exists_withoutTree_of_power power _
    ((h M E L S hM.ch hAll G hG).cell_withoutTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hG (hM.large rfl)))) hS hc
  have := (M.extend _ hG).model
  exact ⟨M, E, L, S, G, hG, N, hM.ch, hAll, hN, hh, hN.continuumEqAleph2In hc,
    (hN.noNewAleph1Sequences hS).ladderUniformisationIn (ladderUniformisationIn_last hAll
      (S.supplies_uniformisesStep _ _).cofinally_limitSucc S.index_mem hl hE hL hG)⟩

end LadderPoset

end TopologyByExample.Forcing
