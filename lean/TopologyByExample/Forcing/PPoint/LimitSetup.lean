/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitChoice
public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.PPoint.LimitState

/-!
# Data for the preservation construction at a limit

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w i F : ZFSet.{u}}

/-- A cofinal choice of prefix stages together with one diagonal set
and the reflection and preservation hypotheses for all the steps. -/
structure Setup (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (U D k₀ p B θ N w : ZFSet.{u}) : Prop where
  proper : CSIterAllProper M S
  point : IsPPointIn M.carrier U
  earlier : Earlier S hβ U
  colour : OneColour S hβ D U k₀ p
  model : Model M.carrier θ N
  power : TransitiveModel.powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ
  carrier : (P S hβ).P ∈ N
  order : (P S hβ).le ∈ N
  closed : Closed N (P S hβ) β (TransitiveModel.powersetIn M.carrier ZFSet.omega) D U
  diagonal : Diagonal N U B
  initial : App (P S hβ) D k₀ p B
  start : p ∈ N
  mem : w ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) w
  zero : apply w (zfNat 0) = k₀
  inc : ∀ i : ℕ, apply w (zfNat i) ∈ apply w (zfNat (i+1))
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ apply w (zfNat i)

namespace Setup

variable (H : Setup S hβ U D k₀ p B θ N w)

/-- The ith prefix stage. -/
abbrev stage (w : ZFSet.{u}) (i : ℕ) := apply w (zfNat i)

include H

theorem info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain H.func (zfNat_mem_omega i))

theorem index (i : ℕ) : stage w i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (H.info i).2)

theorem sub (i : ℕ) : stage w i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (H.info i).2

theorem grow (i : ℕ) : stage w i ⊆ stage w (i+1) :=
  ((csIter_isOrdinal S hβ).mem (H.info (i+1)).2).isTransitive _ (H.inc i)

theorem mono {i j : ℕ} (hij : i ≤ j) : stage w i ⊆ stage w j := by
  induction hij with
  | refl => exact fun _ h ↦ h
  | @step j _ ih => exact fun _ h ↦ H.grow j (ih h)

theorem base (i : ℕ) : k₀ ⊆ stage w i := by
  have heq : stage w 0 = k₀ := H.zero
  rw [← heq]
  exact H.mono (Nat.zero_le _)

theorem entry (i : ℕ) : ZFSet.pair (zfNat i) (stage w i) ∈ w :=
  pair_apply_mem (isFunction_of_isFunc H.func) ((dom_eq_of_isFunc H.func).symm ▸ zfNat_mem_omega i)

/-- The pool of possible label relations. -/
abbrev Pool (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) :=
  TransitiveModel.powersetIn M.carrier (ZFSet.prod (P S hβ).P (P S hβ).P)

omit H in
theorem pool_mem (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) :
    Pool S hβ ∈ M.carrier := TransitiveModel.powersetIn_mem
  (TransitiveModel.prod_mem (P S hβ).P_mem (P S hβ).P_mem)

theorem initial_state :
    ∃ q ∈ (P S hβ).P, ∃ F ∈ Pool S hβ, IsNGenericIn M.carrier (P S (H.index 0)) N q ∧
      (P S (H.index 0)).Le q (restrict p (stage w 0)) ∧
      Valid (P S hβ) D B N p (stage w 0) ∅ q F := by
  have hi := H.index 0
  have hk := (H.info 0).1
  obtain ⟨hP, hL, hpow⟩ := csIter_reflect_stage S H.model.mem H.model.regular hβ H.power
    H.model.elem H.carrier H.order hi (H.sub 0) hk
  have hp := H.colour.condition
  have hprop := csIter_isProper_of_shelahIH S hi (csIter_shelah_extension S H.proper hi)
  obtain ⟨q, -, hq, hh⟩ := hprop _ H.model.mem H.model.regular H.model.large hpow _ H.model.elem
    hP hL _ (res_mem hi hp) (H.model.restrict_mem H.start hk)
  have ha : App (P S hβ) D (stage w 0) p B := by
    rw [show stage w 0 = k₀ from H.zero]
    exact H.initial
  obtain ⟨F, hf, hv⟩ := valid_start (H.sub 0) hp H.start ha hq
  exact ⟨q, (lift_le hβ (H.sub 0) hq).mem_left, F, hf, hh, hq, hv⟩

end Setup

end TopologyByExample.Forcing.PPointLimit
