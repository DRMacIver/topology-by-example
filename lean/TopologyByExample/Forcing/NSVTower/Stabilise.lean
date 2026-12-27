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
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# Uncountable families of conditions

Consider an uncountable family of finite partial functions as in the product for a tower, whose
domains all contain a finite set `R` of coordinates. For every finite set `Δ` and every `m ∈ ω`
there is an uncountable subfamily whose members have, at each coordinate in `R`, the same triples
with ordinals in `Δ` and the same trace on `m`. We also show that finitely many clubs contain a
common club, and that uncountably many members of a `Δ`-system of finite sets of countable ordinals
lie above a given ordinal outside the root.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Any nonempty finite subset `R ⊆ nsvProdIdx M` has a club `C* ∈ M` contained in the club
coordinate `C` of every `(C, k) ∈ R`. -/
theorem isClubIn_finInter {R : ZFSet.{u}}
    (hRSub : R ⊆ nsvProdIdx M) (hRFin : IsFiniteIn M R) (hRne : ∃ i, i ∈ R) :
    ∃ CStar ∈ M, IsClubIn M CStar ∧ ∀ C k, ZFSet.pair C k ∈ R → CStar ⊆ C := by
  obtain ⟨m, e, _, heBij⟩ := hRFin
  have hInd : ∀ r : ℕ, r < m →
      ∃ CStar ∈ M, IsClubIn M CStar ∧
        ∀ j : ℕ, j ≤ r → ∀ C k, ZFSet.pair (zfNat j) (ZFSet.pair C k) ∈ e → CStar ⊆ C := by
    intro r hr; induction r with
    | zero =>
      obtain ⟨i₀, h0i, _⟩ := heBij.1.1.2 (zfNat 0) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨C₀, hC₀, k₀, _, rfl⟩ := ZFSet.mem_prod.mp (hRSub (ZFSet.pair_mem_prod.mp
        (heBij.1.1.1 h0i)).2)
      obtain ⟨hC₀M, hC₀Club⟩ := mem_clubsIn.mp hC₀
      refine ⟨C₀, hC₀M, hC₀Club, fun j hj C k hje => ?_⟩
      have hj0 : j = 0 := by omega
      subst hj0
      have := (ZFSet.pair_inj.mp ((isFunction_of_isFunc heBij.1.1).2 (zfNat 0) _ _ hje h0i)).1
      exact this ▸ fun _ h => h
    | succ r ih =>
      obtain ⟨C₁, hC₁M, hC₁Club, hC₁Sub⟩ := ih (by omega)
      obtain ⟨ir, hri, _⟩ := heBij.1.1.2 (zfNat (r + 1)) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨Cr, hCr, kr, _, rfl⟩ := ZFSet.mem_prod.mp (hRSub (ZFSet.pair_mem_prod.mp
        (heBij.1.1.1 hri)).2)
      obtain ⟨hCrM, hCrClub⟩ := mem_clubsIn.mp hCr
      refine ⟨C₁ ∩ Cr, TransitiveModel.inter_mem hC₁M hCrM,
        isClubIn_inter hC₁M hCrM hC₁Club hCrClub, fun j hj C k hje => ?_⟩
      rcases Nat.lt_or_eq_of_le hj with hlt | rfl
      · exact fun x hx => hC₁Sub j (Nat.lt_succ_iff.mp hlt) C k hje (ZFSet.mem_inter.mp hx).1
      · have hEq := (ZFSet.pair_inj.mp
          ((isFunction_of_isFunc heBij.1.1).2 (zfNat (r + 1)) _ _ hje hri)).1
        exact fun x hx => hEq ▸ (ZFSet.mem_inter.mp hx).2
  have hmPos : 0 < m := by
    obtain ⟨i, hiR⟩ := hRne
    obtain ⟨j, hj, _⟩ := heBij.2.2 i hiR
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj)
    have := zfNat_mem_iff.mp hj; omega
  obtain ⟨CStar, hCM, hCClub, hCSub⟩ := hInd (m - 1) (by omega)
  refine ⟨CStar, hCM, hCClub, fun C k hCkR => ?_⟩
  obtain ⟨j, hj, hje⟩ := heBij.2.2 (ZFSet.pair C k) hCkR
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj)
  exact hCSub d (by have := zfNat_mem_iff.mp hj; omega) C k hje

/-- Every condition `pStar` in `Add(ω, 1)` has its domain bounded by some `mStar ∈ ω`. -/
theorem exists_omega_bound_of_cohenCond {pStar : ZFSet.{u}}
    (hp : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P) :
    ∃ mStar ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ZFSet.pair ∅ n ∈ dom pStar → n ∈ mStar := by
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  obtain ⟨_, _, _, k, e, _, heBij⟩ := (mem_finPartialFunsIn
    (TransitiveModel.prod_mem h1M TransitiveModel.omega_mem) h2M).mp hp
  have hBound : ∀ r : ℕ, r ≤ k → ∃ N : ℕ, ∀ j ∈ zfNat.{u} r, ∀ n ∈ ZFSet.omega,
      ZFSet.pair j (ZFSet.pair ∅ n) ∈ e → n ∈ zfNat.{u} N := by
    intro r hr; induction r with
    | zero => exact ⟨0, fun _ hj => (ZFSet.notMem_empty _ hj).elim⟩
    | succ r ih =>
      obtain ⟨N, hN⟩ := ih (by omega)
      obtain ⟨x, hrx, _⟩ := heBij.1.1.2 (zfNat r) (zfNat_mem_iff.mpr (by omega))
      by_cases hC : ∃ n₀ ∈ ZFSet.omega, x = ZFSet.pair ∅ n₀
      · obtain ⟨n₀, hn₀W, rfl⟩ := hC
        obtain ⟨d, rfl⟩ := mem_omega_iff.mp hn₀W
        refine ⟨max N (d + 1), fun j hj n hnW hje => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
        · have heq := (ZFSet.pair_inj.mp
            ((isFunction_of_isFunc heBij.1.1).2 (zfNat r) _ _ hje hrx)).2
          exact heq ▸ zfNat_mem_iff.mpr (by omega)
        · obtain ⟨s, rfl⟩ := mem_omega_iff.mp hnW
          exact zfNat_mem_iff.mpr
            (lt_of_lt_of_le (zfNat_mem_iff.mp (hN j hjOld _ hnW hje)) (le_max_left _ _))
      · refine ⟨N, fun j hj n hnW hje => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
        · exact (hC ⟨n, hnW, (isFunction_of_isFunc heBij.1.1).2 (zfNat r) _ _ hrx hje⟩).elim
        · exact hN j hjOld n hnW hje
  obtain ⟨N, hN⟩ := hBound k le_rfl
  refine ⟨zfNat N, zfNat_mem_omega N, fun n hnW hDom => ?_⟩
  obtain ⟨j, hj, hje⟩ := heBij.2.2 (ZFSet.pair ∅ n) hDom
  exact hN j hj n hnW hje

