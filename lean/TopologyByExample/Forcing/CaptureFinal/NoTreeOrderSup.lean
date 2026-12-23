/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeOrderBound
import TopologyByExample.Forcing.CaptureFinal.Reflect

/-!
# Uniform ground bound on the vertical forcing `tc` cardinality

Combines `exists_phiSupForcedCard`, `isAtCut_uniform`, `pure_isRecord`, and
`exists_ground_ord_sup_of_formula` to prove `exists_ground_order_tc_bound`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Helper formula characterizing the least ordinal supremum `β` of `cardIn W (tc (L.order hH).P)`
forced over a horizontal poset `Q`. -/
private theorem exists_phiOrderSup :
    ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
      {β E T k c : ZFSet.{u}}, β ∈ V → E ∈ V → T ∈ V → k ∈ V → c ∈ V →
      apply E k = record Q → Q.one = ∅ →
      (∀ y ∈ V, IsAtCut markAll V E T k y ↔ y = c) →
      (Realize V φ (envOfList [β, triple E T k]) ↔
        β.IsOrdinal ∧
        (∀ q ∈ Q.P, ∀ α ∈ V, α.IsOrdinal →
          Forces Q exists_phiCardInRecordTc.{u}.choose q (envOfList [check Q.one α, c]) → α ∈ β) ∧
        ∀ β' ∈ β, ∃ q ∈ Q.P, ∃ α ∈ V, α.IsOrdinal ∧
          Forces Q exists_phiCardInRecordTc.{u}.choose q (envOfList [check Q.one α, c]) ∧
          ¬ α ∈ β') := by
  obtain ⟨φSup, hSup⟩ := exists_phiSupForcedCard.{u}
  obtain ⟨φCut, hCut⟩ := isAtCut_uniform.{u} markAll
  obtain ⟨φTr', -, hTr'⟩ := pure_isRecord 9 7 6 5
  obtain ⟨φAp', -, hAp'⟩ := CapturePairing.apply_test.reindex (fun | 0 => 7 | 1 => 5 | _ => 4)
  obtain ⟨φRec', -, hRec'⟩ := pure_isRecord 4 3 2 1
  refine ⟨.ex (.ex (.ex (.ex (.ex (.ex (.ex (.ex
    (.and φTr' (.and φAp' (.and φRec'
      (.and (φCut.reindex (fun | 0 => 7 | 1 => 6 | 2 => 5 | _ => 0))
        (φSup.reindex (fun | 0 => 8 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | _ => 10))))))))))))),
    ?_⟩
  intro V _ Q β E T k c hβV hEV hTV hkV hcV hEk hQ1 hcut_eq
  have h0V : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hmem_e {e t k' r p l o c' : ZFSet.{u}} (he : e ∈ V) (ht : t ∈ V) (hk' : k' ∈ V)
      (hr : r ∈ V) (hp : p ∈ V) (hl : l ∈ V) (ho : o ∈ V) (hc' : c' ∈ V) (i : ℕ) :
      envCons c' (envCons o (envCons l (envCons p (envCons r (envCons k' (envCons t
        (envCons e (envOfList [β, triple E T k])))))))) i ∈ V := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [hc', ho, hl, hp, hr, hk', ht, he, hβV, triple_mem hEV hTV hkV, h0V]
  constructor
  · rintro ⟨e, heV, t, htV, k', hk'V, r, hrV, p, hpV, l, hlV, o, hoV, c', hc'V,
      htr, hap, hrc, hcu, hsp⟩
    have htr' := (hTr' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
      (hmem_e heV htV hk'V hrV hpV hlV hoV hc'V)).mp htr
    change triple E T k = triple e t k' at htr'
    obtain ⟨rfl, htk⟩ := ZFSet.pair_inj.mp htr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htk
    have hap' := (hAp' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
      (hmem_e heV htV hk'V hrV hpV hlV hoV hc'V)).mp hap
    change r = apply E k at hap'
    rw [hEk] at hap'
    have hrc' := (hRec' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
      (hmem_e heV htV hk'V hrV hpV hlV hoV hc'V)).mp hrc
    change r = triple p l o at hrc'
    rw [hap', record] at hrc'
    obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp hrc'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
    rw [realize_reindex] at hcu
    have hcu_eq : (envCons c' (envCons Q.one (envCons Q.le (envCons Q.P (envCons r
        (envCons k (envCons T (envCons E (envOfList [β, triple E T k])))))))) ∘
        fun | 0 => 7 | 1 => 6 | 2 => 5 | _ => 0) =
        envCons E (envCons T (envCons k (fun _ ↦ c'))) := by
      funext i; rcases i with _ | _ | _ | _ <;> rfl
    rw [hcu_eq] at hcu
    have hc'_eq : c' = c := (hcut_eq c' hc'V).mp ((hCut (V := V) _ (fun i ↦ by
      rcases i with _ | _ | _ | _
      exacts [hEV, hTV, hkV, hc'V])).mp hcu)
    rw [realize_reindex] at hsp
    have hsp_eq : (envCons c' (envCons Q.one (envCons Q.le (envCons Q.P (envCons r
        (envCons k (envCons T (envCons E (envOfList [β, triple E T k])))))))) ∘
        fun | 0 => 8 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | _ => 10) =
        envOfList [β, Q.P, Q.le, Q.one, c] := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ <;> simp [envOfList, hc'_eq]
    rw [hsp_eq] at hsp
    exact (hSup Q hβV hcV hQ1).mp hsp
  · intro h
    refine ⟨E, hEV, T, hTV, k, hkV, record Q, record_mem Q, Q.P, Q.P_mem, Q.le, Q.le_mem,
      Q.one, Q.one_mem, c, hcV, ?_, ?_, ?_, ?_, ?_⟩
    · exact (hTr' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
        (hmem_e hEV hTV hkV (record_mem Q) Q.P_mem Q.le_mem Q.one_mem hcV)).mpr rfl
    · exact (hAp' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
        (hmem_e hEV hTV hkV (record_mem Q) Q.P_mem Q.le_mem Q.one_mem hcV)).mpr hEk.symm
    · exact (hRec' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
        (hmem_e hEV hTV hkV (record_mem Q) Q.P_mem Q.le_mem Q.one_mem hcV)).mpr rfl
    · rw [realize_reindex]
      have hcu_eq : (envCons c (envCons Q.one (envCons Q.le (envCons Q.P (envCons (record Q)
          (envCons k (envCons T (envCons E (envOfList [β, triple E T k])))))))) ∘
          fun | 0 => 7 | 1 => 6 | 2 => 5 | _ => 0) =
          envCons E (envCons T (envCons k (fun _ ↦ c))) := by
        funext i; rcases i with _ | _ | _ | _ <;> rfl
      rw [hcu_eq]
      exact (hCut (V := V) _ (fun i ↦ by
        rcases i with _ | _ | _ | _
        exacts [hEV, hTV, hkV, hcV])).mpr ((hcut_eq c hcV).mpr rfl)
    · rw [realize_reindex]
      have hsp_eq : (envCons c (envCons Q.one (envCons Q.le (envCons Q.P (envCons (record Q)
          (envCons k (envCons T (envCons E (envOfList [β, triple E T k])))))))) ∘
          fun | 0 => 8 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | _ => 10) =
          envOfList [β, Q.P, Q.le, Q.one, c] := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ <;> rfl
      rw [hsp_eq]
      exact (hSup Q hβV hcV hQ1).mpr h

/-- Uniform ground ordinal bounding `cardIn W (tc (L.order hH).P)` for every `symPrep`-generic `G`
and every `hor_κ`-generic `H`. -/
theorem exists_ground_order_tc_bound {hP : PowerBase M} (sd : SourceData hP) :
    ∃ γ ∈ M.carrier, γ.IsOrdinal ∧
      ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
        cardIn ((sd.toSource.layout hg).world hH).carrier
          (tc ((sd.toSource.layout hg).order hH).P) ∈ γ := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨E_name, ⟨hEM, hEN⟩, hEval⟩ := sd.toSource.horizontal
  obtain ⟨T_name, ⟨hTM, hTN⟩, hTval⟩ := sd.toSource.patterns
  let κ := aleph2In M.carrier
  have hκM : κ ∈ M.carrier := aleph2In_mem
  let τ := opairName R.one E_name (opairName R.one T_name (check R.one κ))
  have hτM : τ ∈ M.carrier :=
    opairName_mem R.one_mem hEM (opairName_mem R.one_mem hTM (check_mem R.one_mem hκM))
  have hτN : IsName R.P τ :=
    isName_opairName R.one_mem_P hEN (isName_opairName R.one_mem_P hTN (isName_check R.one_mem_P κ))
  obtain ⟨φ, hspec⟩ := exists_phiOrderSup.{u}
  have hsup_ex : ∀ G (hg : IsGeneric R G),
      let N := M.extend R hg
      let L := sd.toSource.layout hg
      let Q := L.hor (sd.toSource.last hg)
      let c := L.code κ
      ∃ β ∈ N.carrier, β.IsOrdinal ∧
        (∀ q ∈ Q.P, ∀ α ∈ N.carrier, α.IsOrdinal →
          Forces Q exists_phiCardInRecordTc.{u}.choose q (envOfList [check Q.one α, c]) → α ∈ β) ∧
        ∀ β' ∈ β, ∃ q ∈ Q.P, ∃ α ∈ N.carrier, α.IsOrdinal ∧
          Forces Q exists_phiCardInRecordTc.{u}.choose q (envOfList [check Q.one α, c]) ∧
          ¬ α ∈ β' := by
    intro G hg
    let N := M.extend R hg
    let L := sd.toSource.layout hg
    let Q := L.hor (sd.toSource.last hg)
    let c := L.code κ
    let : TransitiveModel N.carrier := N.model
    have hcN : c ∈ N.carrier := (L.name (sd.toSource.last hg)).mem
    have hcName : IsName Q.P c := (L.name (sd.toSource.last hg)).isName
    obtain ⟨γ₀, hγ₀N, hγ₀O, hγ₀⟩ := exists_ground_ord_sup_of_formula N Q
      exists_phiCardInRecordTc.{u}.choose hcN hcName fun H hH ↦ by
        let W := L.world hH
        let : TransitiveModel W.carrier := W.model
        let P_H := L.order hH
        have hvc : val H c = record P_H := (L.live hH).code
        refine ⟨cardIn W.carrier (tc P_H.P), cardIn_mem (tc_mem P_H.P_mem),
          isOrdinal_cardIn (tc_mem P_H.P_mem), ?_, fun α hαW hαO hαR ↦ ?_⟩
        · rw [hvc]
          exact (exists_phiCardInRecordTc.{u}.choose_spec P_H _
            (fun i ↦ by rcases i with _ | _ | _
                        exacts [cardIn_mem (tc_mem P_H.P_mem), record_mem P_H, empty_mem _])
            rfl).mpr ⟨isOrdinal_cardIn (tc_mem P_H.P_mem), rfl⟩
        · rw [hvc] at hαR
          exact ((exists_phiCardInRecordTc.{u}.choose_spec P_H _
            (fun i ↦ by rcases i with _ | _ | _
                        exacts [hαW, record_mem P_H, empty_mem _]) rfl).mp hαR).2
    have hγ₀_ub : ∀ q ∈ Q.P, ∀ α ∈ N.carrier, α.IsOrdinal →
        Forces Q exists_phiCardInRecordTc.{u}.choose q (envOfList [check Q.one α, c]) →
        α ∈ γ₀ := by
      intro q hq α hαN hαO hF
      obtain ⟨H, hH, hqH⟩ := exists_generic N Q hq
      have hM' (i : ℕ) : envOfList [check Q.one α, c] i ∈ N.carrier := by
        rcases i with _ | _ | _; exacts [check_mem Q.one_mem hαN, hcN, empty_mem _]
      have hN' (i : ℕ) : IsName Q.P (envOfList [check Q.one α, c] i) := by
        rcases i with _ | _ | _; exacts [isName_check Q.one_mem_P α, hcName, isName_empty Q.P]
      have hr := (truth_lemma hH exists_phiCardInRecordTc.{u}.choose hM' hN').mpr ⟨q, hqH, hF⟩
      have hv : val H ∘ envOfList [check Q.one α, c] = envOfList [α, val H c] := by
        funext i; rcases i with _ | _ | _
        · exact val_check hH.one_mem α
        · rfl
        · exact val_empty H
      rw [hv] at hr
      exact hγ₀ H hH α (subset_genericExtension Q hH.one_mem hαN) hαO hr
    let γ₁ := insert γ₀ γ₀
    obtain ⟨β, hβ₁, hβub, hβmin⟩ := exists_mem_min_ord (ZFSet.isOrdinal_succ hγ₀O)
      (P := fun b ↦ ∀ q ∈ Q.P, ∀ α ∈ N.carrier, α.IsOrdinal →
        Forces Q exists_phiCardInRecordTc.{u}.choose q (envOfList [check Q.one α, c]) → α ∈ b)
      ⟨γ₀, ZFSet.mem_insert _ _, hγ₀_ub⟩
    have hβN : β ∈ N.carrier := TransitiveModel.trans (insert_mem hγ₀N hγ₀N) hβ₁
    refine ⟨β, hβN, (ZFSet.isOrdinal_succ hγ₀O).mem hβ₁, hβub, fun β' hβ' ↦ ?_⟩
    by_contra hno; push Not at hno
    exact hβmin β' hβ' hno
  have hQ1 (G) (hg : IsGeneric R G) :
      ((sd.toSource.layout hg).hor (sd.toSource.last hg)).one = ∅ :=
    (sd.chainAt hg).hor_top (sd.toSource.last hg)
  have hvalτ (G) (hg : IsGeneric R G) :
      val G τ = triple (sd.toSource.layout hg).E (sd.toSource.layout hg).T κ := by
    change val G (opairName R.one E_name (opairName R.one T_name (check R.one κ))) = _
    rw [val_opairName hg.one_mem, val_opairName hg.one_mem, hEval G hg, hTval G hg,
      val_check hg.one_mem]; rfl
  obtain ⟨γ, hγM, hγO, hγ⟩ := exists_ground_ord_sup_of_formula M R φ hτM hτN fun G hg ↦ by
    let N := M.extend R hg
    let L := sd.toSource.layout hg
    let Q := L.hor (sd.toSource.last hg)
    let : TransitiveModel N.carrier := N.model
    have hsub : M.carrier ⊆ N.carrier := subset_genericExtension R hg.one_mem
    have hcut_eq : ∀ y ∈ N.carrier, IsAtCut markAll N.carrier L.E L.T κ y ↔ y = L.code κ :=
      fun y _ ↦ isAtCut_iff markAll L.horizontal L.patterns (hsub hκM)
    obtain ⟨β, hβN, hβO, hβub, hβmin⟩ := hsup_ex G hg
    refine ⟨β, hβN, hβO, ?_, fun β' hβ'N hβ'O hβ'R ↦ ?_⟩
    · rw [hvalτ G hg]
      exact (hspec Q hβN L.horizontal L.patterns (hsub hκM)
        (L.name (sd.toSource.last hg)).mem (L.read (sd.toSource.last hg)) (hQ1 G hg)
        hcut_eq).mpr ⟨hβO, hβub, hβmin⟩
    · rw [hvalτ G hg] at hβ'R
      obtain ⟨-, hβ'ub, hβ'min⟩ := (hspec Q hβ'N L.horizontal L.patterns (hsub hκM)
        (L.name (sd.toSource.last hg)).mem (L.read (sd.toSource.last hg)) (hQ1 G hg)
        hcut_eq).mp hβ'R
      rcases ZFSet.IsOrdinal.mem_trichotomous hβ'O hβO with hlt | heq | hgt
      · obtain ⟨q, hq, α, hα, hαO, hF, hnot⟩ := hβmin β' hlt
        exact (hnot (hβ'ub q hq α hα hαO hF)).elim
      · exact heq
      · obtain ⟨q, hq, α, hα, hαO, hF, hnot⟩ := hβ'min β hgt
        exact (hnot (hβub q hq α hα hαO hF)).elim
  refine ⟨γ, hγM, hγO, fun G hg H hH ↦ ?_⟩
  let N := M.extend R hg
  let L := sd.toSource.layout hg
  let Q := L.hor (sd.toSource.last hg)
  let : TransitiveModel N.carrier := N.model
  let W := L.world hH
  let : TransitiveModel W.carrier := W.model
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension R hg.one_mem
  have hcut_eq : ∀ y ∈ N.carrier, IsAtCut markAll N.carrier L.E L.T κ y ↔ y = L.code κ :=
    fun y _ ↦ isAtCut_iff markAll L.horizontal L.patterns (hsub hκM)
  obtain ⟨β, hβN, hβO, hβub, hβmin⟩ := hsup_ex G hg
  have hβγ : β ∈ γ := hγ G hg β hβN hβO (by
    rw [hvalτ G hg]
    exact (hspec Q hβN L.horizontal L.patterns (hsub hκM)
      (L.name (sd.toSource.last hg)).mem (L.read (sd.toSource.last hg)) (hQ1 G hg)
      hcut_eq).mpr ⟨hβO, hβub, hβmin⟩)
  let α := cardIn W.carrier (tc (L.order hH).P)
  have hαO : α.IsOrdinal := isOrdinal_cardIn (tc_mem (L.order hH).P_mem)
  have hαN : α ∈ N.carrier := ord_mem_ground N Q hH (cardIn_mem (tc_mem (L.order hH).P_mem)) hαO
  have hM' (i : ℕ) : envOfList [check Q.one α, L.code κ] i ∈ N.carrier := by
    rcases i with _ | _ | _; exacts [check_mem Q.one_mem hαN, (L.name (sd.toSource.last hg)).mem,
      empty_mem _]
  have hN' (i : ℕ) : IsName Q.P (envOfList [check Q.one α, L.code κ] i) := by
    rcases i with _ | _ | _; exacts [isName_check Q.one_mem_P α,
      (L.name (sd.toSource.last hg)).isName, isName_empty Q.P]
  have hr : Realize W.carrier exists_phiCardInRecordTc.{u}.choose
      (val H ∘ envOfList [check Q.one α, L.code κ]) := by
    have hv : val H ∘ envOfList [check Q.one α, L.code κ] = envOfList [α, record (L.order hH)] := by
      funext i; rcases i with _ | _ | _
      · exact val_check hH.one_mem α
      · exact (L.live hH).code
      · exact val_empty H
    rw [hv]
    exact (exists_phiCardInRecordTc.{u}.choose_spec (L.order hH) _
      (fun i ↦ by rcases i with _ | _ | _
                  exacts [cardIn_mem (tc_mem (L.order hH).P_mem), record_mem _, empty_mem _])
      rfl).mpr ⟨hαO, rfl⟩
  obtain ⟨q, hqH, hqF⟩ := (truth_lemma hH exists_phiCardInRecordTc.{u}.choose hM' hN').mp hr
  exact hγO.mem_trans (hβub q (hH.subset hqH) α hαN hαO hqF) hβγ

end TopologyByExample.Forcing.CaptureFinal
