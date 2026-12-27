/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Axioms.HechlerBounding
public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Extension.ProductComm
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# Products with a Souslin tree

Let `T` be a binary Souslin tree in `M`. If a poset of `M` is ccc in every generic extension by `T`,
then its product with `T` is ccc in `M`. Adding one Cohen real to `M` preserves every binary Souslin
tree of `M`.

This file was written by Gemini (Google's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Any countable forcing poset in `M` is `σ`-centred in `M` (partition into singletons). -/
theorem isSigmaCentredIn_of_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hCnt : IsCountableIn M poset.P) :
    IsSigmaCentredIn M poset := by
  let 𝒞 := ZFSet.sep (fun s => ∃ p ∈ poset.P, s = ({p} : ZFSet.{u}))
    (TransitiveModel.powersetIn M poset.P)
  have h𝒞M : 𝒞 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, p ∈ ρ 0 ∧ ∀ z ∈ ρ 0, z = p) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.eq 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨p, hp, hpm, hall⟩ => ⟨p, hp, ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hall z hz),
           fun hz => ZFSet.mem_singleton.mp hz ▸ hpm⟩⟩,
        fun ⟨p, hp, hEq⟩ => ⟨p, hp, hEq ▸ ZFSet.mem_singleton.mpr rfl,
          fun z hz => ZFSet.mem_singleton.mp (hEq ▸ hz)⟩⟩)
      (TransitiveModel.powersetIn_mem poset.P_mem)
  have h𝒞Cnt : IsCountableIn M 𝒞 := by
    obtain ⟨f, hfM, hfFunc, hfInj⟩ := hCnt
    let g := ZFSet.sep (fun pr => ∃ p ∈ poset.P, ∃ n ∈ ZFSet.omega,
        ZFSet.pair p n ∈ f ∧ pr = ZFSet.pair ({p} : ZFSet.{u}) n)
      (ZFSet.prod 𝒞 ZFSet.omega)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ n ∈ ρ 2, ZFSet.pair p n ∈ ρ 3 ∧
            ∃ s ∈ ρ 4, p ∈ s ∧ (∀ z ∈ s, z = p) ∧ ρ 0 = ZFSet.pair s n) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
          (PureDelta0.bex 6 ((PureDelta0.mem 2 0).and
            ((PureDelta0.ball 0 (PureDelta0.eq 0 3)).and (PureDelta0.isPair 0 1 3))))))
      have hD1 := hRaw.toDefinable1 (M := M) [poset.P, ZFSet.omega, f, 𝒞] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact poset.P_mem
        · exact TransitiveModel.omega_mem
        · exact hfM
        · exact h𝒞M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        constructor
        · rintro ⟨p, hp, n, hn, hpn, s, _, hps, hall, hEq⟩
          have hsEq : s = {p} := ZFSet.ext fun z =>
            ⟨fun hz => ZFSet.mem_singleton.mpr (hall z hz),
             fun hz => ZFSet.mem_singleton.mp hz ▸ hps⟩
          exact ⟨p, hp, n, hn, hpn, hsEq ▸ hEq⟩
        · rintro ⟨p, hp, n, hn, hpn, hEq⟩
          have hsC : ({p} : ZFSet.{u}) ∈ 𝒞 := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
              ⟨TransitiveModel.singleton_mem (TransitiveModel.trans poset.P_mem hp),
               fun z hz => ZFSet.mem_singleton.mp hz ▸ hp⟩, p, hp, rfl⟩
          exact ⟨p, hp, n, hn, hpn, {p}, hsC, ZFSet.mem_singleton.mpr rfl,
            fun z hz => ZFSet.mem_singleton.mp hz, hEq⟩)
        (TransitiveModel.prod_mem h𝒞M TransitiveModel.omega_mem)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun s₁ _ s₂ _ n _ h1 h2 => ?_⟩
    · obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨n, hpn, hU⟩ := hfFunc.2 p hp
      have hnW := (ZFSet.pair_mem_prod.mp (hfFunc.1 hpn)).2
      refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hnW⟩, p, hp, n, hnW, hpn, rfl⟩,
        fun n' hn' => ?_⟩
      obtain ⟨_, p', _, _, _, hp'n', hEq⟩ := ZFSet.mem_sep.mp hn'
      obtain ⟨hSing, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hpp' : p' = p := ZFSet.mem_singleton.mp (hSing ▸ ZFSet.mem_singleton.mpr rfl)
      exact hU n' (hpp' ▸ hp'n')
    · obtain ⟨_, p₁, hp₁, _, hnW, hp₁n, hEq1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, p₂, hp₂, _, _, hp₂n, hEq2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      rw [hfInj p₁ hp₁ p₂ hp₂ n hnW hp₁n hp₂n]
  refine ⟨𝒞, h𝒞M, h𝒞Cnt, fun s hs => ?_, fun p hp => ?_⟩
  · obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hs
    refine ⟨fun z hz => ZFSet.mem_singleton.mp hz ▸ hp, fun F _ hFSub _ =>
      ⟨p, hp, fun q hq => (ZFSet.mem_singleton.mp (hFSub hq)) ▸ poset.le_refl p hp⟩⟩
  · refine ⟨{p}, ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨TransitiveModel.singleton_mem (TransitiveModel.trans poset.P_mem hp),
       fun z hz => ZFSet.mem_singleton.mp hz ▸ hp⟩, p, hp, rfl⟩, ZFSet.mem_singleton.mpr rfl⟩

/-- Adding a single Cohen real (`Add(ω, 1)`) preserves any normal binary Souslin tree. -/
theorem cohenPoset_one_preserves_binarySouslinTree (M₀ : CTM.{u})
    {T₀ : ZFSet.{u}} (hT₀M : T₀ ∈ M₀.carrier) (hST₀ : IsBinarySouslinTreeIn M₀.carrier T₀)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc) :
    IsBinarySouslinTreeIn (M₀.extend _ hGc).carrier T₀ := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCnt : IsCountableIn M₀.carrier poset.P := by
    have hProd : IsCountableIn M₀.carrier
        (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
      isCountableIn_prod
        (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
        (isCountableIn_prod h1NatM TransitiveModel.omega_mem
          (hasInjectionIn_of_subset h1NatM (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1)))
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun _ h => h))
        (hasInjectionIn_of_subset
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
    have hFinCnt : IsCountableIn M₀.carrier
        (finSubsetsIn M₀.carrier
          (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2))) :=
      isCountableIn_finSubsetsIn
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem)
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)))
        hProd
    have hDomP : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈
        M₀.carrier :=
      TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    refine isCountableIn_of_subset poset.P_mem (finSubsetsIn_mem hDomP) (fun p hp => ?_) hFinCnt
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P h1NatM).mp hp
    exact (mem_finSubsetsIn hDomP).mpr
      ⟨hpM, hpSub, isFiniteIn_of_isFunction_dom_finite hpM hpFn hpFin⟩
  exact prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M₀ poset hT₀M hST₀
    (prod_hasCCC_of_sigmaCentred poset (souslinTreePoset T₀ hT₀M hST₀)
      (isSigmaCentredIn_of_isCountableIn poset hCnt) (souslinTreePoset_hasCCC T₀ hT₀M hST₀))
    hGc

