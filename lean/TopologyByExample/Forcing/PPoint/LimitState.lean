/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCofinal

/-!
# States in the countable support construction

A partial relation F labels a dense set of prefixes by continuations
in the elementary submodel. Compatible prefixes must carry the same
label. Each step fixes the next label densely already at the old stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- Density in a prefix order, expressed entirely in the full order. -/
def PrefixDense (Q : ForcingPoset V) (k q : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∀ x ∈ Q.P, x = restrict x k → Q.Le x q →
    ∃ t ∈ Q.P, t = restrict t k ∧ Q.Le t x ∧ R t

/-- Compatible prefixes give the same continuation. -/
def Agree (Q : ForcingPoset V) (F : ZFSet.{u}) : Prop :=
  ∀ t ∈ Q.P, ∀ s ∈ Q.P, ZFSet.pair t s ∈ F →
    ∀ v ∈ Q.P, ∀ r ∈ Q.P, ZFSet.pair v r ∈ F → Q.Compat t v → s = r

/-- Each label is a continuation with the required finite decisions. -/
def Labels (Q : ForcingPoset V) (D B N p k n F : ZFSet.{u}) : Prop :=
  ∀ t ∈ Q.P, ∀ s ∈ Q.P, ZFSet.pair t s ∈ F →
    Q.Le t (restrict s k) ∧ s ∈ N ∧ Q.Le s p ∧ Covers D s B n ∧ App Q D k s B

/-- A dense consistent supply of approximations. -/
structure Valid (Q : ForcingPoset V) (D B N p k n q F : ZFSet.{u}) : Prop where
  dense : PrefixDense Q k q (fun t ↦ ∃ s ∈ Q.P, ZFSet.pair t s ∈ F)
  agree : Agree Q F
  labels : Labels Q D B N p k n F

/-- A prefix t already determines s as the next label. -/
def Seal (Q : ForcingPoset V) (l q' F' t s : ZFSet.{u}) : Prop :=
  ∀ v ∈ Q.P, v = restrict v l → Q.Le v q' → Q.Le v t → ZFSet.pair v s ∈ F'

/-- A dense set of old prefixes determines the next continuation and
makes it refine a current one. -/
def Progress (Q : ForcingPoset V) (k l q F q' F' : ZFSet.{u}) : Prop :=
  PrefixDense Q k q fun t ↦ ∃ a ∈ Q.P, ∃ r ∈ Q.P, ∃ s ∈ Q.P,
    Q.Le t a ∧ a = restrict a k ∧ ZFSet.pair a r ∈ F ∧ Q.Le s r ∧ Seal Q l q' F' t s

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N F F' n q' a v : ZFSet.{u}}

theorem dense_iff (hk : k ∈ insert κ κ) (hb : k ⊆ β) (hq : q ∈ (P S hk).P)
    {R : ZFSet.{u} → Prop} :
    PrefixDense (P S hβ) k q R ↔ ∀ x, (P S hk).Le x q → ∃ t, (P S hk).Le t x ∧ R t := by
  constructor
  · intro h x hx
    obtain ⟨hp, hr⟩ := (prefix_iff (S := S) (hβ := hβ) hk hb).mp hx.mem_left
    obtain ⟨t, ht, he, hl, hh⟩ := h x hp hr (lift_le hβ hb hx)
    have ht' := (prefix_iff (S := S) (hβ := hβ) hk hb).mpr ⟨ht, he⟩
    exact ⟨t, (csIter_le_iff_of_mem S hk hβ hb ht' hx.mem_left).mp hl, hh⟩
  intro h x hx hr hl
  have hx' := (prefix_iff (S := S) (hβ := hβ) hk hb).mpr ⟨hx, hr⟩
  obtain ⟨t, ht, hh⟩ := h x ((csIter_le_iff_of_mem S hk hβ hb hx' hq).mp hl)
  exact ⟨t, (lift_le hβ hb ht).mem_left, (res_self ht.mem_left).symm, lift_le hβ hb ht, hh⟩

/-- The initial approximation uses the same label on every prefix. -/
theorem valid_start (hb : k ⊆ β) (hp : p ∈ (P S hβ).P) (hpn : p ∈ N)
    (ha : App (P S hβ) D k p B) (hq : (P S hk).Le q (restrict p k)) :
    ∃ F ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod (P S hβ).P (P S hβ).P),
      Valid (P S hβ) D B N p k ∅ q F := by
  let T := ZFSet.sep (fun t ↦ (P S hk).Le t q) (P S hk).P
  let F := ZFSet.prod T ({p} : ZFSet.{u})
  have ht := M.model.trans
  have hqM := ht (P S hk).P_mem hq.mem_left
  have hT : T ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((((P S hk).delta0_le 1 0).spec hqM).toDefinable.of_iff fun _ _ ↦ Iff.rfl) (P S hk).P_mem
  have hP := (P S hβ).P_mem
  have hF : F ∈ M.carrier := TransitiveModel.prod_mem hT
    (TransitiveModel.singleton_mem (ht hP hp))
  have hs : F ⊆ ZFSet.prod (P S hβ).P (P S hβ).P := by
    intro z hz
    obtain ⟨t, ht, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp hs
    exact ZFSet.pair_mem_prod.mpr ⟨(lift_le hβ hb (ZFSet.mem_sep.mp ht).2).mem_left, hp⟩
  refine ⟨F, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hP hP)).mpr
    ⟨hF, hs⟩, ?_, ?_, ?_⟩
  · apply (dense_iff hk hb hq.mem_left).mpr
    exact fun t ht ↦ ⟨t, (P S hk).le_refl _ ht.mem_left, p, hp,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ht.mem_left, ht⟩, ZFSet.mem_singleton.mpr rfl⟩⟩
  · intro t _ s _ hs v _ r _ hr _
    exact (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hs).2).trans
      (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hr).2).symm
  intro t _ s _ hs
  obtain ⟨ht, hs⟩ := ZFSet.pair_mem_prod.mp hs
  have he := ZFSet.mem_singleton.mp hs
  subst s
  exact ⟨lift_le hβ hb ((ZFSet.mem_sep.mp ht).2.trans hq), hpn, (P S hβ).le_refl _ hp,
    fun i _ hi ↦ (ZFSet.notMem_empty i hi).elim, ha⟩

end TopologyByExample.Forcing.PPointLimit
