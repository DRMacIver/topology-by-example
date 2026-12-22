/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.BoundingSkolem
import all TopologyByExample.Forcing.Examples.CountablyClosedPart1
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.FSRandom.TreeSpec
import all TopologyByExample.Forcing.FSRandom.Spec
import all TopologyByExample.Forcing.FSRandom.Exhaust
import all TopologyByExample.Forcing.FSRandom.BoundingStep
import all TopologyByExample.Forcing.FSRandom.BoundingSkolem

/-!
# Bounding and Tower Numbers (`𝔟 = 𝔱 = ℵ₁`) in FS-Iterated Random Forcing

This module proves that in the length-`ω₂` finite-support iteration of single-real random forcing
over a countable transitive model `M ⊨ CH`:

* `fsRandom_ground_bound`: the old functions eventually below a single new function have a
  common eventual bound in the ground model. This also gives preservation of splitting.
* `fsRandom_boundingNumberEqAleph1In`: the ground-model reals `omegaFunsIn M` remain unbounded in
   `M[G]`, so `BoundingNumberEqAleph1In M[G]` (`𝔟 = ℵ₁`).
* `boundingNumberEqAleph1In_implies_towerNumberEqAleph1In`: the general ZFC inequality `𝔱 ≤ 𝔟`
   (`BoundingNumberEqAleph1In M → TowerNumberEqAleph1In M`).
* `fsRandom_towerNumberEqAleph1In`: consequently `TowerNumberEqAleph1In M[G]` (`𝔱 = ℵ₁`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The uniform bound was added by Codex (OpenAI's AI model) under the same direction.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

section FSRandomBounding

/-! ## Section 1: Ground-Model Reals Stay Unbounded (`𝔟 = ℵ₁`) -/

/-- Build the countable Skolem closure sequence `seq : ω → 𝒫^M(Ins2 × PCont)` starting from
`{(ω₂^M, U₀)}` and closed under limit support reduction (`L1`), limit projection (`L2`), and
successor cylinder covering (`Succ`). -/
private theorem fsRnd_exists_skolem_closure (M : CTM.{u}) {book eBook U₀ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hU₀M : U₀ ∈ M.carrier)
    (hU₀Pred : fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier))
      (aleph2In M.carrier) U₀) :
    let Ins2 := insert (aleph2In M.carrier) (aleph2In M.carrier)
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M.carrier (aleph2In M.carrier))
    let PCont := TransitiveModel.powersetIn M.carrier Cont
    let PUniv := TransitiveModel.powersetIn M.carrier (ZFSet.prod Ins2 PCont)
    ∃ seq ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} PUniv,
      ∀ n ∈ ZFSet.omega.{u},
        fsRndSkolemStep M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) eBook U₀
          n (restrict seq n) (apply seq n) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Ins2 := insert (aleph2In M.carrier) (aleph2In M.carrier)
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) P₂.P
  let PCont := TransitiveModel.powersetIn M.carrier Cont
  let Univ := ZFSet.prod Ins2 PCont
  let PUniv := TransitiveModel.powersetIn M.carrier Univ
  have hIns2M : Ins2 ∈ M.carrier := TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM : Cont ∈ M.carrier := TransitiveModel.prod_mem hWW P₂.P_mem
  have hPContM : PCont ∈ M.carrier := TransitiveModel.powersetIn_mem hContM
  have hUnivM : Univ ∈ M.carrier := TransitiveModel.prod_mem hIns2M hPContM
  have hPUnivM : PUniv ∈ M.carrier := TransitiveModel.powersetIn_mem hUnivM
  have h0PUniv : (∅ : ZFSet.{u}) ∈ PUniv := (TransitiveModel.mem_powersetIn hUnivM).mpr
    ⟨TransitiveModel.empty_mem M.carrier, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hU₀PCont : U₀ ∈ PCont := (TransitiveModel.mem_powersetIn hContM).mpr ⟨hU₀M, hU₀Pred.1⟩
  have heFunsAll : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α) :=
    fun α hα => (TransitiveModel.mem_funsIn h1M
      (fsRndTreeNames_mem (hTrans aleph2In_mem hα))).mpr
        ⟨apply_mem heBookM (hTrans aleph2In_mem hα), (heBookSpec α hα).2.2.1⟩
  exact exists_ord_seq_of_step hW isOrdinal_omega hPUnivM h0PUniv
    (definable3_fsRndSkolemStep (M := M.carrier) P₂.le_mem heBookM heFunsAll hU₀M)
    (fun n hnW r _ hrFunc hrPrev => by
      by_cases hn0 : n = ∅
      · let Y0 := ({ZFSet.pair (aleph2In M.carrier) U₀} : ZFSet.{u})
        have hY0M : Y0 ∈ M.carrier :=
          TransitiveModel.singleton_mem (TransitiveModel.pair_mem aleph2In_mem hU₀M)
        refine ⟨Y0, (TransitiveModel.mem_powersetIn hUnivM).mpr ⟨hY0M, fun z hz => by
          rw [ZFSet.mem_singleton.mp hz]; exact ZFSet.pair_mem_prod.mpr ⟨hω2Ins, hU₀PCont⟩⟩,
          isCountableIn_singleton (TransitiveModel.pair_mem aleph2In_mem hU₀M), fun pr hpr =>
          ⟨aleph2In M.carrier, hω2Ins, U₀, hU₀PCont, ZFSet.mem_singleton.mp hpr, hU₀Pred⟩,
          fun _ => ZFSet.mem_singleton.mpr rfl,
          fun k hkn => (ZFSet.notMem_empty k (hn0 ▸ hkn)).elim⟩
      · obtain ⟨nk, hnk⟩ := mem_omega_iff.mp hnW
        cases nk with
        | zero => exact (hn0 hnk).elim
        | succ k =>
          have hkn : zfNat.{u} k ∈ n := by rw [hnk]; exact zfNat_mem_iff.mpr (Nat.lt_succ_self k)
          have hnEq : n = insert (zfNat.{u} k) (zfNat.{u} k) := by rw [hnk]; rfl
          let Z := apply r (zfNat.{u} k)
          have hZP : Z ∈ PUniv := apply_mem_codomain hrFunc hkn
          have hZM : Z ∈ M.carrier := hTrans hPUnivM hZP
          have hZSub : Z ⊆ Univ := ((TransitiveModel.mem_powersetIn hUnivM).mp hZP).2
          have hZStep := hrPrev (zfNat.{u} k) hkn
          obtain ⟨Y₁, hY₁M, hY₁Sub, hY₁Cnt, hY₁All, hY₁L1⟩ :=
            fsRndSkolem_L1 hZM hZStep.1 hZStep.2.1
          obtain ⟨Y₂, hY₂M, hY₂Sub, hY₂Cnt, hY₂All, hY₂L2⟩ :=
            fsRndSkolem_L2 hZM hZStep.1 hZStep.2.1
          obtain ⟨Y₃, hY₃M, hY₃Sub, hY₃Cnt, hY₃All, hY₃Succ⟩ :=
            fsRndSkolem_Succ M hBookM hBookFunc heBookM heBookSpec hZM hZStep.1 hZStep.2.1
          let Y := ((Z ∪ Y₁) ∪ Y₂) ∪ Y₃
          have hZ1M := TransitiveModel.union_mem hZM hY₁M
          have hZ12M := TransitiveModel.union_mem hZ1M hY₂M
          have hYM : Y ∈ M.carrier := TransitiveModel.union_mem hZ12M hY₃M
          have hYCnt : IsCountableIn M.carrier Y :=
            isCountableIn_union hZ12M hY₃M
              (isCountableIn_union hZ1M hY₂M
                (isCountableIn_union hZM hY₁M hZStep.1 hY₁Cnt) hY₂Cnt) hY₃Cnt
          have hYSub : Y ⊆ Univ := fun z hz => by
            rcases ZFSet.mem_union.mp hz with h12 | h3
            · rcases ZFSet.mem_union.mp h12 with h01 | h2
              · rcases ZFSet.mem_union.mp h01 with h0 | h1
                · exact hZSub h0
                · exact hY₁Sub h1
              · exact hY₂Sub h2
            · exact hY₃Sub h3
          refine ⟨Y, (TransitiveModel.mem_powersetIn hUnivM).mpr ⟨hYM, hYSub⟩, hYCnt,
            fun pr hpr => ?_, fun h0 => (hn0 h0).elim, fun k' hk'n hEq' Z' _ hk'Z' => ?_⟩
          · rcases ZFSet.mem_union.mp hpr with h12 | h3
            · rcases ZFSet.mem_union.mp h12 with h01 | h2
              · rcases ZFSet.mem_union.mp h01 with h0 | h1
                · exact hZStep.2.1 pr h0
                · exact hY₁All pr h1
              · exact hY₂All pr h2
            · exact hY₃All pr h3
          · have hk'Eq : k' = zfNat.{u} k := by
              have h1 := hEq'.symm.trans hnEq
              rcases ZFSet.mem_insert_iff.mp (h1 ▸ ZFSet.mem_insert _ _) with h | h1'
              · exact h
              · rcases ZFSet.mem_insert_iff.mp (h1.symm ▸ ZFSet.mem_insert _ _) with h | h2'
                · exact h.symm
                · exact (ZFSet.mem_asymm h1' h2').elim
            have hZ'Eq : Z' = Z :=
              (apply_eq_of_mem (isFunction_of_isFunc hrFunc) (hk'Eq ▸ hk'Z')).symm
            subst hZ'Eq
            refine ⟨fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
              (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))))), fun α hα U hUP hαUZ => ⟨?_, ?_, ?_⟩⟩
            · rintro ⟨hNe, hLim, hBdd⟩
              obtain ⟨γ, hγα, hBddγ, hInY₁⟩ := hY₁L1 α hα U hUP hαUZ hNe hLim hBdd
              exact ⟨γ, hγα, hBddγ, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
                (Or.inl (ZFSet.mem_union.mpr (Or.inr hInY₁)))))⟩
            · rintro ⟨_, _⟩ β hβα hSupp
              exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
                (Or.inr (hY₂L2 α hα U hUP hαUZ β hβα hSupp))))
            · intro β hβα hEqA s hsB
              obtain ⟨V, hVP, hVPred, hVCov, hInY₃⟩ := hY₃Succ α hα U hUP hαUZ β hβα hEqA s hsB
              exact ⟨V, hVP, hVPred, hVCov, ZFSet.mem_union.mpr (Or.inr hInY₃)⟩)

