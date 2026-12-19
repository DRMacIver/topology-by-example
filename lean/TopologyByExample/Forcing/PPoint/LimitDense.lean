/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Limit

/-!
# Density below a single member of the generic filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

/-- If an internal family of open sets all meet G, then they are all
dense below some one condition of G. -/
theorem simultaneous_dense {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} {G : Set ZFSet.{u}} {p I : ZFSet.{u}}
    (hG : IsGeneric Q G) (hp : p ∈ G) (hI : I ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hdown : ∀ i ∈ I, ∀ t, R i t → ∀ s, Q.Le s t → R i s)
    (hhit : ∀ i ∈ I, ∃ t ∈ G, R i t) :
    ∃ u ∈ G, Q.Le u p ∧ ∀ i ∈ I, ∀ v, Q.Le v u → ∃ t, Q.Le t v ∧ R i t := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  let openBelow (i v) := ∃ t ∈ Q.P, Q.Le t v ∧ R i t
  let blocked (u) := ∃ i ∈ I, ¬openBelow i u
  let good (u) := ∀ i ∈ I, ∀ v ∈ Q.P, Q.Le v u → openBelow i v
  have hle (i j : ℕ) := (Delta0Pred.pair_mem_const ht he Q.le_mem i j).toDefinable
  have hd : Definable2 V openBelow := DefinablePred.bex_const ht Q.P_mem
    ((hle 0 2).and (hR.reindex (fun | 0 => 1 | _ => 0)))
  have hb : Definable1 V blocked := DefinablePred.bex_const ht hI hd.not
  have hg : Definable1 V good := DefinablePred.ball_const ht hI
    (DefinablePred.ball_const ht Q.P_mem
      ((hle 0 2).imp (hd.reindex (fun | 0 => 1 | _ => 0))))
  obtain ⟨u, hu, h, hup⟩ := hG.meets_definable_denseBelow hp
    (Q := fun u ↦ blocked u ∨ good u) (hb.or hg) fun v hv _ ↦ by
    by_cases h : good v
    · exact ⟨v, hv, Q.le_refl _ hv, .inr h⟩
    unfold good at h
    push Not at h
    obtain ⟨i, hi, w, hw, hwv, hn⟩ := h
    exact ⟨w, hw, hwv, .inl ⟨i, hi, hn⟩⟩
  rcases h with ⟨i, hi, hn⟩ | hg
  · obtain ⟨t, ht, he⟩ := hhit i hi
    obtain ⟨v, hv, hvu, hvt⟩ := hG.directed hu ht
    exact (hn ⟨v, hG.subset hv, hvu, hdown i hi t he v hvt⟩).elim
  refine ⟨u, hu, hup, fun i hi v hv ↦ ?_⟩
  obtain ⟨t, -, h⟩ := hg i hi v hv.mem_left hv
  exact ⟨t, h⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- Lift simultaneous finite approximations in a prefix-generic extension
to a single ground condition. -/
theorem app_of_generic {G : Set ZFSet.{u}} (hb : k ⊆ β)
    (hd : Table (P S hβ) D) (hB : B ∈ M.carrier) (hr : r ∈ (P S hβ).P)
    (hG : IsGeneric (P S hk) G) (hg : restrict r k ∈ G)
    (ha : ∀ n ∈ ZFSet.omega, ∃ q, (P S hβ).Le q r ∧ restrict q k ∈ G ∧ Covers D q B n) :
    ∃ s, (P S hβ).Le s r ∧ App (P S hβ) D k s B := by
  let R (n t) := ∃ q ∈ (P S hβ).P, (P S hβ).Le q r ∧
    (P S hk).Le t (restrict q k) ∧ Covers D q B n
  have ht := M.model.trans
  have he := TransitiveModel.nonempty (M := M.carrier)
  have hrM := ht (P S hβ).P_mem hr
  have hle := ((Delta0Pred.pair_mem_const ht he (P S hβ).le_mem 1 0).toDefinable.spec hrM)
  have h₁ := ((definable_le_res (P S hk)).reindex
    (fun | 0 => 3 | 1 => 1 | _ => 0)).spec (csIter_mem_M S hk)
  have h₂ := ((definable_covers hd.mem).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hB
  have hR : Definable2 M.carrier R :=
    DefinablePred.bex_const ht (P S hβ).P_mem (hle.and (h₁.and h₂))
  have hhit : ∀ n ∈ ZFSet.omega, ∃ t ∈ G, R n t := by
    intro n hn
    obtain ⟨q, hqr, hq, hc⟩ := ha n hn
    exact ⟨_, hq, q, hqr.mem_left, hqr, (P S hk).le_refl _ (hG.subset hq), hc⟩
  obtain ⟨u, -, hu, hh⟩ := simultaneous_dense hG hg TransitiveModel.omega_mem hR
    (fun _ _ _ ⟨q, hq, hqr, hle, hc⟩ _ hv ↦ ⟨q, hq, hqr, hv.trans hle, hc⟩) hhit
  refine ⟨_, (csIterConcat_props S hk hβ hb hu.mem_left hr hu).2.2.1,
    app_concat hb hr hu ?_⟩
  intro n hn v hv
  obtain ⟨t, htv, q, hq, hqr, htq, hc⟩ := hh n hn v hv
  obtain ⟨-, heq, hwq, -⟩ := csIterConcat_props S hk hβ hb htq.mem_left hq htq
  exact ⟨_, hwq.trans hqr, heq.symm ▸ htv, fun _ hi hin ↦ hd.mono hwq (hc _ hi hin)⟩

end TopologyByExample.Forcing.PPointLimit
