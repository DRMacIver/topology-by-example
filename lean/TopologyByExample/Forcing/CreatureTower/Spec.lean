/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Bounds
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.Square.Bound
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Iterations which prolong a tower

Consider a countable support iteration of length `ω₂` which prolongs a tower. What Mathias forcing
relative to a selective coideal adds occurs cofinally often if the ordinary stages are cofinal, and
a Souslin tree of the ground model remains Souslin if the iterands at the stages outside the tower
preserve it. The basic example uses Mathias forcing relative to the coideal of the tower at all
stages of a given set, for instance at all even stages, and an arbitrary proper iterand at the
other stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PPointLimit ProperIteration ProperPreservation

variable {M : CTM.{u}} {E O : ZFSet.{u}}

/-- The iterand which prolongs the tower added at the stages in `E`. -/
@[expose] noncomputable def towerSpec (M : CTM.{u}) (hE : E ∈ M.carrier) :
    CSIterSpec M (aleph2In M.carrier) :=
  (towerData M.carrier hE).spec (empty_mem _)

/-- What Mathias forcing relative to a selective coideal has is supplied by the iterand which
prolongs the tower. -/
theorem supplies_towerSpec (hE : E ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h1 : ∀ (N : CTM.{u}) H (hH : Coideal N.carrier H), Φ N (coidealPoset hH)) :
    Supplies (towerSpec M hE) Φ :=
  (towerData M.carrier hE).supplies_spec _ fun N _ _ _ _ _ ↦ stepPoset_cases (Φ := Φ N) (h1 N)

/-- The iterand which prolongs the tower satisfies the isomorphism condition. -/
theorem supplies_towerSpec_isPicIn (hE : E ∈ M.carrier) :
    Supplies (towerSpec M hE) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_towerSpec hE fun _ _ hH ↦ coidealPoset_isPicIn hH

/-- The iterand which prolongs the tower is proper. -/
theorem supplies_towerSpec_isProperIn (hE : E ∈ M.carrier) :
    Supplies (towerSpec M hE) fun N Q ↦ IsProperIn N.carrier Q :=
  supplies_towerSpec hE fun _ _ hH ↦ coidealPoset_isProper hH

/-- The iterand at a stage of an iteration which uses this iterand. -/
theorem towerSpec_eval (hE : E ∈ M.carrier) {B : CSIterSpec M (aleph2In M.carrier)}
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P (mix (towerSpec M hE) B hE) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (mix (towerSpec M hE) B hE) hβ).eval hK = stepPoset (M.extend _ hK).carrier
      (tower (M.extend _ hK).carrier E (genericSet (P (mix (towerSpec M hE) B hE)
        (ZFSet.mem_insert_of_mem _ hβ)) K)) :=
  (towerData M.carrier hE).eval_of_sameStage (empty_mem _) (.mix_left hE hβE) hβ hK

/-- An iteration which prolongs the tower at the stages in `E` and uses a proper iterand at the
other stages. -/
theorem usesSteps_towerSpec (hE : E ∈ M.carrier) {B : CSIterSpec M (aleph2In M.carrier)}
    (hB : Supplies B fun N Q ↦ IsProperIn N.carrier Q) :
    UsesSteps (mix (towerSpec M hE) B hE) E E where
  mem := hE
  ordinary_subset _ h := h
  names β _ hβE P le := by
    simp only [mix, ite_eq_left hβE]
    rfl
  step β hβ hβE K hK hT :=
    (towerSpec_eval hE hβ hβE hK).trans (stepPoset_pos hT) ▸ prolongs_coidealPoset _ hT
  ordinary _ hβ hβE _ hK := towerSpec_eval hE hβ hβE hK
  proper := allProper_mix hE (supplies_towerSpec_isProperIn hE) hB

