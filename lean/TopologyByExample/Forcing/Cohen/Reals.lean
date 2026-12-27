/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Cohen reals

The Cohen real at each coordinate, and the number of coordinates which a family of antichains uses.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CohenCichon

/-- The `ξ`-th Cohen real in the generic extension `M[G]` of `Add(ω, κ)`, as a function
`ω → 2`. -/
def cohenReal (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (G : Set ZFSet.{u}) (ξ : ZFSet.{u}) : ZFSet.{u} :=
  let F := ZFSet.sUnion (genericSet (cohenPoset M.carrier κ hκM) G)
  ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    pr = ZFSet.pair m b ∧ ZFSet.pair (ZFSet.pair ξ m) b ∈ F)
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

theorem mem_cohenReal (M : CTM.{u}) {κ ξ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}} {pr : ZFSet.{u}} :
    pr ∈ cohenReal M hκM G ξ ↔
      pr ∈ ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ∧
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair m b ∧
        ZFSet.pair (ZFSet.pair ξ m) b ∈
          ZFSet.sUnion (genericSet (cohenPoset M.carrier κ hκM) G) := by
  unfold cohenReal
  exact ZFSet.mem_sep

theorem cohenReal_mem_cantorRealsIn (M : CTM.{u}) {κ ξ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hξκ : ξ ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    letI : TransitiveModel MG := (M.extend (cohenPoset M.carrier κ hκM) hG).model
    cohenReal M hκM G ξ ∈ cantorRealsIn MG ∧
    ∀ p ∈ G, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ m) b ∈ p → ZFSet.pair m b ∈ cohenReal M hκM G ξ := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpG)
      have : TransitiveModel M.carrier := M.model
      exact ((mem_cohenPoset_P hκM).mp hpP).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1p⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2p⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨q, hqG, hqp₁, hqp₂⟩ := hG.directed ((mem_genericSet hG.subset).mp hp₁G)
        ((mem_genericSet hG.subset).mp hp₂G)
      have : TransitiveModel M.carrier := M.model
      have hSub1 := ((cohenPoset_le_iff hκM).mp hqp₁).2.2
      have hSub2 := ((cohenPoset_le_iff hκM).mp hqp₂).2.2
      exact ((mem_cohenPoset_P hκM).mp (hG.subset hqG)).2.2.1.2 x y₁ y₂ (hSub1 h1p) (hSub2 h2p)
  have hξMG : ξ ∈ MG := subset_genericExtension poset hG.one_mem (M.model.trans hκM hξκ)
  have hRealM : cohenReal M hκM G ξ ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    have h2M : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hW (zfNat_mem_omega 2)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair m b ∧
          ZFSet.pair (ZFSet.pair (ρ 3) m) b ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (rnd_pureDelta0_pairPairMem 5 1 0 6)))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega.{u}, zfNat.{u} 2, ξ, F]
      (by simp [hW, h2M, hξMG, hFMG])
    unfold cohenReal
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [F, poset, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW h2M)
  have hRealF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) (cohenReal M hκM G ξ) := by
    refine ⟨fun _ h => (mem_cohenReal M hκM).mp h |>.1, fun m hmW => ?_⟩
    have hDomDense : ∃ q ∈ G, ZFSet.pair ξ m ∈ dom q := by
      have : TransitiveModel M.carrier := M.model
      have hξM := TransitiveModel.trans hκM hξκ
      have hmM := TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem hmW
      let D := ZFSet.sep (fun q => ZFSet.pair ξ m ∈ dom q) poset.P
      have hDM : D ∈ M.carrier := by
        have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [ZFSet.pair ξ m]
          (by simp [TransitiveModel.pair_mem hξM hmM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) poset.P_mem
      have hDDense : poset.IsDense D := fun p hpP => by
        by_cases hIn : ZFSet.pair ξ m ∈ dom p
        · exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, hIn⟩, poset.le_refl p hpP⟩
        · obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
          let q := insert (ZFSet.pair (ZFSet.pair ξ m) ∅) p
          have hqM : q ∈ M.carrier := TransitiveModel.insert_mem
            (TransitiveModel.pair_mem (TransitiveModel.pair_mem hξM hmM)
              (TransitiveModel.empty_mem M.carrier)) hpM
          have hDomQ : dom q = insert (ZFSet.pair ξ m) (dom p) := by
            ext u; simp only [q, mem_dom, ZFSet.mem_insert_iff]; constructor
            · rintro ⟨b, hEq | hup⟩
              · exact Or.inl (ZFSet.pair_inj.mp hEq).1
              · exact Or.inr ⟨b, hup⟩
            · rintro (rfl | ⟨b, hup⟩)
              · exact ⟨∅, Or.inl rfl⟩
              · exact ⟨b, Or.inr hup⟩
          have hqP : q ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hqM, fun z hz => by
              rcases ZFSet.mem_insert_iff.mp hz with rfl | hzp
              · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hmW⟩, zero_mem_two⟩
              · exact hpSub hzp,
            ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨_, _, h⟩) (hpFn.1 z),
             fun x y₁ y₂ h1 h2 => by
              rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
                rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
              · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
              · exact (hIn ((ZFSet.pair_inj.mp h1').1 ▸ mem_dom.mpr ⟨y₂, h2'⟩)).elim
              · exact (hIn ((ZFSet.pair_inj.mp h2').1 ▸ mem_dom.mpr ⟨y₁, h1'⟩)).elim
              · exact hpFn.2 x y₁ y₂ h1' h2'⟩,
            hDomQ ▸ isFiniteIn_insert (TransitiveModel.pair_mem hξM hmM) (dom_mem hpM) hpFin⟩
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, hDomQ ▸ ZFSet.mem_insert _ _⟩,
            (cohenPoset_le_iff hκM).mpr ⟨hqP, hpP, fun _ h => ZFSet.mem_insert_iff.mpr (Or.inr h)⟩⟩
      obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
      exact ⟨q, hqG, (ZFSet.mem_sep.mp hqD).2⟩
    obtain ⟨q, hqG, hDomQ⟩ := hDomDense
    obtain ⟨b, hqb⟩ := mem_dom.mp hDomQ
    have hb2 : b ∈ zfNat.{u} 2 := by
      have : TransitiveModel M.carrier := M.model
      exact (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκM).mp (hG.subset hqG)).2.1 hqb)).2
    have hInF : ZFSet.pair (ZFSet.pair ξ m) b ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, hqb⟩
    refine ⟨b, (mem_cohenReal M hκM).mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hb2⟩, m, hmW, b, hb2, rfl, hInF⟩, fun b' hb' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hInF'⟩ := (mem_cohenReal M hκM).mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hFFn.2 (ZFSet.pair ξ m) b' b hInF' hInF
  have : TransitiveModel MG := (M.extend poset hG).model
  refine ⟨mem_cantorRealsIn.mpr ⟨hRealM, hRealF⟩, fun p hpG m hmW b hb2 hmp =>
    (mem_cohenReal M hκM).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hb2⟩, m, hmW, b, hb2, rfl,
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, hmp⟩⟩⟩

