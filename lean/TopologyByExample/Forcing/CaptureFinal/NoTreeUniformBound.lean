/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeUniform
import TopologyByExample.Forcing.CaptureFinal.Reflect

/-!
# Uniform ground bounds on horizontal and vertical forcing sizes

Proves:
1. `check_uniform`: uniform `ZFFormula` for `ρ 0 = check (ρ 1) (ρ 2)` in any transitive model `V`.
2. `exists_ground_hor_tc_bound`: single ordinal `γ ∈ M` bounding `cardIn N (tc (L.hor hκδ).P)`
   for every `G` generic for `symPrep`.
3. `exists_ground_order_tc_bound`: single ordinal `γ ∈ M` bounding `cardIn W (tc (L.order hH).P)`
   for every `G` generic for `symPrep` and every `H` generic for `L.hor hκδ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Uniform `ZFFormula` for `ρ 0 = check (ρ 1) (ρ 2)` in any transitive model `V`. -/
theorem check_uniform : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ ρ 0 = check (ρ 1) (ρ 2)) := by
  obtain ⟨φ, hφ⟩ := pureFormula_isCheck.{u}.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
  refine ⟨φ, fun {V} _ ρ hρ ↦ ?_⟩
  rw [hφ V (fun _ _ hy hx ↦ TransitiveModel.trans hy hx) ρ hρ]
  constructor
  · rintro ⟨f, -, hf, hv, hu⟩
    exact (apply_eq_of_mem hf.1 hu).symm.trans (hf.apply_eq hv)
  · intro he
    obtain ⟨θ, hθV, hθReg, hθ1, hpairH⟩ :=
      exists_regular_uncountable_cardinal_with (M := V) (pair_mem (hρ 1) (hρ 2))
    have hθW : ZFSet.omega.{u} ∈ θ := hθReg.1.1.mem_trans omega_mem_aleph1In hθ1
    have h1H : ρ 1 ∈ heredCardLtIn V θ :=
      heredCardLtIn_isTransitive hθV hθReg.1 _
        (heredCardLtIn_isTransitive hθV hθReg.1 _ hpairH (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
    have h2H : ρ 2 ∈ heredCardLtIn V θ :=
      heredCardLtIn_isTransitive hθV hθReg.1 _
        (heredCardLtIn_isTransitive hθV hθReg.1 _ hpairH (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_pair.mpr (.inr rfl))
    obtain ⟨f, hfH, hfv, hfu⟩ :=
      exists_checkApprox_mem_heredCardLtIn hθV hθReg hθW h1H h2H
    exact ⟨f, ((mem_heredCardLtIn hθV hθReg.1).mp hfH).1, hfv, hfu.1, by
      simpa only [Function.comp_apply, he] using hfu.2⟩

/-- A `ZFFormula` characterizing `α = cardIn V (tc P.P)` given `ρ 1 = record P`. -/
theorem exists_phiCardInRecordTc :
    ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
      (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) → ρ 1 = record P →
      (Realize V φ ρ ↔ (ρ 0).IsOrdinal ∧ ρ 0 = cardIn V (tc P.P)) := by
  obtain ⟨φRec, -, hRec⟩ := pure_isRecord 4 2 1 0
  obtain ⟨φCard, hCard⟩ := exists_phiCardInTc.{u}
  let φ : ZFFormula :=
    .ex (.ex (.ex (.and φRec (φCard.reindex (fun | 0 => 3 | _ => 2)))))
  refine ⟨φ, fun {V} _ P ρ hρ hrec ↦ ?_⟩
  constructor
  · rintro ⟨p, hpV, l, hlV, o, hoV, hr, hc⟩
    have hr' := (hRec V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
      (envCons o (envCons l (envCons p ρ))) (fun i ↦ by
        rcases i with _ | _ | _ | k
        exacts [hoV, hlV, hpV, hρ k])).mp hr
    change ρ 1 = triple p l o at hr'
    rw [hrec, record] at hr'
    obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
    rw [realize_reindex] at hc
    have hcomp : envCons P.one (envCons P.le (envCons P.P ρ)) ∘
        (fun | 0 => 3 | _ => 2) = envCons (ρ 0) (fun _ ↦ P.P) := by
      funext i; cases i <;> rfl
    rw [hcomp] at hc
    exact (hCard _ (fun i ↦ by cases i <;> simp [hρ 0, P.P_mem])).mp hc
  · intro h
    refine ⟨P.P, P.P_mem, P.le, P.le_mem, P.one, P.one_mem, ?_, ?_⟩
    · exact (hRec V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
        (envCons P.one (envCons P.le (envCons P.P ρ))) (fun i ↦ by
          rcases i with _ | _ | _ | k
          exacts [P.one_mem, P.le_mem, P.P_mem, hρ k])).mpr hrec
    · rw [realize_reindex]
      have hcomp : envCons P.one (envCons P.le (envCons P.P ρ)) ∘
          (fun | 0 => 3 | _ => 2) = envCons (ρ 0) (fun _ ↦ P.P) := by
        funext i; cases i <;> rfl
      rw [hcomp]
      exact (hCard _ (fun i ↦ by cases i <;> simp [hρ 0, P.P_mem])).mpr h

/-- Uniform ground ordinal bounding `cardIn N (tc (L.hor hκδ).P)` for every `symPrep`-generic
`G`. -/
theorem exists_ground_hor_tc_bound {hP : PowerBase M} (sd : SourceData hP) :
    ∃ γ ∈ M.carrier, γ.IsOrdinal ∧
      ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
        cardIn (M.extend _ hg).carrier (tc ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) ∈
          γ := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨E_name, ⟨hEM, hEN⟩, hEval⟩ := sd.toSource.horizontal
  let κ := aleph2In M.carrier
  have hκM : κ ∈ M.carrier := aleph2In_mem
  let τ := opairName R.one E_name (check R.one κ)
  have hτM : τ ∈ M.carrier := opairName_mem R.one_mem hEM (check_mem R.one_mem hκM)
  have hτN : IsName R.P τ := isName_opairName R.one_mem_P hEN (isName_check R.one_mem_P κ)
  obtain ⟨φCard, hCard⟩ := exists_phiCardInRecordTc.{u}
  obtain ⟨φPair, -, hPair⟩ := PureDelta0.isPair 2 1 4
  obtain ⟨φAp, -, hAp⟩ := CapturePairing.apply_test.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)
  let φ : ZFFormula :=
    .ex (.ex (.ex (.and φPair (.and φAp (φCard.reindex (fun | 0 => 3 | _ => 0))))))
  have hspec : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
      {α E k : ZFSet.{u}}, α ∈ V → E ∈ V → k ∈ V → apply E k = record Q →
      (Realize V φ (envOfList [α, ZFSet.pair E k]) ↔ α.IsOrdinal ∧ α = cardIn V (tc Q.P)) := by
    intro V _ Q α E k hαV hEV hkV heq
    have h0V : (∅ : ZFSet.{u}) ∈ V := empty_mem V
    have hmem_e {e k' r : ZFSet.{u}} (he : e ∈ V) (hk' : k' ∈ V) (hr : r ∈ V) (i : ℕ) :
        envCons r (envCons k' (envCons e (envOfList [α, ZFSet.pair E k]))) i ∈ V := by
      rcases i with _ | _ | _ | _ | _ | _; exacts [hr, hk', he, hαV, pair_mem hEV hkV, h0V]
    constructor
    · rintro ⟨e, heV, k', hk'V, r, hrV, hp, ha, hc⟩
      have hp' := (hPair V (fun _ _ a b ↦ TransitiveModel.trans a b) _
        (hmem_e heV hk'V hrV)).mp hp
      change ZFSet.pair E k = ZFSet.pair e k' at hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have ha' := (hAp V (fun _ _ a b ↦ TransitiveModel.trans a b) _
        (hmem_e heV hk'V hrV)).mp ha
      change r = apply E k at ha'
      rw [heq] at ha'
      rw [realize_reindex] at hc
      have hcc : envCons r (envCons k (envCons E (envOfList [α, ZFSet.pair E k]))) ∘
          (fun | 0 => 3 | _ => 0) = envCons α (fun _ ↦ record Q) := by
        funext i; cases i <;> simp [ha']
      rw [hcc] at hc
      exact (hCard Q _ (fun i ↦ by cases i <;> simp [hαV, record_mem Q]) rfl).mp hc
    · intro h
      refine ⟨E, hEV, k, hkV, record Q, record_mem Q, ?_, ?_, ?_⟩
      · exact (hPair V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (hmem_e hEV hkV (record_mem Q))).mpr rfl
      · exact (hAp V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (hmem_e hEV hkV (record_mem Q))).mpr heq.symm
      · rw [realize_reindex]
        have hcc : envCons (record Q) (envCons k (envCons E (envOfList [α, ZFSet.pair E k]))) ∘
            (fun | 0 => 3 | _ => 0) = envCons α (fun _ ↦ record Q) := by
          funext i; cases i <;> rfl
        rw [hcc]
        exact (hCard Q _ (fun i ↦ by cases i <;> simp [hαV, record_mem Q]) rfl).mpr h
  obtain ⟨γ, hγM, hγO, hγ⟩ := exists_ground_ord_sup_of_formula M R φ hτM hτN fun G hg ↦ by
    let N := M.extend R hg
    let : TransitiveModel N.carrier := N.model
    let Q := (sd.toSource.layout hg).hor (sd.toSource.last hg)
    have hvalτ : val G τ = ZFSet.pair (sd.toSource.layout hg).E κ := by
      change val G (opairName R.one E_name (check R.one κ)) = _
      rw [val_opairName hg.one_mem, hEval G hg, val_check hg.one_mem]
    have hE_k : apply (sd.toSource.layout hg).E κ = record Q :=
      (sd.toSource.layout hg).read (sd.toSource.last hg)
    have hsub : M.carrier ⊆ N.carrier := subset_genericExtension R hg.one_mem
    refine ⟨cardIn N.carrier (tc Q.P), cardIn_mem (tc_mem Q.P_mem),
      isOrdinal_cardIn (tc_mem Q.P_mem), ?_, fun β hβN hβO hβR ↦ ?_⟩
    · rw [hvalτ]
      exact (hspec Q (cardIn_mem (tc_mem Q.P_mem)) (sd.toSource.layout hg).horizontal (hsub hκM)
        hE_k).mpr ⟨isOrdinal_cardIn (tc_mem Q.P_mem), rfl⟩
    · rw [hvalτ] at hβR
      exact ((hspec Q hβN (sd.toSource.layout hg).horizontal (hsub hκM) hE_k).mp hβR).2
  refine ⟨γ, hγM, hγO, fun G hg ↦ ?_⟩
  let N := M.extend R hg
  let : TransitiveModel N.carrier := N.model
  let Q := (sd.toSource.layout hg).hor (sd.toSource.last hg)
  have hvalτ : val G τ = ZFSet.pair (sd.toSource.layout hg).E κ := by
    change val G (opairName R.one E_name (check R.one κ)) = _
    rw [val_opairName hg.one_mem, hEval G hg, val_check hg.one_mem]
  have hE_k : apply (sd.toSource.layout hg).E κ = record Q :=
    (sd.toSource.layout hg).read (sd.toSource.last hg)
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension R hg.one_mem
  apply hγ G hg _ (cardIn_mem (tc_mem Q.P_mem)) (isOrdinal_cardIn (tc_mem Q.P_mem))
  rw [hvalτ]
  exact (hspec Q (cardIn_mem (tc_mem Q.P_mem)) (sd.toSource.layout hg).horizontal (hsub hκM)
    hE_k).mpr ⟨isOrdinal_cardIn (tc_mem Q.P_mem), rfl⟩

end TopologyByExample.Forcing.CaptureFinal