/-- Subhelper: extract the stage-`0` names from the Skolem closure `X = ⋃ ran seq` and
diagonalize them by a single ground-model function `f ∈ omegaFunsIn M`. -/
private theorem fsRnd_skolem_diag {M : Set ZFSet.{u}} [TransitiveModel M]
    {le₂ eBook U₀ seq : ZFSet.{u}}
    (hSeqFuns : seq ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M (ZFSet.prod (insert (aleph2In M) (aleph2In M))
        (TransitiveModel.powersetIn M (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M (aleph2In M)))))))
    (hSeqStep : ∀ n ∈ ZFSet.omega.{u},
      fsRndSkolemStep M le₂ eBook U₀ n (restrict seq n) (apply seq n)) :
    let PCont := TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))
    ∃ f ∈ omegaFunsIn M, ∀ U ∈ PCont, ZFSet.pair ∅ U ∈ ZFSet.sUnion (ran seq) →
      ∃ N₀ ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, N₀ ⊆ m →
        ∃ k ∈ apply f m, ZFSet.pair (ZFSet.pair m k) ∅ ∈ U := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hPContM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hWW hP2M)
  have hPUnivM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hIns2M hPContM)
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPUnivM).mp hSeqFuns
  let X := ZFSet.sUnion (ran seq)
  have hXM : X ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hRanCnt : IsCountableIn M (ran seq) :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hSeqM) hW
      ⟨seq, hSeqM, ⟨fun z hz => by
        obtain ⟨n', hn', y, _, rfl⟩ := ZFSet.mem_prod.mp (hSeqFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn', mem_ran.mpr ⟨n', hz⟩⟩, hSeqFunc.2⟩,
       fun y hy => let ⟨n', hn'y⟩ := mem_ran.mp hy
        ⟨n', (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hn'y)).1, hn'y⟩⟩
  have hXCnt : IsCountableIn M X :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hSeqM) hRanCnt fun Y hY => by
      obtain ⟨n, hnY⟩ := mem_ran.mp hY
      have hnW := (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnY)).1
      exact (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnY) ▸ (hSeqStep n hnW).1
  let X₀ := ZFSet.sep (fun U => ZFSet.pair ∅ U ∈ X)
    (TransitiveModel.powersetIn M (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M (aleph2In M))))
  have hX₀M : X₀ ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} => ZFSet.pair (σ 1) (σ 0) ∈ σ 2) :=
      PureDelta0.pair_mem 1 0 2
    have hD1 := hRaw.toDefinable1 (M := M) [(∅ : ZFSet.{u}), X] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact TransitiveModel.empty_mem M
      · exact hXM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hPContM
  have hX₀Cnt : IsCountableIn M X₀ := by
    let inj0 := ZFSet.sep (fun pr => ∃ U ∈ X₀, ∃ x ∈ X, pr = ZFSet.pair U x ∧ x = ZFSet.pair ∅ U)
      (ZFSet.prod X₀ X)
    have hInj0M : inj0 ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ U ∈ σ 1, ∃ x ∈ σ 2, σ 0 = ZFSet.pair U x ∧ x = ZFSet.pair (σ 3) U) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.isPair 5 1 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [X₀, X, (∅ : ZFSet.{u})] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hX₀M
        · exact hXM
        · exact TransitiveModel.empty_mem M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hX₀M hXM)
    refine hasInjectionIn_trans hX₀M hXM hW ⟨inj0, hInj0M, ⟨ZFSet.sep_subset, fun U hU => ?_⟩,
      fun U₁ _ U₂ _ x _ h1 h2 => ?_⟩ hXCnt
    · have h0U := (ZFSet.mem_sep.mp hU).2
      refine ⟨ZFSet.pair ∅ U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hU, h0U⟩, U, hU, _, h0U,
        rfl, rfl⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hE⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact hE
    · obtain ⟨_, _, _, _, _, hP1, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hP2, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
      exact (ZFSet.pair_inj.mp (hE1.symm.trans hE2)).2
  have hX₀Pred : ∀ U ∈ X₀, fsRndPredenseName M le₂ ∅ U := fun U hU => by
    obtain ⟨Y, hYR, h0U⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_sep.mp hU).2
    obtain ⟨n, hnY⟩ := mem_ran.mp hYR
    have hnW := (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnY)).1
    have hEqY := (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnY).symm
    obtain ⟨α', _, U', _, hEq, hPred⟩ := (hSeqStep n hnW).2.1 _ (hEqY ▸ h0U)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hPred
  obtain ⟨f, hfM, hfDom⟩ := fsRnd_exists_diag_fun hX₀M hX₀Cnt hX₀Pred
  exact ⟨f, hfM, fun U hUP h0U => hfDom U (ZFSet.mem_sep.mpr ⟨hUP, h0U⟩)⟩

/-- Escaping the stage-zero names suffices to escape every name in the closure, by induction
on the stage. The same closure works for all ground functions `f`. -/
private theorem fsRnd_skolem_all_escapes (M : CTM.{u}) {book eBook U₀ seq f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hSeqFuns : seq ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u}
      (TransitiveModel.powersetIn M.carrier
        (ZFSet.prod (insert (aleph2In M.carrier) (aleph2In M.carrier))
          (TransitiveModel.powersetIn M.carrier (ZFSet.prod
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
            (fsDomain M.carrier (aleph2In M.carrier)))))))
    (hSeqStep : ∀ n ∈ ZFSet.omega.{u},
      fsRndSkolemStep M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) eBook U₀
        n (restrict seq n) (apply seq n))
    (hfW : ∀ m ∈ ZFSet.omega.{u}, apply f m ∈ ZFSet.omega.{u})
    (hzero : ∀ U ∈ TransitiveModel.powersetIn M.carrier
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M.carrier (aleph2In M.carrier))),
      ZFSet.pair ∅ U ∈ ZFSet.sUnion (ran seq) →
      fsRndEscapes M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) f ∅ U) :
    let Ins2 := insert (aleph2In M.carrier) (aleph2In M.carrier)
    let PCont := TransitiveModel.powersetIn M.carrier
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M.carrier (aleph2In M.carrier)))
    ∀ α ∈ Ins2, ∀ U ∈ PCont, ZFSet.pair α U ∈ ZFSet.sUnion (ran seq) →
      fsRndEscapes M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) f α U := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let Ins2 := insert (aleph2In M.carrier) (aleph2In M.carrier)
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    (fsDomain M.carrier (aleph2In M.carrier))
  let PCont := TransitiveModel.powersetIn M.carrier Cont
  let PUniv := TransitiveModel.powersetIn M.carrier (ZFSet.prod Ins2 PCont)
  have hIns2M : Ins2 ∈ M.carrier := TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM : Cont ∈ M.carrier := TransitiveModel.prod_mem hWW (fsDomain_mem aleph2In_mem)
  have hPContM : PCont ∈ M.carrier := TransitiveModel.powersetIn_mem hContM
  have hPUnivM : PUniv ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hIns2M hPContM)
  obtain ⟨_, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPUnivM).mp hSeqFuns
  let X := ZFSet.sUnion (ran seq)
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  dsimp only
  intro α
  refine ZFSet.mem_wf.induction (C := fun α => α ∈ Ins2 → ∀ U ∈ PCont, ZFSet.pair α U ∈ X →
    fsRndEscapes M.carrier le₂ f α U) α fun α ih hαIns U hUP hαUX => ?_
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
    · exact isOrdinal_aleph2In
    · exact isOrdinal_aleph2In.mem h
  by_cases hα0 : α = ∅
  · subst hα0; exact hzero U hUP hαUX
  obtain ⟨Y, hYR, hInY⟩ := ZFSet.mem_sUnion.mp hαUX
  obtain ⟨k, hkY⟩ := mem_ran.mp hYR
  have hkW := (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hkY)).1
  have hEqY : Y = apply seq k := (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hkY).symm
  have hYP : apply seq k ∈ PUniv := apply_mem_codomain hSeqFunc hkW
  have hkPair : ZFSet.pair k (apply seq k) ∈ restrict seq (insert k k) :=
    mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      ((dom_eq_of_isFunc hSeqFunc).symm ▸ hkW), k, ZFSet.mem_insert _ _, _, rfl⟩
  have hSuccStep := (hSeqStep (insert k k) (ZFSet.omega_succ hkW)).2.2.2 k (ZFSet.mem_insert _ _)
    rfl (apply seq k) hYP hkPair
  have hNextSubX : apply seq (insert k k) ⊆ X := fun z hz =>
    ZFSet.mem_sUnion.mpr ⟨apply seq (insert k k), mem_ran.mpr ⟨insert k k,
      pair_apply_mem (isFunction_of_isFunc hSeqFunc)
        ((dom_eq_of_isFunc hSeqFunc).symm ▸ ZFSet.omega_succ hkW)⟩, hz⟩
  have hClos := hSuccStep.2 α hαIns U hUP (hEqY ▸ hInY)
  by_cases hSucc : ∃ β ∈ α, α = insert β β
  · obtain ⟨β, hβα, hαEq⟩ := hSucc
    have hβ2 : β ∈ aleph2In M.carrier := by
      rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
      · exact hβα
      · exact isOrdinal_aleph2In.isTransitive _ h hβα
    subst hαEq
    exact fsRndEscapes_succ M hBookM hBookFunc heBookM heBookSpec hfW hβ2 (hTrans hPContM hUP)
      fun s hsB => by
        obtain ⟨V, hVP, _, hVCov, hInNext⟩ := hClos.2.2 β hβα rfl s hsB
        exact ⟨V, hVCov, ih β hβα (ZFSet.mem_insert_of_mem _ hβ2) V hVP (hNextSubX hInNext)⟩
  · push Not at hSucc
    by_cases hBdd : ∃ γ ∈ α, ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
        ∀ x ∈ fsDomain M.carrier (aleph2In M.carrier),
          pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ
    · obtain ⟨γ, hγα, _, hInNext⟩ := hClos.1 ⟨hα0, hSucc, hBdd⟩
      have hγIns : γ ∈ Ins2 := by
        rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
        · exact ZFSet.mem_insert_of_mem _ hγα
        · exact ZFSet.mem_insert_of_mem _ (isOrdinal_aleph2In.isTransitive _ h hγα)
      exact fsRndEscapes_limit_bdd hBookM hBookFunc hαIns hγα
        (ih γ hγα hγIns U hUP (hNextSubX hInNext))
    · have hUPred : fsRndPredenseName M.carrier le₂ α U := by
        obtain ⟨α', _, U', _, hEq, hP⟩ := (hSeqStep k hkW).2.1 _ (hEqY ▸ hInY)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hP
      have hαM : α ∈ M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
        · exact aleph2In_mem
        · exact hTrans aleph2In_mem h
      have hαSub : α ⊆ aleph2In M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
        · exact fun _ h => h
        · exact isOrdinal_aleph2In.isTransitive _ h
      have hCof : ∀ δ ∈ α, ∃ β ∈ α, δ ∈ β ∧ ∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u},
          ∃ k' ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M.carrier α,
          pr = ZFSet.pair (ZFSet.pair m k') r ∧ β ∈ dom r := fun δ hδα => by
        have hSuccδα : insert δ δ ∈ α := by
          have hSOrd : ZFSet.IsOrdinal (insert δ δ) := by
            rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
            refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
            · rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact ZFSet.mem_insert_of_mem _ hy
              · exact ZFSet.mem_insert_of_mem _ ((hαOrd.mem hδα).isTransitive _ h hy)
            · rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact hαOrd.mem hδα
              · exact (hαOrd.mem hδα).mem h
          rcases ZFSet.IsOrdinal.mem_trichotomous hSOrd hαOrd with h | h | h
          · exact h
          · exact (hSucc δ hδα h.symm).elim
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
            · exact (ZFSet.mem_irrefl α hδα).elim
            · exact (ZFSet.mem_asymm hδα h').elim
        have hNotB : ¬ ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
            ∀ x ∈ fsDomain M.carrier (aleph2In M.carrier),
              pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ insert δ δ :=
          fun h => hBdd ⟨insert δ δ, hSuccδα, h⟩
        push Not at hNotB
        obtain ⟨pr, hprU, m, hmW, k', hk'W, x, _, hEqPr, hNotSub⟩ := hNotB
        have hxα : x ∈ fsDomain M.carrier α := by
          obtain ⟨_, _, r', hr'α, hEq'⟩ := ZFSet.mem_prod.mp (hUPred.1 hprU)
          exact (ZFSet.pair_inj.mp (hEqPr.symm.trans hEq')).2 ▸ hr'α
        have hExβ : ∃ β ∈ dom x, β ∉ insert δ δ := by
          by_contra hAll; push Not at hAll; exact hNotSub hAll
        obtain ⟨β, hβD, hβNot⟩ := hExβ
        have hβα : β ∈ α :=
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hxα).2.1
            (mem_dom.mp hβD).choose_spec)).1
        have hδβ : δ ∈ β := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hδα) (hαOrd.mem hβα) with
            h | rfl | h
          · exact h
          · exact (hβNot (ZFSet.mem_insert _ _)).elim
          · exact (hβNot (ZFSet.mem_insert_of_mem _ h)).elim
        exact ⟨β, hβα, hδβ, pr, hprU, m, hmW, k', hk'W, x, hxα, hEqPr, hβD⟩
      exact fsRndEscapes_limit_cof hBookM hBookFunc hαIns hα0 hUPred.1 hCof
        fun β hβα ⟨pr, hprU, m, hmW, k', hk'W, r, hrα, hEqPr, hβD⟩ => by
          have hInNext := hClos.2.1 ⟨hα0, hSucc⟩ β hβα
            ⟨pr, hprU, m, hmW, k', hk'W, r, fsDomain_mono hαM aleph2In_mem hαSub hrα, hEqPr, hβD⟩
          have hβ2 : β ∈ aleph2In M.carrier := hαSub hβα
          have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
          have hβSub2 : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
          obtain ⟨hProjM, hProjPred⟩ :=
            fsRndNameProj_mem_and_predense hαIns hβα (hTrans hPContM hUP) hUPred
          have hProjPCont : fsRndNameProj M.carrier β U ∈ PCont :=
            (TransitiveModel.mem_powersetIn hContM).mpr ⟨hProjM, fun t ht => by
              obtain ⟨mk, hmk, q, hqβ, rfl⟩ := ZFSet.mem_prod.mp (hProjPred.1 ht)
              exact ZFSet.pair_mem_prod.mpr ⟨hmk, fsDomain_mono hβM aleph2In_mem hβSub2 hqβ⟩⟩
          exact ih β hβα (ZFSet.mem_insert_of_mem _ hβ2) _ hProjPCont (hNextSubX hInNext)