/-- Union of a family `S ↪ λ` of countable sets injects into `λ` for any infinite ordinal `λ`. -/
theorem hasInjectionIn_sUnion_countable_of_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {S lam : ZFSet.{u}} (hSM : S ∈ M) (hLamM : lam ∈ M) (hLamOrd : lam.IsOrdinal)
    (hWSub : ZFSet.omega.{u} ⊆ lam) (hSInj : HasInjectionIn M S lam)
    (hMemCnt : ∀ A ∈ S, IsCountableIn M A) :
    HasInjectionIn M (ZFSet.sUnion S) lam := by
  by_cases hEmpty : S = ∅
  · have hU0 : ZFSet.sUnion S = ∅ := by
      rw [hEmpty]; ext x; simp only [ZFSet.mem_sUnion, ZFSet.notMem_empty, false_and, exists_false]
    exact hU0 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  · obtain ⟨A₀, hA₀S⟩ : ∃ A₀, A₀ ∈ S := by
      by_contra hNo; push Not at hNo
      exact hEmpty (ZFSet.ext fun x =>
        ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
    obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hSM hLamM hA₀S hSInj
    have hRanEq : ran e = S := ZFSet.ext fun A =>
      ⟨fun h => let ⟨α, hαA⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (heFunc.1 hαA)).2,
       fun h => let ⟨α, _, hαA⟩ := heSurj A h; mem_ran.mpr ⟨α, hαA⟩⟩
    rw [← hRanEq]
    exact hasInjectionIn_sUnion_of_indexed_countable hLamM
      (hasInjectionIn_infinite_ord_prod_omega hLamM hLamOrd hWSub) heM (isFunction_of_isFunc heFunc)
      (dom_eq_of_isFunc heFunc) fun α hα => hMemCnt _ (apply_mem_codomain heFunc hα)