/-- In `souslinTreePoset T`, compatibility is equivalent to `⊆`-comparability. -/
private theorem souslin_compat_iff_comparable {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}}
    (hs : s ∈ T) (ht : t ∈ T) :
    (souslinTreePoset T hTM hST).Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
  constructor
  · rintro ⟨u, huT, hus, hut⟩
    have hsu : s ⊆ u := ((souslinTreePoset_le_iff hTM hST).mp hus).2.2
    have htu : t ⊆ u := ((souslinTreePoset_le_iff hTM hST).mp hut).2.2
    obtain ⟨α, hα1, hsF⟩ := hST.1 s hs
    obtain ⟨β, hβ1, htF⟩ := hST.1 t ht
    obtain ⟨γ, _, huF⟩ := hST.1 u huT
    have h1Ord := isOrdinal_aleph1In (M := M)
    rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hα1) (h1Ord.mem hβ1) with hlt | rfl | hgt
    · refine Or.inl fun z hz => ?_
      obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      have hξβ : ξ ∈ β := (h1Ord.mem hβ1).isTransitive _ hlt hξα
      obtain ⟨b', hξb', _⟩ := htF.2 ξ hξβ
      have hbEq : b = b' := (isFunction_of_isFunc huF).2 ξ b b' (hsu hz) (htu hξb')
      exact hbEq ▸ hξb'
    · refine Or.inl fun z hz => ?_
      obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      obtain ⟨b', hξb', _⟩ := htF.2 ξ hξα
      have hbEq : b = b' := (isFunction_of_isFunc huF).2 ξ b b' (hsu hz) (htu hξb')
      exact hbEq ▸ hξb'
    · refine Or.inr fun z hz => ?_
      obtain ⟨ξ, hξβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      have hξα : ξ ∈ α := (h1Ord.mem hα1).isTransitive _ hgt hξβ
      obtain ⟨b', hξb', _⟩ := hsF.2 ξ hξα
      have hbEq : b = b' := (isFunction_of_isFunc huF).2 ξ b b' (htu hz) (hsu hξb')
      exact hbEq ▸ hξb'
  · rintro (hst | hts)
    · exact ⟨t, ht, (souslinTreePoset_le_iff hTM hST).mpr ⟨ht, hs, hst⟩,
        (souslinTreePoset_le_iff hTM hST).mpr ⟨ht, ht, fun _ h => h⟩⟩
    · exact ⟨s, hs, (souslinTreePoset_le_iff hTM hST).mpr ⟨hs, hs, fun _ h => h⟩,
        (souslinTreePoset_le_iff hTM hST).mpr ⟨hs, ht, hts⟩⟩

private def prodSlice (Q_P T A t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ q ∈ Q_P, ∃ s ∈ T, x = ZFSet.pair q s ∧ (s ⊆ t ∨ t ⊆ s)) A

private theorem prodSlice_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q_P T A t : ZFSet.{u}} (hQM : Q_P ∈ M) (hTM : T ∈ M) (hAM : A ∈ M) (htM : t ∈ M) :
    prodSlice Q_P T A t ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ q ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair q s ∧ (s ⊆ ρ 3 ∨ ρ 3 ⊆ s)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.subset 0 5).or (PureDelta0.subset 5 0))))
  have hD1 := hRaw.toDefinable1 (M := M) [Q_P, T, t] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) hAM

