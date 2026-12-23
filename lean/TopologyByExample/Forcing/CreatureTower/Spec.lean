/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Borel
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperIteration.Alternate
import TopologyByExample.Forcing.CreatureTower.Souslin
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Iterations which add a tower at even stages

A countable support iteration of length `ω₂` alternates the forcings which prolong a tower with an
arbitrary proper iterand. At each even stage the coideal of the tower added so far is selective,
so the iterand is Mathias forcing relative to this coideal. In the last model `𝔟` and `𝔰` are
larger than `ℵ₁`. Borel's conjecture holds if the last model localizes functions along the sets of
the tower, and a Souslin tree of the ground model remains Souslin if the other iterand preserves
it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PPointLimit ProperIteration

variable {M : CTM.{u}} {E : ZFSet.{u}}

/-- The iterand which prolongs the tower added at the stages in `E`. -/
@[expose] noncomputable def towerSpec (M : CTM.{u}) (hE : E ∈ M.carrier) :
    CSIterSpec M (aleph2In M.carrier) :=
  (towerData M.carrier hE).spec (empty_mem _)

/-- What Mathias forcing and its versions relative to selective coideals have in common is
supplied by the iterand which prolongs the tower. -/
theorem supplies_towerSpec (hE : E ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h1 : ∀ (N : CTM.{u}) H (hH : Coideal N.carrier H), Φ N (towerPoset hH))
    (h2 : ∀ N : CTM.{u}, Φ N (mathiasPoset N.carrier)) : Supplies (towerSpec M hE) Φ :=
  (towerData M.carrier hE).supplies_spec _ fun N _ _ _ _ _ ↦
    stepPoset_cases (Φ := Φ N) (h1 N) (h2 N)

/-- The iterand which prolongs the tower satisfies the isomorphism condition. -/
theorem supplies_towerSpec_isPicIn (hE : E ∈ M.carrier) :
    Supplies (towerSpec M hE) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_towerSpec hE (fun _ _ hH ↦ towerPoset_isPicIn hH) fun _ ↦ isPicIn_mathias

/-- The iterand which prolongs the tower is proper. -/
theorem supplies_towerSpec_isProperIn (hE : E ∈ M.carrier) :
    Supplies (towerSpec M hE) fun N Q ↦ IsProperIn N.carrier Q :=
  supplies_towerSpec hE (fun _ _ hH ↦ towerPoset_isProper hH) fun _ ↦ mathiasPoset_isProper

/-- An iteration which prolongs the tower at the stages in `E` and uses a proper iterand at the
other stages. -/
theorem usesTower_mix (hE : E ∈ M.carrier) {B : CSIterSpec M (aleph2In M.carrier)}
    (hB : Supplies B fun N Q ↦ IsProperIn N.carrier Q) :
    UsesTower (mix (towerSpec M hE) B hE) E where
  mem := hE
  names β _ hβE P le := by
    simp only [mix, ite_eq_left hβE]
    rfl
  eval β hβ hβE K hK := by
    refine ((towerData M.carrier hE).eval_eq (empty_mem _) (trans aleph2In_mem hβ) _ rfl _
      ?_ ?_ ?_ hK).trans rfl
    · exact (csIterStageQ_QP _ hβ).trans (by simp only [mix, ite_eq_left hβE]; rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by simp only [mix, ite_eq_left hβE]; rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by simp only [mix, ite_eq_left hβE]; rfl)
  proper := allProper_mix hE (supplies_towerSpec_isProperIn hE) hB

/-- The even stages are spaced: below an even stage there is no even stage, a last one, or they
are cofinal. -/
theorem spaced_evens : Spaced (aleph2In M.carrier) (evens (aleph2In M.carrier)) := by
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

section Stage

variable {S : CSIterSpec M (aleph2In M.carrier)} (hS : UsesTower S E)
  (hE : Spaced (aleph2In M.carrier) E)

include hS hE

/-- At the stages in `E` the iterand is Mathias forcing relative to a selective coideal. -/
theorem UsesTower.stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) H (hH : Coideal N.carrier H), Φ N (towerPoset hH)) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M S hβ).eval hK) := by
  rw [hS.eval β hβ hβE K hK, stepPoset_pos (selectiveAt hS hE β hβ hβE K hK)]
  exact h _ _ _