/-- Every function in the extension has a ground-model bound for the ground-model functions
it eventually dominates. A ground function escaping this bound escapes all stage-zero names
in the countable closure and hence the original name. -/
theorem fsRandom_ground_bound (M : CTM.{u})
    {book eBook : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) {g : ZFSet.{u}}
    (hg : g ∈ omegaFunsIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier) :
    ∃ b ∈ omegaFunsIn M.carrier, ∀ f ∈ omegaFunsIn M.carrier,
      EventuallyLe f g → EventuallyLe f b := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  obtain ⟨U₀, hU₀M, hU₀Pred, hU₀Agree⟩ := fsRnd_exists_global_predenseName M hBookM hBookFunc hG hg
  let Ins2 := insert (aleph2In M.carrier) (aleph2In M.carrier)
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) P₂.P
  let PCont := TransitiveModel.powersetIn M.carrier Cont
  let PUniv := TransitiveModel.powersetIn M.carrier (ZFSet.prod Ins2 PCont)
  have hIns2M : Ins2 ∈ M.carrier := TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM : Cont ∈ M.carrier := TransitiveModel.prod_mem hWW P₂.P_mem
  have hPContM : PCont ∈ M.carrier := TransitiveModel.powersetIn_mem hContM
  have hPUnivM : PUniv ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hIns2M hPContM)
  have hU₀PCont : U₀ ∈ PCont := (TransitiveModel.mem_powersetIn hContM).mpr ⟨hU₀M, hU₀Pred.1⟩
  obtain ⟨seq, hSeqFuns, hSeqStep⟩ :=
    fsRnd_exists_skolem_closure M hBookM hBookFunc heBookM heBookSpec hU₀M hU₀Pred
  obtain ⟨_, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPUnivM).mp hSeqFuns
  obtain ⟨b, hbM, hbDom⟩ := fsRnd_skolem_diag hSeqFuns hSeqStep
  refine ⟨b, hbM, fun f hfM hfg ↦ ?_⟩
  by_contra hfb
  have hfW : ∀ m ∈ ZFSet.omega.{u}, apply f m ∈ ZFSet.omega.{u} :=
    fun m hm => apply_mem_codomain (mem_omegaFunsIn.mp hfM).2 hm
  have hU₀InX : ZFSet.pair (aleph2In M.carrier) U₀ ∈ ZFSet.sUnion (ran seq) :=
    ZFSet.mem_sUnion.mpr ⟨apply seq ∅, mem_ran.mpr ⟨∅, pair_apply_mem
      (isFunction_of_isFunc hSeqFunc) ((dom_eq_of_isFunc hSeqFunc).symm ▸ ZFSet.omega_zero)⟩,
      (hSeqStep ∅ ZFSet.omega_zero).2.2.1 rfl⟩
  have hzero : ∀ U ∈ PCont, ZFSet.pair ∅ U ∈ ZFSet.sUnion (ran seq) →
      fsRndEscapes M.carrier P₂.le f ∅ U := by
    intro U hU hpair p hp n hn
    obtain ⟨n₀, hn₀, hle⟩ := hbDom U hU hpair
    obtain ⟨m, hm, hnm, k, hkb, hkU⟩ :
        ∃ m ∈ ZFSet.omega, n ⊆ m ∧ ∃ k ∈ apply f m, ZFSet.pair (ZFSet.pair m k) ∅ ∈ U := by
      by_contra h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn₀
      refine hfb ⟨zfNat (max i j), zfNat_mem_omega _, fun m hm hmax ↦ ?_⟩
      have hi : zfNat i ⊆ m := fun _ hz ↦ hmax (zfNat_subset_iff.mpr (le_max_left i j) hz)
      have hj : zfNat j ⊆ m := fun _ hz ↦ hmax (zfNat_subset_iff.mpr (le_max_right i j) hz)
      obtain ⟨k, hk, hpair'⟩ := hle m hm hj
      rcases (isOrdinal_omega.mem (hfW m hm)).mem_trichotomous
          (isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hbM).2 hm)) with lt | eq | gt
      · exact (isOrdinal_omega.mem
          (apply_mem_codomain (mem_omegaFunsIn.mp hbM).2 hm)).isTransitive _ lt
      · rw [eq]
      · exact (h ⟨m, hm, hi, k, (isOrdinal_omega.mem (hfW m hm)).isTransitive _ gt hk, hpair'⟩).elim
    have hp₂ : p ∈ P₂.P := fsDomain_mono (TransitiveModel.empty_mem M.carrier)
      aleph2In_mem (ZFSet.empty_subset _) hp
    exact ⟨m, hm, hnm, k, hkb, ∅, empty_mem_fsDomain (TransitiveModel.empty_mem M.carrier),
      hkU, p, hp, P₂.le_refl _ hp₂, P₂.le_one _ hp₂⟩
  have hEscU₀ := fsRnd_skolem_all_escapes M hBookM hBookFunc heBookM heBookSpec
    hSeqFuns hSeqStep hfW hzero (aleph2In M.carrier) hω2Ins U₀ hU₀PCont hU₀InX
  obtain ⟨N, hNW, hDomG⟩ := hfg
  let DN := ZFSet.sep (fun q => ∃ m ∈ ZFSet.omega.{u}, N ⊆ m ∧ ∃ k ∈ apply f m,
      ∃ r ∈ P₂.P, ZFSet.pair (ZFSet.pair m k) r ∈ U₀ ∧ ZFSet.pair q r ∈ P₂.le) P₂.P
  have hDNM : DN ∈ M.carrier := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ m ∈ σ 1, (∀ z ∈ σ 2, z ∈ m) ∧ ∃ fm ∈ σ 1, ZFSet.pair m fm ∈ σ 3 ∧
          ∃ k ∈ fm, ∃ r ∈ σ 4, ∃ mk ∈ σ 5, mk = ZFSet.pair m k ∧ ZFSet.pair mk r ∈ σ 6 ∧
            ZFSet.pair (σ 0) r ∈ σ 7) :=
      PureDelta0.bex 1 ((PureDelta0.ball 3 (PureDelta0.mem 0 1)).and
        (PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 5).and
          (PureDelta0.bex 0 (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 4 2 0).and
            ((PureDelta0.pair_mem 0 1 11).and (PureDelta0.pair_mem 5 1 12)))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, N, f, P₂.P,
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, U₀, P₂.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hTrans hW hNW
        · exact (mem_omegaFunsIn.mp hfM).1
        · exact P₂.P_mem
        · exact hWW
        · exact hU₀M
        · exact P₂.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun m => and_congr_right fun hmW => and_congr_right fun _ => ?_
      have hfFunc := (mem_omegaFunsIn.mp hfM).2
      have hPair :=
        pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hmW)
      constructor
      · rintro ⟨fm, _, hmfm, k, hkfm, r, hrP, _, _, rfl, hInU, hqr⟩
        have hEq := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hmfm).symm
        exact ⟨k, hEq ▸ hkfm, r, hrP, hInU, hqr⟩
      · rintro ⟨k, hkf, r, hrP, hInU, hqr⟩
        exact ⟨apply f m, hfW m hmW, hPair, k, hkf, r, hrP, ZFSet.pair m k,
          ZFSet.pair_mem_prod.mpr ⟨hmW, isOrdinal_omega.isTransitive _ (hfW m hmW) hkf⟩,
          rfl, hInU, hqr⟩) P₂.P_mem
  have hDNDense : P₂.IsDense DN := fun p hp => by
    obtain ⟨m, hmW, hNm, k, hkf, r, hr2, hInU, q, hq2, hqp, hqr⟩ := hEscU₀ p hp N hNW
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq2, m, hmW, hNm, k, hkf, r, hr2, hInU, hqr⟩, hqp⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense DN hDNM hDNDense
  obtain ⟨_, m, hmW, hNm, k, hkf, r, hr2, hInU, hqr⟩ := ZFSet.mem_sep.mp hqD
  have hrG : r ∈ G := hG.upward hqG hr2 hqr
  have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ (hfW m hmW) hkf
  have hkEq : k = apply g m := hU₀Agree m hmW k hkW r hr2 hInU hrG
  have hkG : k ∈ apply g m := hDomG m hmW hNm hkf
  exact ZFSet.mem_irrefl k (hkEq ▸ hkG)

