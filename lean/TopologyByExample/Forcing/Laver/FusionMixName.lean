/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.Fusion

/-!
# Mixing Laver names over a fixed antichain

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterMix

/-- A branch prescribes the named tree on its active coordinates and the top name elsewhere. -/
def Entry (p ξ σ : ZFSet.{u}) : Prop :=
  ZFSet.pair ξ σ ∈ p ∨ (ξ ∉ dom p ∧ σ = check ∅ (finSeqs ZFSet.omega))

/-- A function supplies just one prescribed entry at each coordinate. -/
theorem Entry.unique {p ξ σ τ : ZFSet.{u}} (hp : IsFunction p)
    (hs : Entry p ξ σ) (ht : Entry p ξ τ) : σ = τ := by
  rcases hs with hs | ⟨hn, rfl⟩ <;> rcases ht with ht | ⟨hm, rfl⟩
  · exact hp.2 _ _ _ hs ht
  · exact (hm (mem_dom.mpr ⟨_, hs⟩)).elim
  · exact (hn (mem_dom.mpr ⟨_, ht⟩)).elim
  · rfl

/-- Prescription of a branch entry is first-order in the ground model. -/
theorem definable_entry {M : Set ZFSet.{u}} [TransitiveModel M] (i j k : ℕ) :
    DefinablePred M (fun ρ => Entry (ρ i) (ρ j) (ρ k)) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have htop : check ∅ (finSeqs ZFSet.omega) ∈ M :=
    check_mem (TransitiveModel.empty_mem M) (finSeqs_mem_of_mem TransitiveModel.omega_mem)
  exact ((Delta0Pred.pair_mem ht hn j k i).toDefinable.or
    ((Delta0Pred.mem_dom ht hn j i).toDefinable.not.and
      ((Delta0Pred.eq hn (k + 1) 0).spec htop).toDefinable)).of_iff fun _ _ => Iff.rfl

/-- Mix a functional prescription of nice names over an internal antichain, retaining
a nice name in the original name pool. -/
theorem mixName (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅)
    {A : ZFSet.{u}} (hAM : A ∈ M.carrier) (ha : P.IsAntichain A)
    {pick : ZFSet.{u} → ZFSet.{u} → Prop} (hpick : Definable2 M.carrier pick)
    (huniq : ∀ a ∈ A, ∀ σ τ, pick a σ → pick a τ → σ = τ) :
    let B := laverNiceB M.carrier P.P P.le
    ∃ τ ∈ B, ∀ a ∈ A, ∀ σ ∈ B, pick a σ → ForcesEq P a τ σ := by
  let B := laverNiceB M.carrier P.P P.le
  let U := finSeqsCkImg M.carrier
  have hU := finSeqsCkImg_mem M.carrier
  have hB := laverNiceB_mem P.P_mem P.le_mem
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  let μ := ZFSet.sep (fun z => ∃ π ∈ U, ∃ w ∈ P.P, z = ZFSet.pair π w ∧
      ∃ a ∈ A, ∃ σ ∈ B, pick a σ ∧ ∃ s ∈ P.P, ZFSet.pair π s ∈ σ ∧
        P.Le w a ∧ P.Le w s) (ZFSet.prod U P.P)
  have hμM : μ ∈ M.carrier := by
    have h := DefinablePred.bex_const ht hU (DefinablePred.bex_const ht P.P_mem
      ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
        (DefinablePred.bex_const ht hAM (DefinablePred.bex_const ht hB
          ((hpick.reindex (fun | 0 => 1 | _ => 0)).and
            (DefinablePred.bex_const ht P.P_mem
              ((Delta0Pred.pair_mem ht hn 4 0 1).toDefinable.and
                ((P.delta0_le 3 2).toDefinable.and (P.delta0_le 3 0).toDefinable))))))))
    exact TransitiveModel.sep_mem_of_definable (h.of_iff fun _ _ => by
      simp only [B, U, Function.comp_apply, envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hU P.P_mem)
  have hμN : IsName P.P μ := isName_iff.mpr fun z hz => by
    obtain ⟨hz', _⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨π, hπ, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz'
    obtain ⟨s, _, rfl⟩ := mem_finSeqsCkImg.mp hπ
    exact ⟨_, w, rfl, hw, isName_check (hOne ▸ P.one_mem_P) s⟩
  obtain ⟨τ, hτ, hτval⟩ := exists_laverNiceB_equiv M P hOne hμM hμN
  refine ⟨τ, hτ, fun a haA σ hσ hσa => ?_⟩
  rw [forcesEq_iff_forall_generic M P (ha.1 haA) (ht hB hτ) (ht hB hσ)
    (isName_of_mem_laverNiceB P hOne hτ) (isName_of_mem_laverNiceB P hOne hσ)]
  intro G hG haG
  rw [hτval G hG]
  ext y
  rw [ZFSet.mem_inter, mem_val, mem_val]
  constructor
  · rintro ⟨⟨π, w, hπw, hwG, rfl⟩, _⟩
    obtain ⟨_, _, _, _, _, heq, b, hb, σ', _, hσ'b, s, _, hπs, hwb, hws⟩ :=
      ZFSet.mem_sep.mp hπw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hbG := hG.upward hwG (ha.1 hb) hwb
    have hba : b = a := by
      by_contra hne
      obtain ⟨v, hvG, hvb, hva⟩ := hG.directed hbG haG
      exact ha.2 b hb a haA hne ⟨v, hG.subset hvG, hvb, hva⟩
    subst b
    obtain rfl := huniq a haA _ _ hσ'b hσa
    exact ⟨π, s, hπs, hG.upward hwG hws.mem_right hws, rfl⟩
  · rintro ⟨π, s, hπs, hsG, rfl⟩
    obtain ⟨w, hwG, hwa, hws⟩ := hG.directed haG hsG
    have hπ := (ZFSet.pair_mem_prod.mp (((mem_laverNiceB P.P_mem).mp hσ).2.1 hπs)).1
    refine ⟨⟨π, w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hπ, hG.subset hwG⟩,
      π, hπ, w, hG.subset hwG, rfl, a, haA, σ, hσ, hσa, s, hG.subset hsG, hπs,
      hwa, hws⟩, hwG, rfl⟩, ?_⟩
    obtain ⟨t, ht, rfl⟩ := mem_finSeqsCkImg.mp hπ
    rwa [val_check (show (∅ : ZFSet.{u}) ∈ G from hOne ▸ hG.one_mem)]

end TopologyByExample.Forcing.LaverIterMix