private theorem prod_ccc_D_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q_P T A : ZFSet.{u}} (hQM : Q_P ∈ M) (hTM : T ∈ M) (hAM : A ∈ M) :
    ZFSet.sep (fun t => IsCountableIn M (prodSlice Q_P T A t)) T ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ x ∈ ρ 2, (∃ q ∈ ρ 3, ∃ s ∈ ρ 4, x = ZFSet.pair q s ∧ (s ⊆ ρ 1 ∨ ρ 1 ⊆ s)) →
        ∃ n ∈ ρ 5, ZFSet.pair x n ∈ ρ 0) ∧
      (∀ x₁ ∈ ρ 2, ∀ x₂ ∈ ρ 2, ∀ n ∈ ρ 5,
        ZFSet.pair x₁ n ∈ ρ 0 → ZFSet.pair x₂ n ∈ ρ 0 → x₁ = x₂)) :=
    (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.subset 0 4).or (PureDelta0.subset 4 0))))).imp
        (PureDelta0.bex 6 (PureDelta0.pair_mem 1 0 2)))).and
    (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 7
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1))))))
  have hD2 : DefinablePred M (fun η =>
      (∀ x ∈ A, (∃ q ∈ Q_P, ∃ s ∈ T, x = ZFSet.pair q s ∧ (s ⊆ η 1 ∨ η 1 ⊆ s)) →
        ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ η 0) ∧
      (∀ x₁ ∈ A, ∀ x₂ ∈ A, ∀ n ∈ ZFSet.omega,
        ZFSet.pair x₁ n ∈ η 0 → ZFSet.pair x₂ n ∈ η 0 → x₁ = x₂)) := by
    have hSpec := (PureDelta0.toDefinablePred (M := M) hRaw).reindex
      (fun | 0 => 4 | 1 => 5 | 2 => 0 | 3 => 1 | 4 => 2 | _ => 3)
    exact ((((hSpec.spec hAM).spec hQM).spec hTM).spec hW).of_iff fun η _ => by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
  have hD1 : Definable1 M (fun t => IsCountableIn M (prodSlice Q_P T A t)) :=
    hD2.ex.of_iff fun η hη => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨f, hfM, hCov, hInj⟩
        let Sl := prodSlice Q_P T A (η 0)
        have hSlM : Sl ∈ M := prodSlice_mem hQM hTM hAM (hη 0)
        let g := ZFSet.sep (fun pr => ∃ x ∈ Sl, ∃ n ∈ ZFSet.omega,
            pr = ZFSet.pair x n ∧ ZFSet.pair x n ∈ f ∧ ∀ m ∈ n, ZFSet.pair x m ∉ f)
          (ZFSet.prod Sl ZFSet.omega)
        have hgM : g ∈ M := by
          have hRawG : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ x ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair x n ∧ ZFSet.pair x n ∈ ρ 3 ∧
                ∀ m ∈ n, ZFSet.pair x m ∉ ρ 3) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              ((PureDelta0.pair_mem 1 0 5).and
                (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6).not))))
          have hDG := hRawG.toDefinable1 (M := M) [Sl, ZFSet.omega, f] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl <;> assumption)
          exact TransitiveModel.sep_mem_of_definable (hDG.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]) (TransitiveModel.prod_mem hSlM hW)
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ n hnW h1 h2 => ?_⟩
        · obtain ⟨hxA, hxIn⟩ := ZFSet.mem_sep.mp hx
          let S : Set Ordinal.{u} :=
            { o | ∃ n ∈ ZFSet.omega, o = n.rank ∧ ZFSet.pair x n ∈ f }
          have hSne : S.Nonempty := by
            obtain ⟨n, hnW, hxn⟩ := hCov x hxA hxIn
            exact ⟨n.rank, n, hnW, rfl, hxn⟩
          obtain ⟨n₀, hn₀W, hn₀r, hxn₀⟩ :=
            WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
          have hMin : ∀ m ∈ n₀, ZFSet.pair x m ∉ f := fun m hm hxm =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨m, isOrdinal_omega.isTransitive _ hn₀W hm, rfl, hxm⟩
              (hn₀r ▸ ZFSet.rank_lt_of_mem hm)
          refine ⟨n₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn₀W⟩,
            x, hx, n₀, hn₀W, rfl, hxn₀, hMin⟩, fun n₁ hn₁ => ?_⟩
          obtain ⟨_, _, _, _, hn₁W, hEq, hxn₁, hMin₁⟩ := ZFSet.mem_sep.mp hn₁
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁W)
              (isOrdinal_omega.mem hn₀W) with hlt | hEq' | hgt
          · exact (hMin n₁ hlt hxn₁).elim
          · exact hEq'
          · exact (hMin₁ n₀ hgt hxn₀).elim
        · obtain ⟨_, _, _, _, _, hEq1, h1f, _⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, _, _, _, _, hEq2, h2f, _⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
          exact hInj x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 n hnW h1f h2f
      · rintro ⟨f, hfM, hfFunc, hfInj⟩
        refine ⟨f, hfM, fun x hxA hxIn => ?_, fun x₁ hx₁ x₂ hx₂ n hnW h1 h2 => ?_⟩
        · have hxS : x ∈ prodSlice Q_P T A (η 0) := ZFSet.mem_sep.mpr ⟨hxA, hxIn⟩
          obtain ⟨n, hxn, _⟩ := hfFunc.2 x hxS
          exact ⟨n, (ZFSet.pair_mem_prod.mp (hfFunc.1 hxn)).2, hxn⟩
        · exact hfInj x₁ (ZFSet.pair_mem_prod.mp (hfFunc.1 h1)).1
            x₂ (ZFSet.pair_mem_prod.mp (hfFunc.1 h2)).1 n hnW h1 h2
  exact TransitiveModel.sep_mem_of_definable hD1 hTM

