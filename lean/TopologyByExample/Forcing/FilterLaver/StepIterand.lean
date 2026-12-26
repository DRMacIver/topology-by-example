/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepFormula
public import TopologyByExample.Forcing.FilterLaver.StepAssembly

/-!
# The iterand which fills families and prolongs a tower

At the even stages of an iteration of length `ω₂` a bookkeeping function gives names for families
of sets of natural numbers. If the names are given only at limit stages, the other even stages are
ordinary, and they are cofinal at each limit. So the iterand can be used to prolong a tower. At a
stage where the family is sequential it is filled.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias PartitionForcing BoundedQSet ProperIteration ProperPreservation
open CreatureTower CoidealTree PPointLimit

variable {M : CTM.{u}} {E J o b : ZFSet.{u}} (hE : E ∈ M.carrier) (ho : o ∈ M.carrier)
  (hne : o.Nonempty) (hJ : J ∈ M.carrier) (hJc : IsCoding J) (hb : b ∈ M.carrier)

/-- The iterand which fills the families given by `b` and prolongs the tower. -/
@[expose] noncomputable def fillSpec : CSIterSpec M (aleph2In M.carrier) :=
  (fillData M.carrier hE ho hne hJ hJc).spec hb

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_fillSpec_isPicIn :
    Supplies (fillSpec hE ho hne hJ hJc hb) fun N Q ↦ IsPicIn N.carrier Q :=
  Described.supplies_spec _ _ fun N hN _ _ _ _ ↦
    fillStep_cases (Φ := fun Q ↦ IsPicIn N.carrier Q) (hN hJ) hJc (hN ho) hne _
      (fun _ hH ↦ towerPoset_isPicIn hH) isPicIn_mathias fun _ hC ↦
        codedPoset_isPicIn hC (hN hJ) hJc

/-- The stages at which no name is given. -/
@[expose] noncomputable def ordinaryStages (E b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ entry b β = ∅) E

/-- The family without a name is not sequential. -/
theorem not_isSequentialIn_empty {N : Set ZFSet.{u}} {g : ZFSet.{u}} (hne : o.Nonempty) :
    ¬ IsSequentialIn N o (famOf o ∅ g) := fun h ↦ by
  obtain ⟨a, ha⟩ := hne
  obtain ⟨n, -, -, -, h⟩ := h.univ a ha ∅ ZFSet.omega_zero
  obtain ⟨-, p, -, h⟩ := ZFSet.mem_sep.mp h
  exact ZFSet.notMem_empty _ h

/-- The iterand at a stage of an iteration which uses it. -/
theorem fillSpec_eval {B : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P (mix (fillSpec hE ho hne hJ hJc hb) B hE)
      (ZFSet.mem_insert_of_mem _ hβ)) K) :
    ∃ hv : famOf o (entry b β) (genericSet (P (mix (fillSpec hE ho hne hJ hJc hb) B hE)
        (ZFSet.mem_insert_of_mem _ hβ)) K) ∈ (M.extend _ hK).carrier,
      (csIterStageQ M (mix (fillSpec hE ho hne hJ hJc hb) B hE) hβ).eval hK =
        fillStep (M.extend _ hK).carrier (CreatureTower.tower (M.extend _ hK).carrier E
          (genericSet (P (mix (fillSpec hE ho hne hJ hJc hb) B hE)
            (ZFSet.mem_insert_of_mem _ hβ)) K)) (subset_genericExtension _ hK.one_mem hJ) hJc
              (subset_genericExtension _ hK.one_mem ho) hne hv := by
  refine ⟨famOf_mem (subset_genericExtension _ hK.one_mem ho) (subset_genericExtension _ hK.one_mem
    (entry_mem hb (trans aleph2In_mem hβ))) (genericSet_mem_genericExtension _ hK.toIsFilter), ?_⟩
  refine ((fillData M.carrier hE ho hne hJ hJc).eval_eq hb (trans aleph2In_mem hβ) _ rfl _
    ?_ ?_ ?_ hK).trans rfl
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [mix, ite_eq_left hβE]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [mix, ite_eq_left hβE]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [mix, ite_eq_left hβE]; rfl)

/-- An iteration with this iterand at the stages in `E` prolongs a tower. -/
theorem usesSteps_mix {B : CSIterSpec M (aleph2In M.carrier)}
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) :
    UsesSteps (mix (fillSpec hE ho hne hJ hJc hb) B hE) E (ordinaryStages E b) where
  mem := hE
  ordinary_subset := ZFSet.sep_subset
  names β _ hβE P le := by
    simp only [mix, ite_eq_left hβE]
    rfl
  step β hβ hβE K hK hT := by
    obtain ⟨hv, he⟩ := fillSpec_eval hE ho hne hJ hJc hb hβ hβE hK
    by_cases hs : IsSequentialIn (M.extend _ hK).carrier o (famOf o (entry b β) (genericSet
        (P (mix (fillSpec hE ho hne hJ hJc hb) B hE) (ZFSet.mem_insert_of_mem _ hβ)) K))
    · exact (he.trans (fillStep_pos _ _ _ _ _ hT hs)) ▸ prolongs_fillPoset _ _ _ _ _ _ _ _
    · exact (he.trans ((fillStep_neg _ _ _ _ _ fun h ↦ hs h.2).trans (stepPoset_pos hT))) ▸
        prolongs_towerPoset _ hT
  ordinary β hβ hβO K hK := by
    obtain ⟨hβE, h0⟩ := ZFSet.mem_sep.mp hβO
    obtain ⟨hv, he⟩ := fillSpec_eval hE ho hne hJ hJc hb hβ hβE hK
    refine he.trans (fillStep_neg _ _ _ _ _ fun h ↦ ?_)
    have h := h.2
    rw [h0] at h
    exact not_isSequentialIn_empty hne h
  proper := allProper_mix hE ((supplies_fillSpec_isPicIn hE ho hne hJ hJc hb).mono
    fun _ _ h ↦ IsPicIn.proper h) (hB.mono fun _ _ h ↦ IsPicIn.proper h)

