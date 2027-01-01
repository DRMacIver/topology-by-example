/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.NoTower.Colouring
import all TopologyByExample.Forcing.OpenColouring.NoTower.Basic

/-!
# Ruling out a countable cover by independent sets

A countable bound on the witnesses for each piece yields an ordinal
above which the pieces cannot cover the remaining tower codes.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `n ∈ A(μ)`, and there are `ξ < η < μ` such that the code of `((ξ, η), μ)` belongs to `C(k)` and
`n ∈ A(η) \ A(ξ)`. -/
private def HasWitness (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C k n μ : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ∈ η ∧ η ∈ μ ∧
    tripleCode A ξ η μ ∈ apply C k ∧
    n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∉ apply A ξ

private theorem witness_pureDelta0 (kI nI μI w1I tI mI cI aI : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ ξ ∈ ρ w1I, ∃ η ∈ ρ w1I, ξ ∈ η ∧ η ∈ ρ μI ∧
        (∃ t ∈ ρ tI,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u (ρ μI) ∧ u = ZFSet.pair ξ η) ∧
          ∃ f ∈ ran (ρ mI), ZFSet.pair t f ∈ ρ mI ∧
            ∃ c ∈ ran (ρ cI), ZFSet.pair (ρ kI) c ∈ ρ cI ∧ f ∈ c) ∧
        (∃ a ∈ ran (ρ aI), ZFSet.pair (ρ μI) a ∈ ρ aI ∧ ρ nI ∈ a) ∧
        (∃ a ∈ ran (ρ aI), ZFSet.pair η a ∈ ρ aI ∧ ρ nI ∈ a) ∧
        ¬ (∃ a ∈ ran (ρ aI), ZFSet.pair ξ a ∈ ρ aI ∧ ρ nI ∈ a)) :=
  PureDelta0.bex w1I (PureDelta0.bex (w1I + 1)
    ((PureDelta0.mem 1 0).and ((PureDelta0.mem 0 (μI + 2)).and
      ((PureDelta0.bex (tI + 2)
        ((PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 (μI + 5) 2).and (PureDelta0.isPair 4 3 0)))).and
         (PureDelta0.bex_ran (mI + 3)
          ((PureDelta0.pair_mem 1 0 (mI + 4)).and
           (PureDelta0.bex_ran (cI + 4)
            ((PureDelta0.pair_mem (kI + 5) 0 (cI + 5)).and (PureDelta0.mem 1 0))))))).and
       ((oca_nsv_memApp_pd (nI + 2) (μI + 2) (aI + 2)).and
        ((oca_nsv_memApp_pd (nI + 2) 0 (aI + 2)).and
          (oca_nsv_memApp_pd (nI + 2) 1 (aI + 2)).not))))))

private theorem witness_iff {A C : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) :
    ∀ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ μ ∈ aleph1In M,
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ∈ η ∧ η ∈ μ ∧
          (∃ t ∈ triples M,
            (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
            ∃ f ∈ ran (codeMap M A), ZFSet.pair t f ∈ codeMap M A ∧
              ∃ c ∈ ran C, ZFSet.pair k c ∈ C ∧ f ∈ c) ∧
          (∃ a ∈ ran A, ZFSet.pair μ a ∈ A ∧ n ∈ a) ∧
          (∃ a ∈ ran A, ZFSet.pair η a ∈ A ∧ n ∈ a) ∧
          ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ n ∈ a)) ↔
      HasWitness M A C k n μ := by
  obtain ⟨_, hMapInj, hMapApply⟩ := codeMap_mem_and_inj hAM hATower
  intro k _ n _ μ hμ
  simp only [HasWitness, oca_nsv_appIff]
  refine exists_congr fun ξ => and_congr_right fun hξ =>
    exists_congr fun η => and_congr_right fun hη =>
    and_congr_right fun h1 => and_congr_right fun h2 =>
    and_congr_left fun _ => ?_
  have ht : ZFSet.pair (ZFSet.pair ξ η) μ ∈ triples M :=
    mem_triples.mpr ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩
  have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
    ((dom_eq_of_isFunc hMapInj.1).symm ▸ ht)
  rw [hMapApply ξ hξ η hη μ hμ h1 h2] at hPr
  constructor
  · rintro ⟨t, _, ⟨_, _, u, _, htEq, hu⟩, f, _, htf, hc⟩
    rw [hu] at htEq; rw [htEq] at htf
    have hfEq : f = tripleCode A ξ η μ :=
      (isFunction_of_isFunc hMapInj.1).2 _ f _ htf hPr
    exact hfEq ▸ hc
  · intro hIn
    exact ⟨ZFSet.pair (ZFSet.pair ξ η) μ, ht,
      ⟨{ZFSet.pair ξ η}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
        ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩,
      tripleCode A ξ η μ, mem_ran.mpr ⟨_, hPr⟩, hPr, hIn⟩

