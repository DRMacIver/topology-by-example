/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Alternate

/-!
# Alternating three iterands

To iterate three posets, each at cofinally many stages below `ω₂`, we use the first one at the limit
stages, the second one at the other even stages and the third one at the odd stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {κ : ZFSet.{u}}

/-- The limit ordinals below `κ`. -/
noncomputable def limits (κ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep IsLimitOrdinal κ

/-- The set of limit ordinals below `κ` belongs to every model containing `κ`. -/
theorem limits_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hκ : κ ∈ V) : limits κ ∈ V :=
  sep_mem_of_definable (((PureDelta0.isLimitOrdinal 0).toDefinable1 (M := V) [] (by simp)).of_iff
    fun _ _ ↦ Iff.rfl) hκ

/-- Limit ordinals are even. -/
theorem mem_evens_of_isLimitOrdinal {β : ZFSet.{u}} (hβ : β ∈ κ) (hl : IsLimitOrdinal β) :
    β ∈ evens κ := by
  rw [evens, ZFSet.mem_sep, wfRec_eq, parityStep, ZFSet.mem_sep]
  refine ⟨hβ, ZFSet.mem_singleton.mpr rfl, fun y hy hm ↦ ?_⟩
  rcases hm _ (hl.2.2 y hy) with h | h
  · exact (ZFSet.mem_irrefl y (h.subset (ZFSet.mem_insert y y))).elim
  · exact (ZFSet.mem_asymm h (ZFSet.mem_insert y y)).elim

