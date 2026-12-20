/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Reading initial segments of a name over a shorter generic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {G : Set ZFSet.{u}}

/-- The ground conditions whose projections lie in the generic filter form
a set in the prefix extension. -/
theorem fibre_mem (hβ : β ∈ insert κ κ) (hG : IsGeneric (P S hk) G) :
    ZFSet.sep (fun q ↦ restrict q k ∈ G) (P S hβ).P ∈ (M.extend _ hG).carrier := by
  let V := (M.extend _ hG).carrier
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hΓ : genericSet (P S hk) G ∈ V := genericSet_mem_genericExtension _ hG.toIsFilter
  refine TransitiveModel.sep_mem_of_definable ?_ (hsub (P S hβ).P_mem)
  refine (((Delta0Pred.bex_const ht hΓ (Delta0Pred.isRestrict ht he 2 1 0)).spec
    (hsub (csIter_mem_M S hk))).toDefinable).of_iff fun ρ _ ↦ ?_
  change (∃ x ∈ genericSet (P S hk) G, x = restrict (ρ 0) k) ↔ _
  simp only [exists_eq_right, mem_genericSet hG.subset]

theorem Decisions.in_fibre (h : Decisions (P S hβ) D E) (hb : k ⊆ β)
    (hG : IsGeneric (P S hk) G) (hr : r ∈ (P S hβ).P) (hg : restrict r k ∈ G)
    {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) :
    ∃ q, (P S hβ).Le q r ∧ restrict q k ∈ G ∧
      (ZFSet.pair q i ∈ D ∨ ZFSet.pair q i ∈ E) := by
  have ht := M.model.trans
  have he := TransitiveModel.nonempty (M := M.carrier)
  let R (t) := ∃ q ∈ (P S hβ).P, (P S hβ).Le q r ∧ t = restrict q k ∧
    (ZFSet.pair q i ∈ D ∨ ZFSet.pair q i ∈ E)
  have hrM := ht (P S hβ).P_mem hr
  have hiM := ht TransitiveModel.omega_mem hi
  have hle := (Delta0Pred.pair_mem_const ht he (P S hβ).le_mem 1 0).spec hrM
  have hres := (Delta0Pred.isRestrict ht he 1 0 2).spec (csIter_mem_M S hk)
  have hbit (X) (hx : X ∈ M.carrier) := (Delta0Pred.pair_mem_const ht he hx 1 0).spec hiM
  have hd : Definable1 M.carrier R := (Delta0Pred.bex_const ht (P S hβ).P_mem
    (hle.and (hres.and ((hbit _ h.yes.mem).or (hbit _ h.no.mem))))).toDefinable
  obtain ⟨t, htG, ⟨q, -, hqr, heq, hc⟩, -⟩ := hG.meets_definable_denseBelow hg hd
    fun t _ htr ↦ by
      obtain ⟨hw, hwt, hwr, -⟩ := csIterConcat_props S hk hβ hb htr.mem_left hr htr
      obtain ⟨q, hqw, hc⟩ := h.dense hw hi
      have hqt := csIter_le_restrict S hk hβ hqw
      rw [hwt] at hqt
      exact ⟨_, hqt.mem_left, hqt, q, hqw.mem_left, hqw.trans hwr, rfl, hc⟩
  exact ⟨q, hqr, heq ▸ htG, hc⟩

/-- An internal descending sequence deciding one more bit at each step. -/
theorem Decisions.sequence (h : Decisions (P S hβ) D E) (hb : k ⊆ β)
    (hG : IsGeneric (P S hk) G) (hr : r ∈ (P S hβ).P) (hg : restrict r k ∈ G) :
    ∃ f ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc ZFSet.omega (ZFSet.sep (fun q ↦ restrict q k ∈ G) (P S hβ).P) f ∧
      apply f ∅ = r ∧ ∀ i ∈ ZFSet.omega,
      (P S hβ).Le (apply f (insert i i)) (apply f i) ∧
      (ZFSet.pair (apply f (insert i i)) i ∈ D ∨ ZFSet.pair (apply f (insert i i)) i ∈ E) := by
  let V := (M.extend _ hG).carrier
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  let R (i a b) := (P S hβ).Le b a ∧ (ZFSet.pair b i ∈ D ∨ ZFSet.pair b i ∈ E)
  have hd : Definable3 V R :=
    ((Delta0Pred.pair_mem_const ht he (hsub (P S hβ).le_mem) 2 1).and
      ((Delta0Pred.pair_mem_const ht he (hsub h.yes.mem) 2 0).or
        (Delta0Pred.pair_mem_const ht he (hsub h.no.mem) 2 0))).toDefinable
  apply exists_sequence_of_definable (fibre_mem hβ hG) (ZFSet.mem_sep.mpr ⟨hr, hg⟩) hd
  intro i hi a ha
  obtain ⟨ha, hag⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨b, hba, hbg, hc⟩ := h.in_fibre hb hG ha hag hi
  exact ⟨b, ZFSet.mem_sep.mpr ⟨hba.mem_left, hbg⟩, hba, hc⟩

end TopologyByExample.Forcing.PPointLimit