private theorem prod_ccc_ground_cover (M₁ : CTM.{u}) (poset : ForcingPoset M₁.carrier)
    (hCCC : HasCCC M₁.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {B AG : ZFSet.{u}} (hBM : B ∈ M₁.carrier)
    (hAGMG : AG ∈ (M₁.extend poset hG).carrier) (hAGSub : AG ⊆ B)
    (hAGCnt : IsCountableIn (M₁.extend poset hG).carrier AG) :
    ∃ S ∈ M₁.carrier, IsCountableIn M₁.carrier S ∧ AG ⊆ S := by
  have : TransitiveModel M₁.carrier := M₁.model
  let MG := M₁.extend poset hG
  have : TransitiveModel MG.carrier := MG.model
  have hSubG : M₁.carrier ⊆ MG.carrier := subset_genericExtension poset hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M₁.carrier := TransitiveModel.omega_mem
  by_cases hAGne : ∃ q₀, q₀ ∈ AG
  · obtain ⟨q₀, hq₀AG⟩ := hAGne
    have hq₀B : q₀ ∈ B := hAGSub hq₀AG
    obtain ⟨g, hgMG, hgFunc, hgInj⟩ := hAGCnt
    let h := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ q ∈ B,
        pr = ZFSet.pair n q ∧
        ((q ∈ AG ∧ ZFSet.pair q n ∈ g) ∨
         (q = q₀ ∧ ∀ q' ∈ AG, ZFSet.pair q' n ∉ g))) (ZFSet.prod ZFSet.omega B)
    have hhMG : h ∈ MG.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair n q ∧
            ((q ∈ ρ 3 ∧ ZFSet.pair q n ∈ ρ 4) ∨
             (q = ρ 5 ∧ ∀ q' ∈ ρ 3, ZFSet.pair q' n ∉ ρ 4))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.mem 0 5).and (PureDelta0.pair_mem 0 1 6)).or
           ((PureDelta0.eq 0 7).and (PureDelta0.ball 5 (PureDelta0.pair_mem 0 2 7).not)))))
      have hD1 := hRaw.toDefinable1 (M := MG.carrier) [ZFSet.omega, B, AG, g, q₀]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact TransitiveModel.omega_mem
          · exact hSubG hBM
          · exact hAGMG
          · exact hgMG
          · exact TransitiveModel.trans hAGMG hq₀AG)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ])
        (TransitiveModel.prod_mem TransitiveModel.omega_mem (hSubG hBM))
    have hhFunc : ZFSet.IsFunc ZFSet.omega B h := by
      refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
      by_cases hEx : ∃ q ∈ AG, ZFSet.pair q n ∈ g
      · obtain ⟨q, hqAG, hqn⟩ := hEx
        have hqB : q ∈ B := hAGSub hqAG
        refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqB⟩,
          n, hnW, q, hqB, rfl, Or.inl ⟨hqAG, hqn⟩⟩, fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hDisj⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rcases hDisj with ⟨hq'AG, hq'n⟩ | ⟨_, hNo⟩
        · exact hgInj q' hq'AG q hqAG n hnW hq'n hqn
        · exact (hNo q hqAG hqn).elim
      · push Not at hEx
        refine ⟨q₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hq₀B⟩,
          n, hnW, q₀, hq₀B, rfl, Or.inr ⟨rfl, hEx⟩⟩, fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hDisj⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rcases hDisj with ⟨hq'AG, hq'n⟩ | ⟨rfl, _⟩
        · exact (hEx q' hq'AG hq'n).elim
        · rfl
    obtain ⟨F, hFM₁, hFFn, hFDom, hFCnt, hFMem⟩ :=
      ccc_countable_approx M₁ poset hCCC hG hW hBM hhMG hhFunc
    have hRanFCnt : IsCountableIn M₁.carrier (ran F) := by
      have hFFunc : ZFSet.IsFunc ZFSet.omega (ran F) F :=
        ⟨fun pr hpr => by
          obtain ⟨x, y, rfl⟩ := hFFn.1 pr hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hFDom ▸ mem_dom.mpr ⟨y, hpr⟩, mem_ran.mpr ⟨x, hpr⟩⟩,
         fun x hx => by
          obtain ⟨y, hxy⟩ := mem_dom.mp (hFDom.symm ▸ hx)
          exact ⟨y, hxy, fun y' hy' => hFFn.2 x y' y hy' hxy⟩⟩
      exact isCountableIn_of_hasSurjectionIn (ran_mem hFM₁) hW
        ⟨F, hFM₁, hFFunc, fun y hy => let ⟨x, hxy⟩ := mem_ran.mp hy
          ⟨x, hFDom ▸ mem_dom.mpr ⟨y, hxy⟩, hxy⟩⟩
        (hasInjectionIn_of_subset hW fun _ h => h)
    refine ⟨ZFSet.sUnion (ran F), TransitiveModel.sUnion_mem (ran_mem hFM₁),
      isCountableIn_sUnion_of_isCountableIn (ran_mem hFM₁) hRanFCnt fun C hC => by
        obtain ⟨n, hnp⟩ := mem_ran.mp hC
        have hnW : n ∈ ZFSet.omega := hFDom ▸ mem_dom.mpr ⟨C, hnp⟩
        have hEq : apply F n = C := apply_eq_of_mem hFFn hnp
        exact hEq ▸ (hFCnt n hnW).2,
      fun q hqAG => ?_⟩
    obtain ⟨n, hqn, _⟩ := hgFunc.2 q hqAG
    have hnW : n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hqn)).2
    have hqB : q ∈ B := hAGSub hqAG
    have hhnq : ZFSet.pair n q ∈ h := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqB⟩, n, hnW, q, hqB, rfl, Or.inl ⟨hqAG, hqn⟩⟩
    have hEq : apply h n = q := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hhnq
    exact ZFSet.mem_sUnion.mpr ⟨apply F n,
      mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFDom.symm ▸ hnW)⟩, hEq ▸ hFMem n hnW⟩
  · push Not at hAGne
    exact ⟨∅, TransitiveModel.empty_mem M₁.carrier, isCountableIn_empty,
      fun q hq => (hAGne q hq).elim⟩