/-- There are limit ordinals between each ordinal below `ω₂` and `ω₂`. -/
theorem exists_limit_stage {V : Set ZFSet.{u}} [TransitiveModel V] {α : ZFSet.{u}}
    (hα : α ∈ aleph2In V) : ∃ β ∈ aleph2In V, α ⊆ β ∧ IsLimitOrdinal β := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hκ : aleph2In V ∈ V := aleph2In_mem
  have hαo := isOrdinal_aleph2In.mem hα
  obtain ⟨g, hg, hgf, h⟩ := Singular.select_rel hω hκ
    (R := fun n y ↦ ordAdd α n = y) ((definable3_ordAdd.app (.const (TransitiveModel.trans hκ hα))
      (.var 0) (.var 1)).of_iff fun _ _ ↦ eq_comm)
    fun n hn ↦ ⟨_, ordAdd_mem_of_isLimitOrdinal isLimitOrdinal_aleph2In hα hn, rfl⟩
  have hr {x : ZFSet.{u}} : x ∈ ran g ↔ ∃ n ∈ ZFSet.omega, x = ordAdd α n := by
    refine mem_ran.trans
      ⟨fun ⟨n, hn⟩ ↦ ⟨n, (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1, (h _ _ hn).symm⟩, ?_⟩
    rintro ⟨n, hn, rfl⟩
    obtain ⟨y, hy, -⟩ := hgf.2 n hn
    exact ⟨n, h _ _ hy ▸ hy⟩
  have hsub : ran g ⊆ aleph2In V := fun x hx ↦ by
    obtain ⟨n, hn, rfl⟩ := hr.mp hx
    exact ordAdd_mem_of_isLimitOrdinal isLimitOrdinal_aleph2In hα hn
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hg) hsub
    (hasInjectionIn_trans (ran_mem hg) hω aleph1In_mem (hasInjectionIn_ran_of_func hω hg hgf)
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
  have hβo := isOrdinal_aleph2In.mem hβ
  have hU : ZFSet.IsOrdinal (ZFSet.sUnion (ran g)) :=
    isOrdinal_sUnion fun x hx ↦ isOrdinal_aleph2In.mem (hsub hx)
  have hs {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ordAdd α n ∈ ZFSet.sUnion (ran g) := by
    refine ZFSet.mem_sUnion.mpr ⟨_, hr.mpr ⟨_, ZFSet.omega_succ hn, rfl⟩, ?_⟩
    rw [ordAdd_succ hαo (isOrdinal_omega.mem hn)]
    exact ZFSet.mem_insert _ _
  have h0 : α ∈ ZFSet.sUnion (ran g) := ordAdd_empty hαo ▸ hs ZFSet.omega_zero
  have hUβ : ZFSet.sUnion (ran g) ⊆ β := fun x hx ↦ by
    obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact hβo.isTransitive _ (hb hy) hx
  refine ⟨_, ?_, hU.isTransitive _ h0, hU, fun he ↦ ZFSet.notMem_empty _ (he ▸ h0), fun x hx ↦ ?_⟩
  · rcases (hU.subset_iff_eq_or_mem hβo).mp hUβ with he | he
    · exact he ▸ hβ
    · exact isOrdinal_aleph2In.isTransitive _ hβ he
  · obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨n, hn, rfl⟩ := hr.mp hy
    have hyo := isOrdinal_ordAdd hαo (isOrdinal_omega.mem hn)
    rcases ((ZFSet.isOrdinal_succ (hyo.mem hx)).subset_iff_eq_or_mem hyo).mp (fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [hx, hyo.isTransitive _ hx hz]) with he | he
    · exact he ▸ hs hn
    · exact hU.isTransitive _ (hs hn) he

variable {M : CTM.{u}} {A B C : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- The iterand of `A` at limit stages and that of `B` at the other stages. -/
noncomputable def limitMix (A B : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix A B (limits_mem A.κ_mem)

/-- What both iterands supply is supplied by the combined one. -/
theorem supplies_limitMix (hA : Supplies A Φ) (hB : Supplies B Φ) :
    Supplies (limitMix A B) Φ := by
  intro β hβ Q hQB N h₁ h₂ h₃
  by_cases hs : β ∈ limits (aleph2In M.carrier)
  · simp only [limitMix, mix, ite_eq_left hs] at hQB h₁ h₂ h₃
    exact hA β hβ Q hQB N h₁ h₂ h₃
  · simp only [limitMix, mix, ite_eq_right hs] at hQB h₁ h₂ h₃
    exact hB β hβ Q hQB N h₁ h₂ h₃

/-- What the first iterand supplies occurs cofinally when the combined one alternates with `C`. -/
theorem Supplies.cofinally_limit (h : Supplies A Φ) : Cofinally (alternate (limitMix A B) C) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hl⟩ := exists_limit_stage hα
  refine ⟨β, hβ, hαβ, fun hβ _ hK ↦ ?_⟩
  have hs : β ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨hβ, hl⟩
  have he := mem_evens_of_isLimitOrdinal hβ hl
  refine h β hβ _ rfl _ ?_ ?_ ?_ _ hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [alternate, limitMix, mix, ite_eq_left hs, ite_eq_left he]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [alternate, limitMix, mix, ite_eq_left hs, ite_eq_left he]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [alternate, limitMix, mix, ite_eq_left hs, ite_eq_left he]; rfl)

/-- What the second iterand supplies occurs cofinally when the combined one alternates with
`C`. -/
theorem Supplies.cofinally_nonlimit (h : Supplies B Φ) :
    Cofinally (alternate (limitMix A B) C) Φ := by
  intro α hα
  obtain ⟨γ, hγ, hαγ, hl⟩ := exists_limit_stage hα
  have hsucc := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
  have h1 := hsucc γ hγ
  have h2 := hsucc _ h1
  refine ⟨_, h2, fun x hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hαγ hx)),
    fun hβ _ hK ↦ ?_⟩
  have he := (succ_mem_evens h1 h2).mpr fun h ↦
    (succ_mem_evens hγ h1).mp h (mem_evens_of_isLimitOrdinal hγ hl)
  have hs : insert (insert γ γ) (insert γ γ) ∉ limits (aleph2In M.carrier) := fun h ↦
    ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))
  refine h _ hβ _ rfl _ ?_ ?_ ?_ _ hK
  · exact (csIterStageQ_QP _ hβ).trans
      (by simp only [alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans
      (by simp only [alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans
      (by simp only [alternate, limitMix, mix, ite_eq_right hs, ite_eq_left he]; rfl)

end TopologyByExample.Forcing.ProperIteration