/-- **Model A bounding number (`𝔟 = ℵ₁`)**. The ground-model functions remain unbounded
in the extension, since the successor of an eventual bound cannot itself lie below it. -/
theorem fsRandom_boundingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {book eBook : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    BoundingNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  let P := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hsub := subset_genericExtension P hG.one_mem
  have hccc := fsIter_hasCCC M hBookM hBookFunc _ (ZFSet.mem_insert _ _)
  have h1 := ccc_aleph1In_eq M P hccc hG
  obtain ⟨e, he, hi⟩ := hasInjectionIn_trans omegaFunsIn_mem
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem
    rnd_hasInjectionIn_omegaFunsIn_powerset hCH
  refine ⟨omegaFunsIn M.carrier, hsub omegaFunsIn_mem, h1 ▸ ⟨e, hsub he, hi⟩, ?_, ?_⟩
  · intro f hf
    obtain ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
    exact mem_omegaFunsIn.mpr ⟨hsub hfM, hfF⟩
  intro g hg
  obtain ⟨b, hb, hbound⟩ := fsRandom_ground_bound M hBookM hBookFunc heBookM heBookSpec hG hg
  obtain ⟨f, hf, hs⟩ := rnd_exists_succ_fun hb
  refine ⟨f, hf, fun h ↦ ?_⟩
  obtain ⟨n, hn, hle⟩ := hbound f hf h
  have hle' := hle n hn (fun _ hz ↦ hz)
  rw [hs n hn] at hle'
  exact ZFSet.mem_irrefl _ (hle' (ZFSet.mem_insert _ _))

end FSRandomBounding

/-! ## Section 2: General ZFC Inequality `𝔱 ≤ 𝔟` and Model A `𝔱 = ℵ₁` -/

section BoundingImpliesTower

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Build a pair of strictly interleaving sequences `x, y ∈ omegaFunsIn M` inside an infinite
`A ⊆ ω` dominating `f ∈ omegaFunsIn M`: `x(n), y(n) ∈ A`, `f(n) ∈ x(n) ∈ y(n) ∈ x(n+1)`. -/
private theorem exists_double_seq_in_inf {A f : ZFSet.{u}}
    (hAM : A ∈ M) (hAInf : IsInfiniteSubOmega A) (hfM : f ∈ omegaFunsIn M) :
    ∃ x ∈ omegaFunsIn M, ∃ y ∈ omegaFunsIn M,
      (∀ n ∈ ZFSet.omega.{u}, apply x n ∈ A ∧ apply y n ∈ A) ∧
      (∀ n ∈ ZFSet.omega.{u}, apply f n ∈ apply x n ∧ apply x n ∈ apply y n ∧
        apply y n ∈ apply x (insert n n)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h00 : ZFSet.pair (∅ : ZFSet.{u}) ∅ ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩
  obtain ⟨hfMem, hfFunc⟩ := mem_omegaFunsIn.mp hfM
  let Step (n r z : ZFSet.{u}) : Prop :=
    ∃ a ∈ A, ∃ b ∈ A, z = ZFSet.pair a b ∧ a ∈ b ∧
      (∃ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ f ∧ v ∈ a) ∧
      ∀ k ∈ n, n = insert k k → ∀ a' ∈ A, ∀ b' ∈ A, ZFSet.pair k (ZFSet.pair a' b') ∈ r → b' ∈ a
  have hStepDef : Definable3 M Step := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ρ 2 = ZFSet.pair a b ∧ a ∈ b ∧
          (∃ v ∈ ρ 4, ZFSet.pair (ρ 0) v ∈ ρ 5 ∧ v ∈ a) ∧
          ∀ k ∈ ρ 0, ρ 0 = insert k k → ∀ a' ∈ ρ 3, ∀ b' ∈ ρ 3, ∀ z' ∈ ρ 6,
            z' = ZFSet.pair a' b' → ZFSet.pair k z' ∈ ρ 1 → b' ∈ a) :=
      PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 4).and
        ((PureDelta0.mem 1 0).and
          ((PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 8).and (PureDelta0.mem 0 2))).and
           (PureDelta0.ball 2 ((PureDelta0.isSucc 0 3).imp
             (PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 11
               ((PureDelta0.isPair 2 1 0).imp ((PureDelta0.pair_mem 3 0 7).imp
                 (PureDelta0.mem 1 5))))))))))))
    have hD := hRaw.toDefinable3 (M := M) [A, ZFSet.omega.{u}, f,
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact hD.of_iff fun ρ _ => by
      simp only [Step, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun a => and_congr_right fun _ => exists_congr fun b =>
        and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ => forall_congr' fun k => imp_congr_right fun _ =>
        imp_congr_right fun _ => forall_congr' fun a' => imp_congr_right fun ha' =>
        forall_congr' fun b' => imp_congr_right fun hb' => ?_
      exact ⟨fun h hMem => h (ZFSet.pair a' b')
          (ZFSet.pair_mem_prod.mpr ⟨hAInf.1 ha', hAInf.1 hb'⟩) rfl hMem,
        fun h z' _ hz' hMem => h (hz' ▸ hMem)⟩
  obtain ⟨seq, hSeqFuns, hSeqStep⟩ := exists_ord_seq_of_step hW isOrdinal_omega hWW h00 hStepDef
    (fun n hnW r _ hrFunc _ => by
      have hfnW : apply f n ∈ ZFSet.omega.{u} := apply_mem_codomain hfFunc hnW
      obtain ⟨nf, hnf⟩ := mem_omega_iff.mp hfnW
      have hfnPair : ZFSet.pair n (apply f n) ∈ f :=
        pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hnW)
      by_cases hn0 : n = ∅
      · obtain ⟨a, haA, hfa⟩ := hAInf.2 (apply f n) hfnW
        obtain ⟨b, hbA, hab⟩ := hAInf.2 a (hAInf.1 haA)
        exact ⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨hAInf.1 haA, hAInf.1 hbA⟩,
          a, haA, b, hbA, rfl, hab, ⟨apply f n, hfnW, hfnPair, hfa⟩,
          fun k hkn => (ZFSet.notMem_empty k (hn0 ▸ hkn)).elim⟩
      · obtain ⟨nk, hnk⟩ := mem_omega_iff.mp hnW
        cases nk with
        | zero => exact (hn0 hnk).elim
        | succ k =>
          have hkn : zfNat.{u} k ∈ n := by rw [hnk]; exact zfNat_mem_iff.mpr (Nat.lt_succ_self k)
          have hnEq : n = insert (zfNat.{u} k) (zfNat.{u} k) := by rw [hnk]; rfl
          obtain ⟨a0, _, b0, hb0W, hrkEq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hrFunc hkn)
          obtain ⟨nb, hnb⟩ := mem_omega_iff.mp hb0W
          obtain ⟨a, haA, hMax⟩ := hAInf.2 (zfNat (max nf nb)) (zfNat_mem_omega _)
          obtain ⟨na, hna⟩ := mem_omega_iff.mp (hAInf.1 haA)
          have hnaGt : max nf nb < na := zfNat_mem_iff.mp (hna ▸ hMax)
          obtain ⟨b, hbA, hab⟩ := hAInf.2 a (hAInf.1 haA)
          refine ⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨hAInf.1 haA, hAInf.1 hbA⟩,
            a, haA, b, hbA, rfl, hab,
            ⟨apply f n, hfnW, hfnPair, hnf ▸ hna ▸ zfNat_mem_iff.mpr (by omega)⟩,
            fun k' _ hEq' a' _ b' _ hk'Mem => ?_⟩
          have hk'Eq : k' = zfNat.{u} k := by
            have h1 := hEq'.symm.trans hnEq
            rcases ZFSet.mem_insert_iff.mp (h1 ▸ ZFSet.mem_insert _ _) with h | h1'
            · exact h
            · rcases ZFSet.mem_insert_iff.mp (h1.symm ▸ ZFSet.mem_insert _ _) with h | h2'
              · exact h.symm
              · exact (ZFSet.mem_asymm h1' h2').elim
          have hZEq : ZFSet.pair a' b' = ZFSet.pair a0 b0 :=
            (apply_eq_of_mem (isFunction_of_isFunc hrFunc) (hk'Eq ▸ hk'Mem)).symm.trans hrkEq
          have hb'Eq : b' = b0 := (ZFSet.pair_inj.mp hZEq).2
          rw [hb'Eq, hnb, hna]; exact zfNat_mem_iff.mpr (by omega))
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hWW).mp hSeqFuns
  let x := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ∃ b ∈ ZFSet.omega.{u}, pr = ZFSet.pair n a ∧ ZFSet.pair n (ZFSet.pair a b) ∈ seq)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let y := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ∃ b ∈ ZFSet.omega.{u}, pr = ZFSet.pair n b ∧ ZFSet.pair n (ZFSet.pair a b) ∈ seq)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hxM : x ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ n ∈ σ 1, ∃ a ∈ σ 1, ∃ b ∈ σ 1, ∃ ab ∈ σ 2, ab = ZFSet.pair a b ∧
          σ 0 = ZFSet.pair n a ∧ ZFSet.pair n ab ∈ σ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 2 1 0).and ((PureDelta0.isPair 3 2 4).and
          (PureDelta0.pair_mem 3 0 7))))))
    have hD := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u},
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ => exists_congr fun a =>
        and_congr_right fun ha => exists_congr fun b => and_congr_right fun hb => ?_
      exact ⟨fun ⟨_, _, rfl, h1, h2⟩ => ⟨h1, h2⟩,
        fun ⟨h1, h2⟩ => ⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, rfl, h1, h2⟩⟩) hWW
  have hyM : y ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ n ∈ σ 1, ∃ a ∈ σ 1, ∃ b ∈ σ 1, ∃ ab ∈ σ 2, ab = ZFSet.pair a b ∧
          σ 0 = ZFSet.pair n b ∧ ZFSet.pair n ab ∈ σ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 2 1 0).and ((PureDelta0.isPair 3 1 4).and
          (PureDelta0.pair_mem 3 0 7))))))
    have hD := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u},
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ => exists_congr fun a =>
        and_congr_right fun ha => exists_congr fun b => and_congr_right fun hb => ?_
      exact ⟨fun ⟨_, _, rfl, h1, h2⟩ => ⟨h1, h2⟩,
        fun ⟨h1, h2⟩ => ⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, rfl, h1, h2⟩⟩) hWW
  have hSeqAt : ∀ n ∈ ZFSet.omega.{u}, ∃ a ∈ A, ∃ b ∈ A, apply seq n = ZFSet.pair a b ∧
      ZFSet.pair n (ZFSet.pair a b) ∈ seq ∧ a ∈ b ∧ apply f n ∈ a := fun n hnW => by
    obtain ⟨a, haA, b, hbA, hEq, hab, ⟨v, _, hnv, hva⟩, _⟩ := hSeqStep n hnW
    have hvEq : v = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hnv).symm
    have hPair := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      ((dom_eq_of_isFunc hSeqFunc).symm ▸ hnW)
    exact ⟨a, haA, b, hbA, hEq, hEq ▸ hPair, hab, hvEq ▸ hva⟩
  have hxFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} x :=
    ⟨ZFSet.sep_subset, fun n hnW => by
      obtain ⟨a, haA, b, hbA, _, hMem, _, _⟩ := hSeqAt n hnW
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hAInf.1 haA⟩, n, hnW,
        a, hAInf.1 haA, b, hAInf.1 hbA, rfl, hMem⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, _, b', _, hP, hM'⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hSeqFunc).2 n _ _ hM' hMem)).1⟩
  have hyFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} y :=
    ⟨ZFSet.sep_subset, fun n hnW => by
      obtain ⟨a, haA, b, hbA, _, hMem, _, _⟩ := hSeqAt n hnW
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hAInf.1 hbA⟩, n, hnW,
        a, hAInf.1 haA, b, hAInf.1 hbA, rfl, hMem⟩, fun b' hb' => ?_⟩
      obtain ⟨_, _, _, a', _, _, _, hP, hM'⟩ := ZFSet.mem_sep.mp hb'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hSeqFunc).2 n _ _ hM' hMem)).2⟩
  have hXYEq : ∀ n ∈ ZFSet.omega.{u},
      apply seq n = ZFSet.pair (apply x n) (apply y n) := fun n hnW => by
    obtain ⟨a, haA, b, hbA, hEq, hMem, _, _⟩ := hSeqAt n hnW
    have hxEq : apply x n = a := apply_eq_of_mem (isFunction_of_isFunc hxFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hAInf.1 haA⟩, n, hnW,
        a, hAInf.1 haA, b, hAInf.1 hbA, rfl, hMem⟩)
    have hyEq : apply y n = b := apply_eq_of_mem (isFunction_of_isFunc hyFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hAInf.1 hbA⟩, n, hnW,
        a, hAInf.1 haA, b, hAInf.1 hbA, rfl, hMem⟩)
    rw [hxEq, hyEq, hEq]
  refine ⟨x, mem_omegaFunsIn.mpr ⟨hxM, hxFunc⟩, y, mem_omegaFunsIn.mpr ⟨hyM, hyFunc⟩,
    fun n hnW => ?_, fun n hnW => ?_⟩
  · obtain ⟨a, haA, b, hbA, hEq, _, _, _⟩ := hSeqAt n hnW
    obtain ⟨hxE, hyE⟩ := ZFSet.pair_inj.mp ((hXYEq n hnW).symm.trans hEq)
    exact ⟨hxE ▸ haA, hyE ▸ hbA⟩
  · obtain ⟨a, haA, b, hbA, hEq, hMem, hab, hfa⟩ := hSeqAt n hnW
    obtain ⟨hxE, hyE⟩ := ZFSet.pair_inj.mp ((hXYEq n hnW).symm.trans hEq)
    obtain ⟨a1, ha1A, b1, hb1A, hEq1, _, _, hStep1⟩ := hSeqStep (insert n n) (ZFSet.omega_succ hnW)
    obtain ⟨hx1E, _⟩ :=
      ZFSet.pair_inj.mp ((hXYEq (insert n n) (ZFSet.omega_succ hnW)).symm.trans hEq1)
    have hMemR : ZFSet.pair n (ZFSet.pair a b) ∈ restrict seq (insert n n) :=
      mem_restrict.mpr ⟨hMem, n, ZFSet.mem_insert _ _, ZFSet.pair a b, rfl⟩
    exact ⟨hxE ▸ hfa, hxE ▸ hyE ▸ hab,
      hyE ▸ hx1E ▸ hStep1 n (ZFSet.mem_insert _ _) rfl a haA b hbA hMemR⟩

