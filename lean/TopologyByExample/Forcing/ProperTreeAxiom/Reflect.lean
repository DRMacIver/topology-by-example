/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Transfer
import all TopologyByExample.Forcing.Examples.PFAModelCore
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Reflection for the filtered iteration

We lift ultrapower embeddings to extensions by the iteration with a filtered guide, for proper
posets which keep an iterable property. The first theorem applies to every guide with values in
`V_κ` and to every poset whose names are the value at `κ` of the image of the guide.

The first two results are adapted from the proof of `pfa_reflection_lemma` in
`TopologyByExample.Forcing.Examples.PFAModelCore`, which was written by Gemini (Google's AI model)
and refactored by Antigravity (Google's AI model) working under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The cardinal `lam` is large enough to capture the poset `P`, the names and the subsets of the
first name. -/
structure Captures (M : CTM.{u}) (P : ForcingPoset M.carrier) (κ lam A L o : ZFSet.{u}) : Prop where
  mem : lam ∈ M.carrier
  card : IsCardinalIn M.carrier lam
  subset : κ ⊆ lam
  carrier : P.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam)
  le : P.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam)
  name₁ : A ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam)
  name₂ : L ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam)
  name₃ : o ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam)
  power : HasInjectionIn M.carrier (powersetIn M.carrier (ZFSet.prod (dom A) P.P)) lam
  triple : HasInjectionIn M.carrier
    (tc ({ZFSet.pair (ZFSet.pair A L) o} : ZFSet.{u})) lam