private theorem prod_ccc_slice_countable_of_sub {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) {T A S t₁ : ZFSet.{u}}
    (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T)
    (hAM : A ∈ M) (hAAnti : (prodPoset Q (souslinTreePoset T hTM hST)).IsAntichain A)
    (hSM : S ∈ M) (hSCnt : IsCountableIn M S) (ht₁M : t₁ ∈ M)
    (hSubS : ∀ x ∈ prodSlice Q.P T A t₁, ∀ q s, x = ZFSet.pair q s → q ∈ S) :
    IsCountableIn M (prodSlice Q.P T A t₁) := by
  let Tpos := souslinTreePoset T hTM hST
  have hTCCC : HasCCC M Tpos := souslinTreePoset_hasCCC T hTM hST
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT₁ := TransitiveModel.trans (M := M)
  let Fib (q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x => ∃ s ∈ T, x = ZFSet.pair q s) A
  have hFibM : ∀ q ∈ S, Fib q ∈ M := fun q hqS => by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) s) :=
      PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)
    have hD1 := hRaw.toDefinable1 (M := M) [T, q] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hTM
      · exact hT₁ hSM hqS)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  have hFibCnt : ∀ q ∈ S, IsCountableIn M (Fib q) := fun q hqS => by
    let Ts := ZFSet.sep (fun s => ZFSet.pair q s ∈ A) T
    have hTsM : Ts ∈ M := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M) [q, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hT₁ hSM hqS
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hTM
    have hTsAnti : Tpos.IsAntichain Ts := by
      refine ⟨ZFSet.sep_subset, fun s₁ hs₁ s₂ hs₂ hne hComp => ?_⟩
      obtain ⟨hs₁T, h1A⟩ := ZFSet.mem_sep.mp hs₁
      obtain ⟨hs₂T, h2A⟩ := ZFSet.mem_sep.mp hs₂
      have hqP : q ∈ Q.P := (ZFSet.pair_mem_prod.mp (hAAnti.1 h1A)).1
      obtain ⟨u, huT, hus₁, hus₂⟩ := hComp
      have hProdComp : (prodPoset Q Tpos).Compat (ZFSet.pair q s₁) (ZFSet.pair q s₂) :=
        ⟨ZFSet.pair q u, ZFSet.pair_mem_prod.mpr ⟨hqP, huT⟩,
          prodPoset_le_iff_mem.mpr ⟨hqP, huT, hqP, hs₁T, Q.le_refl q hqP, hus₁⟩,
          prodPoset_le_iff_mem.mpr ⟨hqP, huT, hqP, hs₂T, Q.le_refl q hqP, hus₂⟩⟩
      exact hAAnti.2 _ h1A _ h2A (fun hEq => hne (ZFSet.pair_inj.mp hEq).2) hProdComp
    have hTsCnt : IsCountableIn M Ts := hTCCC Ts hTsM hTsAnti
    let π := ZFSet.sep (fun pr => ∃ s ∈ Ts, pr = ZFSet.pair (ZFSet.pair q s) s)
      (ZFSet.prod (Fib q) Ts)
    have hπM : π ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ x ∈ ρ 2, x = ZFSet.pair (ρ 3) s ∧ ρ 0 = ZFSet.pair x s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.isPair 5 1 0).and (PureDelta0.isPair 0 1 2)))
      have hD1 := hRaw.toDefinable1 (M := M) [Ts, Fib q, q] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hTsM
        · exact hFibM q hqS
        · exact hT₁ hSM hqS)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        exact ⟨fun ⟨s, hs, x, _, hxEq, hEq⟩ => ⟨s, hs, hxEq ▸ hEq⟩,
          fun ⟨s, hs, hEq⟩ => ⟨s, hs, ZFSet.pair q s,
            ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hs).2, s, (ZFSet.mem_sep.mp hs).1, rfl⟩,
            rfl, hEq⟩⟩) (TransitiveModel.prod_mem (hFibM q hqS) hTsM)
    have hπInj : HasInjectionIn M (Fib q) Ts := by
      refine ⟨π, hπM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ s _ h1 h2 => ?_⟩
      · obtain ⟨hxA, s, hsT, rfl⟩ := ZFSet.mem_sep.mp hx
        have hsTs : s ∈ Ts := ZFSet.mem_sep.mpr ⟨hsT, hxA⟩
        refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hsTs⟩, s, hsTs, rfl⟩,
          fun s' hs' => ?_⟩
        obtain ⟨_, s₁, _, hEq⟩ := ZFSet.mem_sep.mp hs'
        obtain ⟨hPair, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp hPair).2.symm
      · obtain ⟨_, s₁, _, hEq1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, s₂, _, hEq2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        rfl
    exact hasInjectionIn_trans (hFibM q hqS) hTsM hW hπInj hTsCnt
  have hFibDef : Definable2 M (fun q B => B = Fib q) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 1, x ∈ ρ 2 ∧ ∃ s ∈ ρ 3, x = ZFSet.pair (ρ 0) s) ∧
        (∀ x ∈ ρ 2, (∃ s ∈ ρ 3, x = ZFSet.pair (ρ 0) s) → x ∈ ρ 1)) :=
      (PureDelta0.ball 1
        ((PureDelta0.mem 0 3).and (PureDelta0.bex 4 (PureDelta0.isPair 2 0 1)))).and
      (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.isPair 2 0 1)).imp (PureDelta0.mem 0 2)))
    have hSpec := (PureDelta0.toDefinablePred (M := M) hRaw).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1)
    exact ((hSpec.spec hAM).spec hTM).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      constructor
      · rintro ⟨h1, h2⟩
        ext x; rw [ZFSet.mem_sep]
        exact ⟨fun hx => h1 x hx, fun ⟨hxA, hEx⟩ => h2 x hxA hEx⟩
      · intro hEq; rw [hEq]
        exact ⟨fun x hx => ZFSet.mem_sep.mp hx, fun x hxA hEx => ZFSet.mem_sep.mpr ⟨hxA, hEx⟩⟩
  obtain ⟨Fam, hFamM, hFamSpec⟩ := TransitiveModel.replacement_of_definable hFibDef hSM
    (fun q hqS => ⟨Fib q, ⟨hFibM q hqS, rfl⟩, fun _ ⟨_, h⟩ => h⟩)
  have hFamCnt : IsCountableIn M Fam := by
    let g := ZFSet.sep (fun pr => ∃ q ∈ S, pr = ZFSet.pair q (Fib q)) (ZFSet.prod S Fam)
    have hgM : g ∈ M := by
      have hNe := TransitiveModel.nonempty (M := M)
      have hD1 : Definable1 M (fun pr => ∃ q ∈ S, ∃ B ∈ Fam,
          B = Fib q ∧ pr = ZFSet.pair q B) :=
        DefinablePred.bex_const hT₁ hSM (DefinablePred.bex_const hT₁ hFamM
          ((hFibDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hT₁ hNe 1 0 2).toDefinable))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ =>
        ⟨fun ⟨q, hq, B, _, hB, hEq⟩ => ⟨q, hq, hB ▸ hEq⟩,
          fun ⟨q, hq, hEq⟩ => ⟨q, hq, Fib q, (hFamSpec _).mpr ⟨hFibM q hq, q, hq, rfl⟩,
            rfl, hEq⟩⟩) (TransitiveModel.prod_mem hSM hFamM)
    have hgSurj : HasSurjectionIn M S Fam := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun q hq => ?_⟩, fun B hB => ?_⟩
      · refine ⟨Fib q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hq, (hFamSpec _).mpr ⟨hFibM q hq, q, hq, rfl⟩⟩, q, hq, rfl⟩, fun B' hB' => ?_⟩
        obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hB'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
      · obtain ⟨_, q, hq, rfl⟩ := (hFamSpec B).mp hB
        exact ⟨q, hq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hB⟩, q, hq, rfl⟩⟩
    exact isCountableIn_of_hasSurjectionIn hFamM hSM hgSurj hSCnt
  refine isCountableIn_of_subset (prodSlice_mem Q.P_mem hTM hAM ht₁M)
    (TransitiveModel.sUnion_mem hFamM) (fun x hx => ?_)
    (isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt fun B hB => by
      obtain ⟨_, q, hqS, rfl⟩ := (hFamSpec B).mp hB
      exact hFibCnt q hqS)
  obtain ⟨hxA, q, _, s, hsT, hxEq, _⟩ := ZFSet.mem_sep.mp hx
  have hqS : q ∈ S := hSubS x hx q s hxEq
  exact ZFSet.mem_sUnion.mpr ⟨Fib q, (hFamSpec _).mpr ⟨hFibM q hqS, q, hqS, rfl⟩,
    ZFSet.mem_sep.mpr ⟨hxA, s, hsT, hxEq⟩⟩