/-- Given an uncountable `U ⊆ ω₁^M` in `M`, a Δ-system `eMap : U → Fin(ω₁^M)` with root `Δ`,
and any ordinal `ν ∈ ω₁^M`, the subset `{ γ ∈ U | ∀ η ∈ E(γ) \ Δ, ν ∈ η }` is in `M` and
uncountable in `M`. -/
theorem exists_uncountable_above_petal {U eMap Δ ν : ZFSet.{u}}
    (hUM : U ∈ M) (heM : eMap ∈ M) (hΔM : Δ ∈ M) (hν1 : ν ∈ aleph1In M)
    (hUUnc : ¬ IsCountableIn M U)
    (heFunc : ZFSet.IsFunc U (finSubsetsIn M (aleph1In M)) eMap)
    (hDelta : ∀ γ₁ ∈ U, ∀ γ₂ ∈ U, γ₁ ≠ γ₂ → apply eMap γ₁ ∩ apply eMap γ₂ = Δ) :
    let U' := ZFSet.sep (fun γ => ∀ η ∈ apply eMap γ, η ∉ Δ → ν ∈ η) U
    U' ∈ M ∧ ¬ IsCountableIn M U' := by
  intro U'
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  have hνM : ν ∈ M := TransitiveModel.trans h1M hν1
  have hU'M : U' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ E ∈ ran (ρ 1), ZFSet.pair (ρ 0) E ∈ ρ 1 → ∀ η ∈ E, η ∉ ρ 2 → ρ 3 ∈ η) :=
      PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
        (PureDelta0.ball 0 ((PureDelta0.mem 0 4).not.imp (PureDelta0.mem 5 0))))
    have hD1 := hRaw.toDefinable1 (M := M) [eMap, Δ, ν] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · intro h η hη hηΔ
        by_cases hU : ρ 0 ∈ U
        · have hp := pair_apply_mem (isFunction_of_isFunc heFunc)
            ((dom_eq_of_isFunc heFunc).symm ▸ hU)
          exact h _ (mem_ran.mpr ⟨ρ 0, hp⟩) hp η hη hηΔ
        · -- `apply eMap (ρ 0) = ∅` when `ρ 0 ∉ U`!
          have hEmpty : apply eMap (ρ 0) = ∅ := by
            ext z; simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
            rintro ⟨E, ⟨_, hp⟩, _⟩; exact hU (ZFSet.pair_mem_prod.mp (heFunc.1 hp)).1
          exact (ZFSet.notMem_empty _ (hEmpty ▸ hη)).elim
      · intro h E _ hp η hη hηΔ
        exact h η ((apply_eq_of_mem (isFunction_of_isFunc heFunc) hp).symm ▸ hη) hηΔ) hUM
  refine ⟨hU'M, fun hU'Cnt => hUUnc ?_⟩
  let Bad := U \ U'
  have hBadM : Bad ∈ M := TransitiveModel.sdiff_mem hUM hU'M
  let Bnd := insert ν ν
  have hBndM : Bnd ∈ M := TransitiveModel.insert_mem hνM hνM
  have hBndCnt : IsCountableIn M Bnd :=
    isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 ν hν1)
  -- Map each `γ ∈ Bad` to the least `η ∈ (apply eMap γ \ Δ) ∩ Bnd`.
  let g := ZFSet.sep (fun pr => ∃ γ ∈ Bad, ∃ η ∈ Bnd, pr = ZFSet.pair γ η ∧
      η ∈ apply eMap γ ∧ η ∉ Δ ∧ ∀ η' ∈ η, η' ∈ apply eMap γ → η' ∈ Δ) (ZFSet.prod Bad Bnd)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ η ∈ ρ 2, ρ 0 = ZFSet.pair γ η ∧
          ∃ E ∈ ran (ρ 3), ZFSet.pair γ E ∈ ρ 3 ∧ η ∈ E ∧ η ∉ ρ 4 ∧
            ∀ η' ∈ η, η' ∈ E → η' ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.mem 1 0).and ((PureDelta0.mem 1 7).not.and
            (PureDelta0.ball 1 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 8)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Bad, Bnd, eMap, Δ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun hγB => exists_congr fun η =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨E, _, hp, h1, h2, h3⟩
        have hEq := apply_eq_of_mem (isFunction_of_isFunc heFunc) hp
        exact ⟨hEq ▸ h1, h2, fun η' h' hE => h3 η' h' (hEq ▸ hE)⟩
      · rintro ⟨h1, h2, h3⟩
        have hγU : γ ∈ U := (ZFSet.mem_sdiff.mp hγB).1
        have hp := pair_apply_mem (isFunction_of_isFunc heFunc)
          ((dom_eq_of_isFunc heFunc).symm ▸ hγU)
        exact ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp, h1, h2, h3⟩) (TransitiveModel.prod_mem hBadM hBndM)
  have hgInj : HasInjectionIn M Bad Bnd := by
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun γ hγB => ?_⟩, fun γ₁ _ γ₂ _ η _ h1 h2 => ?_⟩
    · obtain ⟨hγU, hγNot⟩ := ZFSet.mem_sdiff.mp hγB
      have hEx : ∃ η ∈ apply eMap γ, η ∉ Δ ∧ η ∈ Bnd := by
        by_contra hNo; push Not at hNo
        refine hγNot (ZFSet.mem_sep.mpr ⟨hγU, fun η hη hηΔ => ?_⟩)
        have hη1 : η ∈ aleph1In M := ((mem_finSubsetsIn h1M).mp
          (apply_mem_codomain heFunc hγU)).2.1 hη
        rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hν1) (h1Ord.mem hη1) with hlt | rfl | hgt
        · exact hlt
        · exact (hNo ν hη hηΔ (ZFSet.mem_insert _ _)).elim
        · exact (hNo η hη hηΔ (ZFSet.mem_insert_of_mem _ hgt)).elim
      let S : Set Ordinal.{u} := { o | ∃ η ∈ Bnd, o = η.rank ∧ η ∈ apply eMap γ ∧ η ∉ Δ }
      have hSne : S.Nonempty := let ⟨η, hηE, hηΔ, hηB⟩ := hEx; ⟨η.rank, η, hηB, rfl, hηE, hηΔ⟩
      obtain ⟨η₀, hη₀B, hη₀r, hη₀E, hη₀Δ⟩ := WellFounded.min_mem
        (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hη₀Ord : ZFSet.IsOrdinal η₀ := h1Ord.mem
        (((mem_finSubsetsIn h1M).mp (apply_mem_codomain heFunc hγU)).2.1 hη₀E)
      have hMin : ∀ η' ∈ η₀, η' ∈ apply eMap γ → η' ∈ Δ := fun η' hη' hη'E => by
        by_contra hη'Δ
        have hη'B : η' ∈ Bnd :=
          (h1Ord.mem (isLimitOrdinal_aleph1In.2.2 ν hν1)).isTransitive _ hη₀B hη'
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η', hη'B, rfl, hη'E, hη'Δ⟩ (hη₀r ▸ ZFSet.rank_lt_of_mem hη')
      refine ⟨η₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγB, hη₀B⟩, γ, hγB, η₀, hη₀B, rfl,
        hη₀E, hη₀Δ, hMin⟩, fun η₁ hη₁ => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1E, h1Δ, h1Min⟩ := ZFSet.mem_sep.mp hη₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hη₁Ord : ZFSet.IsOrdinal η₁ := h1Ord.mem
        (((mem_finSubsetsIn h1M).mp (apply_mem_codomain heFunc hγU)).2.1 h1E)
      rcases ZFSet.IsOrdinal.mem_trichotomous hη₁Ord hη₀Ord with hlt | heq | hgt
      · exact (h1Δ (hMin η₁ hlt h1E)).elim
      · exact heq
      · exact (hη₀Δ (h1Min η₀ hgt hη₀E)).elim
    · obtain ⟨_, _, h1B, _, _, hp1, h1E, h1Δ, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, h2B, _, _, hp2, h2E, _, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      by_contra hne
      have hInΔ : η ∈ Δ := hDelta γ₁ (ZFSet.mem_sdiff.mp h1B).1 γ₂ (ZFSet.mem_sdiff.mp h2B).1 hne ▸
        ZFSet.mem_inter.mpr ⟨h1E, h2E⟩
      exact h1Δ hInΔ
  have hBadCnt : IsCountableIn M Bad :=
    isCountableIn_of_hasInjectionIn hBadM hBndM hgInj hBndCnt
  have hUEq : U = U' ∪ Bad := ZFSet.ext fun x => by
    simp only [Bad, ZFSet.mem_union, ZFSet.mem_sdiff]
    exact ⟨fun h => by by_cases hx : x ∈ U' <;> tauto,
      fun h => h.elim (fun hx => (ZFSet.mem_sep.mp hx).1) And.left⟩
  exact hUEq ▸ isCountableIn_union hU'M hBadM hU'Cnt hBadCnt

/-- Any uncountable set `U ∈ M` contains an element distinct from any given `γ₁ ∈ M`. -/
theorem exists_mem_ne_of_uncountable {U γ₁ : ZFSet.{u}} (hUM : U ∈ M)
    (hUUnc : ¬ IsCountableIn M U) : ∃ γ₂ ∈ U, γ₂ ≠ γ₁ := by
  by_contra hNo; push Not at hNo
  refine hUUnc ?_
  by_cases hEx : ∃ x, x ∈ U
  · obtain ⟨x, hx⟩ := hEx
    have hxEq : x = γ₁ := hNo x hx
    have hUSing : U = {γ₁} := ZFSet.ext fun y =>
      ⟨fun hy => ZFSet.mem_singleton.mpr (hNo y hy),
       fun hy => (ZFSet.mem_singleton.mp hy).symm ▸ hxEq ▸ hx⟩
    have hγ₁M : γ₁ ∈ M := hxEq ▸ TransitiveModel.trans hUM hx
    rw [hUSing]
    exact isCountableIn_of_isFiniteIn (hUSing ▸ hUM)
      (isFiniteIn_insert hγ₁M (TransitiveModel.empty_mem M) isFiniteIn_empty)
  · have hE : U = ∅ := ZFSet.ext fun x =>
      ⟨fun hx => (hEx ⟨x, hx⟩).elim, fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    rw [hE]; exact isCountableIn_of_isFiniteIn (TransitiveModel.empty_mem M) isFiniteIn_empty

/-- Given `qMap : W → nsvProdRaw M` in `M`, build the domain map `domMap : W → Fin(nsvProdIdx M)`
in `M` with `apply domMap γ = dom (apply qMap γ)`. -/
theorem exists_dom_map {W qMap : ZFSet.{u}} (hWM : W ∈ M) (hqM : qMap ∈ M)
    (hqFunc : ZFSet.IsFunc W (nsvProdRaw M) qMap) :
    ∃ domMap ∈ M, ZFSet.IsFunc W (finSubsetsIn M (nsvProdIdx M)) domMap ∧
      ∀ γ ∈ W, apply domMap γ = dom (apply qMap γ) := by
  have hIdxM : nsvProdIdx M ∈ M := nsvProdIdx_mem
  have hFinIdxM : finSubsetsIn M (nsvProdIdx M) ∈ M := finSubsetsIn_mem hIdxM
  let domMap := ZFSet.sep (fun pr => ∃ γ ∈ W, ∃ D ∈ finSubsetsIn M (nsvProdIdx M),
      pr = ZFSet.pair γ D ∧ D = dom (apply qMap γ))
    (ZFSet.prod W (finSubsetsIn M (nsvProdIdx M)))
  have hDomMapM : domMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair γ D ∧
          ∃ q ∈ ran (ρ 3), ZFSet.pair γ q ∈ ρ 3 ∧
            (∀ i ∈ D, ∃ p ∈ q, ∃ i' v, p = ZFSet.pair i' v ∧ i' = i) ∧
            (∀ p ∈ q, ∃ i' v, p = ZFSet.pair i' v ∧ i' ∈ D)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3)))).and
           (PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [W, finSubsetsIn M (nsvProdIdx M), qMap]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun hγW => exists_congr fun D =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨q, _, hγq, h1, h2⟩
        have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
        rw [hqEq]; ext i; rw [mem_dom]; constructor
        · intro hiD
          obtain ⟨p, hp, i', v, rfl, rfl⟩ := h1 i hiD; exact ⟨v, hp⟩
        · rintro ⟨v, hv⟩
          obtain ⟨i', v', hEq, hi'D⟩ := h2 _ hv
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hi'D
      · rintro rfl
        have hp := pair_apply_mem (isFunction_of_isFunc hqFunc)
          ((dom_eq_of_isFunc hqFunc).symm ▸ hγW)
        have hqFn := ((mem_finPartialFunsIn hIdxM nsvAllConds_mem).mp
          (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγW)).1).2.2.1
        refine ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp, fun i hi => ?_, fun p hp' => ?_⟩
        · obtain ⟨v, hv⟩ := mem_dom.mp hi; exact ⟨_, hv, i, v, rfl, rfl⟩
        · obtain ⟨i, v, rfl⟩ := hqFn.1 p hp'; exact ⟨i, v, rfl, mem_dom.mpr ⟨v, hp'⟩⟩)
      (TransitiveModel.prod_mem hWM hFinIdxM)
  have hDomFin : ∀ γ ∈ W, dom (apply qMap γ) ∈ finSubsetsIn M (nsvProdIdx M) := fun γ hγW => by
    obtain ⟨hqM', hqS, _, hqFin⟩ := (mem_finPartialFunsIn hIdxM nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγW)).1
    exact (mem_finSubsetsIn hIdxM).mpr ⟨dom_mem hqM', fun i hi =>
      let ⟨v, hv⟩ := mem_dom.mp hi; (ZFSet.pair_mem_prod.mp (hqS hv)).1, hqFin⟩
  have hFunc : ZFSet.IsFunc W (finSubsetsIn M (nsvProdIdx M)) domMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγW => ⟨dom (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hDomFin γ hγW⟩, γ, hγW, _, hDomFin γ hγW, rfl, rfl⟩,
      fun D' hD' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨domMap, hDomMapM, hFunc, fun γ hγW => apply_eq_of_mem (isFunction_of_isFunc hFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hDomFin γ hγW⟩, γ, hγW, _,
      hDomFin γ hγW, rfl, rfl⟩)⟩

/-- Ordinal support of a finite set of triples `F ⊆ nsvAllTriples M` is in `M` and finite. -/
private theorem ordSupportOfFinTriples_isFiniteIn {F : ZFSet.{u}}
    (hF : F ∈ finSubsetsIn M (nsvAllTriples M)) :
    let E := ZFSet.sep (fun η => ∃ t ∈ F, ∃ ξ α k,
      t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α)) (aleph1In M)
    E ∈ M ∧ IsFiniteIn M E := by
  intro E
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨hFM, hFSub, k, e, _, heBij⟩ := (mem_finSubsetsIn nsvAllTriples_mem).mp hF
  have hInd : ∀ m : ℕ, m ≤ k →
      ∃ Em ∈ M, IsFiniteIn M Em ∧ ∀ η, η ∈ Em ↔
        η ∈ aleph1In M ∧ ∃ j : ℕ, j < m ∧ ∃ t, ZFSet.pair (zfNat j) t ∈ e ∧
          ∃ ξ α k', t = ZFSet.pair (ZFSet.pair ξ α) k' ∧ (η = ξ ∨ η = α) := by
    intro m hm; induction m with
    | zero =>
      exact ⟨∅, TransitiveModel.empty_mem M, isFiniteIn_empty, fun η =>
        ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun ⟨_, _, hj, _⟩ => by omega⟩⟩
    | succ m ih =>
      obtain ⟨Em, hEmM, hEmFin, hEmIff⟩ := ih (by omega)
      obtain ⟨t, hmt, _⟩ := heBij.1.1.2 (zfNat m) (zfNat_mem_iff.mpr (by omega))
      have htT := hFSub (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hmt)).2
      obtain ⟨u, hu, k₀, _, htEq⟩ := ZFSet.mem_prod.mp htT
      obtain ⟨ξ₀, hξ₀, α₀, hα₀, rfl⟩ := ZFSet.mem_prod.mp hu
      have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans h1M hξ₀
      have hα₀M : α₀ ∈ M := TransitiveModel.trans h1M hα₀
      refine ⟨insert ξ₀ (insert α₀ Em),
        TransitiveModel.insert_mem hξ₀M (TransitiveModel.insert_mem hα₀M hEmM),
        isFiniteIn_insert hξ₀M (TransitiveModel.insert_mem hα₀M hEmM)
          (isFiniteIn_insert hα₀M hEmM hEmFin), fun η => ?_⟩
      rw [ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, hEmIff]
      constructor
      · rintro (hEq | hEq | ⟨hη1, j, hjm, t', hjt, ξ, α, k', ht'Eq, hDisj⟩)
        · exact ⟨hEq ▸ hξ₀, m, by omega, t, hmt, ξ₀, α₀, k₀, htEq, Or.inl hEq⟩
        · exact ⟨hEq ▸ hα₀, m, by omega, t, hmt, ξ₀, α₀, k₀, htEq, Or.inr hEq⟩
        · exact ⟨hη1, j, by omega, t', hjt, ξ, α, k', ht'Eq, hDisj⟩
      · rintro ⟨hη1, j, hj, t', hjt, ξ, α, k', ht'Eq, hDisj⟩
        rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
        · exact Or.inr (Or.inr ⟨hη1, j, hlt, t', hjt, ξ, α, k', ht'Eq, hDisj⟩)
        · have ht't : t' = t :=
            (isFunction_of_isFunc heBij.1.1).2 (zfNat m) t' t (hjeq ▸ hjt) hmt
          obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp ((ht't ▸ ht'Eq).symm.trans htEq)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
          exact hDisj.elim Or.inl (Or.inr ∘ Or.inl)
  obtain ⟨Ek, hEkM, hEkFin, hEkIff⟩ := hInd k le_rfl
  have hEq : E = Ek := ZFSet.ext fun η => by
    rw [ZFSet.mem_sep, hEkIff]
    refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨t, htF, ξ, α, k', htEq, hDisj⟩
      obtain ⟨jW, hjW, hjt⟩ := heBij.2.2 t htF
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
      exact ⟨j, zfNat_mem_iff.mp hjW, t, hjt, ξ, α, k', htEq, hDisj⟩
    · rintro ⟨j, hjk, t, hjt, ξ, α, k', htEq, hDisj⟩
      exact ⟨t, (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hjt)).2, ξ, α, k', htEq, hDisj⟩
  exact ⟨hEq ▸ hEkM, hEq ▸ hEkFin⟩

/-- Ordinal support of a raw condition `q ∈ nsvProdRaw M` restricted to a finite set `R ⊆ dom q`. -/
def nsvOrdSupport (M : Set ZFSet.{u}) [TransitiveModel M] (R q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun η => ∃ i ∈ R, ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t ∈ F₀ ∪ F₁, ∃ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α))
    (aleph1In M)

/-- Build the ordinal-support map `eMap : W₁ → Fin(ω₁^M)` in `M`. -/
theorem exists_ordSupport_map {W₁ R qMap : ZFSet.{u}}
    (hW₁M : W₁ ∈ M) (hRM : R ∈ M) (hqM : qMap ∈ M) (hRFin : IsFiniteIn M R)
    (hqFunc : ZFSet.IsFunc W₁ (nsvProdRaw M) qMap) :
    ∃ eMap ∈ M, ZFSet.IsFunc W₁ (finSubsetsIn M (aleph1In M)) eMap ∧
      ∀ γ ∈ W₁, apply eMap γ = nsvOrdSupport M R (apply qMap γ) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFin1M : finSubsetsIn M (aleph1In M) ∈ M := finSubsetsIn_mem h1M
  -- Prove `nsvOrdSupport M R q ∈ finSubsetsIn M (aleph1In M)` for every `q ∈ nsvProdRaw M`.
  have hSupFin : ∀ q ∈ nsvProdRaw M, nsvOrdSupport M R q ∈ finSubsetsIn M (aleph1In M) := by
    intro q hq
    have hqS := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.1
    have hqFn := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.2.1
    obtain ⟨m, e, _, heBij⟩ := hRFin
    have hInd : ∀ r : ℕ, r ≤ m →
        ∃ Er ∈ M, IsFiniteIn M Er ∧ ∀ η, η ∈ Er ↔
          η ∈ aleph1In M ∧ ∃ j : ℕ, j < r ∧ ∃ i, ZFSet.pair (zfNat j) i ∈ e ∧
            ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
              ∃ t ∈ F₀ ∪ F₁, ∃ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α) := by
      intro r hr; induction r with
      | zero =>
        exact ⟨∅, TransitiveModel.empty_mem M, isFiniteIn_empty, fun η =>
          ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun ⟨_, _, hj, _⟩ => by omega⟩⟩
      | succ r ih =>
        obtain ⟨Er, hErM, hErFin, hErIff⟩ := ih (by omega)
        obtain ⟨ir, hri, _⟩ := heBij.1.1.2 (zfNat r) (zfNat_mem_iff.mpr (by omega))
        by_cases hDom : ir ∈ dom q
        · obtain ⟨v, hqv⟩ := mem_dom.mp hDom
          obtain ⟨F₀, hF₀, F₁, hF₁, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hqv)).2
          have hU0 := (mem_finSubsetsIn nsvAllTriples_mem).mp hF₀
          have hU1 := (mem_finSubsetsIn nsvAllTriples_mem).mp hF₁
          have hF01 : F₀ ∪ F₁ ∈ finSubsetsIn M (nsvAllTriples M) :=
            (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU0.1 hU1.1,
              fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU0.2.1 hx) (fun hx => hU1.2.1 hx),
              isFiniteIn_union hU0.1 hU1.1 hU0.2.2 hU1.2.2⟩
          obtain ⟨EcM, EcFin⟩ := ordSupportOfFinTriples_isFiniteIn hF01
          let Ec := ZFSet.sep (fun η => ∃ t ∈ F₀ ∪ F₁, ∃ ξ α k,
            t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α)) (aleph1In M)
          refine ⟨Er ∪ Ec, TransitiveModel.union_mem hErM EcM,
            isFiniteIn_union hErM EcM hErFin EcFin, fun η => ?_⟩
          rw [ZFSet.mem_union, hErIff, ZFSet.mem_sep]
          constructor
          · rintro (⟨hη1, j, hjr, i, hji, G₀, G₁, hqi, hRest⟩ | ⟨hη1, hRest⟩)
            · exact ⟨hη1, j, by omega, i, hji, G₀, G₁, hqi, hRest⟩
            · exact ⟨hη1, r, by omega, ir, hri, F₀, F₁, hqv, hRest⟩
          · rintro ⟨hη1, j, hj, i, hji, G₀, G₁, hqi, hRest⟩
            rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
            · exact Or.inl ⟨hη1, j, hlt, i, hji, G₀, G₁, hqi, hRest⟩
            · have hiEq : i = ir :=
                (isFunction_of_isFunc heBij.1.1).2 (zfNat r) i ir (hjeq ▸ hji) hri
              subst hiEq
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqFn.2 i _ _ hqi hqv)
              exact Or.inr ⟨hη1, hRest⟩
        · refine ⟨Er, hErM, hErFin, fun η => ?_⟩
          rw [hErIff]
          constructor
          · rintro ⟨hη1, j, hjr, rest⟩; exact ⟨hη1, j, by omega, rest⟩
          · rintro ⟨hη1, j, hj, i, hji, G₀, G₁, hqi, hRest⟩
            rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
            · exact ⟨hη1, j, hlt, i, hji, G₀, G₁, hqi, hRest⟩
            · have hiEq : i = ir :=
                (isFunction_of_isFunc heBij.1.1).2 (zfNat r) i ir (hjeq ▸ hji) hri
              exact (hDom (hiEq ▸ mem_dom.mpr ⟨_, hqi⟩)).elim
    obtain ⟨Em, hEmM, hEmFin, hEmIff⟩ := hInd m le_rfl
    have hEq : nsvOrdSupport M R q = Em := ZFSet.ext fun η => by
      rw [nsvOrdSupport, ZFSet.mem_sep, hEmIff]
      refine and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨i, hiR, rest⟩
        obtain ⟨jW, hjW, hji⟩ := heBij.2.2 i hiR
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hjW)
        exact ⟨j, zfNat_mem_iff.mp hjW, i, hji, rest⟩
      · rintro ⟨j, hjm, i, hji, rest⟩
        exact ⟨i, (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hji)).2, rest⟩
    exact (mem_finSubsetsIn h1M).mpr ⟨hEq ▸ hEmM, ZFSet.sep_subset, hEq ▸ hEmFin⟩
  -- Define `eMap ∈ M` via `PureDelta0`.
  let eMap := ZFSet.sep (fun pr => ∃ γ ∈ W₁, ∃ E ∈ finSubsetsIn M (aleph1In M),
      pr = ZFSet.pair γ E ∧ E = nsvOrdSupport M R (apply qMap γ))
    (ZFSet.prod W₁ (finSubsetsIn M (aleph1In M)))
  -- `η ∈ nsvOrdSupport M R q` in env `0=η, 1=q, 2=R`:
  -- `∃ p ∈ q, ∃ i v, p=(i,v), i ∈ R ∧ ∃ F₀ F₁, v=(F₀,F₁), (∃ t ∈ F₀, ...) ∨ (∃ t ∈ F₁, ...)`
  -- Helper: `ρ ηI` is `ξ` or `α` of triple `ρ tI`.
  have hOrdHit (ηI tI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u k, ρ tI = ZFSet.pair u k ∧ ∃ ξ α, u = ZFSet.pair ξ α ∧ (ρ ηI = ξ ∨ ρ ηI = α)) :=
    PureDelta0.bex_pair tI (PureDelta0.bex_pair 1
      ((PureDelta0.eq (ηI + 4) 1).or (PureDelta0.eq (ηI + 4) 0)))
  -- Env for `hSupRaw`: `0=η, 1=q, 2=R, 3=ω₁`:
  -- After `p, i, v, F₀, F₁` (5 binders): `0=F₁, 1=F₀, 2=v, 3=i, 4=p, 5=η, 6=q, 7=R, 8=ω₁`.
  -- After `t` (6 binders): `0=t, 1=F₁, 2=F₀, ..., 6=η`.
  have hSupRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and
      (PureDelta0.bex_pair 0
        ((PureDelta0.bex 1 (hOrdHit 6 0)).or (PureDelta0.bex 0 (hOrdHit 6 0))))))
  -- Outer env for `eMap`: `0=pr, 1=W₁, 2=Fin(ω₁), 3=qMap, 4=R, 5=ω₁`.
  -- Inside `∃ γ ∈ ρ 1, ∃ E ∈ ρ 2, pr=(γ,E) ∧ ∃ q ∈ ran qMap, (γ,q) ∈ qMap ∧ ∀ η ...`:
  -- Under `η`: `0=η, 1=q, 2=E, 3=γ, 4=pr, 5=W₁, 6=Fin(ω₁), 7=qMap, 8=R, 9=ω₁`.
  let idxS : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 8 | _ => 9
  have hMapRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 9).and (hSupRaw.reindex idxS))).and
         (PureDelta0.ball 8 ((hSupRaw.reindex idxS).imp (PureDelta0.mem 0 2))))))))
  have hD1 := hMapRaw.toDefinable1 (M := M)
    [W₁, finSubsetsIn M (aleph1In M), qMap, R, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hMapM : eMap ∈ M := TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      Function.comp_apply, idxS]
    refine exists_congr fun γ => and_congr_right fun hγW => exists_congr fun E =>
      and_congr_right fun _ => and_congr_right fun _ => ?_
    have hSupIff : ∀ η ∈ aleph1In M,
        (∃ p ∈ apply qMap γ, ∃ i v, p = ZFSet.pair i v ∧ i ∈ R ∧ ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧
          ((∃ t ∈ F₀, ∃ u k, t = ZFSet.pair u k ∧ ∃ ξ α, u = ZFSet.pair ξ α ∧ (η = ξ ∨ η = α)) ∨
           (∃ t ∈ F₁, ∃ u k, t = ZFSet.pair u k ∧ ∃ ξ α, u = ZFSet.pair ξ α ∧ (η = ξ ∨ η = α)))) ↔
        η ∈ nsvOrdSupport M R (apply qMap γ) := fun η hη1 => by
      simp only [nsvOrdSupport, ZFSet.mem_sep, hη1, true_and]
      constructor
      · rintro ⟨p, hp, i, v, rfl, hiR, F₀, F₁, rfl, hD⟩
        exact ⟨i, hiR, F₀, F₁, hp, hD.elim
          (fun ⟨t, ht, _, k, htEq, ξ, α, hu, hDisj⟩ =>
            ⟨t, ZFSet.mem_union.mpr (Or.inl ht), ξ, α, k, hu ▸ htEq, hDisj⟩)
          (fun ⟨t, ht, _, k, htEq, ξ, α, hu, hDisj⟩ =>
            ⟨t, ZFSet.mem_union.mpr (Or.inr ht), ξ, α, k, hu ▸ htEq, hDisj⟩)⟩
      · rintro ⟨i, hiR, F₀, F₁, hp, t, htU, ξ, α, k, htEq, hDisj⟩
        exact ⟨_, hp, i, _, rfl, hiR, F₀, F₁, rfl, (ZFSet.mem_union.mp htU).elim
          (fun ht => Or.inl ⟨t, ht, ZFSet.pair ξ α, k, htEq, ξ, α, rfl, hDisj⟩)
          (fun ht => Or.inr ⟨t, ht, ZFSet.pair ξ α, k, htEq, ξ, α, rfl, hDisj⟩)⟩
    constructor
    · rintro ⟨q, _, hγq, h1, h2⟩
      have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
      subst hqEq; ext η; constructor
      · intro hηE; exact (hSupIff η (h1 η hηE).1).mp (h1 η hηE).2
      · intro hηS
        have hη1 := (ZFSet.mem_sep.mp hηS).1
        exact h2 η hη1 ((hSupIff η hη1).mpr hηS)
    · rintro rfl
      have hp := pair_apply_mem (isFunction_of_isFunc hqFunc) ((dom_eq_of_isFunc hqFunc).symm ▸ hγW)
      refine ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp,
        fun η hη => ⟨(ZFSet.mem_sep.mp hη).1, (hSupIff η (ZFSet.mem_sep.mp hη).1).mpr hη⟩,
        fun η hη1 h => (hSupIff η hη1).mp h⟩) (TransitiveModel.prod_mem hW₁M hFin1M)
  have hFunc : ZFSet.IsFunc W₁ (finSubsetsIn M (aleph1In M)) eMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγW => ⟨nsvOrdSupport M R (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hSupFin _ (apply_mem_codomain hqFunc hγW)⟩, γ, hγW, _,
        hSupFin _ (apply_mem_codomain hqFunc hγW), rfl, rfl⟩, fun E' hE' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hE'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨eMap, hMapM, hFunc, fun γ hγW => apply_eq_of_mem (isFunction_of_isFunc hFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hSupFin _ (apply_mem_codomain hqFunc hγW)⟩,
      γ, hγW, _, hSupFin _ (apply_mem_codomain hqFunc hγW), rfl, rfl⟩)⟩