theorem exists_captures (M : CTM.{u}) {κ QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (Pκ : ForcingPoset M.carrier)
    (hQP'M : QP' ∈ M.carrier) (hQle'M : Qle' ∈ M.carrier) (hQone'M : Qone' ∈ M.carrier) :
    ∃ lam, Captures M Pκ κ lam QP' Qle' Qone' := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let xTriple := ZFSet.pair (ZFSet.pair QP' Qle') Qone'
  have hxM : xTriple ∈ M.carrier :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem hQP'M hQle'M) hQone'M
  -- Choose a cardinal `lam ≥ κ` large enough to capture `P_κ, xTriple, 𝒫^M(dom QP' × P_κ)`.
  let PowDom := TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') Pκ.P)
  have hPowDomM : PowDom ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (dom_mem hQP'M) Pκ.P_mem)
  let Big := κ ∪ tc Pκ.P ∪ tc Pκ.le ∪ tc {xTriple} ∪ PowDom
  have hBigM : Big ∈ M.carrier := TransitiveModel.union_mem
    (TransitiveModel.union_mem (TransitiveModel.union_mem
      (TransitiveModel.union_mem hκM (tc_mem Pκ.P_mem)) (tc_mem Pκ.le_mem))
      (tc_mem (TransitiveModel.singleton_mem hxM))) hPowDomM
  let lam := cardIn M.carrier Big
  have hlamM : lam ∈ M.carrier := cardIn_mem hBigM
  have hlamCard : IsCardinalIn M.carrier lam := isCardinalIn_cardIn hBigM
  have hBigInjLam : HasInjectionIn M.carrier Big lam := hasInjectionIn_cardIn hBigM
  have hκSubBig : κ ⊆ Big := fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
    (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))))))
  have hκLam : κ ⊆ lam := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlamCard.1 with hlt | hEq | hgt
    · exact hlamCard.1.isTransitive _ hlt
    · exact hEq ▸ fun _ h => h
    · exact (hκReg.1.2 lam hgt (hasInjectionIn_trans hκM hBigM hlamM
        (hasInjectionIn_of_subset hκM hκSubBig) hBigInjLam)).elim
  have hSubBigInj : ∀ A ∈ M.carrier, A ⊆ Big → HasInjectionIn M.carrier A lam := fun A hAM hSub =>
    hasInjectionIn_trans hAM hBigM hlamM (hasInjectionIn_of_subset hAM hSub) hBigInjLam
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCard := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  have hlamθ : lam ∈ cardSuccIn M.carrier lam := mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1
  have hMemHOfTc : ∀ z ∈ M.carrier, tc z ⊆ Big →
      z ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := fun z hzM hSub =>
    (mem_heredCardLtIn hθM hθCard).mpr ⟨hzM, lam, hlamθ, hSubBigInj (tc z) (tc_mem hzM) hSub⟩
  have hPH : Pκ.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.P Pκ.P_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))))
  have hLeH : Pκ.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.le Pκ.le_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))
  have hxTcSubBig : tc {xTriple} ⊆ Big := fun z hz =>
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
  have hPowDomInj : HasInjectionIn M.carrier PowDom lam :=
    hSubBigInj PowDom hPowDomM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
  have hxH : xTriple ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc xTriple hxM (fun z hz => hxTcSubBig (tc_subset_of_isTransitive
      (isTransitive_tc _ xTriple (subset_tc _ (ZFSet.mem_singleton.mpr rfl)))
      (isTransitive_tc _) hz))
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hPair12H : ZFSet.pair QP' Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert {ZFSet.pair QP' Qle'} _))
      (ZFSet.mem_singleton.mpr rfl)
  have hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert {QP'} _)) (ZFSet.mem_singleton.mpr rfl)
  have hQle'H : Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hQone'H : Qone' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  exact ⟨lam, hlamM, hlamCard, hκLam, hPH, hLeH, hQP'H, hQle'H, hQone'H, hPowDomInj,
    hSubBigInj (tc {xTriple}) (tc_mem (TransitiveModel.singleton_mem hxM)) hxTcSubBig⟩

/-- **Reflection from a value of the guide.** If the image of the guide takes the names of a
proper poset `Q` as value at `κ`, then the embedding lifts to the extension, and the lift maps a
generic filter for `Q` onto a set of the target model. -/
theorem reflection_of_hit (M : CTM.{u}) {κ f lam U QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) G_κ)
    (Q : ForcingPoset (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier)
    (hGoodM : IsGoodStageTriple M.carrier (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P
      (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).le QP' Qle' Qone')
    (hValP : val G_κ QP' = Q.P) (hValLe : val G_κ Qle' = Q.le) (hValOne : val G_κ Qone' = Q.one)
    (hcap : Captures M (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) κ lam QP' Qle' Qone')
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hjfMem : ZFSet.pair κ (ZFSet.pair (ZFSet.pair QP' Qle') Qone') ∈
      ultrapowerEmb M.carrier hSC.1 hSC.2.1 hcap.mem hU f) :
    ∃ (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u}) (H' : ZFSet.{u}),
      (∀ x ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier,
        liftEmb x ∈ N_ext.carrier) ∧
      (∀ φ ρ, (∀ i, ρ i ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier) →
        (Realize (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier φ ρ ↔
          Realize N_ext.carrier φ (liftEmb ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, liftEmb x = x) ∧
      IsGeneric Q H ∧
      H' ∈ N_ext.carrier ∧
      (∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have ⟨hlamM, hlamCard, hκLam, hPH, hLeH, hQP'H, hQle'H, hQone'H, hPowDomInj, _⟩ := hcap
  let Pκ := pfaIterPoset M hκM hκOrd hfM
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hKcc : HasKappaCC M.carrier Pκ κ := pfaIterPoset_hasKappaCC M hSC hfM hfFunc
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hκM hWκ hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  obtain ⟨hκLt, hjP, hjLe, hStageκP, hStageκLe, hjFixP⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU
  -- Verify stage `κ` of `specN` is literally `(QP', Qle', Qone')`.
  have hGoodN : IsGoodStageTriple N_U.carrier Pκ.P Pκ.le QP' Qle' Qone' :=
    isProperIn_ultrapower_transfer M Pκ hSC rfl hKcc hlamM hlamCard hκLam hU
      hPH hLeH hQP'H hQle'H hQone'H hPowDomInj hGoodM
  have hjfFunc : ZFSet.IsFunc (j_U κ) (j_U (vStageIn M.carrier κ)) (j_U f) := by
    have hVκM : vStageIn M.carrier κ ∈ M.carrier := vStageIn_mem hκM
    have hR := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isFunc 0 1 2)
      (envCons κ (envCons (vStageIn M.carrier κ) (envCons f (fun _ => ∅))))
      (fun | 0 => hκM | 1 => hVκM | 2 => hfM
           | _ + 3 => TransitiveModel.empty_mem M.carrier)).mp
      ((ZFFormula.realize_isFunc (TransitiveModel.trans (M := M.carrier)) hκM hVκM hfM).mpr hfFunc)
    exact (ZFFormula.realize_isFunc (TransitiveModel.trans (M := N_U.carrier)) hκ'N
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hVκM) hf'N).mp hR
  have hGoodN' : IsGoodStageTriple N_U.carrier (csIterP N_U specN κ) (csIterLe N_U specN κ)
      QP' Qle' Qone' := by
    rw [hStageκP, hStageκLe]; exact hGoodN
  have hStageGood := pfaStageGood_eq (M := N_U.carrier) (isFunction_of_isFunc hjfFunc) hjfMem
    hGoodN'
  have hStageEq : (csIterStageQ N_U specN hκLt).qP = QP' ∧
      (csIterStageQ N_U specN hκLt).qLe = Qle' ∧
      (csIterStageQ N_U specN hκLt).qOne = Qone' := by
    refine ⟨?_, ?_, ?_⟩
    · rw [csIterStageQ_QP]; exact hStageGood.1
    · rw [csIterStageQ_Qle]; exact hStageGood.2.1
    · rw [csIterStageQ_Qone]; exact hStageGood.2.2.1
  -- `G_κ` is `N_U`-generic for `P_κ^N_U = P_κ`, take `H` generic for `Q` over `N_U[G_κ]`
  -- (which is also `M[G_κ]`-generic because `𝒫^{M[G_κ]}(Q.P) ⊆ N_U[G_κ]`).
  let PκN := csIterPoset N_U specN (ZFSet.mem_insert_of_mem _ hκLt)
  have hG_κN : IsGeneric PκN G_κ := by
    have hPκNP : PκN.P = Pκ.P := hStageκP
    have hPκNLe : PκN.le = Pκ.le := hStageκLe
    refine ⟨⟨fun p hp => hPκNP.symm ▸ hG_κ.subset hp, hG_κ.one_mem,
      fun p' p hp' hpP hLe => hG_κ.upward hp' (hPκNP ▸ hpP)
        (by change ZFSet.pair p' p ∈ Pκ.le; rw [← hPκNLe]; exact hLe),
      fun p₁ p₂ h1 h2 => let ⟨r, hrG, hr1, hr2⟩ := hG_κ.directed h1 h2
        ⟨r, hrG, by change ZFSet.pair r p₁ ∈ PκN.le; rw [hPκNLe]; exact hr1,
         by change ZFSet.pair r p₂ ∈ PκN.le; rw [hPκNLe]; exact hr2⟩⟩, fun D hDN hDDense => ?_⟩
    have hDM : D ∈ M.carrier := ultrapowerCarrier_subset hκM hWκ hlamM hU hDN
    have hDDenseM : Pκ.IsDense D := fun p hp =>
      let ⟨q, hqD, hqp⟩ := hDDense p (hPκNP.symm ▸ hp)
      ⟨q, hqD, by change ZFSet.pair q p ∈ Pκ.le; rw [← hPκNLe]; exact hqp⟩
    exact hG_κ.meets_dense D hDM hDDenseM
  let Q_N := (csIterStageQ N_U specN hκLt).eval hG_κN
  have hQN_P : Q_N.P = Q.P := ((csIterStageQ N_U specN hκLt).eval_P hG_κN).trans
    (hStageEq.1.symm ▸ hValP)
  have hQN_le : Q_N.le = Q.le := ((csIterStageQ N_U specN hκLt).eval_le hG_κN).trans
    (hStageEq.2.1.symm ▸ hValLe)
  have hQN_one : Q_N.one = Q.one := ((csIterStageQ N_U specN hκLt).eval_one hG_κN).trans
    (hStageEq.2.2.symm ▸ hValOne)
  obtain ⟨H, hH_N, _⟩ := exists_generic (N_U.extend PκN hG_κN) Q_N Q_N.one_mem_P
  -- Show `H` is also `MG`-generic for `Q` (since `𝒫^{MG}(Q.P) ⊆ H(λ^+)^{MG} ⊆ N_U[G_κ]`).
  have hH_MG : IsGeneric Q H := by
    have hQN_eq_poset : PκN = ⟨Pκ.P, Pκ.le, Pκ.one,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := N_U.carrier)
          (heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH) Pκ.one_mem_P,
        Pκ.one_mem_P, Pκ.le_subset, Pκ.le_refl, Pκ.le_trans, Pκ.le_one⟩ :=
      ForcingPoset.ext_fields hStageκP hStageκLe rfl
    have hG_κN' : IsGeneric _ G_κ := hQN_eq_poset ▸ hG_κN
    have hSubNG : ∀ x ∈ heredCardLtIn MG (cardSuccIn MG lam),
        x ∈ (N_U.extend PκN hG_κN).carrier := fun x hxH => by
      have h1 := heredCardLtIn_extension_subset_ultrapower M Pκ hSC hKcc hlamM hlamCard hκLam hU
        hPH hLeH hG_κN' x hxH
      change x ∈ genericExtension N_U.carrier PκN.P G_κ
      rwa [show PκN.P = Pκ.P from hStageκP]
    obtain ⟨hValH, _⟩ := val_and_powerset_mem_heredCardLtIn M Pκ hSC hKcc hlamM hlamCard hκLam
      hGoodM.2.2.2.1 hQP'H hPowDomInj hG_κ
    have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
      hκLam (hκOrd.isTransitive.mem_trans hz hWκ)
    have hlamCardMG := hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ hKcc hG_κ hlamM
      hlamCard hκLam
    have hθMG := cardSuccIn_mem (M := MG) (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    have hθCardMG := isCardinalIn_cardSuccIn (M := MG)
      (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    refine ⟨⟨fun q hq => hQN_P ▸ hH_N.subset hq, hQN_one ▸ hH_N.one_mem,
      fun q' q hq' hqP hLe => hH_N.upward hq' (hQN_P.symm ▸ hqP)
        (by change ZFSet.pair q' q ∈ Q_N.le; rw [hQN_le]; exact hLe),
      fun q₁ q₂ h1 h2 => let ⟨r, hrH, hr1, hr2⟩ := hH_N.directed h1 h2
        ⟨r, hrH, by change ZFSet.pair r q₁ ∈ Q.le; rw [← hQN_le]; exact hr1,
         by change ZFSet.pair r q₂ ∈ Q.le; rw [← hQN_le]; exact hr2⟩⟩, fun D hDMG hDDense => ?_⟩
    have hDIntMG : D ∩ Q.P ∈ MG := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.of_iff fun _ _ => Iff.rfl) hDMG
    have hDIntH : D ∩ Q.P ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
      subset_mem_heredCardLtIn_of_mem hθMG hθCardMG hDIntMG (hValP ▸ hValH)
        (fun z hz => (ZFSet.mem_sep.mp hz).2)
    have hDIntNG : D ∩ Q.P ∈ (N_U.extend PκN hG_κN).carrier := hSubNG _ hDIntH
    have hDIntDense : Q_N.IsDense (D ∩ Q.P) := fun q hq => by
      obtain ⟨r, hrD, hrq⟩ := hDDense q (hQN_P ▸ hq)
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrD, hrq.mem_left⟩,
        by change ZFSet.pair r q ∈ Q_N.le; rw [hQN_le]; exact hrq⟩
    obtain ⟨q, hqH, hqDP⟩ := hH_N.meets_dense (D ∩ Q.P) hDIntNG hDIntDense
    exact ⟨q, hqH, (ZFSet.mem_sep.mp hqDP).1⟩
  -- Extend `G_κ` to `G₁` on `P_{κ+1}` and `G_full` on `P_{j_U(κ)}`, lift `j_U`, get `H'`.
  obtain ⟨hG₁, hGκSubG₁, _⟩ := csIter_extend_succ_generic specN hκLt hG_κN hH_N
  obtain ⟨G_full, hG_full, hG₁Sub, hG₁Back⟩ :=
    csIter_extend_tail_generic specN (csIter_succ_mem_insert specN hκLt) hG₁
  obtain ⟨liftEmb, hLiftVal, hLiftMem, hLiftElem, hLiftFix⟩ :=
    ultrapower_generic_lift M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU hG_κ hG_full
      (fun p hp => hG₁Sub p (hGκSubG₁ p hp))
  obtain ⟨H', hH'Mem, hH'Iff⟩ := exists_lifted_H_mem M hSC hfM hfFunc hlamM hlamCard hκLam hU
    hGoodM.2.2.2.1 hQP'H hStageEq hG_κN hH_N hG_full hG₁Sub hG₁Back hLiftVal
  exact ⟨N_U.extend (pfaIterPoset N_U hκ'N hκ'Ord hf'N) hG_full, liftEmb, H, H',
    hLiftMem, hLiftElem, hLiftFix, hH_MG, hH'Mem, hH'Iff⟩

/-- **The new guide takes the names which keep the property.** If the image of the guide `f` takes
the names of a proper poset which keeps the property as value at `κ`, so does the image of `g`. -/
theorem hit_of_closed {φ : ZFFormula} {M : CTM.{u}} {κ f g lam U W A L o : ZFSet.{u}}
    (hφ : IsIterable.{u} φ) (hSC : IsSupercompactIn M.carrier κ) (hf : f ∈ M.carrier)
    (hg : g ∈ M.carrier) (hgV : ZFSet.IsFunc κ (vStageIn M.carrier κ) g)
    (hW : W ∈ vStageIn M.carrier κ)
    (hclosed : Closed (keepF.{u} φ) M.carrier κ g f (guideEnv (check ∅ W)))
    (hn : NamesKeeping φ W M (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hg).P
      (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hg).le A L o)
    (hcap : Captures M (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hg) κ lam A L o)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hhit : ZFSet.pair κ (ZFSet.pair (ZFSet.pair A L) o) ∈
      ultrapowerEmb M.carrier hSC.1 hSC.2.1 hcap.mem hU f) :
    ZFSet.pair κ (ZFSet.pair (ZFSet.pair A L) o) ∈
      ultrapowerEmb M.carrier hSC.1 hSC.2.1 hcap.mem hU g := by
  have hκo := hSC.2.2.1.1.1
  let j := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hcap.mem hU
  let N := ultrapowerCTM M hSC.1 hSC.2.1 hcap.mem hU
  let w := check ∅ W
  have hN := hn.ultrapower hφ _ hSC rfl
    (fun K hK ↦ pfaIterPoset_preserves_aleph1 M hSC.1 hκo hg hK)
    (pfaIterPoset_hasKappaCC M hSC hg hgV) hcap.mem hcap.card hcap.subset hU hcap.carrier hcap.le
    hcap.name₁ hcap.name₂ hcap.name₃ hcap.power hW
  obtain ⟨hlt, -, -, hP, hle, -⟩ := pfaIter_ultrapower_eq M hSC hg hgV hcap.mem hcap.card.1
    hcap.subset hU
  have hjκ : j κ ∈ N.carrier := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hcap.mem hU hSC.1
  have hjo := ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hcap.mem hU hSC.1 hκo
  have hjf : j f ∈ N.carrier := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hcap.mem hU hf
  have hjg : j g ∈ N.carrier := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hcap.mem hU hg
  -- The parameters are not moved.
  have h0V : ∅ ∈ vStageIn M.carrier κ := empty_mem_vStageIn hSC.1 hSC.2.1 hκo
  have h1V : ({∅} : ZFSet.{u}) ∈ vStageIn M.carrier κ :=
    singleton_mem_vStageIn hSC.1 hSC.2.1 hSC.2.2.1.1 h0V
  have hwV : w ∈ vStageIn M.carrier κ := check_mem_vStageIn_of_mem hSC W hW
  have hcV (i : ℕ) : guideEnv w i ∈ vStageIn M.carrier κ := by
    rcases i with _ | _ | _ | _ | _ | i
    · exact h1V
    · exact check_mem_vStageIn_of_mem hSC _ h1V
    · exact check_mem_vStageIn_of_mem hSC _ (singleton_mem_vStageIn hSC.1 hSC.2.1 hSC.2.2.1.1
        (pair_mem_vStageIn hSC.1 hSC.2.1 hSC.2.2.1.1 h0V h0V))
    · exact mem_vStageIn_of_mem hSC hSC.2.1
    · exact hwV
    · exact h0V
  have hwM := ((mem_vStageIn_iff hSC.1 hκo).mp hwV).1
  have hcM (i : ℕ) := ((mem_vStageIn_iff hSC.1 hκo).mp (hcV i)).1
  have hc (i : ℕ) : j (guideEnv w i) = guideEnv w i := ultrapowerEmb_eq_self hSC hcap.mem hU (hcV i)
  have hcN (i : ℕ) : guideEnv w i ∈ N.carrier :=
    hc i ▸ ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hcap.mem hU (hcM i)
  -- The clause for the guide holds in the ultrapower.
  have hjc : Closed (keepF.{u} φ) N.carrier (j κ) (j g) (j f) (guideEnv w) := by
    obtain ⟨χ, hχ⟩ := (closed_def.{u} (keepF.{u} φ)).exists_formula
    let ρ : ℕ → ZFSet.{u} := envCons κ (envCons g (envCons f (guideEnv w)))
    let ρ' : ℕ → ZFSet.{u} := envCons (j κ) (envCons (j g) (envCons (j f) (guideEnv w)))
    have hρ (i : ℕ) : ρ i ∈ M.carrier := by
      rcases i with _ | _ | _ | i
      exacts [hSC.1, hg, hf, hcM i]
    have hρ' (i : ℕ) : ρ' i ∈ N.carrier := by
      rcases i with _ | _ | _ | i
      exacts [hjκ, hjg, hjf, hcN i]
    have he : j ∘ ρ = ρ' := by
      funext i
      rcases i with _ | _ | _ | i
      exacts [rfl, rfl, rfl, hc i]
    refine (hχ N.carrier TransitiveModel.trans ρ' hρ').mp ?_
    exact he ▸ (ultrapowerEmb_elementary hSC.1 hSC.2.1 hcap.mem hU χ ρ hρ).mp
      ((hχ M.carrier TransitiveModel.trans ρ hρ).mpr hclosed)
  refine hjc κ hlt _ (pair_mem (pair_mem hN.mem₁ hN.mem₂) hN.mem₃) hhit ?_
  refine (allowedBy_iff hjκ hjo hjg hjf hlt).mpr ⟨A, L, o, hhit, ?_⟩
  rw [hP, hle]
  exact hN.keep

/-- **Reflection for posets which keep the property.** -/
theorem reflection_of_keeps {φ : ZFFormula} {M : CTM.{u}} {κ f g W : ZFSet.{u}}
    (hφ : IsIterable.{u} φ) (hSC : IsSupercompactIn M.carrier κ)
    (hf : IsLaverFunctionIn M.carrier κ f) (hg : g ∈ M.carrier)
    (hgV : ZFSet.IsFunc κ (vStageIn M.carrier κ) g) (hW : W ∈ vStageIn M.carrier κ)
    (hclosed : Closed (keepF.{u} φ) M.carrier κ g f (guideEnv (check ∅ W)))
    (hall : ∀ K (hK : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hg) K),
      Holds φ (M.extend _ hK).carrier W)
    {G : Set ZFSet.{u}} (hG : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hg) G)
    (Q : ForcingPoset (M.extend _ hG).carrier) (hQ : IsProperIn (M.extend _ hG).carrier Q)
    (hQk : Keeps φ W (M.extend _ hG) Q) :
    ∃ (N : CTM.{u}) (i : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u}) (H' : ZFSet.{u}),
      (∀ x ∈ (M.extend _ hG).carrier, i x ∈ N.carrier) ∧
      (∀ χ ρ, (∀ n, ρ n ∈ (M.extend _ hG).carrier) →
        (Realize (M.extend _ hG).carrier χ ρ ↔ Realize N.carrier χ (i ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, i x = x) ∧ IsGeneric Q H ∧ H' ∈ N.carrier ∧
      (∀ y, y ∈ H' ↔ ∃ q ∈ H, y = i q) := by
  have hWM := ((mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mp hW).1
  obtain ⟨A, L, o, hn, hvA, hvL, hvo⟩ := exists_namesKeeping _ rfl hWM hall hG Q hQ hQk
  obtain ⟨lam, hcap⟩ := exists_captures M hSC (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hg)
    hn.mem₁ hn.mem₂ hn.mem₃
  obtain ⟨_, _, _, U, hU, hhit⟩ := hf.2.2 _ (pair_mem (pair_mem hn.mem₁ hn.mem₂) hn.mem₃) lam
    hcap.mem hcap.card.1 hcap.subset hcap.triple
  refine reflection_of_hit M hSC hg hgV hG Q hn.good hvA hvL hvo hcap hU
    (hit_of_closed hφ hSC hf.1 hg hgV hW hclosed hn hcap hU ?_)
  let j := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hcap.mem hU
  let N := ultrapowerCTM M hSC.1 hSC.2.1 hcap.mem hU
  have hV : vStageIn M.carrier κ ∈ M.carrier := vStageIn_mem hSC.1
  have hj {x : ZFSet.{u}} (hx : x ∈ M.carrier) : j x ∈ N.carrier :=
    ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hcap.mem hU hx
  have hfun : ZFSet.IsFunc (j κ) (j (vStageIn M.carrier κ)) (j f) := by
    refine (ZFFormula.realize_isFunc (M := N.carrier) (a := 0) (b := 1) (f := 2)
      TransitiveModel.trans
      (ρ := j ∘ envCons κ (envCons (vStageIn M.carrier κ) (envCons f fun _ ↦ ∅)))
      (hj hSC.1) (hj hV) (hj hf.1)).mp ?_
    refine (ultrapowerEmb_elementary hSC.1 hSC.2.1 hcap.mem hU (ZFFormula.isFunc 0 1 2) _ ?_).mp
      ((ZFFormula.realize_isFunc TransitiveModel.trans hSC.1 hV hf.1).mpr hf.2.1)
    rintro (_ | _ | _ | i)
    exacts [hSC.1, hV, hf.1, TransitiveModel.empty_mem _]
  have hlt := (pfaIter_ultrapower_eq M hSC hg hgV hcap.mem hcap.card.1 hcap.subset hU).1
  have hd : κ ∈ dom (j f) := by
    rw [dom_eq_of_isFunc hfun]
    exact hlt
  exact hhit ▸ pair_apply_mem (isFunction_of_isFunc hfun) hd

end TopologyByExample.Forcing