/-- **Filling at a stage.** If the family given at the stage is sequential, it is filled in the
model of the next stage. -/
theorem isFilledIn_fillSpec {B : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P (mix (fillSpec hE ho hne hJ hJc hb) B hE)
      (ZFSet.mem_insert_of_mem _ hβ)) K)
    (hT : Coideal (M.extend _ hK).carrier (positive (M.extend _ hK).carrier
      (CreatureTower.tower (M.extend _ hK).carrier E
        (genericSet (P (mix (fillSpec hE ho hne hJ hJc hb) B hE)
          (ZFSet.mem_insert_of_mem _ hβ)) K))))
    (hs : IsSequentialIn (M.extend _ hK).carrier o (famOf o (entry b β)
      (genericSet (P (mix (fillSpec hE ho hne hJ hJc hb) B hE) (ZFSet.mem_insert_of_mem _ hβ)) K)))
    {H : Set ZFSet.{u}}
    (hH : IsGeneric ((csIterStageQ M (mix (fillSpec hE ho hne hJ hJc hb) B hE) hβ).eval hK) H) :
    IsFilledIn ((M.extend _ hK).extend _ hH).carrier o (famOf o (entry b β)
      (genericSet (P (mix (fillSpec hE ho hne hJ hJc hb) B hE)
        (ZFSet.mem_insert_of_mem _ hβ)) K)) := by
  obtain ⟨hv, he⟩ := fillSpec_eval hE ho hne hJ hJc hb hβ hβE hK
  replace he := he.trans (fillStep_pos _ _ _ _ _ hT hs)
  revert H
  rw [he]
  intro H hH
  exact isFilledIn_fillPoset _ _ _ _ _ _ _ _ hH

/-- Between an ordinal below a limit and the limit there is an even stage without a name. -/
private theorem exists_ordinary {κ c γ : ZFSet.{u}} (hγκ : γ ⊆ κ)
    (hs : ∀ c ∈ γ, insert c c ∈ γ) (hbl : ∀ β, entry b β ≠ ∅ → IsLimitOrdinal β) (hc : c ∈ γ) :
    ∃ ξ ∈ γ, ξ ∈ ordinaryStages (evens κ) b ∧ c ∈ ξ := by
  have h1 := hs c hc
  have h2 := hs _ h1
  have h0 (c : ZFSet.{u}) : entry b (insert c c) = ∅ := by
    by_contra h
    exact ZFSet.mem_irrefl _ ((hbl _ h).2.2 c (ZFSet.mem_insert _ _))
  by_cases h : insert c c ∈ evens κ
  · exact ⟨_, h1, ZFSet.mem_sep.mpr ⟨h, h0 c⟩, ZFSet.mem_insert _ _⟩
  · exact ⟨_, h2, ZFSet.mem_sep.mpr ⟨(succ_mem_evens (hγκ h1) (hγκ h2)).mpr h, h0 _⟩,
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩

/-- The iterand can be used at the even stages if names are given only at limit stages. -/
theorem isEvenPart_fillSpec (hE : evens (aleph2In M.carrier) ∈ M.carrier)
    (hbl : ∀ β, entry b β ≠ ∅ → IsLimitOrdinal β) :
    IsEvenPart (fillSpec hE ho hne hJ hJc hb) (ordinaryStages (evens (aleph2In M.carrier)) b) where
  pic := supplies_fillSpec_isPicIn hE ho hne hJ hJc hb
  small _ _ hcc hs := towerSpec_small hE hcc hs
  uses _ hB := usesSteps_mix hE ho hne hJ hJc hb hB
  spaced γ hγ hγE := by
    have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
    rcases ordinal_cases (hκo.mem hγ) with rfl | ⟨ε, rfl⟩ | hl
    · exact .inl fun ξ h ↦ (ZFSet.notMem_empty ξ h).elim
    · refine (spaced_evens _ hγ hγE).imp_right (Or.imp_right fun h ↦ ?_)
      obtain ⟨ξ, hξ, -, h⟩ := h ε (ZFSet.mem_insert _ _)
      rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
      exacts [(ZFSet.mem_irrefl _ h).elim, (ZFSet.mem_asymm h hξ).elim]
    · exact .inr (.inr fun c hc ↦ exists_ordinary (hκo.isTransitive _ hγ) hl.2.2 hbl hc)
  cofinal α hα := by
    have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
    obtain ⟨ξ, hξ, hξO, h⟩ := exists_ordinary (b := b) (fun _ h ↦ h)
      isLimitOrdinal_aleph2In.2.2 hbl hα
    exact ⟨ξ, hξ, (hκo.mem hξ).isTransitive _ h, hξO⟩

end TopologyByExample.Forcing.FilterLaver.Iteration
