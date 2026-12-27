/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# A tower cut by a Cohen real

Under CH there is an increasing tower of length `ω₁`. If `B` is such a tower in `M` and `c` is a
Cohen real over `M`, then the sets `B(α) ∩ c` form an increasing tower of length `ω₁` in `M[c]`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- From `CHIn M`, construct an increasing `ω₁`-tower `B ∈ M` by taking `B(α) = ω \ T(α + 1)`
where `T` is the decreasing `ω₁`-tower from `chIn_implies_towerNumberEqAleph1In`. -/
theorem exists_incOmega1Tower_of_ch {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M) :
    ∃ B ∈ M, IsIncOmega1TowerIn M B := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  obtain ⟨T, hTM, _, hTFunc, hTInf, hTDec, _⟩ := chIn_implies_towerNumberEqAleph1In hCH
  have hSucc1 : ∀ α ∈ aleph1In M, insert α α ∈ aleph1In M := fun α hα => by
    have hLim := isSuccLimit_rank_of_isCardinalIn h1M isCardinalIn_aleph1In omega_subset_aleph1In
    have hLt : α.rank < (aleph1In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (h1Ord.mem hα).toZFSet_rank_eq,
        h1Ord.toZFSet_rank_eq]; exact hα
    rw [← h1Ord.toZFSet_rank_eq, ← (h1Ord.mem hα).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  let B := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
      pr = ZFSet.pair α a ∧ ∃ α' ∈ aleph1In M, α' = insert α α ∧
        ∃ t ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α' t ∈ T ∧
          (∀ n ∈ a, n ∈ ZFSet.omega ∧ n ∉ t) ∧ (∀ n ∈ ZFSet.omega, n ∉ t → n ∈ a))
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
  have hBM : B ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₁, 2=𝒫(ω), 3=T, 4=ω`
        ∃ α ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair α a ∧ ∃ α' ∈ ρ 1, α' = insert α α ∧
          ∃ t ∈ ρ 2, ZFSet.pair α' t ∈ ρ 3 ∧
            (∀ n ∈ a, n ∈ ρ 4 ∧ n ∉ t) ∧ (∀ n ∈ ρ 4, n ∉ t → n ∈ a)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 ((PureDelta0.isSucc 2 0).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
            ((PureDelta0.ball 2 ((PureDelta0.mem 0 9).and (PureDelta0.mem 0 1).not)).and
             (PureDelta0.ball 8 ((PureDelta0.mem 0 1).not.imp (PureDelta0.mem 0 3))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M ZFSet.omega, T, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hPW)
  have hBFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) B := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hα' := hSucc1 α hα
    obtain ⟨t, hα't, _⟩ := hTFunc.2 (insert α α) hα'
    have htPW := (ZFSet.pair_mem_prod.mp (hTFunc.1 hα't)).2
    have htM := TransitiveModel.trans hPW htPW
    have haPW : ZFSet.omega \ t ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr
        ⟨TransitiveModel.sdiff_mem hW htM, fun n hn => (ZFSet.mem_sdiff.mp hn).1⟩
    refine ⟨ZFSet.omega \ t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩,
      α, hα, ZFSet.omega \ t, haPW, rfl, insert α α, hα', rfl, t, htPW, hα't,
      fun n hn => ZFSet.mem_sdiff.mp hn, fun n hn hnt => ZFSet.mem_sdiff.mpr ⟨hn, hnt⟩⟩,
      fun a' ha' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, α', _, rfl, t', _, hα't', h1, h2⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have htEq : t' = t := (isFunction_of_isFunc hTFunc).2 (insert α α) t' t hα't' hα't
    subst htEq
    ext n; rw [ZFSet.mem_sdiff]; exact ⟨h1 n, fun ⟨hW', hnt⟩ => h2 n hW' hnt⟩
  have hBApp : ∀ α ∈ aleph1In M, apply B α = ZFSet.omega \ apply T (insert α α) := fun α hα => by
    have hα' := hSucc1 α hα
    have hα't := pair_apply_mem (isFunction_of_isFunc hTFunc) ((dom_eq_of_isFunc hTFunc).symm ▸ hα')
    have htPW := (ZFSet.pair_mem_prod.mp (hTFunc.1 hα't)).2
    have haPW : ZFSet.omega \ apply T (insert α α) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr
        ⟨TransitiveModel.sdiff_mem hW (TransitiveModel.trans hPW htPW),
          fun n hn => (ZFSet.mem_sdiff.mp hn).1⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hBFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩, α, hα, _, haPW, rfl,
        insert α α, hα', rfl, apply T (insert α α), htPW, hα't,
        fun n hn => ZFSet.mem_sdiff.mp hn, fun n hn hnt => ZFSet.mem_sdiff.mpr ⟨hn, hnt⟩⟩)
  refine ⟨B, hBM, hBFunc, fun α hα => ?_, fun α hα β hβ hαβ => ?_⟩
  · rw [hBApp α hα]
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
    have h0Lt : (∅ : ZFSet.{u}) ∈ insert α α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)
          (h1Ord.mem hα) with hlt | rfl | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact ZFSet.mem_insert _ _
      · exact (ZFSet.notMem_empty _ hgt).elim
    have hNotAS := (hTDec ∅ h01 (insert α α) (hSucc1 α hα) h0Lt).2
    refine ⟨fun n hn => (ZFSet.mem_sdiff.mp hn).1, fun N hNW => ?_⟩
    by_contra hNo; push Not at hNo
    exact hNotAS ⟨N, hNW, fun n hnT0 hNn => by
      by_contra hNotT
      exact hNo n (ZFSet.mem_sdiff.mpr ⟨(hTInf ∅ h01).1 hnT0, hNotT⟩) hNn⟩
  · rw [hBApp α hα, hBApp β hβ]
    have hSuccLt : insert α α ∈ insert β β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem (hSucc1 α hα)) (h1Ord.mem hβ) with
        hlt | rfl | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt'
        · exact (ZFSet.mem_irrefl _ hαβ).elim
        · exact (ZFSet.mem_asymm hαβ hlt').elim
    obtain ⟨hDec, hStrict⟩ := hTDec (insert α α) (hSucc1 α hα) (insert β β) (hSucc1 β hβ) hSuccLt
    constructor
    · obtain ⟨N, hNW, hN⟩ := hDec
      refine ⟨N, hNW, fun n hn hNn => ?_⟩
      obtain ⟨hnW, hnNotA⟩ := ZFSet.mem_sdiff.mp hn
      exact ZFSet.mem_sdiff.mpr ⟨hnW, fun hnB => hnNotA (hN n hnB hNn)⟩
    · rintro ⟨N, hNW, hN⟩
      exact hStrict ⟨N, hNW, fun n hnA hNn => by
        by_contra hnNotB
        have hnW := (hTInf (insert α α) (hSucc1 α hα)).1 hnA
        exact (ZFSet.mem_sdiff.mp (hN n (ZFSet.mem_sdiff.mpr ⟨hnW, hnNotB⟩) hNn)).2 hnA⟩

/-- Single Cohen real `c := { n ∈ ω | ((0, n), 1) ∈ ⋃ G_c }` added by `Add(ω, 1)`. -/
def cohenReal1 (M : CTM.{u}) {G : Set ZFSet.{u}}
    (_hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) : ZFSet.{u} :=
  ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈
    ZFSet.sUnion (genericSet (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)) ZFSet.omega

theorem cohenReal1_mem (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) :
    cohenReal1 M hG ∈ (M.extend _ hG).carrier := by
  let poset := cohenPoset M.carrier (zfNat 1)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hFMG : ZFSet.sUnion (genericSet poset G) ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u ∈ ρ 1, ∃ p ∈ u, ∃ q ∈ p, u = ZFSet.pair q (ρ 3) ∧ q = ZFSet.pair (ρ 2) (ρ 0)) :=
    PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
      ((PureDelta0.isPair 0 6 2).and (PureDelta0.isPair 5 3 0))))
  have hD1 := hRaw.toDefinable1 (M := MG)
    [ZFSet.sUnion (genericSet poset G), ∅, zfNat 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hFMG
      · exact TransitiveModel.empty_mem MG
      · exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun ⟨u, huF, _, _, q, _, hu, hq⟩ => hq ▸ hu ▸ huF,
      fun h => ⟨ZFSet.pair (ZFSet.pair ∅ (ρ 0)) (zfNat 1), h, {ZFSet.pair ∅ (ρ 0)},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ (ρ 0), ZFSet.mem_singleton.mpr rfl,
        rfl, rfl⟩⟩) TransitiveModel.omega_mem

theorem mem_cohenReal1_iff (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {n : ZFSet.{u}} :
    n ∈ cohenReal1 M hG ↔
      n ∈ ZFSet.omega ∧ ∃ p ∈ G, ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p := by
  unfold cohenReal1
  simp only [ZFSet.mem_sep, ZFSet.mem_sUnion, mem_genericSet hG.subset]

/-- If `((0, n), 0) ∈ p` for some `p ∈ G`, then `n ∉ cohenReal1 M hG`. -/
theorem not_mem_cohenReal1_of_zero (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {p n : ZFSet.{u}} (hpG : p ∈ G) (h0 : ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 0) ∈ p) :
    n ∉ cohenReal1 M hG := by
  intro hn
  obtain ⟨_, q, hqG, h1⟩ := (mem_cohenReal1_iff M hG).mp hn
  obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
  have h1M := TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hrFn := ((mem_cohenPoset_P h1M).mp (hG.subset hrG)).2.2.1
  have hEq := hrFn.2 (ZFSet.pair ∅ n) (zfNat 0) (zfNat 1)
    (((cohenPoset_le_iff h1M).mp hrp).2.2 h0) (((cohenPoset_le_iff h1M).mp hrq).2.2 h1)
  have := zfNat_injective hEq; omega

/-- Every infinite ground-model `S ⊆ ω` intersects `cohenReal1 M hG` in an infinite set. -/
theorem isInfiniteSubOmega_inter_cohenReal1 (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {S : ZFSet.{u}} (hSM : S ∈ M.carrier) (hSInf : IsInfiniteSubOmega S) :
    IsInfiniteSubOmega (S ∩ cohenReal1 M hG) := by
  have : TransitiveModel M.carrier := M.model
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M.carrier (zfNat 1) h1M
  refine ⟨fun n hn => hSInf.1 (ZFSet.mem_inter.mp hn).1, fun N hNW => ?_⟩
  let D := ZFSet.sep (fun p => ∃ n ∈ S, N ∈ n ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p)
    poset.P
  have hDM : D ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ∈ n ∧
          ∃ u ∈ ρ 0, ∃ x ∈ u, ∃ q ∈ x, u = ZFSet.pair q (ρ 4) ∧ q = ZFSet.pair (ρ 3) n) :=
      PureDelta0.bex 1 ((PureDelta0.mem 3 0).and
        (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 8 2).and (PureDelta0.isPair 7 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, N, ∅, zfNat 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hSM
      · exact TransitiveModel.trans TransitiveModel.omega_mem hNW
      · exact TransitiveModel.empty_mem M.carrier
      · exact h1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun n => and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨u, hu, _, _, q, _, huEq, hqEq⟩ => hqEq ▸ huEq ▸ hu,
         fun h => ⟨ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1), h, {ZFSet.pair ∅ n},
           ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ n, ZFSet.mem_singleton.mpr rfl,
           rfl, rfl⟩⟩) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p hp
    obtain ⟨hpM, hpSub, hpFn, k, e, heM, heBij⟩ := (mem_cohenPoset_P h1M).mp hp
    -- Find `K ∈ ω` bounding `N` and all `n` with `(0, n) ∈ dom p`.
    have hInd : ∀ m : ℕ, m ≤ k → ∃ K ∈ ZFSet.omega.{u}, N ∈ K ∧
        ∀ j : ℕ, j < m → ∀ n ∈ ZFSet.omega.{u},
          ZFSet.pair (zfNat j) (ZFSet.pair ∅ n) ∈ e → n ∈ K := by
      intro m hm; induction m with
      | zero => exact ⟨insert N N, ZFSet.omega_succ hNW, ZFSet.mem_insert _ _, fun _ hj => by omega⟩
      | succ m ih =>
        obtain ⟨K, hKW, hNK, hAll⟩ := ih (by omega)
        obtain ⟨x, hmx, _⟩ := heBij.1.1.2 (zfNat m) (zfNat_mem_iff.mpr (by omega))
        have hxDom := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hmx)).2
        obtain ⟨b, hxb⟩ := mem_dom.mp hxDom
        obtain ⟨i, _, n, hnW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hpSub hxb)).1
        let K' := insert (K ∪ n) (K ∪ n)
        have hKU : K ∪ n ∈ ZFSet.omega.{u} := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hKW)
              (isOrdinal_omega.mem hnW) with hlt | rfl | hgt
          · have hEq : K ∪ n = n := ZFSet.ext fun z => by
              rw [ZFSet.mem_union]; exact ⟨fun h => h.elim
                (fun hz => (isOrdinal_omega.mem hnW).isTransitive _ hlt hz) id, Or.inr⟩
            rw [hEq]; exact hnW
          · have hEq : K ∪ K = K := ZFSet.ext fun z => by simp only [ZFSet.mem_union, or_self]
            rw [hEq]; exact hKW
          · have hEq : K ∪ n = K := ZFSet.ext fun z => by
              rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id
                (fun hz => (isOrdinal_omega.mem hKW).isTransitive _ hgt hz), Or.inl⟩
            rw [hEq]; exact hKW
        refine ⟨K', ZFSet.omega_succ hKU,
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hNK)), fun j hj n' hn'W hje => ?_⟩
        rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hjm | hjeq
        · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl (hAll j hjm n' hn'W hje)))
        · have hEq := (isFunction_of_isFunc heBij.1.1).2 (zfNat m) _ _ (hjeq ▸ hje) hmx
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hKW)
              (isOrdinal_omega.mem hn'W) with hlt | rfl | hgt
          · have hE : K ∪ n' = n' := ZFSet.ext fun z => by
              rw [ZFSet.mem_union]; exact ⟨fun h => h.elim
                (fun hz => (isOrdinal_omega.mem hn'W).isTransitive _ hlt hz) id, Or.inr⟩
            change n' ∈ insert (K ∪ n') (K ∪ n'); rw [hE]; exact ZFSet.mem_insert _ _
          · have hE : K ∪ K = K := ZFSet.ext fun z => by simp only [ZFSet.mem_union, or_self]
            change K ∈ insert (K ∪ K) (K ∪ K); rw [hE]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hgt))
    obtain ⟨K, hKW, hNK, hKBound⟩ := hInd k le_rfl
    obtain ⟨n, hnS, hKn⟩ := hSInf.2 K hKW
    have hnW : n ∈ ZFSet.omega := hSInf.1 hnS
    have hNotDom : ZFSet.pair ∅ n ∉ dom p := fun hIn => by
      obtain ⟨jW, hjW, hje⟩ := heBij.2.2 _ hIn
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
      exact ZFSet.mem_asymm hKn (hKBound j (zfNat_mem_iff.mp hjW) n hnW hje)
    have hNn : N ∈ n := (isOrdinal_omega.mem hnW).isTransitive _ hKn hNK
    let q := insert (ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1)) p
    have hqP : q ∈ poset.P := by
      refine (mem_cohenPoset_P h1M).mpr
        ⟨TransitiveModel.insert_mem (TransitiveModel.pair_mem
          (TransitiveModel.pair_mem (TransitiveModel.empty_mem M.carrier)
            (TransitiveModel.trans TransitiveModel.omega_mem hnW)) h1M) hpM,
         fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
          (fun hEq => hEq ▸ ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by omega : 0 < 1), hnW⟩,
             zfNat_mem_iff.mpr (by omega : 1 < 2)⟩) (fun hz' => hpSub hz'),
         ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun hEq => ⟨ZFSet.pair ∅ n, zfNat 1, hEq⟩) (hpFn.1 z),
          fun a b₁ b₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1p <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2p
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (hNotDom (mem_dom.mpr ⟨b₂, h2p⟩)).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (hNotDom (mem_dom.mpr ⟨b₁, h1p⟩)).elim
            · exact hpFn.2 a b₁ b₂ h1p h2p⟩, ?_⟩
      have hdom : dom q = insert (ZFSet.pair ∅ n) (dom p) := by
        ext x; simp only [mem_dom, ZFSet.mem_insert_iff]
        exact ⟨fun ⟨b, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
            (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨b, h'⟩),
          fun h => h.elim (fun hE => hE ▸ ⟨zfNat 1, ZFSet.mem_insert _ _⟩)
            (fun ⟨b, h'⟩ => ⟨b, ZFSet.mem_insert_of_mem _ h'⟩)⟩
      rw [hdom]
      exact isFiniteIn_insert (TransitiveModel.pair_mem (TransitiveModel.empty_mem M.carrier)
        (TransitiveModel.trans TransitiveModel.omega_mem hnW)) (dom_mem hpM) ⟨k, e, heM, heBij⟩
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, n, hnS, hNn, ZFSet.mem_insert _ _⟩,
      (cohenPoset_le_iff h1M).mpr ⟨hqP, hp, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, n, hnS, hNn, h1p⟩ := ZFSet.mem_sep.mp hpD
  exact ⟨n, ZFSet.mem_inter.mpr ⟨hnS, (mem_cohenReal1_iff M hG).mpr ⟨hSInf.1 hnS, p, hpG, h1p⟩⟩,
    hNn⟩

/-- Intersecting a ground-model increasing `ω₁`-tower `B ∈ M` with the single Cohen real
`c = cohenReal1 M hG` produces an increasing `ω₁`-tower `A(α) = B(α) ∩ c` in `M[G]`. -/
theorem exists_cohen_intersected_tower (M : CTM.{u}) {B : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hBTower : IsIncOmega1TowerIn M.carrier B) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) :
    let MG := (M.extend _ hG).carrier
    ∃ A ∈ MG, IsIncOmega1TowerIn MG A ∧
      ∀ α ∈ aleph1In M.carrier, apply A α = apply B α ∩ cohenReal1 M hG := by
  have : TransitiveModel M.carrier := M.model
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M.carrier (zfNat 1) h1M
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := cohenPoset_hasCCC h1M
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω1MG : aleph1In M.carrier ∈ MG := subset_genericExtension poset hG.one_mem hω1M
  have hBMG : B ∈ MG := subset_genericExtension poset hG.one_mem hBM
  let c := cohenReal1 M hG
  have hcMG : c ∈ MG := cohenReal1_mem M hG
  have hPW : TransitiveModel.powersetIn MG ZFSet.omega ∈ MG :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  let A := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier,
      ∃ a ∈ TransitiveModel.powersetIn MG ZFSet.omega, pr = ZFSet.pair α a ∧
        ∃ b ∈ ran B, ZFSet.pair α b ∈ B ∧
          (∀ n ∈ a, n ∈ b ∧ n ∈ c) ∧ (∀ n ∈ b, n ∈ c → n ∈ a))
    (ZFSet.prod (aleph1In M.carrier) (TransitiveModel.powersetIn MG ZFSet.omega))
  have hAMG : A ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair α a ∧
          ∃ b ∈ ran (ρ 3), ZFSet.pair α b ∈ ρ 3 ∧
            (∀ n ∈ a, n ∈ b ∧ n ∈ ρ 4) ∧ (∀ n ∈ b, n ∈ ρ 4 → n ∈ a)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 8))).and
           (PureDelta0.ball 0 ((PureDelta0.mem 0 8).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In M.carrier, TransitiveModel.powersetIn MG ZFSet.omega, B, c] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hω1MG hPW)
  have hAFunc : ZFSet.IsFunc (aleph1In M.carrier)
      (TransitiveModel.powersetIn MG ZFSet.omega) A := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hαb := pair_apply_mem (isFunction_of_isFunc hBTower.1)
      ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)
    have hbPW := (ZFSet.pair_mem_prod.mp (hBTower.1.1 hαb)).2
    have hbMG : apply B α ∈ MG := subset_genericExtension poset hG.one_mem
      (TransitiveModel.trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hbPW)
    have haPW : apply B α ∩ c ∈ TransitiveModel.powersetIn MG ZFSet.omega :=
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.inter_mem hbMG hcMG,
         fun n hn => (hBTower.2.1 α hα).1 (ZFSet.mem_inter.mp hn).1⟩
    refine ⟨apply B α ∩ c, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩,
      α, hα, _, haPW, rfl, apply B α, mem_ran.mpr ⟨α, hαb⟩, hαb,
      fun n hn => ZFSet.mem_inter.mp hn, fun n h1 h2 => ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩,
      fun a' ha' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, b', _, hαb', h1, h2⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hbEq : b' = apply B α := (isFunction_of_isFunc hBTower.1).2 α b' _ hαb' hαb
    subst hbEq
    ext n; rw [ZFSet.mem_inter]; exact ⟨h1 n, fun ⟨hb, hc⟩ => h2 n hb hc⟩
  have hAApp : ∀ α ∈ aleph1In M.carrier, apply A α = apply B α ∩ c := fun α hα => by
    have hαb := pair_apply_mem (isFunction_of_isFunc hBTower.1)
      ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)
    have hbPW := (ZFSet.pair_mem_prod.mp (hBTower.1.1 hαb)).2
    have hbMG : apply B α ∈ MG := subset_genericExtension poset hG.one_mem
      (TransitiveModel.trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hbPW)
    have haPW : apply B α ∩ c ∈ TransitiveModel.powersetIn MG ZFSet.omega :=
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.inter_mem hbMG hcMG,
         fun n hn => (hBTower.2.1 α hα).1 (ZFSet.mem_inter.mp hn).1⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hAFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩, α, hα, _, haPW, rfl,
        apply B α, mem_ran.mpr ⟨α, hαb⟩, hαb,
        fun n hn => ZFSet.mem_inter.mp hn, fun n h1 h2 => ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩)
  refine ⟨A, hAMG, ⟨h1Eq.symm ▸ hAFunc, fun α hα => ?_, fun α hα β hβ hαβ => ?_⟩, hAApp⟩
  · rw [h1Eq] at hα
    rw [hAApp α hα]
    have hαb := pair_apply_mem (isFunction_of_isFunc hBTower.1)
      ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)
    have hbM : apply B α ∈ M.carrier := TransitiveModel.trans
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (ZFSet.pair_mem_prod.mp (hBTower.1.1 hαb)).2
    exact isInfiniteSubOmega_inter_cohenReal1 M hG hbM (hBTower.2.1 α hα)
  · rw [h1Eq] at hα hβ
    rw [hAApp α hα, hAApp β hβ]
    obtain ⟨hAS, hNotAS⟩ := hBTower.2.2 α hα β hβ hαβ
    constructor
    · obtain ⟨N, hNW, hN⟩ := hAS
      exact ⟨N, hNW, fun n hn hNn => ZFSet.mem_inter.mpr
        ⟨hN n (ZFSet.mem_inter.mp hn).1 hNn, (ZFSet.mem_inter.mp hn).2⟩⟩
    · have hαM : apply B α ∈ M.carrier := TransitiveModel.trans
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (ZFSet.pair_mem_prod.mp (hBTower.1.1 (pair_apply_mem (isFunction_of_isFunc hBTower.1)
          ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)))).2
      have hβM : apply B β ∈ M.carrier := TransitiveModel.trans
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (ZFSet.pair_mem_prod.mp (hBTower.1.1 (pair_apply_mem (isFunction_of_isFunc hBTower.1)
          ((dom_eq_of_isFunc hBTower.1).symm ▸ hβ)))).2
      have hDiffInf : IsInfiniteSubOmega (apply B β \ apply B α) :=
        ⟨fun n hn => (hBTower.2.1 β hβ).1 (ZFSet.mem_sdiff.mp hn).1, fun N hNW => by
          by_contra hNo; push Not at hNo
          exact hNotAS ⟨N, hNW, fun n hnB hNn => by
            by_contra hnNotA; exact hNo n (ZFSet.mem_sdiff.mpr ⟨hnB, hnNotA⟩) hNn⟩⟩
      have hInf := isInfiniteSubOmega_inter_cohenReal1 M hG
        (TransitiveModel.sdiff_mem hβM hαM) hDiffInf
      rintro ⟨N, hNW, hN⟩
      obtain ⟨n, hn, hNn⟩ := hInf.2 N hNW
      obtain ⟨hnDiff, hnc⟩ := ZFSet.mem_inter.mp hn
      obtain ⟨hnB, hnNotA⟩ := ZFSet.mem_sdiff.mp hnDiff
      exact hnNotA (ZFSet.mem_inter.mp (hN n (ZFSet.mem_inter.mpr ⟨hnB, hnc⟩) hNn)).1

end

end TopologyByExample.Forcing