/-- On an uncountable subset `U' ⊆ U` the part in `(Δ × Δ) × ω` of the set of triples `F_side(γ, i)`
at a single coordinate `i` does not depend on `γ`. -/
private theorem stabilize_single_low {U qMap i Δ : ZFSet.{u}}
    (hUM : U ∈ M) (hqM : qMap ∈ M) (hiM : i ∈ M) (hΔM : Δ ∈ M)
    (hUUnc : ¬ IsCountableIn M U) (hΔFin : IsFiniteIn M Δ)
    (hqFunc : ZFSet.IsFunc U (nsvProdRaw M) qMap)
    (hiDom : ∀ γ ∈ U, i ∈ dom (apply qMap γ)) (side : Bool) :
    ∃ U' ∈ M, U' ⊆ U ∧ ¬ IsCountableIn M U' ∧
      ∃ L ∈ M, ∀ γ ∈ U', ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ →
        (if side then F₁ else F₀) ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega = L := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let LowBox := ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega
  have hBoxM : LowBox ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hΔM hΔM) hW
  let Cod := finSubsetsIn M LowBox
  have hCodM : Cod ∈ M := finSubsetsIn_mem hBoxM
  have hBoxCnt : IsCountableIn M LowBox :=
    isCountableIn_prod (TransitiveModel.prod_mem hΔM hΔM) hW
      (isCountableIn_prod hΔM hΔM (isCountableIn_of_isFiniteIn hΔM hΔFin)
        (isCountableIn_of_isFiniteIn hΔM hΔFin)) isCountableIn_omega
  have hCodCnt : IsCountableIn M Cod := isCountableIn_finSubsetsIn hBoxM hBoxCnt
  let lowOf (q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun t => ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      t ∈ (if side then F₁ else F₀)) LowBox
  have hLowVal : ∀ γ ∈ U, ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ →
      lowOf (apply qMap γ) = (if side then F₁ else F₀) ∩ LowBox := fun γ hγU F₀ F₁ hp => by
    have hqFn := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγU)).1).2.2.1
    ext t; simp only [lowOf, ZFSet.mem_sep, ZFSet.mem_inter]
    constructor
    · rintro ⟨htB, G₀, G₁, hp', htG⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqFn.2 i _ _ hp' hp)
      exact ⟨htG, htB⟩
    · rintro ⟨htF, htB⟩; exact ⟨htB, F₀, F₁, hp, htF⟩
  have hLowCod : ∀ γ ∈ U, lowOf (apply qMap γ) ∈ Cod := fun γ hγU => by
    obtain ⟨v, hp⟩ := mem_dom.mp (hiDom γ hγU)
    have hqS := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγU)).1).2.1
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hp)).2
    have hSideM : (if side then F₁ else F₀) ∈ M := by
      cases side
      · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₀).1
      · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₁).1
    have hSideFin : IsFiniteIn M (if side then F₁ else F₀) := by
      cases side
      · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₀).2.2
      · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₁).2.2
    rw [hLowVal γ hγU F₀ F₁ hp]
    exact (mem_finSubsetsIn hBoxM).mpr ⟨TransitiveModel.inter_mem hSideM hBoxM,
      fun _ h => (ZFSet.mem_inter.mp h).2, isFiniteIn_of_subset
        (TransitiveModel.inter_mem hSideM hBoxM) hSideM (fun _ h => (ZFSet.mem_inter.mp h).1)
        hSideFin⟩
  let f := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ L ∈ Cod, pr = ZFSet.pair γ L ∧ L = lowOf (apply qMap γ))
    (ZFSet.prod U Cod)
  have hfM : f ∈ M := by
    -- `t ∈ lowOf q`: `∃ p ∈ q, ∃ i' v, p=(i',v) ∧ i'=i ∧ ∃ F₀ F₁, v=(F₀,F₁) ∧ t ∈ F_side`.
    -- Env for `hHit`: `0=t, 1=q, 2=i`. After `p, i', v, F₀, F₁`: `0=F₁, 1=F₀, ..., 5=t, 6=q, 7=i`.
    let sideIdx : ℕ := if side then 0 else 1
    have hHit : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 5).and
        (PureDelta0.bex_pair 0 (PureDelta0.mem 5 sideIdx))))
    -- Outer env: `0=pr, 1=U, 2=Cod, 3=qMap, 4=i, 5=LowBox`.
    -- Under `γ, L, q, t`: `0=t, 1=q, 2=L, 3=γ, 4=pr, 5=U, 6=Cod, 7=qMap, 8=i, 9=LowBox`.
    let idxH : ℕ → ℕ | 0 => 0 | 1 => 1 | _ => 8
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 9).and (hHit.reindex idxH))).and
           (PureDelta0.ball 8 ((hHit.reindex idxH).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, Cod, qMap, i, LowBox] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxH]
      refine exists_congr fun γ => and_congr_right fun hγU => exists_congr fun L =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hHitIff : ∀ t ∈ LowBox,
          (∃ p ∈ apply qMap γ, ∃ i' v, p = ZFSet.pair i' v ∧ i' = i ∧
            ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧ t ∈ (if side then F₁ else F₀)) ↔
          t ∈ lowOf (apply qMap γ) := fun t htB => by
        simp only [lowOf, ZFSet.mem_sep, htB, true_and]
        exact ⟨fun ⟨p, hp, _, _, hpEq, hiEq, F₀, F₁, hvEq, ht⟩ =>
            ⟨F₀, F₁, (hiEq ▸ hvEq ▸ hpEq) ▸ hp, ht⟩,
          fun ⟨F₀, F₁, hp, ht⟩ => ⟨_, hp, i, _, rfl, rfl, F₀, F₁, rfl, ht⟩⟩
      have hSideEq : ∀ F₀ F₁ (ρ' : ℕ → ZFSet.{u}),
          (envCons F₁ (envCons F₀ ρ')) sideIdx = (if side then F₁ else F₀) := fun _ _ _ => by
        cases side <;> rfl
      simp only [hSideEq]
      constructor
      · rintro ⟨q, _, hγq, h1, h2⟩
        have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
        subst hqEq; ext t; constructor
        · intro htL; exact (hHitIff t (h1 t htL).1).mp (h1 t htL).2
        · intro htO
          have htB := (ZFSet.mem_sep.mp htO).1
          exact h2 t htB ((hHitIff t htB).mpr htO)
      · rintro rfl
        have hp := pair_apply_mem (isFunction_of_isFunc hqFunc)
          ((dom_eq_of_isFunc hqFunc).symm ▸ hγU)
        exact ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp,
          fun t ht => ⟨(ZFSet.mem_sep.mp ht).1, (hHitIff t (ZFSet.mem_sep.mp ht).1).mpr ht⟩,
          fun t htB h => (hHitIff t htB).mp h⟩) (TransitiveModel.prod_mem hUM hCodM)
  have hfFunc : ZFSet.IsFunc U Cod f := by
    refine ⟨ZFSet.sep_subset, fun γ hγU => ⟨lowOf (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγU, hLowCod γ hγU⟩, γ, hγU, _, hLowCod γ hγU, rfl, rfl⟩,
      fun L' hL' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hL'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  obtain ⟨L, hLCod, hFibUnc⟩ :=
    pigeonhole_uncountable_to_countable hUM hCodM hfM hUUnc hCodCnt hfFunc
  have hLM : L ∈ M := TransitiveModel.trans hCodM hLCod
  let U' := ZFSet.sep (fun γ => ZFSet.pair γ L ∈ f) U
  have hU'M : U' ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [L, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hUM
  refine ⟨U', hU'M, ZFSet.sep_subset, hFibUnc, L, hLM, fun γ hγU' F₀ F₁ hp => ?_⟩
  obtain ⟨hγU, hγLf⟩ := ZFSet.mem_sep.mp hγU'
  obtain ⟨_, _, _, _, _, hEq, hLEq⟩ := ZFSet.mem_sep.mp hγLf
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact (hLowVal γ hγU F₀ F₁ hp).symm.trans hLEq.symm

/-- On an uncountable subset `U' ⊆ U` the trace `{ n ∈ mStar | ∃ t ∈ F_side(γ, i), hit B t n }` at a
single coordinate `i` does not depend on `γ`. -/
private theorem stabilize_single_trace {U qMap B i mStar : ZFSet.{u}}
    (hUM : U ∈ M) (hqM : qMap ∈ M) (hBM : B ∈ M) (hiM : i ∈ M) (hmW : mStar ∈ ZFSet.omega)
    (hUUnc : ¬ IsCountableIn M U) (hqFunc : ZFSet.IsFunc U (nsvProdRaw M) qMap)
    (side : Bool) :
    ∃ U' ∈ M, U' ⊆ U ∧ ¬ IsCountableIn M U' ∧
      ∃ T ∈ M, ∀ γ ∈ U', ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ →
        ZFSet.sep (fun n => ∃ t ∈ (if side then F₁ else F₀), NSVBasicHit B t n) mStar = T := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hmM : mStar ∈ M := TransitiveModel.trans hW hmW
  have hmFin : IsFiniteIn M mStar := by
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hmW
    exact isFiniteIn_zfNat d
  let Cod := finSubsetsIn M mStar
  have hCodM : Cod ∈ M := finSubsetsIn_mem hmM
  have hCodCnt : IsCountableIn M Cod :=
    isCountableIn_finSubsetsIn hmM (isCountableIn_of_isFiniteIn hmM hmFin)
  let trOf (q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun n => ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t ∈ (if side then F₁ else F₀), NSVBasicHit B t n) mStar
  -- `n ∈ trOf q` in env `0=n, 1=q, 2=i, 3=ω₁, 4=ω, 5=B`:
  -- After `p, i', v, F₀, F₁, t`: `0=t, 1=F₁, 2=F₀, ..., 6=n, 7=q, 8=i, 9=ω₁, 10=ω, 11=B`.
  let sideIdx : ℕ := if side then 0 else 1
  let idxH : ℕ → ℕ | 0 => 0 | 1 => 6 | 2 => 9 | 3 => 10 | _ => 11
  have hTrRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 5).and
      (PureDelta0.bex_pair 0 (PureDelta0.bex sideIdx (pureDelta0_nsvBasicHit.reindex idxH)))))
  have hSideEq : ∀ F₀ F₁ (ρ' : ℕ → ZFSet.{u}),
      (envCons F₁ (envCons F₀ ρ')) sideIdx = (if side then F₁ else F₀) := fun _ _ _ => by
    cases side <;> rfl
  have hTrIff : ∀ q ∈ nsvProdRaw M, ∀ n ∈ mStar,
      (∃ p ∈ q, ∃ i' v, p = ZFSet.pair i' v ∧ i' = i ∧ ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧
        ∃ t ∈ (if side then F₁ else F₀), NSVBasicHitRaw (aleph1In M) ZFSet.omega B t n) ↔
      n ∈ trOf q := fun q hq n hnm => by
    have hqS := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.1
    simp only [trOf, ZFSet.mem_sep, hnm, true_and]
    constructor
    · rintro ⟨p, hp, _, _, rfl, rfl, F₀, F₁, rfl, t, htF, hHit⟩
      obtain ⟨hF0, hF1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hp)).2
      have htT : t ∈ nsvAllTriples M := by
        cases side
        · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF0).2.1 htF
        · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF1).2.1 htF
      exact ⟨F₀, F₁, hp, t, htF, (nsvBasicHit_iff_raw htT).mp hHit⟩
    · rintro ⟨F₀, F₁, hp, t, htF, hHit⟩
      obtain ⟨hF0, hF1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hp)).2
      have htT : t ∈ nsvAllTriples M := by
        cases side
        · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF0).2.1 htF
        · exact ((mem_finSubsetsIn nsvAllTriples_mem).mp hF1).2.1 htF
      exact ⟨_, hp, i, _, rfl, rfl, F₀, F₁, rfl, t, htF, (nsvBasicHit_iff_raw htT).mpr hHit⟩
  have hTrCod : ∀ γ ∈ U, trOf (apply qMap γ) ∈ Cod := fun γ hγU => by
    have hqR := apply_mem_codomain hqFunc hγU
    have hqM' := TransitiveModel.trans nsvProdRaw_mem hqR
    have hD1 := ((PureDelta0.mem 0 6).and hTrRaw).toDefinable1 (M := M)
      [apply qMap γ, i, aleph1In M, ZFSet.omega, B, mStar] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    have hSep : ZFSet.sep (fun n => n ∈ trOf (apply qMap γ)) mStar = trOf (apply qMap γ) := by
      ext n; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
        fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
    have hTrM : trOf (apply qMap γ) ∈ M := by
      rw [← hSep]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          Function.comp_apply, idxH]
        have hS : ∀ F₀ F₁ v i' p,
            (envCons F₁ (envCons F₀ (envCons v (envCons i' (envCons p
              (envCons (ρ 0) (envOfList [apply qMap γ, i, aleph1In M, ZFSet.omega, B, mStar])))))))
              sideIdx = (if side then F₁ else F₀) := fun F₀ F₁ _ _ _ => by cases side <;> rfl
        simp only [hS]
        by_cases hnm : ρ 0 ∈ mStar
        · exact (and_iff_right hnm).trans (hTrIff _ hqR (ρ 0) hnm)
        · exact ⟨fun h => (hnm h.1).elim, fun h => (hnm (ZFSet.mem_sep.mp h).1).elim⟩) hmM
    exact (mem_finSubsetsIn hmM).mpr ⟨hTrM, ZFSet.sep_subset,
      isFiniteIn_of_subset hTrM hmM ZFSet.sep_subset hmFin⟩
  let f := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ T ∈ Cod, pr = ZFSet.pair γ T ∧ T = trOf (apply qMap γ))
    (ZFSet.prod U Cod)
  have hfM : f ∈ M := by
    -- Outer env: `0=pr, 1=U, 2=Cod, 3=qMap, 4=i, 5=ω₁, 6=ω, 7=B, 8=mStar`.
    -- Under `γ, T, q, n`: `0=n, 1=q, 2=T, ..., 8=i, 9=ω₁, 10=ω, 11=B, 12=mStar`.
    let idxT : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 8 | 3 => 9 | 4 => 10 | _ => 11
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 12).and (hTrRaw.reindex idxT))).and
           (PureDelta0.ball 11 ((hTrRaw.reindex idxT).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, Cod, qMap, i, aleph1In M, ZFSet.omega, B, mStar]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxT, idxH, hSideEq]
      refine exists_congr fun γ => and_congr_right fun hγU => exists_congr fun T =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨q, _, hγq, h1, h2⟩
        have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
        subst hqEq; ext n; constructor
        · intro hnT; exact (hTrIff _ (apply_mem_codomain hqFunc hγU) n (h1 n hnT).1).mp (h1 n hnT).2
        · intro hnO
          have hnm := (ZFSet.mem_sep.mp hnO).1
          exact h2 n hnm ((hTrIff _ (apply_mem_codomain hqFunc hγU) n hnm).mpr hnO)
      · rintro rfl
        have hp := pair_apply_mem (isFunction_of_isFunc hqFunc)
          ((dom_eq_of_isFunc hqFunc).symm ▸ hγU)
        have hqR := apply_mem_codomain hqFunc hγU
        exact ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp,
          fun n hn => ⟨(ZFSet.mem_sep.mp hn).1, (hTrIff _ hqR n (ZFSet.mem_sep.mp hn).1).mpr hn⟩,
          fun n hnm h => (hTrIff _ hqR n hnm).mp h⟩) (TransitiveModel.prod_mem hUM hCodM)
  have hfFunc : ZFSet.IsFunc U Cod f := by
    refine ⟨ZFSet.sep_subset, fun γ hγU => ⟨trOf (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγU, hTrCod γ hγU⟩, γ, hγU, _, hTrCod γ hγU, rfl, rfl⟩,
      fun T' hT' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  obtain ⟨T, hTCod, hFibUnc⟩ :=
    pigeonhole_uncountable_to_countable hUM hCodM hfM hUUnc hCodCnt hfFunc
  have hTM : T ∈ M := TransitiveModel.trans hCodM hTCod
  let U' := ZFSet.sep (fun γ => ZFSet.pair γ T ∈ f) U
  have hU'M : U' ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [T, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hUM
  refine ⟨U', hU'M, ZFSet.sep_subset, hFibUnc, T, hTM, fun γ hγU' F₀ F₁ hp => ?_⟩
  obtain ⟨hγU, hγTf⟩ := ZFSet.mem_sep.mp hγU'
  obtain ⟨_, _, _, _, _, hEq, hTEq⟩ := ZFSet.mem_sep.mp hγTf
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hqFn := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
    (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγU)).1).2.2.1
  rw [hTEq]; ext n; simp only [trOf, ZFSet.mem_sep]
  refine and_congr_right fun _ => ⟨fun ⟨t, ht, hHit⟩ => ⟨F₀, F₁, hp, t, ht, hHit⟩, ?_⟩
  rintro ⟨G₀, G₁, hp', t, ht, hHit⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqFn.2 i _ _ hp' hp)
  exact ⟨t, ht, hHit⟩