private theorem witness_bound {A C : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M) :
    ∃ αStar ∈ aleph1In M, ∀ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ μ ∈ aleph1In M,
      HasWitness M A C k n μ →
        ∃ μ₀ ∈ αStar, HasWitness M A C k n μ₀ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, _, _⟩ := codeMap_mem_and_inj hAM hATower
  have hWitIff := witness_iff (C := C) hAM hATower
  let gMin := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      ∃ μ ∈ aleph1In M, pr = ZFSet.pair (ZFSet.pair k n) μ ∧
        HasWitness M A C k n μ ∧ ∀ μ' ∈ μ, ¬ HasWitness M A C k n μ')
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (aleph1In M))
  have hgMinM : gMin ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4
        ((PureDelta0.bex 3 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
         ((witness_pureDelta0 2 1 0 5 6 7 8 9).and
          (PureDelta0.ball 0 (witness_pureDelta0 3 2 0 6 7 8 9 10).not)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, aleph1In M, triples M, codeMap M A, C, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact h1M
        · exact triples_mem
        · exact hMapM
        · exact hCM
        · exact hAM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW hW) h1M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hk =>
      exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun μ => and_congr_right fun hμ => and_congr ⟨?_, ?_⟩ ?_
    · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
    · intro hp
      exact ⟨{ZFSet.pair k n}, hp ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair k n,
        ZFSet.mem_singleton.mpr rfl, hp, rfl⟩
    · refine and_congr (hWitIff k hk n hn μ hμ) (forall_congr' fun μ' => imp_congr_right fun hμ' =>
        not_congr (hWitIff k hk n hn μ' (isOrdinal_aleph1In.isTransitive _ hμ hμ')))
  let Bnd := ran gMin
  have hBndM : Bnd ∈ M := ran_mem hgMinM
  have hBndSub : Bnd ⊆ aleph1In M := fun μ hμ => by
    obtain ⟨kn, hknμ⟩ := mem_ran.mp hμ
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hknμ)).2
  have hgMinFn : IsFunction gMin := ⟨fun p hp => by
    obtain ⟨kn, _, μ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    exact ⟨kn, μ, rfl⟩, fun kn μ₁ μ₂ h1 h2 => by
    obtain ⟨_, k₁, _, n₁, _, _, hμ₁, hEq1, hW1, hM1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, k₂, _, n₂, _, _, hμ₂, hEq2, hW2, hM2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨hkn1, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨hkn2, rfl⟩ := ZFSet.pair_inj.mp hEq2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hkn1.symm.trans hkn2)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hμ₁)
        (isOrdinal_aleph1In.mem hμ₂) with hlt | heq | hgt
    · exact (hM2 μ₁ hlt hW1).elim
    · exact heq
    · exact (hM1 μ₂ hgt hW2).elim⟩
  have hDomSub : dom gMin ⊆ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := fun kn hkn => by
    obtain ⟨μ, hknμ⟩ := mem_dom.mp hkn
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hknμ)).1
  have hDomCnt : IsCountableIn M (dom gMin) :=
    isCountableIn_of_subset (dom_mem hgMinM) (TransitiveModel.prod_mem hW hW) hDomSub
      (isCountableIn_prod hW hW isCountableIn_omega isCountableIn_omega)
  have hBndSurj : HasSurjectionIn M (dom gMin) Bnd :=
    ⟨gMin, hgMinM, ⟨fun pr hpr => by
      obtain ⟨kn, μ, rfl⟩ := hgMinFn.1 pr hpr
      exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨μ, hpr⟩, mem_ran.mpr ⟨kn, hpr⟩⟩,
      fun kn hkn => let ⟨μ, hknμ⟩ := mem_dom.mp hkn
        ⟨μ, hknμ, fun μ' h' => hgMinFn.2 kn μ' μ h' hknμ⟩⟩,
     fun μ hμ => let ⟨kn, hknμ⟩ := mem_ran.mp hμ
      ⟨kn, mem_dom.mpr ⟨μ, hknμ⟩, hknμ⟩⟩
  have hBndCnt : IsCountableIn M Bnd :=
    isCountableIn_of_hasSurjectionIn hBndM (dom_mem hgMinM) hBndSurj hDomCnt
  obtain ⟨αStar, hαStar1, hαStarBnd⟩ := exists_bound_of_isCountableIn_aleph1 hBndM hBndSub hBndCnt
  refine ⟨αStar, hαStar1, fun k hk n hn μ hμ hW0 => ?_⟩
  let S : Set Ordinal.{u} :=
    { rk | ∃ μ' ∈ aleph1In M, rk = μ'.rank ∧ HasWitness M A C k n μ' }
  obtain ⟨μ₀, hμ₀1, hμ₀r, hW₀⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
    ⟨μ.rank, μ, hμ, rfl, hW0⟩
  have hMin : ∀ μ' ∈ μ₀, ¬ HasWitness M A C k n μ' := fun μ' hμ' hW' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨μ', isOrdinal_aleph1In.isTransitive _ hμ₀1 hμ', rfl, hW'⟩
      (hμ₀r ▸ ZFSet.rank_lt_of_mem hμ')
  have hMemG : ZFSet.pair (ZFSet.pair k n) μ₀ ∈ gMin :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩, hμ₀1⟩,
      k, hk, n, hn, μ₀, hμ₀1, rfl, hW₀, hMin⟩
  exact ⟨μ₀, hαStarBnd μ₀ (mem_ran.mpr ⟨_, hMemG⟩), hW₀⟩

/-- For all but finitely many `n ∈ A(η) \ A(αStar)` some `μ < αStar` satisfies
`HasWitness M A C k n μ`. -/
private def EventuallyWitnessed (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C αStar η k : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
    n ∈ apply A η → n ∉ apply A αStar → N ∈ n →
      ∃ μ ∈ αStar, HasWitness M A C k n μ

private theorem coverGraph_mem {A C αStar : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M) (hαStar1 : αStar ∈ aleph1In M) :
    let Tail := ZFSet.sep (fun η => αStar ∈ η) (aleph1In M)
    Tail ∈ M ∧
    ZFSet.sep (fun pr => ∃ η ∈ Tail, ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair η k ∧
      EventuallyWitnessed M A C αStar η k ∧ ¬ EventuallyWitnessed M A C αStar (insert η η) k ∧
      ∀ k' ∈ k, ¬ (EventuallyWitnessed M A C αStar η k' ∧
        ¬ EventuallyWitnessed M A C αStar (insert η η) k'))
      (ZFSet.prod Tail ZFSet.omega.{u}) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, _, _⟩ := codeMap_mem_and_inj hAM hATower
  have hWitIff := witness_iff (C := C) hAM hATower
  let Tail := ZFSet.sep (fun η => αStar ∈ η) (aleph1In M)
  have hTailM : Tail ∈ M := by
    have hD1 := (PureDelta0.mem 1 0).toDefinable1 (M := M) [αStar] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hT h1M hαStar1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) h1M
  refine ⟨hTailM, ?_⟩
  have hInK'PD (ηI kI wI w1I tI mI cI aI αI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N ∈ ρ wI, ∀ n ∈ ρ wI,
        (∃ a ∈ ran (ρ aI), ZFSet.pair (ρ ηI) a ∈ ρ aI ∧ n ∈ a) →
        ¬ (∃ a ∈ ran (ρ aI), ZFSet.pair (ρ αI) a ∈ ρ aI ∧ n ∈ a) →
        N ∈ n →
        ∃ μ ∈ ρ αI,
          ∃ ξ ∈ ρ w1I, ∃ η ∈ ρ w1I, ξ ∈ η ∧ η ∈ μ ∧
            (∃ t ∈ ρ tI, (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
              ∃ f ∈ ran (ρ mI), ZFSet.pair t f ∈ ρ mI ∧
                ∃ c ∈ ran (ρ cI), ZFSet.pair (ρ kI) c ∈ ρ cI ∧ f ∈ c) ∧
            (∃ a ∈ ran (ρ aI), ZFSet.pair μ a ∈ ρ aI ∧ n ∈ a) ∧
            (∃ a ∈ ran (ρ aI), ZFSet.pair η a ∈ ρ aI ∧ n ∈ a) ∧
            ¬ (∃ a ∈ ran (ρ aI), ZFSet.pair ξ a ∈ ρ aI ∧ n ∈ a)) :=
    PureDelta0.bex wI (PureDelta0.ball (wI + 1)
      ((oca_nsv_memApp_pd 0 (ηI + 2) (aI + 2)).imp
       ((oca_nsv_memApp_pd 0 (αI + 2) (aI + 2)).not.imp
        ((PureDelta0.mem 1 0).imp
         (PureDelta0.bex (αI + 2)
          (witness_pureDelta0 (kI + 3) 1 0 (w1I + 3) (tI + 3) (mI + 3) (cI + 3) (aI + 3)))))))
  have hSuccK'PD (ηI kI wI w1I tI mI cI aI αI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex w1I ((PureDelta0.isSucc (ηI + 1) 0).and
      (hInK'PD 0 (kI + 1) (wI + 1) (w1I + 1) (tI + 1) (mI + 1) (cI + 1) (aI + 1) (αI + 1)))
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (((hInK'PD 1 0 4 5 6 7 8 9 10).and (hSuccK'PD 1 0 4 5 6 7 8 9 10).not).and
       (PureDelta0.ball 0
         ((hInK'PD 2 0 5 6 7 8 9 10 11).and (hSuccK'PD 2 0 5 6 7 8 9 10 11).not).not))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [Tail, ZFSet.omega.{u}, aleph1In M, triples M, codeMap M A, C, A, αStar]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hTailM
      · exact hW
      · exact h1M
      · exact triples_mem
      · exact hMapM
      · exact hCM
      · exact hAM
      · exact hT h1M hαStar1)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem hTailM hW)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun η => and_congr_right fun hηT =>
    exists_congr fun k => and_congr_right fun hkW => and_congr_right fun _ => ?_
  have hη1 : η ∈ aleph1In M := (ZFSet.mem_sep.mp hηT).1
  have hSucc1 : insert η η ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 η hη1
  have hEq1 : ∀ η' ∈ aleph1In M, ∀ k' ∈ ZFSet.omega.{u},
      (∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
        (∃ a ∈ ran A, ZFSet.pair η' a ∈ A ∧ n ∈ a) →
        ¬ (∃ a ∈ ran A, ZFSet.pair αStar a ∈ A ∧ n ∈ a) →
        N ∈ n →
        ∃ μ ∈ αStar,
          ∃ ξ ∈ aleph1In M, ∃ η₀ ∈ aleph1In M, ξ ∈ η₀ ∧ η₀ ∈ μ ∧
            (∃ t ∈ triples M,
              (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η₀) ∧
              ∃ f ∈ ran (codeMap M A), ZFSet.pair t f ∈ codeMap M A ∧
                ∃ c ∈ ran C, ZFSet.pair k' c ∈ C ∧ f ∈ c) ∧
            (∃ a ∈ ran A, ZFSet.pair μ a ∈ A ∧ n ∈ a) ∧
            (∃ a ∈ ran A, ZFSet.pair η₀ a ∈ A ∧ n ∈ a) ∧
            ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ n ∈ a)) ↔
      EventuallyWitnessed M A C αStar η' k' := by
    intro η' _ k' hk'
    simp only [EventuallyWitnessed]
    refine exists_congr fun N => and_congr_right fun _ =>
      forall_congr' fun n => imp_congr_right fun hn =>
      imp_congr (oca_nsv_appIff A η' n) (imp_congr (not_congr (oca_nsv_appIff A αStar n))
        (imp_congr_right fun _ => exists_congr fun μ => and_congr_right fun hμα =>
          hWitIff k' hk' n hn μ (isOrdinal_aleph1In.isTransitive _ hαStar1 hμα)))
  have hEq2 : ∀ k' ∈ ZFSet.omega.{u},
      (∃ ηs ∈ aleph1In M, ηs = insert η η ∧
        ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
          (∃ a ∈ ran A, ZFSet.pair ηs a ∈ A ∧ n ∈ a) →
          ¬ (∃ a ∈ ran A, ZFSet.pair αStar a ∈ A ∧ n ∈ a) →
          N ∈ n →
          ∃ μ ∈ αStar,
            ∃ ξ ∈ aleph1In M, ∃ η₀ ∈ aleph1In M, ξ ∈ η₀ ∧ η₀ ∈ μ ∧
              (∃ t ∈ triples M,
                (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η₀) ∧
                ∃ f ∈ ran (codeMap M A), ZFSet.pair t f ∈ codeMap M A ∧
                  ∃ c ∈ ran C, ZFSet.pair k' c ∈ C ∧ f ∈ c) ∧
              (∃ a ∈ ran A, ZFSet.pair μ a ∈ A ∧ n ∈ a) ∧
              (∃ a ∈ ran A, ZFSet.pair η₀ a ∈ A ∧ n ∈ a) ∧
              ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ n ∈ a)) ↔
      EventuallyWitnessed M A C αStar (insert η η) k' := fun k' hk' =>
    ⟨fun ⟨_, _, hEq, h⟩ => (hEq1 (insert η η) hSucc1 k' hk').mp (hEq ▸ h),
     fun h => ⟨insert η η, hSucc1, rfl, (hEq1 (insert η η) hSucc1 k' hk').mpr h⟩⟩
  rw [hEq1 η hη1 k hkW, hEq2 k hkW, and_assoc]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun k' => imp_congr_right fun hk' => ?_
  have hk'W : k' ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hkW hk'
  rw [hEq1 η hη1 k' hk'W, hEq2 k' hk'W]

/-- For an increasing `ω₁`-tower `A` in `M`, the set `ran (codeMap M A)` is not
`σ`-`K₁`-homogeneous for `colouringBasis` in `M`. -/
theorem no_countable_cover {A : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A)
    (hSig : OCASigmaK1HomIn M (ran (codeMap M A)) colouringBasis.{u}) : False := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨_, hMapInj, hMapApply⟩ := codeMap_mem_and_inj hAM hATower
  obtain ⟨C, hCM, _, hCov, hHom⟩ := hSig
  obtain ⟨αStar, hαStar1, hHasWit_lt⟩ := witness_bound (C := C) hAM hATower hCM
  have hLDisj : ∀ k ∈ ZFSet.omega.{u}, ∀ ξ' ∈ aleph1In M, ∀ η' ∈ aleph1In M, ∀ μ' ∈ aleph1In M,
      ξ' ∈ η' → η' ∈ μ' → (αStar ∈ ξ' ∨ αStar = ξ') → tripleCode A ξ' η' μ' ∈ apply C k →
      ∀ n ∈ ZFSet.omega.{u}, (∃ μ ∈ αStar, HasWitness M A C k n μ) →
        ¬ (n ∈ apply A μ' ∧ n ∉ apply A η') := by
    intro k hk ξ' hξ' η' hη' μ' hμ' h1' h2' hle hIn' n hn ⟨μ, hμα, ξ, hξ, η, hη, h1, h2, hIn,
      hnμ, hnη, hnξ⟩ ⟨hnμ', hnη'⟩
    have hμ1 : μ ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hαStar1 hμα
    have hμltξ' : μ ∈ ξ' :=
      hle.elim (fun h => (isOrdinal_aleph1In.mem hξ').isTransitive _ h hμα) (fun h => h ▸ hμα)
    have hInf := (hATower.2.2 μ hμ1 ξ' hξ' hμltξ').2
    obtain ⟨N₁, hN₁W, hN₁⟩ := (hATower.2.2 ξ' hξ' η' hη' h1').1
    have h1'c : ξ' ∈ μ' := (isOrdinal_aleph1In.mem hμ').isTransitive _ h2' h1'
    obtain ⟨N₂, hN₂W, hN₂⟩ := (hATower.2.2 ξ' hξ' μ' hμ' h1'c).1
    obtain ⟨N, hNW, h1N, h2N⟩ := oca_omega_max hN₁W hN₂W
    have hExM : ∃ m ∈ apply A ξ', N ∈ m ∧ m ∉ apply A μ := by
      by_contra hNo; push Not at hNo
      exact hInf ⟨N, hNW, fun m hm hNm => hNo m hm hNm⟩
    obtain ⟨m, hmξ', hNm, hmμ⟩ := hExM
    have hmW : m ∈ ZFSet.omega.{u} := oca_tower_mem_omega hATower hξ' hmξ'
    have hmη' : m ∈ apply A η' := hN₁ m hmξ' (oca_omega_trans hmW h1N hNm)
    have hmμ' : m ∈ apply A μ' := hN₂ m hmξ' (oca_omega_trans hmW h2N hNm)
    have hSpec1 := tripleCode_mem_and_spec hAM hξ hη hμ1
    have hSpec2 := tripleCode_mem_and_spec hAM hξ' hη' hμ'
    have hF1 := ((TransitiveModel.mem_funsIn hW hW).mp hSpec1.1).2
    have hF2 := ((TransitiveModel.mem_funsIn hW hW).mp hSpec2.1).2
    have hEdge : DirectedEdge (tripleCode A ξ η μ) (tripleCode A ξ' η' μ') := by
      refine ⟨⟨n, hn, ?_, ?_⟩, ⟨m, hmW, ?_, ?_⟩⟩
      · have hP := pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hn)
        rwa [(hSpec1.2 n hn).2.2.1.mpr ⟨hnμ, hnη, hnξ⟩] at hP
      · have hP := pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hn)
        rwa [(hSpec2.2 n hn).2.1.mpr ⟨hnμ', hnη'⟩] at hP
      · have hP := pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hmW)
        rwa [(hSpec2.2 m hmW).2.2.2.mpr ⟨hmμ', hmη', hmξ'⟩] at hP
      · have hP := pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hmW)
        rwa [(hSpec1.2 m hmW).1.mpr hmμ] at hP
    have hNe : tripleCode A ξ η μ ≠ tripleCode A ξ' η' μ' := fun hEq => by
      obtain ⟨_, _, rfl⟩ := tripleCode_inj hAM hATower hξ hη hμ1 h1 h2 hξ' hη' hμ' h1' h2' hEq
      have hlt : μ ∈ μ := (isOrdinal_aleph1In.mem hμ1).isTransitive _ h2'
        ((isOrdinal_aleph1In.mem hη').isTransitive _ h1' hμltξ')
      exact ZFSet.mem_irrefl μ hlt
    exact hHom k hk _ hIn _ hIn' hNe
      ((openPair_colouringBasis_iff hSpec1.1 hSpec2.1).mpr (Or.inl hEdge))
  have hK'Anti : ∀ η₁ ∈ aleph1In M, ∀ η₂ ∈ aleph1In M, η₁ ∈ η₂ →
      ∀ k ∈ ZFSet.omega.{u}, EventuallyWitnessed M A C αStar η₂ k →
        EventuallyWitnessed M A C αStar η₁ k := by
    intro η₁ hη₁ η₂ hη₂ hlt k _ ⟨N₂, hN₂W, h2⟩
    obtain ⟨N₁, hN₁W, h1⟩ := (hATower.2.2 η₁ hη₁ η₂ hη₂ hlt).1
    obtain ⟨N, hNW, h1N, h2N⟩ := oca_omega_max hN₁W hN₂W
    exact ⟨N, hNW, fun n hn hn1 hnα hNn =>
      h2 n hn (h1 n hn1 (oca_omega_trans hn h1N hNn)) hnα (oca_omega_trans hn h2N hNn)⟩
  have hK'Strict : ∀ η₁ ∈ aleph1In M, ∀ η₂ ∈ aleph1In M, αStar ∈ η₁ → η₁ ∈ η₂ →
      ∃ k ∈ ZFSet.omega.{u}, EventuallyWitnessed M A C αStar η₁ k ∧
        ¬ EventuallyWitnessed M A C αStar η₂ k := by
    intro η₁ hη₁ η₂ hη₂ hαη₁ hη₁η₂
    have ht : ZFSet.pair (ZFSet.pair αStar η₁) η₂ ∈ triples M :=
      mem_triples.mpr ⟨αStar, hαStar1, η₁, hη₁, η₂, hη₂, rfl, hαη₁, hη₁η₂⟩
    have hCodeRan : tripleCode A αStar η₁ η₂ ∈ ran (codeMap M A) := by
      have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
        ((dom_eq_of_isFunc hMapInj.1).symm ▸ ht)
      rw [hMapApply αStar hαStar1 η₁ hη₁ η₂ hη₂ hαη₁ hη₁η₂] at hPr
      exact mem_ran.mpr ⟨_, hPr⟩
    obtain ⟨k, hkW, hInC⟩ := hCov _ hCodeRan
    refine ⟨k, hkW, ?_, ?_⟩
    · obtain ⟨N, hNW, hN⟩ := (hATower.2.2 η₁ hη₁ η₂ hη₂ hη₁η₂).1
      exact ⟨N, hNW, fun n hn hn1 hnα hNn =>
        hHasWit_lt k hkW n hn η₂ hη₂ ⟨αStar, hαStar1, η₁, hη₁, hαη₁, hη₁η₂, hInC,
          hN n hn1 hNn, hn1, hnα⟩⟩
    · rintro ⟨N₂, hN₂W, h2⟩
      obtain ⟨N₁, hN₁W, h1⟩ := (hATower.2.2 αStar hαStar1 η₁ hη₁ hαη₁).1
      obtain ⟨N, hNW, h1N, h2N⟩ := oca_omega_max hN₁W hN₂W
      have hInf := (hATower.2.2 η₁ hη₁ η₂ hη₂ hη₁η₂).2
      have hEx : ∃ n ∈ apply A η₂, N ∈ n ∧ n ∉ apply A η₁ := by
        by_contra hNo; push Not at hNo
        exact hInf ⟨N, hNW, fun n hn hNn => hNo n hn hNn⟩
      obtain ⟨n, hn2, hNn, hn1⟩ := hEx
      have hnW := oca_tower_mem_omega hATower hη₂ hn2
      have hnα : n ∉ apply A αStar := fun h => hn1 (h1 n h (oca_omega_trans hnW h1N hNn))
      exact hLDisj k hkW αStar hαStar1 η₁ hη₁ η₂ hη₂ hαη₁ hη₁η₂ (Or.inr rfl) hInC n hnW
        (h2 n hnW hn2 hnα (oca_omega_trans hnW h2N hNn)) ⟨hn2, hn1⟩
  let Tail := ZFSet.sep (fun η => αStar ∈ η) (aleph1In M)
  obtain ⟨hTailM, hφM⟩ := coverGraph_mem hAM hATower hCM hαStar1
  let φ := ZFSet.sep (fun pr => ∃ η ∈ Tail, ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair η k ∧
      EventuallyWitnessed M A C αStar η k ∧ ¬ EventuallyWitnessed M A C αStar (insert η η) k ∧
      ∀ k' ∈ k, ¬ (EventuallyWitnessed M A C αStar η k' ∧
        ¬ EventuallyWitnessed M A C αStar (insert η η) k')) (ZFSet.prod Tail ZFSet.omega.{u})
  have hTailCnt : IsCountableIn M Tail := by
    refine ⟨φ, hφM, ⟨ZFSet.sep_subset, fun η hηT => ?_⟩, fun η₁ hη₁ η₂ hη₂ k hkW h1 h2 => ?_⟩
    · obtain ⟨hη1, hαη⟩ := ZFSet.mem_sep.mp hηT
      have hSucc1 := isLimitOrdinal_aleph1In.2.2 η hη1
      obtain ⟨k₀, hk₀W, hIn0, hOut0⟩ :=
        hK'Strict η hη1 (insert η η) hSucc1 hαη (ZFSet.mem_insert _ _)
      let S : Set Ordinal.{u} :=
        { rk | ∃ k ∈ ZFSet.omega.{u}, rk = k.rank ∧
          EventuallyWitnessed M A C αStar η k ∧ ¬ EventuallyWitnessed M A C αStar (insert η η) k }
      obtain ⟨k, hkW, hkr, hIn, hOut⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨k₀.rank, k₀, hk₀W, rfl, hIn0, hOut0⟩
      have hMin : ∀ k' ∈ k, ¬ (EventuallyWitnessed M A C αStar η k' ∧
          ¬ EventuallyWitnessed M A C αStar (insert η η) k') := fun k' hk' h' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨k', isOrdinal_omega.isTransitive _ hkW hk', rfl, h'.1, h'.2⟩
          (hkr ▸ ZFSet.rank_lt_of_mem hk')
      refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hηT, hkW⟩, η, hηT, k, hkW, rfl,
        hIn, hOut, hMin⟩, fun k' hk' => ?_⟩
      obtain ⟨_, _, _, _, hk'W, hEq, hIn', hOut', hMin'⟩ := ZFSet.mem_sep.mp hk'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk'W)
          (isOrdinal_omega.mem hkW) with hlt | heq | hgt
      · exact (hMin k' hlt ⟨hIn', hOut'⟩).elim
      · exact heq
      · exact (hMin' k hgt ⟨hIn, hOut⟩).elim
    · obtain ⟨_, _, _, _, _, hEq1, hIn1, hOut1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hEq2, hIn2, hOut2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hη₁1 := (ZFSet.mem_sep.mp hη₁).1
      have hη₂1 := (ZFSet.mem_sep.mp hη₂).1
      have hSuccLe : ∀ a ∈ aleph1In M, ∀ b ∈ aleph1In M, a ∈ b →
          insert a a ∈ b ∨ insert a a = b := fun a ha b hb hlt => by
        rcases ZFSet.IsOrdinal.mem_trichotomous
            (isOrdinal_aleph1In.mem (isLimitOrdinal_aleph1In.2.2 a ha))
            (isOrdinal_aleph1In.mem hb) with h | h | h
        · exact Or.inl h
        · exact Or.inr h
        · rcases ZFSet.mem_insert_iff.mp h with hEq' | h'
          · exact (ZFSet.mem_irrefl a (hEq' ▸ hlt)).elim
          · exact (ZFSet.mem_irrefl a ((isOrdinal_aleph1In.mem ha).isTransitive _ h' hlt)).elim
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hη₁1)
          (isOrdinal_aleph1In.mem hη₂1) with hlt | heq | hgt
      · exact (hOut1 ((hSuccLe η₁ hη₁1 η₂ hη₂1 hlt).elim
          (fun h => hK'Anti _ (isLimitOrdinal_aleph1In.2.2 η₁ hη₁1) η₂ hη₂1 h k hkW hIn2)
          (fun h => h ▸ hIn2))).elim
      · exact heq
      · exact (hOut2 ((hSuccLe η₂ hη₂1 η₁ hη₁1 hgt).elim
          (fun h => hK'Anti _ (isLimitOrdinal_aleph1In.2.2 η₂ hη₂1) η₁ hη₁1 h k hkW hIn1)
          (fun h => h ▸ hIn1))).elim
  have hUncTail : ¬ IsCountableIn M Tail := by
    intro hC
    have hInit : IsCountableIn M (insert αStar αStar) :=
      isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 αStar hαStar1)
    have hCov1 : aleph1In M ⊆ insert αStar αStar ∪ Tail := fun η hη1 => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hαStar1)
          (isOrdinal_aleph1In.mem hη1) with hlt | rfl | hgt
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hη1, hlt⟩))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ hgt))
    exact not_isCountableIn_aleph1In (isCountableIn_of_subset h1M
      (TransitiveModel.union_mem (hT h1M (isLimitOrdinal_aleph1In.2.2 αStar hαStar1)) hTailM)
      hCov1 (isCountableIn_union (hT h1M (isLimitOrdinal_aleph1In.2.2 αStar hαStar1)) hTailM
        hInit hC))
  exact hUncTail hTailCnt

end TopologyByExample.Forcing.NSVColouring