/-- Transfinite recursion step relation for constructing a length-`ω₁` tower from an unbounded
family `F ⊆ omegaFunsIn M` enumerated by `e : ω₁^M → F`. -/
private def bTowerStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (F e α r P : ZFSet.{u}) : Prop :=
  (α = ∅ ∧ P = ZFSet.omega) ∨
  (∃ β ∈ α, α = insert β β ∧ IsInfiniteSubOmega P ∧
    ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β A ∈ r ∧
      AlmostSubset P A ∧ ¬ AlmostSubset A P ∧
    ∃ f ∈ F, ZFSet.pair β f ∈ e ∧
      ∃ a ∈ omegaFunsIn M,
        (∀ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, ZFSet.pair n y ∈ a → y ∈ P) ∧
        (∀ n ∈ ZFSet.omega, ∀ n' ∈ ZFSet.omega, n' = insert n n →
          ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
          ZFSet.pair n y₁ ∈ a → ZFSet.pair n' y₂ ∈ a → y₁ ∈ y₂) ∧
        (∀ z ∈ P, ∃ n ∈ ZFSet.omega, ZFSet.pair n z ∈ a) ∧
        (∀ n ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega,
          ZFSet.pair n v ∈ f → ZFSet.pair n y ∈ a → v ∈ y)) ∨
  (α ≠ ∅ ∧ (∀ β ∈ α, α ≠ insert β β) ∧ IsInfiniteSubOmega P ∧
    ∀ β ∈ α, ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β A ∈ r →
      AlmostSubset P A)

private theorem bTowerStep_definable {F e : ZFSet.{u}} (hFM : F ∈ M) (heM : e ∈ M) :
    Definable3 M (bTowerStep M F e) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hOFM : omegaFunsIn M ∈ M := omegaFunsIn_mem
  let infRaw (ia iw : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ ia ⊆ ρ iw ∧ ∀ N ∈ ρ iw, ∃ n ∈ ρ ia, N ∈ n) :=
    (PureDelta0.subset ia iw).and
      (PureDelta0.ball iw (PureDelta0.bex (ia + 1) (PureDelta0.mem 1 0)))
  let asRaw (ia ib iw : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N ∈ ρ iw, ∀ n ∈ ρ ia, N ∈ n → n ∈ ρ ib) :=
    PureDelta0.bex iw
      (PureDelta0.ball (ia + 1) ((PureDelta0.mem 1 0).imp (PureDelta0.mem 0 (ib + 2))))
  -- Under `∃ β, ∃ A, ∃ f, ∃ a` (4 binders):
  -- `0=a, 1=f, 2=A, 3=β, 4=α, 5=r, 6=P, 7=ω, 8=𝒫(ω), 9=F, 10=e, 11=ω^ω`.
  let hA1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ n ∈ τ 7, ∀ y ∈ τ 7, ZFSet.pair n y ∈ τ 0 → y ∈ τ 6) :=
    PureDelta0.ball 7 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.mem 0 8)))
  let hA2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ n ∈ τ 7, ∀ n' ∈ τ 7, n' = insert n n → ∀ y₁ ∈ τ 7, ∀ y₂ ∈ τ 7,
        ZFSet.pair n y₁ ∈ τ 0 → ZFSet.pair n' y₂ ∈ τ 0 → y₁ ∈ y₂) :=
    PureDelta0.ball 7 (PureDelta0.ball 8 ((PureDelta0.isSucc 1 0).imp
      (PureDelta0.ball 9 (PureDelta0.ball 10 ((PureDelta0.pair_mem 3 1 4).imp
        ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.mem 1 0)))))))
  let hA3 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z ∈ τ 6, ∃ n ∈ τ 7, ZFSet.pair n z ∈ τ 0) :=
    PureDelta0.ball 6 (PureDelta0.bex 8 (PureDelta0.pair_mem 0 1 2))
  let hA4 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ n ∈ τ 7, ∀ v ∈ τ 7, ∀ y ∈ τ 7, ZFSet.pair n v ∈ τ 1 → ZFSet.pair n y ∈ τ 0 → v ∈ y) :=
    PureDelta0.ball 7 (PureDelta0.ball 8 (PureDelta0.ball 9 ((PureDelta0.pair_mem 2 1 4).imp
      ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.mem 1 0)))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 0 = ∅ ∧ ρ 2 = ρ 3) ∨
      (∃ β ∈ ρ 0, ρ 0 = insert β β ∧ (ρ 2 ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ ρ 2, N ∈ n) ∧
        ∃ A ∈ ρ 4, ZFSet.pair β A ∈ ρ 1 ∧
          (∃ N ∈ ρ 3, ∀ n ∈ ρ 2, N ∈ n → n ∈ A) ∧
          ¬ (∃ N ∈ ρ 3, ∀ n ∈ A, N ∈ n → n ∈ ρ 2) ∧
        ∃ f ∈ ρ 5, ZFSet.pair β f ∈ ρ 6 ∧
          ∃ a ∈ ρ 7,
            (∀ n ∈ ρ 3, ∀ y ∈ ρ 3, ZFSet.pair n y ∈ a → y ∈ ρ 2) ∧
            (∀ n ∈ ρ 3, ∀ n' ∈ ρ 3, n' = insert n n → ∀ y₁ ∈ ρ 3, ∀ y₂ ∈ ρ 3,
              ZFSet.pair n y₁ ∈ a → ZFSet.pair n' y₂ ∈ a → y₁ ∈ y₂) ∧
            (∀ z ∈ ρ 2, ∃ n ∈ ρ 3, ZFSet.pair n z ∈ a) ∧
            (∀ n ∈ ρ 3, ∀ v ∈ ρ 3, ∀ y ∈ ρ 3,
              ZFSet.pair n v ∈ f → ZFSet.pair n y ∈ a → v ∈ y)) ∨
      (ρ 0 ≠ ∅ ∧ (∀ β ∈ ρ 0, ρ 0 ≠ insert β β) ∧
        (ρ 2 ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ ρ 2, N ∈ n) ∧
        ∀ β ∈ ρ 0, ∀ A ∈ ρ 4, ZFSet.pair β A ∈ ρ 1 →
          ∃ N ∈ ρ 3, ∀ n ∈ ρ 2, N ∈ n → n ∈ A)) :=
    ((PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)).or
      ((PureDelta0.bex 0 ((PureDelta0.isSucc 0 1).and ((infRaw 3 4).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 3).and ((asRaw 4 0 5).and
          ((asRaw 0 4 5).not.and (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and
            (PureDelta0.bex 10 (hA1.and (hA2.and (hA3.and hA4))))))))))))).or
       ((PureDelta0.isEmpty 0).not.and ((PureDelta0.ball 0 (PureDelta0.isSucc 0 1).not).and
        ((infRaw 2 3).and (PureDelta0.ball 0 (PureDelta0.ball 5
          ((PureDelta0.pair_mem 1 0 3).imp (asRaw 4 0 5))))))))
  have hD := hRaw.toDefinable3 (M := M)
    [ZFSet.omega, TransitiveModel.powersetIn M ZFSet.omega, F, e, omegaFunsIn M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact hD.of_iff fun _ _ => by
    simp only [bTowerStep, IsInfiniteSubOmega, AlmostSubset, envCons_zero, envCons_succ,
      envOfList, List.getD_cons_zero, List.getD_cons_succ]

private theorem bTowerStep_partial_props {F e α r : ZFSet.{u}}
    (hα1 : α ∈ aleph1In M)
    (hrFunc : ZFSet.IsFunc α (TransitiveModel.powersetIn M ZFSet.omega) r)
    (hrStep : ∀ β ∈ α, bTowerStep M F e β (restrict r β) (apply r β)) :
    (∀ β ∈ α, IsInfiniteSubOmega (apply r β)) ∧
    (∀ β ∈ α, ∀ γ ∈ α, β ∈ γ →
      AlmostSubset (apply r γ) (apply r β) ∧ ¬ AlmostSubset (apply r β) (apply r γ)) := by
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  have hWInf : IsInfiniteSubOmega ZFSet.omega :=
    ⟨fun _ h => h, fun N hN => ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  have hASTrans : ∀ a b c, a ⊆ ZFSet.omega → AlmostSubset a b → AlmostSubset b c →
      AlmostSubset a c := by
    rintro a b c haW ⟨N₁, hN₁, h1⟩ ⟨N₂, hN₂, h2⟩
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hN₁; obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hN₂
    refine ⟨zfNat (max k₁ k₂), zfNat_mem_omega _, fun n hna hgt => ?_⟩
    obtain ⟨kn, rfl⟩ := mem_omega_iff.mp (haW hna)
    have hkn : max k₁ k₂ < kn := zfNat_mem_iff.mp hgt
    exact h2 (zfNat kn) (h1 (zfNat kn) hna (zfNat_mem_iff.mpr (by omega)))
      (zfNat_mem_iff.mpr (by omega))
  have hαOrd : ZFSet.IsOrdinal α := h1Ord.mem hα1
  have hInf : ∀ β ∈ α, IsInfiniteSubOmega (apply r β) := fun β hβα => by
    rcases hrStep β hβα with ⟨_, hW'⟩ | ⟨_, _, _, hI, _⟩ | ⟨_, _, hI, _⟩
    · exact hW' ▸ hWInf
    · exact hI
    · exact hI
  refine ⟨hInf, fun β hβα γ hγα hβγ => ?_⟩
  refine ZFSet.mem_wf.induction (C := fun γ => γ ∈ α → ∀ β ∈ γ,
      AlmostSubset (apply r γ) (apply r β) ∧ ¬ AlmostSubset (apply r β) (apply r γ)) γ
    (fun γ ih hγα β hβγ => ?_) hγα β hβγ
  have hβα : β ∈ α := hαOrd.isTransitive _ hγα hβγ
  rcases hrStep γ hγα with ⟨rfl, _⟩ | ⟨δ, hδγ, hγEq, _, A, _, hδA, hAS1, hNotAS1, _⟩ |
      ⟨_, hγLim, _, hAllAS⟩
  · exact (ZFSet.notMem_empty β hβγ).elim
  · have hδα : δ ∈ α := hαOrd.isTransitive _ hγα hδγ
    have hAEq : A = apply r δ :=
      (apply_eq_of_mem (isFunction_of_isFunc hrFunc) (mem_restrict.mp hδA).1).symm
    rw [hAEq] at hAS1 hNotAS1
    rcases ZFSet.mem_insert_iff.mp (hγEq ▸ hβγ) with rfl | hβδ
    · exact ⟨hAS1, hNotAS1⟩
    · obtain ⟨hδβ, hNotβδ⟩ := ih δ hδγ hδα β hβδ
      exact ⟨hASTrans _ _ _ (hInf γ hγα).1 hAS1 hδβ, fun hβγ' =>
        hNotβδ (hASTrans _ _ _ (hInf β hβα).1 hβγ' hAS1)⟩
  · have hβP : apply r β ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      apply_mem_codomain hrFunc hβα
    have hβPair : ZFSet.pair β (apply r β) ∈ restrict r γ :=
      mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hrFunc)
        ((dom_eq_of_isFunc hrFunc).symm ▸ hβα), β, hβγ, apply r β, rfl⟩
    have hγβ : AlmostSubset (apply r γ) (apply r β) := hAllAS β hβγ _ hβP hβPair
    have hSuccIn : insert β β ∈ γ := by
      have hSuccOrd : ZFSet.IsOrdinal (insert β β) := by
        have hβOrd := hαOrd.mem hβα
        rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
        refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
          · exact ZFSet.mem_insert_of_mem _ hy
          · exact ZFSet.mem_insert_of_mem _ (hβOrd.isTransitive _ hxβ hy)
        · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
          · exact hβOrd
          · exact hβOrd.mem hxβ
      rcases ZFSet.IsOrdinal.mem_trichotomous hSuccOrd (hαOrd.mem hγα) with hlt | heq | hgt
      · exact hlt
      · exact (hγLim β hβγ heq.symm).elim
      · rcases ZFSet.mem_insert_iff.mp hgt with rfl | h
        · exact (ZFSet.mem_irrefl γ hβγ).elim
        · exact (ZFSet.mem_asymm hβγ h).elim
    have hSuccα : insert β β ∈ α := hαOrd.isTransitive _ hγα hSuccIn
    have hγS : AlmostSubset (apply r γ) (apply r (insert β β)) :=
      hAllAS (insert β β) hSuccIn _ (apply_mem_codomain hrFunc hSuccα)
        (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hrFunc)
          ((dom_eq_of_isFunc hrFunc).symm ▸ hSuccα), insert β β, hSuccIn, _, rfl⟩)
    have hNotβS : ¬ AlmostSubset (apply r β) (apply r (insert β β)) :=
      (ih (insert β β) hSuccIn hSuccα β (ZFSet.mem_insert _ _)).2
    exact ⟨hγβ, fun hβγ' => hNotβS (hASTrans _ _ _ (hInf β hβα).1 hβγ' hγS)⟩