/-- Let `R` be a finite set contained in the domain of `qMap γ` for all `γ ∈ W₃`, where `W₃` is
uncountable, and let `Δ` be finite. Then there is an uncountable `W₄ ⊆ W₃` such that for `γ ∈ W₄`
the two sets of triples of `qMap γ` at each `i ∈ R` have the same part in `(Δ × Δ) × ω` and the same
trace on `mStar`. -/
theorem stabilize_on_root {W₃ R qMap B Δ mStar : ZFSet.{u}}
    (hW₃M : W₃ ∈ M) (hRM : R ∈ M) (hqM : qMap ∈ M) (hBM : B ∈ M) (hΔM : Δ ∈ M)
    (hmW : mStar ∈ ZFSet.omega) (hW₃Unc : ¬ IsCountableIn M W₃)
    (hRFin : IsFiniteIn M R) (hΔFin : IsFiniteIn M Δ)
    (hqFunc : ZFSet.IsFunc W₃ (nsvProdRaw M) qMap)
    (hRDom : ∀ γ ∈ W₃, R ⊆ dom (apply qMap γ)) :
    ∃ W₄ ∈ M, W₄ ⊆ W₃ ∧ ¬ IsCountableIn M W₄ ∧
      ∀ γ₁ ∈ W₄, ∀ γ₂ ∈ W₄, ∀ i ∈ R,
        ∀ F₀ F₁ G₀ G₁,
          ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ₁ →
          ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ apply qMap γ₂ →
            F₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
              G₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
            F₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
              G₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
            ZFSet.sep (fun n => ∃ t ∈ F₀, NSVBasicHit B t n) mStar =
              ZFSet.sep (fun n => ∃ t ∈ G₀, NSVBasicHit B t n) mStar ∧
            ZFSet.sep (fun n => ∃ t ∈ F₁, NSVBasicHit B t n) mStar =
              ZFSet.sep (fun n => ∃ t ∈ G₁, NSVBasicHit B t n) mStar := by
  obtain ⟨k, e, _, heBij⟩ := hRFin
  have hRestrict : ∀ U ∈ M, U ⊆ W₃ →
      ∃ qU ∈ M, ZFSet.IsFunc U (nsvProdRaw M) qU ∧ ∀ γ ∈ U, apply qU γ = apply qMap γ :=
    fun U hUM hUSub => by
      let qU := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ q ∈ nsvProdRaw M, pr = ZFSet.pair γ q) qMap
      have hqUM : qU ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ γ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair γ q) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
        have hD1 := hRaw.toDefinable1 (M := M) [U, nsvProdRaw M] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact hUM
          · exact nsvProdRaw_mem)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hqM
      have hqUFunc : ZFSet.IsFunc U (nsvProdRaw M) qU := by
        refine ⟨fun p hp => by
          obtain ⟨_, γ, hγ, q, hq, rfl⟩ := ZFSet.mem_sep.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨hγ, hq⟩, fun γ hγU => ?_⟩
        obtain ⟨q, hγq, hUniq⟩ := hqFunc.2 γ (hUSub hγU)
        have hqR := (ZFSet.pair_mem_prod.mp (hqFunc.1 hγq)).2
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hγq, γ, hγU, q, hqR, rfl⟩,
          fun q' hq' => hUniq q' (ZFSet.mem_sep.mp hq').1⟩
      refine ⟨qU, hqUM, hqUFunc, fun γ hγU => ?_⟩
      have hp := pair_apply_mem (isFunction_of_isFunc hqUFunc)
        ((dom_eq_of_isFunc hqUFunc).symm ▸ hγU)
      exact (apply_eq_of_mem (isFunction_of_isFunc hqFunc) (ZFSet.mem_sep.mp hp).1).symm
  have hInd : ∀ r : ℕ, r ≤ k →
      ∃ Ur ∈ M, Ur ⊆ W₃ ∧ ¬ IsCountableIn M Ur ∧
        ∀ j : ℕ, j < r → ∀ i, ZFSet.pair (zfNat j) i ∈ e →
          ∀ γ₁ ∈ Ur, ∀ γ₂ ∈ Ur, ∀ F₀ F₁ G₀ G₁,
            ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ₁ →
            ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ apply qMap γ₂ →
              F₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
                G₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
              F₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
                G₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
              ZFSet.sep (fun n => ∃ t ∈ F₀, NSVBasicHit B t n) mStar =
                ZFSet.sep (fun n => ∃ t ∈ G₀, NSVBasicHit B t n) mStar ∧
              ZFSet.sep (fun n => ∃ t ∈ F₁, NSVBasicHit B t n) mStar =
                ZFSet.sep (fun n => ∃ t ∈ G₁, NSVBasicHit B t n) mStar := by
    intro r hr; induction r with
    | zero => exact ⟨W₃, hW₃M, fun _ h => h, hW₃Unc, fun _ hj => by omega⟩
    | succ r ih =>
      obtain ⟨Ur, hUrM, hUrSub, hUrUnc, hUrStab⟩ := ih (by omega)
      obtain ⟨ir, hri, _⟩ := heBij.1.1.2 (zfNat r) (zfNat_mem_iff.mpr (by omega))
      have hirR : ir ∈ R := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hri)).2
      have hirM : ir ∈ M := TransitiveModel.trans hRM hirR
      obtain ⟨q0, hq0M, hq0F, hq0Eq⟩ := hRestrict Ur hUrM hUrSub
      obtain ⟨U1, hU1M, hU1S, hU1Unc, L0, _, hL0⟩ := stabilize_single_low hUrM hq0M hirM hΔM
        hUrUnc hΔFin hq0F (fun γ hγ => hq0Eq γ hγ ▸ hRDom γ (hUrSub hγ) hirR) false
      obtain ⟨q1, hq1M, hq1F, hq1Eq⟩ := hRestrict U1 hU1M (fun _ h => hUrSub (hU1S h))
      obtain ⟨U2, hU2M, hU2S, hU2Unc, L1, _, hL1⟩ := stabilize_single_low hU1M hq1M hirM hΔM
        hU1Unc hΔFin hq1F (fun γ hγ => hq1Eq γ hγ ▸ hRDom γ (hUrSub (hU1S hγ)) hirR) true
      obtain ⟨q2, hq2M, hq2F, hq2Eq⟩ := hRestrict U2 hU2M (fun _ h => hUrSub (hU1S (hU2S h)))
      obtain ⟨U3, hU3M, hU3S, hU3Unc, T0, _, hT0⟩ := stabilize_single_trace hU2M hq2M hBM hirM hmW
        hU2Unc hq2F false
      obtain ⟨q3, hq3M, hq3F, hq3Eq⟩ := hRestrict U3 hU3M
        (fun _ h => hUrSub (hU1S (hU2S (hU3S h))))
      obtain ⟨U4, hU4M, hU4S, hU4Unc, T1, _, hT1⟩ := stabilize_single_trace hU3M hq3M hBM hirM hmW
        hU3Unc hq3F true
      refine ⟨U4, hU4M, fun _ h => hUrSub (hU1S (hU2S (hU3S (hU4S h)))), hU4Unc,
        fun j hj i hji γ₁ hγ₁ γ₂ hγ₂ F₀ F₁ G₀ G₁ hp1 hp2 => ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
      · exact hUrStab j hlt i hji γ₁ (hU1S (hU2S (hU3S (hU4S hγ₁))))
          γ₂ (hU1S (hU2S (hU3S (hU4S hγ₂)))) F₀ F₁ G₀ G₁ hp1 hp2
      · have hiEq : i = ir :=
          (isFunction_of_isFunc heBij.1.1).2 (zfNat r) i ir (hjeq ▸ hji) hri
        subst hiEq
        have h13 := hU4S hγ₁; have h12 := hU3S h13; have h11 := hU2S h12; have h10 := hU1S h11
        have h23 := hU4S hγ₂; have h22 := hU3S h23; have h21 := hU2S h22; have h20 := hU1S h21
        have eL0 := (hL0 γ₁ h11 F₀ F₁ (hq0Eq γ₁ h10 ▸ hp1)).trans
          (hL0 γ₂ h21 G₀ G₁ (hq0Eq γ₂ h20 ▸ hp2)).symm
        have eL1 := (hL1 γ₁ h12 F₀ F₁ (hq1Eq γ₁ h11 ▸ hp1)).trans
          (hL1 γ₂ h22 G₀ G₁ (hq1Eq γ₂ h21 ▸ hp2)).symm
        have eT0 := (hT0 γ₁ h13 F₀ F₁ (hq2Eq γ₁ h12 ▸ hp1)).trans
          (hT0 γ₂ h23 G₀ G₁ (hq2Eq γ₂ h22 ▸ hp2)).symm
        have eT1 := (hT1 γ₁ hγ₁ F₀ F₁ (hq3Eq γ₁ h13 ▸ hp1)).trans
          (hT1 γ₂ hγ₂ G₀ G₁ (hq3Eq γ₂ h23 ▸ hp2)).symm
        exact ⟨eL0, eL1, eT0, eT1⟩
  obtain ⟨W₄, hW₄M, hW₄S, hW₄Unc, hStab⟩ := hInd k le_rfl
  refine ⟨W₄, hW₄M, hW₄S, hW₄Unc, fun γ₁ hγ₁ γ₂ hγ₂ i hiR F₀ F₁ G₀ G₁ hp1 hp2 => ?_⟩
  obtain ⟨jW, hjW, hji⟩ := heBij.2.2 i hiR
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
  exact hStab j (zfNat_mem_iff.mp hjW) i hji γ₁ hγ₁ γ₂ hγ₂ F₀ F₁ G₀ G₁ hp1 hp2

