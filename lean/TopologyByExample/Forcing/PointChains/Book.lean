/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Cardinals.CofinalRepetitions
import TopologyByExample.Forcing.Iteration.CS.Cofinal

/-!
# Listing names at limit stages

Under GCH the small sets can be listed at limit stages below `ω₂`, with
each set occurring arbitrarily late. The auxiliary name of a stage is
the listed set when that set is a name for the preceding iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {b β P : ZFSet.{u}}

/-- Every small set is listed arbitrarily late at a stage satisfying `site`. -/
@[expose] def ListsNamesOn (V : Set ZFSet.{u}) [TransitiveModel V] (b : ZFSet.{u})
    (site : ZFSet.{u} → Prop) : Prop :=
  ∀ x ∈ PartitionForcing.Small V, ∀ α ∈ aleph2In V,
    ∃ β ∈ aleph2In V, α ⊆ β ∧ site β ∧ apply b β = x

/-- Every small set is listed arbitrarily late at a limit stage. -/
@[expose] def ListsNames (V : Set ZFSet.{u}) [TransitiveModel V] (b : ZFSet.{u}) : Prop :=
  ListsNamesOn V b IsLimitOrdinal

theorem exists_listsNames (hGCH : GCHIn V) : ∃ b ∈ V, ListsNames V b := by
  have h₂ := aleph2In_mem (M := V)
  have hS := small_mem (V := V)
  have hL := limits_mem h₂
  have hi : HasInjectionIn V (aleph2In V) (limits (aleph2In V)) := by
    refine hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hL aleph1In_mem fun h ↦ ?_
    obtain ⟨α, hα, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hL ZFSet.sep_subset h
    obtain ⟨β, hβ, hs, hl⟩ := exists_limit_stage hα
    exact ZFSet.mem_irrefl β (hs (hb (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)))
  obtain ⟨e, he, hin⟩ := hasInjectionIn_trans (prod_mem hS h₂) h₂ hL
    (hasInjectionIn_trans (prod_mem hS h₂) (prod_mem h₂ h₂) h₂
      (hasInjectionIn_prod_map hS h₂ h₂ h₂ (small_card hGCH) (hasInjectionIn_refl h₂))
      (hasInjectionIn_card_prod_self h₂ isCardinalIn_aleph2In (omega_subset_alephNatIn 2))) hi
  obtain ⟨b, hb, -, hv⟩ := exists_selector_of_definable h₂ hS
    (P := fun β x ↦ ∀ y ∈ PartitionForcing.Small V, ∀ k ∈ aleph2In V,
      apply e (ZFSet.pair y k) = β → x = y) (by zfdef) fun β _ ↦ by
      by_cases h : ∃ y ∈ PartitionForcing.Small V, ∃ k ∈ aleph2In V, apply e (ZFSet.pair y k) = β
      · obtain ⟨y, hy, k, hk, rfl⟩ := h
        exact ⟨y, hy, fun z hz l hl h ↦ (ZFSet.pair_inj.mp (hin.apply_inj
          (ZFSet.pair_mem_prod.mpr ⟨hy, hk⟩) (ZFSet.pair_mem_prod.mpr ⟨hz, hl⟩) h.symm)).1⟩
      · exact ⟨∅, small_empty, fun y hy k hk he ↦ (h ⟨y, hy, k, hk, he⟩).elim⟩
  refine ⟨b, hb, fun x hx α hα ↦ ?_⟩
  obtain ⟨k, hk, h⟩ := exists_subset_apply_pair hS he (isInjection_of_subset hin ZFSet.sep_subset)
    hx hα
  obtain ⟨hβ, hl⟩ := ZFSet.mem_sep.mp (apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩))
  exact ⟨_, hβ, h, hl, hv _ hβ x hx k hk rfl⟩

open Classical in
/-- Ignore entries that are not names for this prefix. -/
@[expose] def aux (b β P : ZFSet.{u}) : ZFSet.{u} :=
  if IsName P (apply b β) then apply b β else ∅

theorem aux_eq (h : IsName P (apply b β)) : aux b β P = apply b β := ite_eq_left h

theorem aux_mem (hb : b ∈ V) (hβ : β ∈ V) : aux b β P ∈ V := by
  unfold aux
  split_ifs
  exacts [apply_mem hb hβ, empty_mem V]

theorem aux_name (b β P : ZFSet.{u}) : IsName P (aux b β P) := by
  unfold aux
  split_ifs with h
  · exact h
  · exact isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim

theorem definable_aux (hb : b ∈ V) : DefinablePred V fun ρ ↦ ρ 3 = aux b (ρ 0) (ρ 1) := by
  have h : DefinablePred V fun ρ ↦
      (IsName (ρ 1) (apply b (ρ 0)) ∧ ρ 3 = apply b (ρ 0)) ∨
      (¬IsName (ρ 1) (apply b (ρ 0)) ∧ ρ 3 = ∅) := by zfdef [definable2_isName]
  refine h.of_iff fun ρ _ ↦ ?_
  by_cases h : IsName (ρ 1) (apply b (ρ 0)) <;> simp [aux, h]

end TopologyByExample.Forcing.PointProduct.Single