/-- General coordinate-support cardinality bound for a nice-name antichain family
`Φ : Dom → antichainsIn M (Add(ω, κ))`: if `Dom ↪ λ` for an infinite ordinal `λ ∈ M`, then the
coordinate support `I ⊆ κ` of `Φ` lies in `M` and injects into `λ`. -/
theorem cohenPoset_support_card_le {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ Dom lam Φ : ZFSet.{u}} (hκM : κ ∈ M) (hDomM : Dom ∈ M) (hLamM : lam ∈ M)
    (hLamOrd : lam.IsOrdinal) (hWSub : ZFSet.omega.{u} ⊆ lam)
    (hDomInj : HasInjectionIn M Dom lam)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M Dom (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
    I ∈ M ∧ HasInjectionIn M I lam := by
  let poset := cohenPoset M κ hκM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let U := ZFSet.sUnion (ran Φ)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hΦM)
  have hRanInj : HasInjectionIn M (ran Φ) lam :=
    hasInjectionIn_trans (ran_mem hΦM) hDomM hLamM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hDomM ⟨Φ, hΦM,
        ⟨fun pr hpr => let ⟨u, hu, _, _, hE⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hE ▸ hpr⟩⟩, hΦFunc.2⟩,
        fun A hA => let ⟨u, huA⟩ := mem_ran.mp hA
          ⟨u, (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1, huA⟩⟩) hDomInj
  have hUInj : HasInjectionIn M U lam := by
    refine hasInjectionIn_sUnion_countable_of_inj (ran_mem hΦM) hLamM hLamOrd hWSub hRanInj
      fun A hA => ?_
    obtain ⟨u, huA⟩ := mem_ran.mp hA
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAP
    exact cohenPoset_hasCCC hκM A hAM hAnti
  let E := ZFSet.sUnion U
  have hEM : E ∈ M := TransitiveModel.sUnion_mem hUM
  have hEInj : HasInjectionIn M E lam := by
    refine hasInjectionIn_sUnion_countable_of_inj hUM hLamM hLamOrd hWSub hUInj fun p hpU => ?_
    obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
    obtain ⟨u, huA⟩ := mem_ran.mp hAF
    have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2).2.1 hpA
    obtain ⟨hpM, _, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
    have hpCnt : IsCountableIn M p := by
      have hDomCnt : IsCountableIn M (dom p) := by
        obtain ⟨k, e, heM, _, heS⟩ := hpFin
        exact isCountableIn_of_hasSurjectionIn (dom_mem hpM)
          (TransitiveModel.trans hW (zfNat_mem_omega k)) ⟨e, heM, heS⟩
          (hasInjectionIn_of_subset (TransitiveModel.trans hW (zfNat_mem_omega k))
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k)))
      let proj := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ y,
          ZFSet.pair x y ∈ p ∧ pr = ZFSet.pair (ZFSet.pair x y) x) (ZFSet.prod p (dom p))
      have hProjM : proj ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair z x ∧
              ∃ x' y, z = ZFSet.pair x' y ∧ x' = x) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 0 1 2).and
            (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3))))
        have hD1 := hRaw.toDefinable1 (M := M) [dom p, p] (by simp [dom_mem hpM, hpM])
        refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
          (TransitiveModel.prod_mem hpM (dom_mem hpM))
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun x => and_congr_right fun _ => ⟨?_, ?_⟩
        · rintro ⟨z, hzp, hp, x', y, rfl, rfl⟩; exact ⟨y, hzp, hp⟩
        · rintro ⟨y, hxp, hp⟩; exact ⟨ZFSet.pair x y, hxp, hp, x, y, rfl, rfl⟩
      have hInjD : HasInjectionIn M p (dom p) := ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => by
          obtain ⟨x, y, rfl⟩ := hpFn.1 z hz
          have hxDom : x ∈ dom p := mem_dom.mpr ⟨y, hz⟩
          refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hxDom⟩,
            x, hxDom, y, hz, rfl⟩, fun x' hx' => ?_⟩
          obtain ⟨_, _, _, _, _, hp⟩ := ZFSet.mem_sep.mp hx'
          obtain ⟨hpair, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp hpair).1.symm⟩,
        fun z₁ _ z₂ _ x _ h1 h2 => by
          obtain ⟨_, x₁, _, y₁, hz1, hp1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, x₂, _, y₂, hz2, hp2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          rw [hpFn.2 x y₁ y₂ hz1 hz2]⟩
      exact hasInjectionIn_trans hpM (dom_mem hpM) hW hInjD hDomCnt
    exact hpCnt
  let I := ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
  have hIEq : I = ZFSet.sep (fun ξ => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ m) b ∈ E) κ := by
    ext ξ; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨u, hu, p, hp, m, hm, b, hb, hmem⟩
      have huPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hu)
      exact ⟨m, hm, b, hb, ZFSet.mem_sUnion.mpr
        ⟨p, ZFSet.mem_sUnion.mpr ⟨apply Φ u, mem_ran.mpr ⟨u, huPair⟩, hp⟩, hmem⟩⟩
    · rintro ⟨m, hm, b, hb, hmem⟩
      obtain ⟨p, hpU, hpm⟩ := ZFSet.mem_sUnion.mp hmem
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have huDom := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1
      have hAEq := apply_eq_of_mem (isFunction_of_isFunc hΦFunc) huA
      exact ⟨u, huDom, p, hAEq.symm ▸ hpA, m, hm, b, hb, hpm⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 2, ZFSet.pair (ZFSet.pair (ρ 0) m) b ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (rnd_pureDelta0_pairPairMem 2 1 0 5))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 2, E]
      (by simp [hW, h2M, hEM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  let E₀ := ZFSet.sep (fun z => ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ m) b) E
  have hE₀M : E₀ ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega.{u}, zfNat.{u} 2]
      (by simp [hIM, hW, h2M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hEM
  let proj := ZFSet.sep (fun pr => ∃ z ∈ E₀, ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) (ZFSet.prod E₀ I)
  have hProjM : proj ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ ξ ∈ ρ 2, ∃ m ∈ ρ 3, ∃ b ∈ ρ 4,
          ρ 0 = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.isPair 3 2 4).and (hPP 2 1 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [E₀, I, ZFSet.omega.{u}, zfNat.{u} 2]
      (by simp [hE₀M, hIM, hW, h2M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hE₀M hIM)
  have hSurj : HasSurjectionIn M E₀ I := by
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun ξ hξ => ?_⟩
    · obtain ⟨_, ξ, hξ, m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hξ⟩, _, hz, ξ, hξ, m, hm, b, hb,
        rfl, rfl⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, _, _, _, _, hpr, hEq⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hpr
      rw [← h1] at hEq
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq).1).1.symm
    · obtain ⟨_, m, hm, b, hb, hmem⟩ := ZFSet.mem_sep.mp (hIEq ▸ hξ)
      have hzE₀ : ZFSet.pair (ZFSet.pair ξ m) b ∈ E₀ :=
        ZFSet.mem_sep.mpr ⟨hmem, ξ, hξ, m, hm, b, hb, rfl⟩
      exact ⟨_, hzE₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzE₀, hξ⟩,
        _, hzE₀, ξ, hξ, m, hm, b, hb, rfl, rfl⟩⟩
  exact ⟨hIM, hasInjectionIn_trans hIM hE₀M hLamM (hasInjectionIn_of_hasSurjectionIn hIM hE₀M hSurj)
    (hasInjectionIn_trans hE₀M hEM hLamM (hasInjectionIn_of_subset hE₀M ZFSet.sep_subset) hEInj)⟩

end CohenCichon

end TopologyByExample.Forcing
