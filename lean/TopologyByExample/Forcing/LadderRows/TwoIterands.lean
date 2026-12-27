/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.LadderRows.Last
public import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.CreatureTower.Assembly

/-!
# Ladder uniformisation together with two iterands

At limit stages we use the first companion, at the remaining even stages the second.
At successors of limits we uniformise the ladder system. At the other odd stages we may
either uniformise again or destroy all Souslin trees of the preceding extension. Both
choices are totally proper. For the construction with just one companion we use it at
all even stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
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
  supplies_mix _ hA hB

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
  exact SameStage.stage (.trans (.mix_right _ he) (.mix_left _ hs)) h hβ hK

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
  exact SameStage.stage (.trans (.mix_right _ he) (.mix_right _ hs)) h hβ hK

end ProperIteration

namespace LadderPoset

variable {M : CTM.{u}} {E L T : ZFSet.{u}} {A B : CSIterSpec M (aleph2In M.carrier)}

/-- We use both companions cofinally, and the ladder forcing at successors of limits.
The remaining odd stages preserve Souslin trees when `tree` is true and destroy them otherwise. -/
noncomputable abbrev System.mixedTwo (S : System M.carrier E L) (tree : Bool)
    (A B : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  alternate (limitMix A B) (limitSuccMix (S.spec A.κ_mem A.κ_ord)
    (if tree then S.spec A.κ_mem A.κ_ord else TreePoset.iterSpec M A.κ_mem A.κ_ord))

/-- The mixed iteration is proper, has the `ℵ₂`-chain condition and preserves CH before the last
stage. -/
theorem System.mixedTwo_tame (S : System M.carrier E L) (tree : Bool) (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hTM : T ∈ M.carrier) (hTs : IsStationaryIn M.carrier T) (hT : ∀ δ ∈ T, δ ∉ E) :
    CHStages (S.mixedTwo tree A B) := by
  refine (picAt_alternate (supplies_limitMix (picStep_of_isPicIn hA T) (picStep_of_isPicIn hB T))
    (supplies_limitSuccMix (S.supplies_picStep _ _ hT) ?_) hTM hTs).chStages hCH
  split
  · exact S.supplies_picStep _ _ hT
  · exact picStep_of_isPicIn (supplies_treePoset_isPicIn _ _) T

variable {tree : Bool} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} {γ : ZFSet.{u}}
  {K : Set ZFSet.{u}}

/-- Anything supplied by both companions and every totally proper poset holds at all stages. -/
theorem System.mixedTwo_stage (S : System M.carrier E L)
    (hA : Supplies A Φ) (hB : Supplies B Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q)
    (hγ : γ ∈ aleph2In M.carrier)
    (hK : IsGeneric (csIterPoset M (S.mixedTwo tree A B) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (S.mixedTwo tree A B) hγ).eval hK) := by
  refine PartitionPromise.alternate_stage (supplies_limitMix hA hB)
    (supplies_limitSuccMix ((S.supplies_totallyProper _ _).mono h) ?_) hγ hK
  split
  · exact (S.supplies_totallyProper _ _).mono h
  · exact (supplies_treePoset_totallyProper _ _).mono h

/-- The one-companion version, with that companion at every even stage. -/
theorem System.mixed_stage (S : System M.carrier E L) (hA : Supplies A Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q)
    (hγ : γ ∈ aleph2In M.carrier)
    (hK : IsGeneric (csIterPoset M (S.mixedTwo tree A A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (S.mixedTwo tree A A) hγ).eval hK) :=
  S.mixedTwo_stage hA hA h hγ hK

end LadderPoset

end TopologyByExample.Forcing