/-- For any finite subset `E ⊆ ω₁^M` and any increasing `ω₁`-tower `B`, there is a single
`NStar ∈ ω` which bounds `B(α) \ B(ξ)` for every pair `α, ξ ∈ E` with `α ∈ ξ`. -/
theorem exists_omega_bound_of_fin_ord_pairs {B E : ZFSet.{u}}
    (hB : IsIncOmega1TowerIn M B) (hESub : E ⊆ aleph1In M) (hEFin : IsFiniteIn M E) :
    ∃ NStar ∈ ZFSet.omega, ∀ α ∈ E, ∀ ξ ∈ E, α ∈ ξ →
      ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ NStar := by
  obtain ⟨k, e, _, heBij⟩ := hEFin
  have hPairBound : ∀ α ∈ E, ∀ ξ ∈ E, ∃ N : ℕ, α ∈ ξ →
      ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ zfNat.{u} N := fun α hα ξ hξ => by
    by_cases hlt : α ∈ ξ
    · obtain ⟨NW, hNW, hAS⟩ := (hB.2.2 α (hESub hα) ξ (hESub hξ) hlt).1
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hNW
      refine ⟨d + 1, fun _ n hnW hnα hnξ => ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      by_contra hNot
      have hdm : d < m := by
        have := mt zfNat_mem_iff.mpr hNot; omega
      exact hnξ (hAS (zfNat m) hnα (zfNat_mem_iff.mpr hdm))
    · exact ⟨0, fun h => (hlt h).elim⟩
  have hInd1 : ∀ r₁ : ℕ, r₁ ≤ k → ∀ r₂ : ℕ, r₂ ≤ k →
      ∃ N : ℕ, ∀ j₁ : ℕ, j₁ < r₁ → ∀ j₂ : ℕ, j₂ < r₂ →
        ∀ α ξ, ZFSet.pair (zfNat j₁) α ∈ e → ZFSet.pair (zfNat j₂) ξ ∈ e →
          α ∈ ξ → ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ zfNat.{u} N := by
    intro r₁ hr₁; induction r₁ with
    | zero => exact fun _ _ => ⟨0, fun _ h => by omega⟩
    | succ r₁ ih1 =>
      intro r₂ hr₂
      obtain ⟨N₁, hN₁⟩ := ih1 (by omega) r₂ hr₂
      obtain ⟨α₁, hr₁α, _⟩ := heBij.1.1.2 (zfNat r₁) (zfNat_mem_iff.mpr (by omega))
      have hα₁E : α₁ ∈ E := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hr₁α)).2
      have hInd2 : ∀ s : ℕ, s ≤ r₂ →
          ∃ N₂ : ℕ, ∀ j₂ : ℕ, j₂ < s → ∀ ξ, ZFSet.pair (zfNat j₂) ξ ∈ e →
            α₁ ∈ ξ → ∀ n ∈ ZFSet.omega, n ∈ apply B α₁ → n ∉ apply B ξ → n ∈ zfNat.{u} N₂ := by
        intro s hs; induction s with
        | zero => exact ⟨0, fun _ h => by omega⟩
        | succ s ih2 =>
          obtain ⟨Na, hNa⟩ := ih2 (by omega)
          obtain ⟨ξs, hsξ, _⟩ := heBij.1.1.2 (zfNat s) (zfNat_mem_iff.mpr (by omega))
          have hξsE : ξs ∈ E := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hsξ)).2
          obtain ⟨Nb, hNb⟩ := hPairBound α₁ hα₁E ξs hξsE
          refine ⟨max Na Nb, fun j₂ hj₂ ξ hjξ hlt n hnW hnα hnξ => ?_⟩
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
          rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj₂) with hlt2 | heq2
          · exact zfNat_mem_iff.mpr (lt_of_lt_of_le
              (zfNat_mem_iff.mp (hNa j₂ hlt2 ξ hjξ hlt _ hnW hnα hnξ)) (le_max_left _ _))
          · have hξEq : ξ = ξs :=
              (isFunction_of_isFunc heBij.1.1).2 (zfNat s) ξ ξs (heq2 ▸ hjξ) hsξ
            subst hξEq
            exact zfNat_mem_iff.mpr (lt_of_lt_of_le
              (zfNat_mem_iff.mp (hNb hlt _ hnW hnα hnξ)) (le_max_right _ _))
      obtain ⟨N₂, hN₂⟩ := hInd2 r₂ le_rfl
      refine ⟨max N₁ N₂, fun j₁ hj₁ j₂ hj₂ α ξ hjα hjξ hlt n hnW hnα hnξ => ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj₁) with hlt1 | heq1
      · exact zfNat_mem_iff.mpr (lt_of_lt_of_le
          (zfNat_mem_iff.mp (hN₁ j₁ hlt1 j₂ hj₂ α ξ hjα hjξ hlt _ hnW hnα hnξ)) (le_max_left _ _))
      · have hαEq : α = α₁ :=
          (isFunction_of_isFunc heBij.1.1).2 (zfNat r₁) α α₁ (heq1 ▸ hjα) hr₁α
        subst hαEq
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le
          (zfNat_mem_iff.mp (hN₂ j₂ hj₂ ξ hjξ hlt _ hnW hnα hnξ)) (le_max_right _ _))
  obtain ⟨N, hN⟩ := hInd1 k le_rfl k le_rfl
  refine ⟨zfNat N, zfNat_mem_omega N, fun α hαE ξ hξE hlt n hnW hnα hnξ => ?_⟩
  obtain ⟨j₁W, hj₁W, hj₁α⟩ := heBij.2.2 α hαE
  obtain ⟨j₂W, hj₂W, hj₂ξ⟩ := heBij.2.2 ξ hξE
  obtain ⟨j₁, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj₁W)
  obtain ⟨j₂, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj₂W)
  exact hN j₁ (zfNat_mem_iff.mp hj₁W) j₂ (zfNat_mem_iff.mp hj₂W) α ξ hj₁α hj₂ξ hlt n hnW hnα hnξ

end

end TopologyByExample.Forcing