/-- The even stages are spaced: below an even stage there is no even stage, a last one, or they
are cofinal. -/
theorem spaced_evens : SpacedBy (aleph2In M.carrier) (evens (aleph2In M.carrier))
    (evens (aleph2In M.carrier)) := by
  intro γ hγ hγE
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have hγo := hκo.mem hγ
  have hsub := hκo.isTransitive _ hγ
  rcases ordinal_cases hγo with rfl | ⟨ε, rfl⟩ | hl
  · exact .inl fun ξ h ↦ (ZFSet.notMem_empty ξ h).elim
  · have he : ε ∈ zfSucc ε := ZFSet.mem_insert _ _
    have hε := (succ_mem_evens (hsub he) hγ).mp hγE
    rcases ordinal_cases (hγo.mem he) with rfl | ⟨δ, rfl⟩ | hl
    · refine .inl fun ξ hξ ↦ ?_
      rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
      exacts [hε, (ZFSet.notMem_empty _ hξ).elim]
    · have hd : δ ∈ zfSucc δ := ZFSet.mem_insert _ _
      have hδκ := hκo.isTransitive _ (hsub he) hd
      have hδ : δ ∈ evens (aleph2In M.carrier) :=
        not_not.mp fun h ↦ hε ((succ_mem_evens hδκ (hsub he)).mpr h)
      refine .inr (.inl ⟨δ, hγo.isTransitive _ he hd, hδ, fun ξ hξ hξE ↦ ?_⟩)
      rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
      · exact (hε hξE).elim
      rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
      exacts [fun _ h ↦ h, (hκo.mem hδκ).isTransitive _ hξ]
    · exact (hε (mem_evens_of_isLimitOrdinal (hsub he) hl)).elim
  · refine .inr (.inr fun c hc ↦ ?_)
    have h1 := hl.2.2 c hc
    have h2 := hl.2.2 _ h1
    by_cases h : insert c c ∈ evens (aleph2In M.carrier)
    · exact ⟨_, h1, h, ZFSet.mem_insert _ _⟩
    · exact ⟨_, h2, (succ_mem_evens (hsub h1) (hsub h2)).mpr h,
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩

/-- Properties of Mathias forcing relative to a selective coideal occur cofinally. -/
theorem SelectiveSteps.cofinally {S : CSIterSpec M (aleph2In M.carrier)}
    (hS : SelectiveSteps S E O) {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) H (hH : Coideal N.carrier H), Φ N (coidealPoset hH))
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O) :
    Cofinally S Φ := fun α hα ↦
  let ⟨β, hβ, hαβ, hβO⟩ := hcof α hα
  ⟨β, hβ, hαβ, fun hβ K hK ↦ by
    rw [hS.ordinary β hβ hβO K hK, stepPoset_pos
      (hS.selective β hβ (hS.ordinary_subset hβO) K hK)]
    exact h _ _ _⟩

variable {S : CSIterSpec M (aleph2In M.carrier)} (hS : UsesSteps S E O)
  (hE : SpacedBy (aleph2In M.carrier) E O) {G : Set ZFSet.{u}}

include hS hE

/-- What Mathias forcing relative to a selective coideal has occurs cofinally. -/
theorem UsesSteps.cofinally {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) H (hH : Coideal N.carrier H), Φ N (coidealPoset hH))
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O) :
    Cofinally S Φ :=
  (hS.of_spaced hE).cofinally h hcof

/-- A Souslin tree of the ground model remains Souslin if the iterands at the stages outside `E`
preserve it. -/
theorem UsesSteps.preserves_souslin {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T)
    (hB : ∀ β (hβ : β ∈ aleph2In M.carrier), β ∉ E → ∀ K
      (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hβ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H),
        IsBinarySouslinTreeIn (M.extend _ hK).carrier T →
          IsBinarySouslinTreeIn ((M.extend _ hK).extend _ hH).carrier T)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine PartitionForcing.Different.souslin_iteration_of_step hS.proper
    (fun γ hγ K hK H hH h ↦ ?_) hT hTS _ (ZFSet.mem_insert _ _) G hG
  by_cases hγE : γ ∈ E
  · exact (hS.stage hE hγ hγE hK).souslin H hH T (subset_genericExtension _ hK.one_mem hT) h
  · exact hB γ hγ hγE K hK H hH h

end TopologyByExample.Forcing.CreatureTower