/-- What Mathias forcing relative to a selective coideal has occurs cofinally. -/
theorem UsesTower.cofinally {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) H (hH : Coideal N.carrier H), Φ N (towerPoset hH))
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ E) :
    Cofinally S Φ := fun α hα ↦
  let ⟨β, hβ, hαβ, hβE⟩ := hcof α hα
  ⟨β, hβ, hαβ, fun hβ _ hK ↦ hS.stage hE h hβ hβE hK⟩

/-- A Souslin tree of the ground model remains Souslin if the iterands at the stages outside `E`
preserve it. -/
theorem UsesTower.preserves_souslin {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T)
    (hB : ∀ β (hβ : β ∈ aleph2In M.carrier), β ∉ E → ∀ K
      (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hβ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H),
        IsBinarySouslinTreeIn (M.extend _ hK).carrier T →
          IsBinarySouslinTreeIn ((M.extend _ hK).extend _ hH).carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine PartitionForcing.Different.souslin_iteration_of_step hS.proper
    (fun γ hγ K hK H hH h ↦ ?_) hT hTS _ (ZFSet.mem_insert _ _) G hG
  by_cases hγE : γ ∈ E
  · exact hS.stage hE (Φ := fun N Q ↦ ∀ H (hH : IsGeneric Q H), T ∈ N.carrier →
      IsBinarySouslinTreeIn N.carrier T → IsBinarySouslinTreeIn (N.extend _ hH).carrier T)
      (fun N _ hH _ hG hT hTS ↦ towerPoset_preserves_souslin N hH hT hTS hG) hγ hγE hK H hH
        (subset_genericExtension _ hK.one_mem hT) h
  · exact hB γ hγ hγE K hK H hH h

end Stage

section Even

variable {B : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration of length `ω₂` which prolongs a tower at even stages and uses the iterand of `B`
at odd stages. -/
@[expose] noncomputable def towerIter (B : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (towerSpec M (evens_mem B.κ_mem)) B (evens_mem B.κ_mem)

variable (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) (hCH : CHIn M.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric (P (towerIter B) (ZFSet.mem_insert _ _)) G)

include hB

/-- All iterands satisfy the isomorphism condition. -/
theorem allPic_towerIter : AllPic (towerIter B) :=
  allPic_mix _ (supplies_towerSpec_isPicIn _) hB

/-- The iteration prolongs a tower at even stages. -/
theorem usesTower_towerIter : UsesTower (towerIter B) (evens (aleph2In M.carrier)) :=
  usesTower_mix _ (hB.mono fun _ _ h ↦ IsPicIn.proper h)

include hCH

/-- In the last model `𝔟` is larger than `ℵ₁`. -/
theorem towerIter_not_bounding : ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  (allPic_towerIter hB).not_bounding hCH hG ((usesTower_towerIter hB).cofinally spaced_evens
    (fun N _ hH ↦ addsDominating_towerPoset N hH) fun _ h ↦ (exists_even_odd h).1)

/-- In the last model `𝔰` is larger than `ℵ₁`. -/
theorem towerIter_not_splitting : ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  (allPic_towerIter hB).not_splitting hCH hG ((usesTower_towerIter hB).cofinally spaced_evens
    (fun N _ hH ↦ addsUnsplit_towerPoset N hH) fun _ h ↦ (exists_even_odd h).1)

/-- Borel's conjecture holds in the last model if functions are localized along the sets of the
tower. -/
theorem towerIter_borelIn (hL : CapturesTower (towerIter B) (evens (aleph2In M.carrier)) hG) :
    BorelIn (M.extend _ hG).carrier :=
  borelIn_of_tower (usesTower_towerIter hB) spaced_evens (fun _ h ↦ (exists_even_odd h).1)
    (allPic_towerIter hB) hCH hG hL

omit hCH in
/-- A Souslin tree of the ground model which the iterand at odd stages preserves remains Souslin in
the last model. -/
theorem towerIter_preserves_souslin {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T)
    (hBS : Supplies B PartitionForcing.Different.PreservesSouslin) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  (usesTower_towerIter hB).preserves_souslin spaced_evens hT hTS
    (fun _ hβ hβE _ hK H hH ↦ mix_of_notMem _ hBS hβ hβE hK H hH T
      (subset_genericExtension _ hK.one_mem hT)) hG

end Even

end TopologyByExample.Forcing.CreatureTower
