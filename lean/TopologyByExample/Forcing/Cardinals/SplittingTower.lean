/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.Combinatorics.Splitting
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Splitting families and towers

If `𝔰 = ℵ₁`, then `𝔱 = ℵ₁`. So Martin's axiom for `ℵ₁` dense sets implies `𝔰 > ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Transfinite recursion step relation for constructing a length-`ω₁` tower from a splitting
family `𝒮` enumerated by `e : ω₁^M → 𝒮`. -/
private def s1TowerStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (𝒮 e α r P : ZFSet.{u}) : Prop :=
  (α = ∅ ∧ P = ZFSet.omega) ∨
  (∃ β ∈ α, α = insert β β ∧ IsInfiniteSubOmega P ∧
    ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β A ∈ r ∧
      AlmostSubset P A ∧ ¬ AlmostSubset A P ∧
    ∃ S ∈ 𝒮, ZFSet.pair β S ∈ e ∧ (P ⊆ S ∨ ∀ n ∈ P, n ∉ S)) ∨
  (α ≠ ∅ ∧ (∀ β ∈ α, α ≠ insert β β) ∧ IsInfiniteSubOmega P ∧
    ∀ β ∈ α, ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β A ∈ r →
      AlmostSubset P A)

private theorem s1TowerStep_definable {𝒮 e : ZFSet.{u}} (h𝒮M : 𝒮 ∈ M) (heM : e ∈ M) :
    Definable3 M (s1TowerStep M 𝒮 e) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  let infRaw (ia iw : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ ia ⊆ ρ iw ∧ ∀ N ∈ ρ iw, ∃ n ∈ ρ ia, N ∈ n) :=
    (PureDelta0.subset ia iw).and
      (PureDelta0.ball iw (PureDelta0.bex (ia + 1) (PureDelta0.mem 1 0)))
  let asRaw (ia ib iw : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N ∈ ρ iw, ∀ n ∈ ρ ia, N ∈ n → n ∈ ρ ib) :=
    PureDelta0.bex iw
      (PureDelta0.ball (ia + 1) ((PureDelta0.mem 1 0).imp (PureDelta0.mem 0 (ib + 2))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 0 = ∅ ∧ ρ 2 = ρ 3) ∨
      (∃ β ∈ ρ 0, ρ 0 = insert β β ∧ (ρ 2 ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ ρ 2, N ∈ n) ∧
        ∃ A ∈ ρ 4, ZFSet.pair β A ∈ ρ 1 ∧
          (∃ N ∈ ρ 3, ∀ n ∈ ρ 2, N ∈ n → n ∈ A) ∧
          ¬ (∃ N ∈ ρ 3, ∀ n ∈ A, N ∈ n → n ∈ ρ 2) ∧
        ∃ S ∈ ρ 5, ZFSet.pair β S ∈ ρ 6 ∧ (ρ 2 ⊆ S ∨ ∀ n ∈ ρ 2, n ∉ S)) ∨
      (ρ 0 ≠ ∅ ∧ (∀ β ∈ ρ 0, ρ 0 ≠ insert β β) ∧
        (ρ 2 ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ ρ 2, N ∈ n) ∧
        ∀ β ∈ ρ 0, ∀ A ∈ ρ 4, ZFSet.pair β A ∈ ρ 1 →
          ∃ N ∈ ρ 3, ∀ n ∈ ρ 2, N ∈ n → n ∈ A)) :=
    ((PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)).or
      ((PureDelta0.bex 0 ((PureDelta0.isSucc 0 1).and ((infRaw 3 4).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 3).and ((asRaw 4 0 5).and
          ((asRaw 0 4 5).not.and (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and
            ((PureDelta0.subset 5 0).or (PureDelta0.ball 5 (PureDelta0.mem 0 1).not))))))))))).or
       ((PureDelta0.isEmpty 0).not.and ((PureDelta0.ball 0 (PureDelta0.isSucc 0 1).not).and
        ((infRaw 2 3).and (PureDelta0.ball 0 (PureDelta0.ball 5
          ((PureDelta0.pair_mem 1 0 3).imp (asRaw 4 0 5))))))))
  have hD := hRaw.toDefinable3 (M := M)
    [ZFSet.omega, TransitiveModel.powersetIn M ZFSet.omega, 𝒮, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
  exact hD.of_iff fun _ _ => by
    simp only [s1TowerStep, IsInfiniteSubOmega, AlmostSubset, envCons_zero, envCons_succ,
      envOfList, List.getD_cons_zero, List.getD_cons_succ]

private theorem s1TowerStep_partial_props {𝒮 e α r : ZFSet.{u}}
    (hα1 : α ∈ aleph1In M)
    (hrFunc : ZFSet.IsFunc α (TransitiveModel.powersetIn M ZFSet.omega) r)
    (hrStep : ∀ β ∈ α, s1TowerStep M 𝒮 e β (restrict r β) (apply r β)) :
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
  have hInf : ∀ β ∈ α, IsInfiniteSubOmega (apply r β) := by
    intro β hβα
    rcases hrStep β hβα with ⟨_, hW'⟩ | ⟨_, _, _, hI, _⟩ | ⟨_, _, hI, _⟩
    · exact hW' ▸ hWInf
    · exact hI
    · exact hI
  refine ⟨hInf, fun β hβα γ hγα hβγ => ?_⟩
  refine ZFSet.mem_wf.induction (C := fun γ => γ ∈ α → ∀ β ∈ γ,
      AlmostSubset (apply r γ) (apply r β) ∧ ¬ AlmostSubset (apply r β) (apply r γ)) γ
    (fun γ ih hγα β hβγ => ?_) hγα β hβγ
  have hβα : β ∈ α := hαOrd.isTransitive _ hγα hβγ
  rcases hrStep γ hγα with ⟨rfl, _⟩ | ⟨δ, hδγ, hγEq, hγInf, A, hAP, hδA, hAS1, hNotAS1, _⟩ |
      ⟨hγ0, hγLim, hγInf, hAllAS⟩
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

/-- `𝔰 = ℵ₁` implies `𝔱 = ℵ₁` in ZFC: given a splitting family `𝒮` of size `≤ ℵ₁`, build a
strictly almost-decreasing `ω₁`-sequence `⟨T_α : α < ω₁⟩` via transfinite recursion where
`T_{α+1}` is unsplit by `e(α)` (either `T_{α+1} ⊆ e(α)` or `T_{α+1} ∩ e(α) = ∅`); at countable
limit stages a pseudo-intersection exists by `not_isCountableIn_of_isTowerIn`. -/
theorem splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (hS : SplittingNumberEqAleph1In M) : TowerNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  obtain ⟨𝒮, h𝒮M, _, h𝒮Inj, h𝒮Split⟩ := hS
  have hWInf : IsInfiniteSubOmega ZFSet.omega :=
    ⟨fun _ h => h, fun N hN => ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  have hWP : ZFSet.omega ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hW, fun _ h => h⟩
  obtain ⟨S₀, hS₀𝒮, _⟩ := h𝒮Split ZFSet.omega hWP hWInf
  obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒮M h1M hS₀𝒮 h𝒮Inj
  obtain ⟨T, hTFuns, hTStep⟩ := exists_ord_seq_of_step h1M h1Ord hPW hWP
    (s1TowerStep_definable h𝒮M heM) (fun α hα1 r hrM hrFunc hrPrev => by
      have hαOrd : ZFSet.IsOrdinal α := h1Ord.mem hα1
      by_cases hα0 : α = ∅
      · exact ⟨ZFSet.omega, hWP, Or.inl ⟨hα0, rfl⟩⟩
      by_cases hαSucc : ∃ β ∈ α, α = insert β β
      · obtain ⟨β, hβα, hαEq⟩ := hαSucc
        have hβ1 : β ∈ aleph1In M := h1Ord.isTransitive _ hα1 hβα
        have hAInf : IsInfiniteSubOmega (apply r β) :=
          (s1TowerStep_partial_props hα1 hrFunc hrPrev).1 β hβα
        have hAP : apply r β ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          apply_mem_codomain hrFunc hβα
        have hAM : apply r β ∈ M := hTrans hPW hAP
        have hβPair : ZFSet.pair β (apply r β) ∈ r :=
          pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hβα)
        have hSβPair : ZFSet.pair β (apply e β) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hβ1)
        have hSβ𝒮 : apply e β ∈ 𝒮 := apply_mem_codomain heFunc hβ1
        have hSβM : apply e β ∈ M := hTrans h𝒮M hSβ𝒮
        by_cases hInterInf : IsInfiniteSubOmega (apply r β ∩ apply e β)
        · obtain ⟨P, hPP, hPSub, hPInf, hDiffInf⟩ := exists_split_of_isInfiniteSubOmega
            (TransitiveModel.inter_mem hAM hSβM) hInterInf
          refine ⟨P, hPP, Or.inr (Or.inl ⟨β, hβα, hαEq, hPInf, apply r β, hAP, hβPair,
            ⟨∅, ZFSet.omega_zero, fun n hn _ => (ZFSet.mem_inter.mp (hPSub hn)).1⟩,
            fun ⟨N, hNW, hAS⟩ => ?_, apply e β, hSβ𝒮, hSβPair,
            Or.inl fun n hn => (ZFSet.mem_inter.mp (hPSub hn)).2⟩)⟩
          obtain ⟨n, hnDiff, hNn⟩ := hDiffInf.2 N hNW
          obtain ⟨hnI, hnNotP⟩ := ZFSet.mem_sdiff.mp hnDiff
          exact hnNotP (hAS n (ZFSet.mem_inter.mp hnI).1 hNn)
        · have hSdiffInf : IsInfiniteSubOmega (apply r β \ apply e β) := by
            refine ⟨fun n hn => hAInf.1 (ZFSet.mem_sdiff.mp hn).1, fun N hNW => ?_⟩
            have hNotCof : ¬ ∀ K ∈ ZFSet.omega, ∃ n ∈ apply r β ∩ apply e β, K ∈ n := fun h =>
              hInterInf ⟨fun n hn => hAInf.1 (ZFSet.mem_inter.mp hn).1, h⟩
            push Not at hNotCof
            obtain ⟨K, hKW, hNoI⟩ := hNotCof
            obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW; obtain ⟨kK, rfl⟩ := mem_omega_iff.mp hKW
            obtain ⟨n, hnA, hMax⟩ := hAInf.2 (zfNat (max kN kK)) (zfNat_mem_omega _)
            obtain ⟨kn, rfl⟩ := mem_omega_iff.mp (hAInf.1 hnA)
            have hkn : max kN kK < kn := zfNat_mem_iff.mp hMax
            refine ⟨zfNat kn, ZFSet.mem_sdiff.mpr ⟨hnA, fun hnS => ?_⟩,
              zfNat_mem_iff.mpr (by omega)⟩
            exact hNoI (zfNat kn) (ZFSet.mem_inter.mpr ⟨hnA, hnS⟩)
              (zfNat_mem_iff.mpr (by omega))
          obtain ⟨P, hPP, hPSub, hPInf, hDiffInf⟩ := exists_split_of_isInfiniteSubOmega
            (TransitiveModel.sdiff_mem hAM hSβM) hSdiffInf
          refine ⟨P, hPP, Or.inr (Or.inl ⟨β, hβα, hαEq, hPInf, apply r β, hAP, hβPair,
            ⟨∅, ZFSet.omega_zero, fun n hn _ => (ZFSet.mem_sdiff.mp (hPSub hn)).1⟩,
            fun ⟨N, hNW, hAS⟩ => ?_, apply e β, hSβ𝒮, hSβPair,
            Or.inr fun n hn => (ZFSet.mem_sdiff.mp (hPSub hn)).2⟩)⟩
          obtain ⟨n, hnDiff, hNn⟩ := hDiffInf.2 N hNW
          obtain ⟨hnSD, hnNotP⟩ := ZFSet.mem_sdiff.mp hnDiff
          exact hnNotP (hAS n (ZFSet.mem_sdiff.mp hnSD).1 hNn)
      · push Not at hαSucc
        obtain ⟨hInf, hDec⟩ := s1TowerStep_partial_props hα1 hrFunc hrPrev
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
    have hrM : r ∈ M := restrict_mem hTM (hTrans h1M hβS1)
    have hrFunc : ZFSet.IsFunc (insert β β) (TransitiveModel.powersetIn M ZFSet.omega) r :=
      ⟨fun p hp => let ⟨hpT, γ, hγ, A, hE⟩ := mem_restrict.mp hp
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hγ, (ZFSet.pair_mem_prod.mp (hTFunc.1 (hE ▸ hpT))).2⟩,
       fun γ hγ => let ⟨A, hγA, hu⟩ := hTFunc.2 γ (h1Ord.isTransitive _ hβS1 hγ)
        ⟨A, mem_restrict.mpr ⟨hγA, γ, hγ, A, rfl⟩, fun A' hA' => hu A' (mem_restrict.mp hA').1⟩⟩
    have hrApp : ∀ γ ∈ insert β β, apply r γ = apply T γ := fun γ hγ =>
      apply_eq_of_mem (isFunction_of_isFunc hrFunc) (mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hTFunc)
          ((dom_eq_of_isFunc hTFunc).symm ▸ h1Ord.isTransitive _ hβS1 hγ), γ, hγ, _, rfl⟩)
    have hrPrev : ∀ γ ∈ insert β β, s1TowerStep M 𝒮 e γ (restrict r γ) (apply r γ) :=
      fun γ hγ => by
        have hRestrEq : restrict r γ = restrict T γ := by
          ext p; simp only [r, mem_restrict]
          exact ⟨fun ⟨⟨hpT, _⟩, δ, hδγ, A, hE⟩ => ⟨hpT, δ, hδγ, A, hE⟩,
            fun ⟨hpT, δ, hδγ, A, hE⟩ =>
              ⟨⟨hpT, δ, (h1Ord.mem hβS1).isTransitive _ hγ hδγ, A, hE⟩, δ, hδγ, A, hE⟩⟩
        rw [hRestrEq, hrApp γ hγ]
        exact hTStep γ (h1Ord.isTransitive _ hβS1 hγ)
    have hRes := (s1TowerStep_partial_props hβS1 hrFunc hrPrev).2
      α (ZFSet.mem_insert_of_mem _ hαβ) β (ZFSet.mem_insert _ _) hαβ
    rwa [hrApp α (ZFSet.mem_insert_of_mem _ hαβ), hrApp β (ZFSet.mem_insert _ _)] at hRes
  refine ⟨T, hTM, h1Ord, hTFunc, hTInf, hTDec, fun A hAP hAInf => ?_⟩
  obtain ⟨S, hS𝒮, hAS1, hAS2⟩ := h𝒮Split A hAP hAInf
  obtain ⟨β, hβ1, hβS⟩ := heSurj S hS𝒮
  have hβS1 : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ1
  refine ⟨insert β β, hβS1, fun ⟨N, hNW, hAS⟩ => ?_⟩
  rcases hTStep (insert β β) hβS1 with ⟨h0, _⟩ |
      ⟨β', hβ', hEq, _, _, _, _, _, _, S', _, hβ'S', hUnsplit⟩ | ⟨_, hLim, _⟩
  · exact ZFSet.notMem_empty β (h0 ▸ ZFSet.mem_insert _ _)
  · have hβEq : β' = β := by
      have h12 : β' ∈ insert β β := hβ'
      have h21 : β ∈ insert β' β' := hEq ▸ ZFSet.mem_insert _ _
      rcases ZFSet.mem_insert_iff.mp h12 with h | h
      · exact h
      · exact (ZFSet.mem_insert_iff.mp h21).elim Eq.symm (fun h' => (ZFSet.mem_asymm h h').elim)
    subst hβEq
    have hSEq : S' = S := (isFunction_of_isFunc heFunc).2 β' S' S hβ'S' hβS
    subst hSEq
    rcases hUnsplit with hSub | hDisj
    · obtain ⟨n, hnDiff, hNn⟩ := hAS2.2 N hNW
      obtain ⟨hnA, hnNotS⟩ := ZFSet.mem_sdiff.mp hnDiff
      exact hnNotS (hSub (hAS n hnA hNn))
    · obtain ⟨n, hnInt, hNn⟩ := hAS1.2 N hNW
      obtain ⟨hnA, hnS⟩ := ZFSet.mem_inter.mp hnInt
      exact hDisj n (hAS n hnA hNn) hnS
  · exact hLim β (ZFSet.mem_insert _ _) rfl

/-- `MA(ℵ₁)` implies `¬ (𝔰 = ℵ₁)` (combining `𝔰 = ℵ₁ → 𝔱 = ℵ₁` with `MA(ℵ₁) → ¬ (𝔱 = ℵ₁)`). -/
theorem martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ SplittingNumberEqAleph1In M :=
  fun hS => martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hS)

end

end TopologyByExample.Forcing
