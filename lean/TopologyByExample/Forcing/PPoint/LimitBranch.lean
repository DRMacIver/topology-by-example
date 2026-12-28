/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitChoice
public import TopologyByExample.Forcing.PPoint.LimitState

/-!
# An antichain carrying the new continuations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- A new label for the prefix t, extending one that was available
over some weaker prefix. -/
def Next (Q : ForcingPoset V) (D B N p k l n q F t s : ZFSet.{u}) : Prop :=
  Q.Le t q ∧ Q.Le t (restrict s k) ∧ s ∈ N ∧ Q.Le s p ∧ Covers D s B n ∧ App Q D l s B ∧
    ∃ a ∈ Q.P, ∃ r ∈ Q.P, Q.Le t a ∧ a = restrict a k ∧ ZFSet.pair a r ∈ F ∧ Q.Le s r

theorem def_next (Q : ForcingPoset V) {D B N p k l n q F : ZFSet.{u}}
    (hd : D ∈ V) (hb : B ∈ V) (hN : N ∈ V) (hp : p ∈ V) (hk : k ∈ V)
    (hl : l ∈ V) (hn : n ∈ V) (hq : q ∈ V) (hf : F ∈ V) :
    Definable2 V (Next Q D B N p k l n q F) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have h₁ := ((Q.delta0_le 1 0).spec hq).toDefinable
  have h₂ := ((definable_le_res Q).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hk
  have h₃ := DefinablePred.mem_const hN 1
  have h₄ := ((Q.delta0_le 2 0).spec hp).toDefinable
  have h₅ := (((definable_covers hd).reindex (fun | 0 => 3 | 1 => 0 | _ => 1)).spec hb).spec hn
  have h₆ := (((definable_app Q hd).reindex (fun | 0 => 0 | 1 => 3 | _ => 1)).spec hl).spec hb
  have h₇ := Delta0Pred.bex_const ht Q.P_mem (Delta0Pred.bex_const ht Q.P_mem
    ((Q.delta0_le 2 1).and (((Delta0Pred.isRestrict ht he 2 0 2).spec hk).and
      ((Delta0Pred.pair_mem_const ht he hf 1 0).and (Q.delta0_le 3 0)))))
  exact h₁.and (h₂.and (h₃.and (h₄.and (h₅.and (h₆.and h₇.toDefinable)))))

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N F n k₀ : ZFSet.{u}}

/-- The good labelled prefixes are dense below the current master. -/
theorem OneColour.next_dense (h : OneColour S hβ D U k₀ p)
    (hu : IsPPointIn M.carrier U) (hproper : CSIterAllProper M S) (he : Earlier S hβ U)
    (hm : Model M.carrier θ N)
    (hc : Closed N (P S hβ) β (TransitiveModel.powersetIn M.carrier ZFSet.omega) D U)
    (hd : Diagonal N U B) (hkN : k ∈ N) (hkn : k ∈ β) (hlN : l ∈ N) (hln : l ∈ β)
    (hl₀ : k₀ ⊆ l) (hn : n ∈ ZFSet.omega)
    (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hv : Valid (P S hβ) D B N p k n q F) (ht : (P S hk).Le t q) :
    ∃ w, (P S hk).Le w t ∧ ∃ s ∈ (P S hβ).P,
      Next (P S hβ) D B N p k l (insert n n) q F w s := by
  have hb := (csIter_isOrdinal S hβ).isTransitive _ hkn
  obtain ⟨a, ha, r, hr, har⟩ := (dense_iff hk hb hq.1).mp hv.dense _ ht
  have hq' := ha.trans ht
  have ha' := lift_le hβ hb ha
  obtain ⟨haR, hrN, hrp, -, app⟩ := hv.labels a ha'.mem_left r hr har
  have har' := (csIter_le_iff_of_mem S hk hβ hb ha.mem_left (res_mem hk hr)).mp haR
  obtain ⟨G, hG, hag⟩ := exists_generic M (P S hk) ha.mem_left
  obtain ⟨s, hsg, hsN, hsr, hs, happ⟩ := h.choose_next hu hproper he hm hc hd
    hkN hkn hlN hln hl₀ hrN hrp hq hG (hG.upward hag hq.1 hq')
    (hG.upward hag har'.mem_right har') app (ZFSet.omega_succ hn)
  obtain ⟨w, -, hwa, hws⟩ := hG.directed hag hsg
  exact ⟨w, hwa.trans ha, s, hsr.mem_left, lift_le hβ hb (hwa.trans hq'),
    lift_le hβ hb hws, hsN, hsr.trans hrp, hs, happ, a, ha'.mem_left, r, hr,
    lift_le hβ hb hwa, (res_self ha.mem_left).symm, har, hsr⟩

/-- Thin a definable dense set of labelled conditions to a predense antichain. -/
theorem labelled_antichain {C : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M.carrier R) (hC : C ∈ M.carrier) (hq : q ∈ (P S hk).P)
    (hd : ∀ t, (P S hk).Le t q → ∃ w, (P S hk).Le w t ∧ ∃ s ∈ C, R w s) :
    ∃ A ∈ M.carrier, (P S hk).IsAntichain A ∧ IsPredenseBelow (P S hk) A q ∧
      (∀ a ∈ A, (P S hk).Le a q) ∧ ∃ f ∈ M.carrier, ZFSet.IsFunc A C f ∧
        ∀ a ∈ A, R a (apply f a) := by
  let T := P S hk
  let X := ZFSet.sep (fun w ↦ T.Le w q ∧ ∃ s ∈ C, R w s) T.P
  have ht := M.model.trans
  have hX : X ∈ M.carrier := by
    refine TransitiveModel.sep_mem_of_definable ?_ T.P_mem
    exact ((T.delta0_le 1 0).spec (ht T.P_mem hq)).toDefinable.and
      (DefinablePred.bex_const ht hC (hR.reindex (fun | 0 => 1 | _ => 0)))
  obtain ⟨A, ha, has, hall⟩ := exists_max_antichain_in_subset T hX ZFSet.sep_subset
  obtain ⟨ha, han⟩ := (mem_antichainsIn T).mp ha
  refine ⟨A, ha, han, ?_, fun a h ↦ (ZFSet.mem_sep.mp (has h)).2.1, ?_⟩
  · intro t ht
    obtain ⟨w, hw, hs⟩ := hd t ht
    obtain ⟨a, ha, v, hv, hvw, hva⟩ := hall w
      (ZFSet.mem_sep.mpr ⟨hw.mem_left, hw.trans ht, hs⟩)
    exact ⟨a, ha, v, hv, hvw.trans hw, hva⟩
  exact exists_selector_of_definable ha hC hR (fun _ h ↦ (ZFSet.mem_sep.mp (has h)).2.2)

end TopologyByExample.Forcing.PPointLimit