/-- Helper: given strictly increasing `a ∈ omegaFunsIn M` with `ran a = P`, and `x, y`
interleaving inside `S ⊆* P`, we get `EventuallyLe f y` whenever `∀ n, f(n) ∈ a(n)`. -/
private theorem eventuallyLe_of_almostSubset_fastEnum {S P f a x y : ZFSet.{u}}
    (hfM : f ∈ omegaFunsIn M) (haM : a ∈ omegaFunsIn M)
    (hxM : x ∈ omegaFunsIn M) (hyM : y ∈ omegaFunsIn M)
    (hAS : AlmostSubset S P)
    (hXYInS : ∀ n ∈ ZFSet.omega.{u}, apply x n ∈ S ∧ apply y n ∈ S)
    (hXYStep : ∀ n ∈ ZFSet.omega.{u}, apply x n ∈ apply y n ∧ apply y n ∈ apply x (insert n n))
    (hAInc : ∀ n ∈ ZFSet.omega.{u}, ∀ n' ∈ ZFSet.omega.{u}, n' = insert n n →
      ∀ y₁ ∈ ZFSet.omega.{u}, ∀ y₂ ∈ ZFSet.omega.{u},
        ZFSet.pair n y₁ ∈ a → ZFSet.pair n' y₂ ∈ a → y₁ ∈ y₂)
    (hASurj : ∀ z ∈ P, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n z ∈ a)
    (hADom : ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ∀ u ∈ ZFSet.omega.{u},
      ZFSet.pair n v ∈ f → ZFSet.pair n u ∈ a → v ∈ u) :
    EventuallyLe f y := by
  have hfFunc := (mem_omegaFunsIn.mp hfM).2
  have haFunc := (mem_omegaFunsIn.mp haM).2
  have hxFunc := (mem_omegaFunsIn.mp hxM).2
  have hyFunc := (mem_omegaFunsIn.mp hyM).2
  obtain ⟨N, hNW, hNAS⟩ := hAS
  obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW
  have hxNat : ∀ j : ℕ, ∃ k : ℕ, apply x (zfNat.{u} j) = zfNat.{u} k := fun j =>
    mem_omega_iff.mp (apply_mem_codomain hxFunc (zfNat_mem_omega j))
  have hyNat : ∀ j : ℕ, ∃ k : ℕ, apply y (zfNat.{u} j) = zfNat.{u} k := fun j =>
    mem_omega_iff.mp (apply_mem_codomain hyFunc (zfNat_mem_omega j))
  have haNat : ∀ j : ℕ, ∃ k : ℕ, apply a (zfNat.{u} j) = zfNat.{u} k := fun j =>
    mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega j))
  let xv (j : ℕ) : ℕ := (hxNat j).choose
  let yv (j : ℕ) : ℕ := (hyNat j).choose
  let av (j : ℕ) : ℕ := (haNat j).choose
  have hxv : ∀ j, apply x (zfNat.{u} j) = zfNat.{u} (xv j) := fun j => (hxNat j).choose_spec
  have hyv : ∀ j, apply y (zfNat.{u} j) = zfNat.{u} (yv j) := fun j => (hyNat j).choose_spec
  have hav : ∀ j, apply a (zfNat.{u} j) = zfNat.{u} (av j) := fun j => (haNat j).choose_spec
  have hxyLt : ∀ j : ℕ, xv j < yv j ∧ yv j < xv (j + 1) := fun j => by
    obtain ⟨h1, h2⟩ := hXYStep (zfNat j) (zfNat_mem_omega j)
    rw [hxv j, hyv j] at h1
    change apply y (zfNat j) ∈ apply x (zfNat (j + 1)) at h2
    rw [hyv j, hxv (j + 1)] at h2
    exact ⟨zfNat_mem_iff.mp h1, zfNat_mem_iff.mp h2⟩
  have hLower : ∀ j : ℕ, 2 * j ≤ xv j ∧ 2 * j + 1 ≤ yv j := fun j => by
    induction j with
    | zero => have := (hxyLt 0).1; omega
    | succ j ih => have := hxyLt j; have := hxyLt (j + 1); omega
  have hAStrict : ∀ i j : ℕ, i < j → av i < av j := by
    have hStep : ∀ i : ℕ, av i < av (i + 1) := fun i => by
      have hi : zfNat.{u} i ∈ ZFSet.omega.{u} := zfNat_mem_omega i
      have hi1 : zfNat.{u} (i + 1) ∈ ZFSet.omega.{u} := zfNat_mem_omega (i + 1)
      have hP1 :=
        pair_apply_mem (isFunction_of_isFunc haFunc) ((dom_eq_of_isFunc haFunc).symm ▸ hi)
      have hP2 :=
        pair_apply_mem (isFunction_of_isFunc haFunc) ((dom_eq_of_isFunc haFunc).symm ▸ hi1)
      have hLt := hAInc (zfNat i) hi (zfNat (i + 1)) hi1 rfl
        (apply a (zfNat i)) (apply_mem_codomain haFunc hi)
        (apply a (zfNat (i + 1))) (apply_mem_codomain haFunc hi1) hP1 hP2
      rw [hav i, hav (i + 1)] at hLt
      exact zfNat_mem_iff.mp hLt
    intro i j hij
    induction j with
    | zero => omega
    | succ j ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hij with hlt | rfl
      · exact lt_trans (ih hlt) (hStep j)
      · exact hStep i
  -- Interleaved sequence `zv(i)` starting at `xv(kN + 1)`: all values lie in `S` and `> kN`,
  -- hence in `P = ran a`, giving a strictly increasing sequence of `a`-indices `mv(i) ≥ i`!
  let zv (i : ℕ) : ℕ := if i % 2 = 0 then xv (kN + 1 + i / 2) else yv (kN + 1 + i / 2)
  have hzvLt : ∀ i : ℕ, zv i < zv (i + 1) := fun i => by
    dsimp only [zv]
    by_cases h : i % 2 = 0
    · have h1 : (i + 1) % 2 ≠ 0 := by omega
      have h2 : (i + 1) / 2 = i / 2 := by omega
      simp only [h, h1, h2, ↓reduceIte]; exact (hxyLt _).1
    · have h1 : (i + 1) % 2 = 0 := by omega
      have h2 : (i + 1) / 2 = i / 2 + 1 := by omega
      simp only [h, h1, h2, ↓reduceIte]
      have h3 : kN + 1 + (i / 2 + 1) = (kN + 1 + i / 2) + 1 := by omega
      rw [h3]; exact (hxyLt _).2
  have hzvInP : ∀ i : ℕ, ∃ m : ℕ, av m = zv i := fun i => by
    have hInS : zfNat.{u} (zv i) ∈ S := by
      dsimp only [zv]
      split_ifs
      · rw [← hxv]; exact (hXYInS _ (zfNat_mem_omega _)).1
      · rw [← hyv]; exact (hXYInS _ (zfNat_mem_omega _)).2
    have hGtN : zfNat.{u} kN ∈ zfNat.{u} (zv i) := by
      apply zfNat_mem_iff.mpr
      dsimp only [zv]
      split_ifs
      · have := (hLower (kN + 1 + i / 2)).1; omega
      · have := (hLower (kN + 1 + i / 2)).2; omega
    obtain ⟨n, hnW, hna⟩ := hASurj _ (hNAS _ hInS hGtN)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    refine ⟨m, zfNat_injective ?_⟩
    rw [← hav m, apply_eq_of_mem (isFunction_of_isFunc haFunc) hna]
  let mv (i : ℕ) : ℕ := (hzvInP i).choose
  have hmv : ∀ i, av (mv i) = zv i := fun i => (hzvInP i).choose_spec
  have hmvGe : ∀ i : ℕ, i ≤ mv i := fun i => by
    induction i with
    | zero => omega
    | succ i ih =>
      have hLt : av (mv i) < av (mv (i + 1)) := by rw [hmv i, hmv (i + 1)]; exact hzvLt i
      have hMLt : mv i < mv (i + 1) := by
        by_contra hLe; push Not at hLe
        rcases lt_or_eq_of_le hLe with h | h
        · exact Nat.lt_asymm hLt (hAStrict _ _ h)
        · rw [h] at hLt; exact Nat.lt_irrefl _ hLt
      omega
  have hyvMono : ∀ j₁ j₂ : ℕ, j₁ ≤ j₂ → yv j₁ ≤ yv j₂ := fun j₁ j₂ hle => by
    induction j₂ with
    | zero => exact (by omega : j₁ = 0) ▸ le_rfl
    | succ j₂ ih =>
      rcases Nat.le_succ_iff_eq_or_le.mp hle with rfl | h
      · exact le_rfl
      · exact le_trans (ih h) (le_of_lt (lt_trans (hxyLt j₂).2 (hxyLt (j₂ + 1)).1))
  refine ⟨zfNat (2 * kN + 1), zfNat_mem_omega _, fun n hnW hSub => ?_⟩
  obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hnW
  have hknGe : 2 * kN + 1 ≤ kn := by
    by_contra hLt; push Not at hLt
    exact ZFSet.mem_irrefl (zfNat kn) (hSub (zfNat_mem_iff.mpr hLt))
  have hfnPair :=
    pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hnW)
  have hanPair :=
    pair_apply_mem (isFunction_of_isFunc haFunc) ((dom_eq_of_isFunc haFunc).symm ▸ hnW)
  have hfnLtA : apply f (zfNat kn) ∈ apply a (zfNat kn) :=
    hADom (zfNat kn) hnW _ (apply_mem_codomain hfFunc hnW) _ (apply_mem_codomain haFunc hnW)
      hfnPair hanPair
  obtain ⟨fn, hfn⟩ := mem_omega_iff.mp (apply_mem_codomain hfFunc hnW)
  rw [hfn, hav kn] at hfnLtA
  have hfnLt : fn < av kn := zfNat_mem_iff.mp hfnLtA
  have havLeZv : av kn ≤ zv kn := by
    rw [← hmv kn]
    rcases lt_or_eq_of_le (hmvGe kn) with h | h
    · exact le_of_lt (hAStrict _ _ h)
    · exact h ▸ le_rfl
  have hzvLeYv : zv kn ≤ yv kn := by
    have hIdx : kN + 1 + kn / 2 ≤ kn := by omega
    dsimp only [zv]
    split_ifs
    · exact le_trans (le_of_lt (hxyLt _).1) (hyvMono _ _ hIdx)
    · exact hyvMono _ _ hIdx
  rw [hfn, hyv kn]
  intro z hz
  obtain ⟨kz, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega fn) hz)
  exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (by omega))