private theorem prod_ccc_D_dense (M₁ : CTM.{u}) (Q : ForcingPoset M₁.carrier)
    {T A : ZFSet.{u}} (hTM : T ∈ M₁.carrier) (hST : IsBinarySouslinTreeIn M₁.carrier T)
    (hAM : A ∈ M₁.carrier)
    (hAAnti : (prodPoset Q (souslinTreePoset T hTM hST)).IsAntichain A)
    (hGenCCC : ∀ (G_T : Set ZFSet.{u}) (hG_T : IsGeneric (souslinTreePoset T hTM hST) G_T),
      ∀ U ∈ (M₁.extend (souslinTreePoset T hTM hST) hG_T).carrier,
        U ⊆ Q.P → (∀ q₁ ∈ U, ∀ q₂ ∈ U, q₁ ≠ q₂ → ¬ Q.Compat q₁ q₂) →
        IsCountableIn (M₁.extend (souslinTreePoset T hTM hST) hG_T).carrier U) :
    (souslinTreePoset T hTM hST).IsDense
      (ZFSet.sep (fun t => IsCountableIn M₁.carrier (prodSlice Q.P T A t)) T) := by
  have : TransitiveModel M₁.carrier := M₁.model
  let Tpos := souslinTreePoset T hTM hST
  have hTCCC : HasCCC M₁.carrier Tpos := souslinTreePoset_hasCCC T hTM hST
  have hT₁ := TransitiveModel.trans (M := M₁.carrier)
  intro t htT
  obtain ⟨G_T, hG_T, htG⟩ := exists_generic M₁ Tpos htT
  let MG := M₁.extend Tpos hG_T
  have : TransitiveModel MG.carrier := MG.model
  have hSubG : M₁.carrier ⊆ MG.carrier := subset_genericExtension Tpos hG_T.one_mem
  let GSet := genericSet Tpos G_T
  have hGSetMG : GSet ∈ MG.carrier := genericSet_mem_genericExtension Tpos hG_T.toIsFilter
  let AG := ZFSet.sep (fun q => ∃ s ∈ GSet, ZFSet.pair q s ∈ A) Q.P
  have hAGMG : AG ∈ MG.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 1, ZFSet.pair (ρ 0) s ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MG.carrier) [GSet, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hGSetMG
      · exact hSubG hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubG Q.P_mem)
  have hAGAnti : ∀ q₁ ∈ AG, ∀ q₂ ∈ AG, q₁ ≠ q₂ → ¬ Q.Compat q₁ q₂ := by
    intro q₁ hq₁ q₂ hq₂ hne hQComp
    obtain ⟨hq₁P, s₁, hs₁G, h1A⟩ := ZFSet.mem_sep.mp hq₁
    obtain ⟨hq₂P, s₂, hs₂G, h2A⟩ := ZFSet.mem_sep.mp hq₂
    have hs₁G' : s₁ ∈ G_T := (mem_genericSet hG_T.subset).mp hs₁G
    have hs₂G' : s₂ ∈ G_T := (mem_genericSet hG_T.subset).mp hs₂G
    obtain ⟨u, huG, hus₁, hus₂⟩ := hG_T.directed hs₁G' hs₂G'
    obtain ⟨r, hrQ, hr1, hr2⟩ := hQComp
    have hProdComp : (prodPoset Q Tpos).Compat (ZFSet.pair q₁ s₁) (ZFSet.pair q₂ s₂) :=
      ⟨ZFSet.pair r u, ZFSet.pair_mem_prod.mpr ⟨hrQ, hG_T.subset huG⟩,
        prodPoset_le_iff_mem.mpr ⟨hrQ, hG_T.subset huG, hq₁P, hG_T.subset hs₁G', hr1, hus₁⟩,
        prodPoset_le_iff_mem.mpr ⟨hrQ, hG_T.subset huG, hq₂P, hG_T.subset hs₂G', hr2, hus₂⟩⟩
    exact hAAnti.2 _ h1A _ h2A (fun hEq => hne (ZFSet.pair_inj.mp hEq).1) hProdComp
  have hAGCnt : IsCountableIn MG.carrier AG := hGenCCC G_T hG_T AG hAGMG ZFSet.sep_subset hAGAnti
  obtain ⟨S, hSM₁, hSCnt, hAGSubS⟩ :=
    prod_ccc_ground_cover M₁ Tpos hTCCC hG_T Q.P_mem hAGMG ZFSet.sep_subset hAGCnt
  let φ_sub : ZFFormula :=
    ball 0 (ball 2 (ball 4 ((isPair 1 0 2).imp ((ZFFormula.mem 0 7).imp (ZFFormula.mem 1 6)))))
  let ρN : ℕ → ZFSet.{u} := fun
    | 0 => check Tpos.one A
    | 1 => check Tpos.one Q.P
    | 2 => check Tpos.one T
    | 3 => check Tpos.one S
    | 4 => gDot Tpos.P Tpos.one
    | _ => check Tpos.one ∅
  have hρM : ∀ i, ρN i ∈ M₁.carrier := fun
    | 0 => check_mem Tpos.one_mem hAM
    | 1 => check_mem Tpos.one_mem Q.P_mem
    | 2 => check_mem Tpos.one_mem hTM
    | 3 => check_mem Tpos.one_mem hSM₁
    | 4 => gDot_mem Tpos
    | _ + 5 => check_mem Tpos.one_mem (TransitiveModel.empty_mem M₁.carrier)
  have hρN : ∀ i, IsName Tpos.P (ρN i) := fun
    | 0 | 1 | 2 | 3 | _ + 5 => isName_check Tpos.one_mem_P _
    | 4 => isName_gDot Tpos.one_mem_P
  have hTG := TransitiveModel.trans (M := MG.carrier)
  have hRealSub : Realize MG.carrier φ_sub (val G_T ∘ ρN) := by
    dsimp only [φ_sub]
    rw [realize_ball_of_transitive hTG
      (by simpa only [Function.comp_apply, val_check hG_T.one_mem, ρN] using hSubG hAM)]
    intro x hxA
    simp only [Function.comp_apply, ρN, val_check hG_T.one_mem] at hxA
    rw [realize_ball_of_transitive hTG
      (by simpa [ρN, val_check hG_T.one_mem] using hSubG Q.P_mem)]
    intro q hqP
    simp only [envCons_succ, Function.comp_apply, ρN, val_check hG_T.one_mem] at hqP
    rw [realize_ball_of_transitive hTG
      (by simpa [ρN, val_check hG_T.one_mem] using hSubG hTM)]
    intro s hsT
    simp only [envCons_succ, Function.comp_apply, ρN, val_check hG_T.one_mem] at hsT
    rw [realize_imp, realize_isPair hTG (by simpa using hTG (hSubG hAM) hxA),
      realize_imp, realize_mem, realize_mem]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, ρN,
      val_check hG_T.one_mem, val_gDot hG_T.toIsFilter]
    intro hxEq hsG
    exact hAGSubS (ZFSet.mem_sep.mpr ⟨hqP, s, hsG, hxEq ▸ hxA⟩)
  obtain ⟨t₀, ht₀G, ht₀Forc⟩ := (truth_lemma hG_T φ_sub hρM hρN).mp hRealSub
  obtain ⟨t₁, ht₁G, ht₁t, ht₁t₀⟩ := hG_T.directed htG ht₀G
  have ht₁T : t₁ ∈ T := hG_T.subset ht₁G
  have hSliceSubS : ∀ x ∈ prodSlice Q.P T A t₁, ∀ q s, x = ZFSet.pair q s → q ∈ S := by
    intro x hxS q s hxEq
    obtain ⟨hxA, q', hq'P, s', hs'T, hxEq', hComp⟩ := ZFSet.mem_sep.mp hxS
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hxEq.symm.trans hxEq')
    obtain ⟨u, huT, hus, hut₁⟩ := (souslin_compat_iff_comparable hTM hST hs'T ht₁T).mpr hComp
    obtain ⟨H_T, hH_T, huH⟩ := exists_generic M₁ Tpos huT
    have hsH : s ∈ H_T := hH_T.upward huH hs'T hus
    have ht₀H : t₀ ∈ H_T := hH_T.upward huH (hG_T.subset ht₀G) (hut₁.trans ht₁t₀)
    let MH := M₁.extend Tpos hH_T
    have : TransitiveModel MH.carrier := MH.model
    have hSubH : M₁.carrier ⊆ MH.carrier := subset_genericExtension Tpos hH_T.one_mem
    have hTH := TransitiveModel.trans (M := MH.carrier)
    have hR : Realize MH.carrier φ_sub (val H_T ∘ ρN) :=
      (truth_lemma hH_T φ_sub hρM hρN).mpr ⟨t₀, ht₀H, ht₀Forc⟩
    dsimp only [φ_sub] at hR
    rw [realize_ball_of_transitive hTH
      (by simpa only [Function.comp_apply, val_check hH_T.one_mem, ρN] using hSubH hAM)] at hR
    have h1 := hR x (by simpa only [Function.comp_apply, val_check hH_T.one_mem, ρN] using hxA)
    rw [realize_ball_of_transitive hTH
      (by simpa [ρN, val_check hH_T.one_mem] using hSubH Q.P_mem)] at h1
    have h2 := h1 q (by simpa [ρN, val_check hH_T.one_mem] using hq'P)
    rw [realize_ball_of_transitive hTH
      (by simpa [ρN, val_check hH_T.one_mem] using hSubH hTM)] at h2
    have h3 := h2 s (by simpa [ρN, val_check hH_T.one_mem] using hs'T)
    rw [realize_imp, realize_isPair hTH (by simpa using hTH (hSubH hAM) hxA),
      realize_imp, realize_mem, realize_mem] at h3
    simp only [envCons_zero, envCons_succ, Function.comp_apply, ρN,
      val_check hH_T.one_mem, val_gDot hH_T.toIsFilter] at h3
    exact h3 hxEq ((mem_genericSet hH_T.subset).mpr hsH)
  exact ⟨t₁, ZFSet.mem_sep.mpr ⟨ht₁T, prod_ccc_slice_countable_of_sub Q hTM hST hAM hAAnti
    hSM₁ hSCnt (hT₁ hTM ht₁T) hSliceSubS⟩, ht₁t⟩

/-- Let `T` be a binary Souslin tree in `M₁`, let `Tpos = souslinTreePoset T`, and let `Q` be a
poset in `M₁`. If for every `Tpos`-generic `G_T` over `M₁` every antichain of `Q` in `M₁[G_T]` is
countable in `M₁[G_T]`, then `prodPoset Q Tpos` has ccc in `M₁`. -/
theorem prod_ccc_of_generic_ccc_for_souslin (M₁ : CTM.{u})
    (Q : ForcingPoset M₁.carrier) {T : ZFSet.{u}}
    (hTM : T ∈ M₁.carrier) (hST : IsBinarySouslinTreeIn M₁.carrier T)
    (hGenCCC : ∀ (G_T : Set ZFSet.{u}) (hG_T : IsGeneric (souslinTreePoset T hTM hST) G_T),
      ∀ U ∈ (M₁.extend (souslinTreePoset T hTM hST) hG_T).carrier,
        U ⊆ Q.P → (∀ q₁ ∈ U, ∀ q₂ ∈ U, q₁ ≠ q₂ → ¬ Q.Compat q₁ q₂) →
        IsCountableIn (M₁.extend (souslinTreePoset T hTM hST) hG_T).carrier U) :
    HasCCC M₁.carrier (prodPoset Q (souslinTreePoset T hTM hST)) := by
  have : TransitiveModel M₁.carrier := M₁.model
  have hT₁ := TransitiveModel.trans (M := M₁.carrier)
  intro A hAM hAAnti
  let D := ZFSet.sep (fun t => IsCountableIn M₁.carrier (prodSlice Q.P T A t)) T
  have hDM : D ∈ M₁.carrier := prod_ccc_D_mem Q.P_mem hTM hAM
  have hDDense := prod_ccc_D_dense M₁ Q hTM hST hAM hAAnti hGenCCC
  let MinD := ZFSet.sep (fun t => ∀ s ∈ D, s ⊆ t → s = t) D
  have hMinDM : MinD ∈ M₁.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ s ∈ ρ 1, s ⊆ ρ 0 → s = ρ 0) :=
      PureDelta0.ball 1 ((PureDelta0.subset 0 1).imp (PureDelta0.eq 0 1))
    have hD1 := hRaw.toDefinable1 (M := M₁.carrier) [D] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hDM
  have hMinDCnt : IsCountableIn M₁.carrier MinD :=
    hST.2.2.2.2.2 MinD hMinDM (fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp ht).1).1)
      (fun s hs t ht hne hst => hne ((ZFSet.mem_sep.mp ht).2 s (ZFSet.mem_sep.mp hs).1 hst))
  have hSliceDef : Definable2 M₁.carrier (fun e B => B = prodSlice Q.P T A e) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 1, x ∈ ρ 2 ∧ ∃ q ∈ ρ 3, ∃ s ∈ ρ 4, x = ZFSet.pair q s ∧ (s ⊆ ρ 0 ∨ ρ 0 ⊆ s)) ∧
        (∀ x ∈ ρ 2, (∃ q ∈ ρ 3, ∃ s ∈ ρ 4, x = ZFSet.pair q s ∧ (s ⊆ ρ 0 ∨ ρ 0 ⊆ s)) →
          x ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).and
        (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.subset 0 3).or (PureDelta0.subset 3 0))))))).and
      (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.subset 0 3).or (PureDelta0.subset 3 0))))).imp (PureDelta0.mem 0 2)))
    have hSpec := (PureDelta0.toDefinablePred (M := M₁.carrier) hRaw).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | _ => 2)
    exact (((hSpec.spec hAM).spec Q.P_mem).spec hTM).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      constructor
      · rintro ⟨h1, h2⟩
        ext x; rw [prodSlice, ZFSet.mem_sep]
        exact ⟨fun hx => h1 x hx, fun ⟨hxA, hEx⟩ => h2 x hxA hEx⟩
      · intro hEq; rw [hEq]
        exact ⟨fun x hx => ZFSet.mem_sep.mp hx, fun x hxA hEx => ZFSet.mem_sep.mpr ⟨hxA, hEx⟩⟩
  obtain ⟨SFam, hSFamM, hSFamSpec⟩ := TransitiveModel.replacement_of_definable hSliceDef hMinDM
    (fun e he => ⟨prodSlice Q.P T A e, ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM he), rfl⟩,
      fun _ ⟨_, h⟩ => h⟩)
  have hSFamCnt : IsCountableIn M₁.carrier SFam := by
    let g := ZFSet.sep (fun pr => ∃ e ∈ MinD, pr = ZFSet.pair e (prodSlice Q.P T A e))
      (ZFSet.prod MinD SFam)
    have hgM : g ∈ M₁.carrier := by
      have hNe₁ := TransitiveModel.nonempty (M := M₁.carrier)
      have hD1 : Definable1 M₁.carrier (fun pr => ∃ e ∈ MinD, ∃ B ∈ SFam,
          B = prodSlice Q.P T A e ∧ pr = ZFSet.pair e B) :=
        DefinablePred.bex_const hT₁ hMinDM (DefinablePred.bex_const hT₁ hSFamM
          ((hSliceDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hT₁ hNe₁ 1 0 2).toDefinable))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ =>
        ⟨fun ⟨e, he, B, _, hB, hEq⟩ => ⟨e, he, hB ▸ hEq⟩,
          fun ⟨e, he, hEq⟩ => ⟨e, he, prodSlice Q.P T A e,
            (hSFamSpec _).mpr ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM he), e, he, rfl⟩,
            rfl, hEq⟩⟩) (TransitiveModel.prod_mem hMinDM hSFamM)
    have hgSurj : HasSurjectionIn M₁.carrier MinD SFam := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun e he => ?_⟩, fun B hB => ?_⟩
      · refine ⟨prodSlice Q.P T A e, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨he, (hSFamSpec _).mpr ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM he), e, he, rfl⟩⟩,
          e, he, rfl⟩, fun B' hB' => ?_⟩
        obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hB'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
      · obtain ⟨_, e, he, rfl⟩ := (hSFamSpec B).mp hB
        exact ⟨e, he, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨he, hB⟩, e, he, rfl⟩⟩
    exact isCountableIn_of_hasSurjectionIn hSFamM hMinDM hgSurj hMinDCnt
  refine isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hSFamM) (fun x hxA => ?_)
    (isCountableIn_sUnion_of_isCountableIn hSFamM hSFamCnt fun B hB => by
      obtain ⟨_, e, heMinD, rfl⟩ := (hSFamSpec B).mp hB
      exact (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp heMinD).1).2)
  obtain ⟨q, hqP, s, hsT, rfl⟩ := ZFSet.mem_prod.mp (hAAnti.1 hxA)
  obtain ⟨t, htD, hts⟩ := hDDense s hsT
  have hst : s ⊆ t := ((souslinTreePoset_le_iff hTM hST).mp hts).2.2
  -- Pick `e ∈ D` with `e ⊆ t` of minimal `(dom u).rank`: then `e ∈ MinD` and `s, e` are comparable!
  let RSet : Set Ordinal.{u} := { o | ∃ u ∈ D, u ⊆ t ∧ o = (dom u).rank }
  have hRne : RSet.Nonempty := ⟨(dom t).rank, t, htD, fun _ h => h, rfl⟩
  obtain ⟨e, heD, het, her⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) RSet hRne
  have heT : e ∈ T := (ZFSet.mem_sep.mp heD).1
  have heMinD : e ∈ MinD := ZFSet.mem_sep.mpr ⟨heD, fun u huD hue => by
    by_contra hne
    have huT : u ∈ T := (ZFSet.mem_sep.mp huD).1
    obtain ⟨α, hα1, huF⟩ := hST.1 u huT
    obtain ⟨β, hβ1, heF⟩ := hST.1 e heT
    have hDomU : dom u = α := dom_eq_of_isFunc huF
    have hDomE : dom e = β := dom_eq_of_isFunc heF
    have h1Ord := isOrdinal_aleph1In (M := M₁.carrier)
    have hlt : α ∈ β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hα1) (h1Ord.mem hβ1) with h | h | h
      · exact h
      · subst h
        apply (hne (ZFSet.ext fun z => ⟨fun hz => hue hz, fun hz => ?_⟩)).elim
        obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (heF.1 hz)
        obtain ⟨b', hξb', _⟩ := huF.2 ξ hξα
        have hbEq : b = b' := (isFunction_of_isFunc heF).2 ξ b b' hz (hue hξb')
        exact hbEq ▸ hξb'
      · exfalso
        have hβMem : β ∈ dom u := hDomU.symm ▸ h
        obtain ⟨b, hβb⟩ := mem_dom.mp hβMem
        have hβDomE : β ∈ dom e := mem_dom.mpr ⟨b, hue hβb⟩
        rw [hDomE] at hβDomE
        exact ZFSet.mem_irrefl β hβDomE
    have hRankLt : (dom u).rank < (dom e).rank := by
      rw [hDomU, hDomE]; exact ZFSet.rank_lt_of_mem hlt
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) RSet
      ⟨u, huD, fun z hz => het (hue hz), rfl⟩ (her ▸ hRankLt)⟩
  have htT : t ∈ T := (ZFSet.mem_sep.mp htD).1
  have hseComp : s ⊆ e ∨ e ⊆ s :=
    (souslin_compat_iff_comparable hTM hST hsT heT).mp
      ⟨t, htT,
       (souslinTreePoset_le_iff hTM hST).mpr ⟨htT, hsT, hst⟩,
       (souslinTreePoset_le_iff hTM hST).mpr ⟨htT, heT, het⟩⟩
  exact ZFSet.mem_sUnion.mpr ⟨prodSlice Q.P T A e,
    (hSFamSpec _).mpr ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM heMinD), e, heMinD, rfl⟩,
    ZFSet.mem_sep.mpr ⟨hxA, q, hqP, s, hsT, rfl, hseComp⟩⟩

end

end TopologyByExample.Forcing