/-- Successor-stage existence for `bTowerStep`: given infinite `A ∈ 𝒫^M(ω)` and `f ∈ omegaFunsIn M`,
produce an infinite proper almost-subset `P ⊆ A` with a strictly increasing enumeration dominating
`f`. -/
private theorem bTowerStep_succ_exists {A f : ZFSet.{u}}
    (hAM : A ∈ M) (hAInf : IsInfiniteSubOmega A) (hfM : f ∈ omegaFunsIn M) :
    ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega.{u},
      IsInfiniteSubOmega P ∧ AlmostSubset P A ∧ ¬ AlmostSubset A P ∧
      ∃ a ∈ omegaFunsIn M,
        (∀ n ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ a → y ∈ P) ∧
        (∀ n ∈ ZFSet.omega.{u}, ∀ n' ∈ ZFSet.omega.{u}, n' = insert n n →
          ∀ y₁ ∈ ZFSet.omega.{u}, ∀ y₂ ∈ ZFSet.omega.{u},
            ZFSet.pair n y₁ ∈ a → ZFSet.pair n' y₂ ∈ a → y₁ ∈ y₂) ∧
        (∀ z ∈ P, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n z ∈ a) ∧
        (∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.omega.{u},
          ZFSet.pair n v ∈ f → ZFSet.pair n y ∈ a → v ∈ y) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨a, haM, b, hbM, hABIn, hABStep⟩ := exists_double_seq_in_inf hAM hAInf hfM
  obtain ⟨haMem, haFunc⟩ := mem_omegaFunsIn.mp haM
  obtain ⟨_, hbFunc⟩ := mem_omegaFunsIn.mp hbM
  let P := ran a
  have hPM : P ∈ M := ran_mem haMem
  have hPSubA : P ⊆ A := fun z hz => by
    obtain ⟨n, hnz⟩ := mem_ran.mp hz
    have hnW := (ZFSet.pair_mem_prod.mp (haFunc.1 hnz)).1
    have hEq := (apply_eq_of_mem (isFunction_of_isFunc haFunc) hnz).symm
    exact hEq ▸ (hABIn n hnW).1
  have hPP : P ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hPM, fun z hz => hAInf.1 (hPSubA hz)⟩
  have hAStrict : ∀ i j : ℕ, i < j → apply a (zfNat i) ∈ apply a (zfNat j) := by
    have h1 : ∀ i : ℕ, apply a (zfNat i) ∈ apply a (zfNat (i + 1)) := fun i => by
      obtain ⟨_, hxy, hyx⟩ := hABStep (zfNat i) (zfNat_mem_omega i)
      have hOrd := isOrdinal_omega.mem (apply_mem_codomain haFunc (zfNat_mem_omega (i + 1)))
      exact hOrd.isTransitive _ hyx hxy
    intro i j hij
    induction j with
    | zero => omega
    | succ j ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hij with hlt | rfl
      · have hOrd := isOrdinal_omega.mem (apply_mem_codomain haFunc (zfNat_mem_omega (j + 1)))
        exact hOrd.isTransitive _ (h1 j) (ih hlt)
      · exact h1 i
  have hAGe : ∀ j : ℕ, ∃ k : ℕ, j ≤ k ∧ apply a (zfNat j) = zfNat k := fun j => by
    induction j with
    | zero =>
      obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega 0))
      exact ⟨k, Nat.zero_le k, hk⟩
    | succ j ih =>
      obtain ⟨k, hjk, hk⟩ := ih
      obtain ⟨k', hk'⟩ :=
        mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega (j + 1)))
      have hLt := hAStrict j (j + 1) (Nat.lt_succ_self j)
      rw [hk, hk'] at hLt; have := zfNat_mem_iff.mp hLt
      exact ⟨k', by omega, hk'⟩
  have hPInf : IsInfiniteSubOmega P := ⟨fun z hz => hAInf.1 (hPSubA hz), fun N hNW => by
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW
    obtain ⟨k, hGe, hk⟩ := hAGe (kN + 1)
    refine ⟨apply a (zfNat (kN + 1)), mem_ran.mpr ⟨zfNat (kN + 1),
      pair_apply_mem (isFunction_of_isFunc haFunc)
        ((dom_eq_of_isFunc haFunc).symm ▸ zfNat_mem_omega _)⟩, ?_⟩
    rw [hk]; exact zfNat_mem_iff.mpr (by omega)⟩
  have hNotAS : ¬ AlmostSubset A P := by
    rintro ⟨N, hNW, hAS⟩
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW
    have hbInA := (hABIn (zfNat kN) (zfNat_mem_omega kN)).2
    have hbGtN : zfNat kN ∈ apply b (zfNat kN) := by
      obtain ⟨k, hGe, hk⟩ := hAGe kN
      have hab := (hABStep (zfNat kN) (zfNat_mem_omega kN)).2.1
      obtain ⟨kb, hkb⟩ := mem_omega_iff.mp (apply_mem_codomain hbFunc (zfNat_mem_omega kN))
      rw [hk, hkb] at hab; have := zfNat_mem_iff.mp hab
      rw [hkb]; exact zfNat_mem_iff.mpr (by omega)
    obtain ⟨m, hmb⟩ := mem_ran.mp (hAS _ hbInA hbGtN)
    obtain ⟨km, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (haFunc.1 hmb)).1
    have hbEqA : apply b (zfNat kN) = apply a (zfNat km) :=
      (apply_eq_of_mem (isFunction_of_isFunc haFunc) hmb).symm
    have hOrdA := isOrdinal_omega.mem (apply_mem_codomain haFunc (zfNat_mem_omega km))
    rcases Nat.lt_or_ge kN km with hLt | hGe
    · have h1 := (hABStep (zfNat kN) (zfNat_mem_omega kN)).2.2
      rcases Nat.eq_or_lt_of_le (Nat.succ_le_of_lt hLt) with rfl | hLt'
      · exact ZFSet.mem_irrefl _ (hbEqA ▸ h1)
      · exact ZFSet.mem_irrefl _ (hbEqA ▸ hOrdA.isTransitive _ (hAStrict (kN + 1) km hLt') h1)
    · have h1 := (hABStep (zfNat kN) (zfNat_mem_omega kN)).2.1
      rcases Nat.eq_or_lt_of_le hGe with rfl | hLt'
      · exact ZFSet.mem_irrefl _ (hbEqA ▸ h1)
      · have hOrdB := isOrdinal_omega.mem (apply_mem_codomain hbFunc (zfNat_mem_omega kN))
        exact ZFSet.mem_irrefl _ (hbEqA ▸ hOrdB.isTransitive _ h1 (hAStrict km kN hLt'))
  exact ⟨P, hPP, hPInf, ⟨∅, ZFSet.omega_zero, fun n hn _ => hPSubA hn⟩, hNotAS, a, haM,
    fun n _ y _ hny => mem_ran.mpr ⟨n, hny⟩,
    fun n hn n' _ hn' y₁ _ y₂ _ h1 h2 => by
      obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hn
      have hy₁ := (apply_eq_of_mem (isFunction_of_isFunc haFunc) h1).symm
      have hy₂ := (apply_eq_of_mem (isFunction_of_isFunc haFunc) (hn' ▸ h2)).symm
      rw [hy₁, hy₂]; exact hAStrict kn (kn + 1) (Nat.lt_succ_self kn),
    fun z hz => let ⟨n, hnz⟩ := mem_ran.mp hz
      ⟨n, (ZFSet.pair_mem_prod.mp (haFunc.1 hnz)).1, hnz⟩,
    fun n hn v _ u _ hnv hnu => by
      have hv := (apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hfM).2) hnv).symm
      have hu := (apply_eq_of_mem (isFunction_of_isFunc haFunc) hnu).symm
      rw [hv, hu]; exact (hABStep n hn).1⟩

/-- **ZFC inequality `𝔱 ≤ 𝔟` (`𝔟 = ℵ₁ → 𝔱 = ℵ₁`)**: given an unbounded family `F ⊆ ω^ω` of size
`≤ ℵ₁`, construct a strictly almost-decreasing `ω₁`-tower `T` whose successor step `T_{β+1}` has
an increasing enumeration dominating `e(β) ∈ F`. -/
theorem boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (hB : BoundingNumberEqAleph1In M) : TowerNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  obtain ⟨F, hFM, hFInj, hFSub, hFUnb⟩ := hB
  have hWInf : IsInfiniteSubOmega ZFSet.omega :=
    ⟨fun _ h => h, fun N hN => ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  have hWP : ZFSet.omega ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hW, fun _ h => h⟩
  have hFNe : ∃ f₀, f₀ ∈ F := by
    let c0 := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, pr = ZFSet.pair n ∅)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hc0M : c0 ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} => ∃ n ∈ σ 1, σ 0 = ZFSet.pair n (σ 2)) :=
        PureDelta0.bex 1 (PureDelta0.isPair 0 3 1)
      have hD := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, (∅ : ZFSet.{u})] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hW
        · exact TransitiveModel.empty_mem M)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW hW)
    have hc0In : c0 ∈ omegaFunsIn M := mem_omegaFunsIn.mpr ⟨hc0M, ZFSet.sep_subset, fun n hn =>
      ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_zero⟩, n, hn, rfl⟩,
       fun y hy => let ⟨_, _, _, hP⟩ := ZFSet.mem_sep.mp hy; (ZFSet.pair_inj.mp hP).2⟩⟩
    obtain ⟨f₀, hf₀F, _⟩ := hFUnb c0 hc0In
    exact ⟨f₀, hf₀F⟩
  obtain ⟨f₀, hf₀F⟩ := hFNe
  obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hFM h1M hf₀F hFInj
  obtain ⟨T, hTFuns, hTStep⟩ := exists_ord_seq_of_step h1M h1Ord hPW hWP
    (bTowerStep_definable hFM heM) (fun α hα1 r hrM hrFunc hrPrev => by
      have hαOrd : ZFSet.IsOrdinal α := h1Ord.mem hα1
      by_cases hα0 : α = ∅
      · exact ⟨ZFSet.omega, hWP, Or.inl ⟨hα0, rfl⟩⟩
      by_cases hαSucc : ∃ β ∈ α, α = insert β β
      · obtain ⟨β, hβα, hαEq⟩ := hαSucc
        have hβ1 : β ∈ aleph1In M := h1Ord.isTransitive _ hα1 hβα
        have hAInf := (bTowerStep_partial_props hα1 hrFunc hrPrev).1 β hβα
        have hAP : apply r β ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          apply_mem_codomain hrFunc hβα
        have hAM : apply r β ∈ M := hTrans hPW hAP
        have hβPair : ZFSet.pair β (apply r β) ∈ r :=
          pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hβα)
        have hfβF : apply e β ∈ F := apply_mem_codomain heFunc hβ1
        have hfβPair : ZFSet.pair β (apply e β) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hβ1)
        obtain ⟨P, hPP, hPInf, hPAS, hNotAS, a, haM, hA1, hA2, hA3, hA4⟩ :=
          bTowerStep_succ_exists hAM hAInf (hFSub hfβF)
        exact ⟨P, hPP, Or.inr (Or.inl ⟨β, hβα, hαEq, hPInf, apply r β, hAP, hβPair, hPAS, hNotAS,
          apply e β, hfβF, hfβPair, a, haM, hA1, hA2, hA3, hA4⟩)⟩
      · push Not at hαSucc
        obtain ⟨hInf, hDec⟩ := bTowerStep_partial_props hα1 hrFunc hrPrev
        have hExPI : ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega,
            IsInfiniteSubOmega P ∧ ∀ β ∈ α, AlmostSubset P (apply r β) := by
          by_contra hNo; push Not at hNo
          exact not_isCountableIn_of_isTowerIn (hTrans h1M hα1) hrM
            ⟨hαOrd, hrFunc, hInf, hDec, hNo⟩ (isCountableIn_of_mem_aleph1In hα1)
        obtain ⟨P, hPP, hPInf, hPAS⟩ := hExPI
        refine ⟨P, hPP, Or.inr (Or.inr ⟨hα0, hαSucc, hPInf, fun β hβα A _ hβA => ?_⟩)⟩
        have hAEq : A = apply r β := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hβA).symm
        exact hAEq ▸ hPAS β hβα)
  obtain ⟨hTM, hTFunc⟩ := (TransitiveModel.mem_funsIn h1M hPW).mp hTFuns
  have hTInf : ∀ α ∈ aleph1In M, IsInfiniteSubOmega (apply T α) := fun α hα1 => by
    rcases hTStep α hα1 with ⟨_, hW'⟩ | ⟨_, _, _, hI, _⟩ | ⟨_, _, hI, _⟩
    · exact hW' ▸ hWInf
    · exact hI
    · exact hI
  have hTDec : ∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ∈ β →
      AlmostSubset (apply T β) (apply T α) ∧ ¬ AlmostSubset (apply T α) (apply T β) := by
    intro α hα1 β hβ1 hαβ
    have hβS1 : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ1
    let r := restrict T (insert β β)
    have hrFunc : ZFSet.IsFunc (insert β β) (TransitiveModel.powersetIn M ZFSet.omega) r :=
      ⟨fun p hp => let ⟨hpT, γ, hγ, A, hE⟩ := mem_restrict.mp hp
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hγ, (ZFSet.pair_mem_prod.mp (hTFunc.1 (hE ▸ hpT))).2⟩,
       fun γ hγ => let ⟨A, hγA, hu⟩ := hTFunc.2 γ (h1Ord.isTransitive _ hβS1 hγ)
        ⟨A, mem_restrict.mpr ⟨hγA, γ, hγ, A, rfl⟩, fun A' hA' => hu A' (mem_restrict.mp hA').1⟩⟩
    have hrApp : ∀ γ ∈ insert β β, apply r γ = apply T γ := fun γ hγ =>
      apply_eq_of_mem (isFunction_of_isFunc hrFunc) (mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hTFunc)
          ((dom_eq_of_isFunc hTFunc).symm ▸ h1Ord.isTransitive _ hβS1 hγ), γ, hγ, _, rfl⟩)
    have hrPrev : ∀ γ ∈ insert β β, bTowerStep M F e γ (restrict r γ) (apply r γ) := fun γ hγ => by
      have hRestrEq : restrict r γ = restrict T γ := by
        ext p; simp only [r, mem_restrict]
        exact ⟨fun ⟨⟨hpT, _⟩, δ, hδγ, A, hE⟩ => ⟨hpT, δ, hδγ, A, hE⟩,
          fun ⟨hpT, δ, hδγ, A, hE⟩ =>
            ⟨⟨hpT, δ, (h1Ord.mem hβS1).isTransitive _ hγ hδγ, A, hE⟩, δ, hδγ, A, hE⟩⟩
      rw [hRestrEq, hrApp γ hγ]; exact hTStep γ (h1Ord.isTransitive _ hβS1 hγ)
    have hRes := (bTowerStep_partial_props hβS1 hrFunc hrPrev).2
      α (ZFSet.mem_insert_of_mem _ hαβ) β (ZFSet.mem_insert _ _) hαβ
    rwa [hrApp α (ZFSet.mem_insert_of_mem _ hαβ), hrApp β (ZFSet.mem_insert _ _)] at hRes
  refine ⟨T, hTM, h1Ord, hTFunc, hTInf, hTDec, fun S hSP hSInf => ?_⟩
  obtain ⟨x, hxM, y, hyM, hXYInS, hXYStep⟩ :=
    exists_double_seq_in_inf (hTrans hPW hSP) hSInf (hFSub hf₀F)
  obtain ⟨f, hfF, hfNotLe⟩ := hFUnb y hyM
  obtain ⟨β, hβ1, hβf⟩ := heSurj f hfF
  have hβS1 : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ1
  refine ⟨insert β β, hβS1, fun hAS => ?_⟩
  rcases hTStep (insert β β) hβS1 with ⟨h0, _⟩ |
      ⟨β', hβ', hEq, _, _, _, _, _, _, f', _, hβ'f', a, haM, _, hAInc, hASurj, hADom⟩ |
      ⟨_, hLim, _⟩
  · exact ZFSet.notMem_empty β (h0 ▸ ZFSet.mem_insert _ _)
  · have hβEq : β' = β := by
      rcases ZFSet.mem_insert_iff.mp hβ' with h | h
      · exact h
      · exact (ZFSet.mem_insert_iff.mp (hEq ▸ ZFSet.mem_insert _ _)).elim Eq.symm
          (fun h' => (ZFSet.mem_asymm h h').elim)
    subst hβEq
    have hfEq : f' = f := (isFunction_of_isFunc heFunc).2 β' f' f hβ'f' hβf
    subst hfEq
    exact hfNotLe (eventuallyLe_of_almostSubset_fastEnum (hFSub hfF) haM hxM hyM hAS hXYInS
      (fun n hn => (hXYStep n hn).2) hAInc hASurj hADom)
  · exact hLim β (ZFSet.mem_insert _ _) rfl

/-- **Model A tower number (`𝔱 = ℵ₁`)**: in the length-`ω₂` finite-support iteration of
single-real random forcing over `M ⊨ CH`, `TowerNumberEqAleph1In M[G]`. -/
theorem fsRandom_towerNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {book eBook : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    TowerNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  have : TransitiveModel (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier :=
    (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).model
  exact boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (fsRandom_boundingNumberEqAleph1In M hCH hBookM hBookFunc heBookM heBookSpec hG)

end BoundingImpliesTower

end TopologyByExample.Forcing
