/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.NoTower.Colouring
import all TopologyByExample.Forcing.OpenColouring.NoTower.Basic
import TopologyByExample.Forcing.Combinatorics.DeltaSystem

/-!
# Countable fibres of a homogeneous set

If we fix the first index of a triple, the bound on almost inclusion and
the corresponding finite prefix determine at most countably many members
of a clique. In an uncountable clique the first indices must be unbounded.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The fibre and the graph recording bounds and prefixes belong to the model. -/
theorem fibre_and_bounds_mem {A H ξ : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (codeMap M A)) (hξ1 : ξ ∈ aleph1In M) :
    let Tξ := ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (codeMap M A) t ∈ H) (triples M)
    Tξ ∈ M ∧
    ZFSet.sep (fun pr => ∃ t ∈ Tξ, ∃ K ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      pr = ZFSet.pair t (ZFSet.pair K s) ∧
      ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ ∧
        (∀ m ∈ apply A ξ, m ∉ K → m ∈ apply A μ) ∧
        (∀ K' ∈ K, ∃ m ∈ apply A ξ, m ∉ K' ∧ m ∉ apply A μ) ∧
        s = restrict (apply (codeMap M A) t) K)
      (ZFSet.prod Tξ (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}))) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, hMapInj, _⟩ := codeMap_mem_and_inj hAM hATower
  let Tξ := ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (codeMap M A) t ∈ H) (triples M)
  have hTξM : Tξ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ η ∈ ρ 1, ∃ μ ∈ ρ 1,
          (∃ q ∈ ρ 0, ∃ u ∈ q, ρ 0 = ZFSet.pair u μ ∧ u = ZFSet.pair (ρ 2) η) ∧
          ∃ f ∈ ρ 4, ZFSet.pair (ρ 0) f ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 2
        ((PureDelta0.bex 2 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 2 4).and (PureDelta0.isPair 6 3 0)))).and
         (PureDelta0.bex 6 (PureDelta0.pair_mem 3 0 6))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ξ, codeMap M A, H] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact h1M
      · exact hT h1M hξ1
      · exact hMapM
      · exact hHM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) triples_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun η => and_congr_right fun _ =>
      exists_congr fun μ => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ⟨?_, ?_⟩
    · rintro ⟨_, _, u, _, ht, rfl⟩; exact ht
    · intro ht
      exact ⟨{ZFSet.pair ξ η}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
        ZFSet.mem_singleton.mpr rfl, ht, rfl⟩
    · rintro ⟨f, hfH, htf⟩
      exact (apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) htf).symm ▸ hfH
    · intro hIn
      exact ⟨apply (codeMap M A) _, hIn, by
        have hNe0 : apply (codeMap M A) _ ≠ ∅ := fun h0 => by
          obtain ⟨t', ht'⟩ := mem_ran.mp (hHSub (h0 ▸ hIn))
          have hCode := (ZFSet.pair_mem_prod.mp (hMapInj.1.1 ht')).2
          obtain ⟨v, h0v, _⟩ :=
            ((TransitiveModel.mem_funsIn hW hW).mp hCode).2.2 ∅ ZFSet.omega_zero
          exact ZFSet.notMem_empty _ h0v
        obtain ⟨y, hy⟩ : ∃ y, y ∈ apply (codeMap M A) _ := by
          by_contra hNo; push Not at hNo
          exact hNe0 (ZFSet.ext fun z =>
            ⟨fun h => (hNo z h).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
        obtain ⟨a, ha, _⟩ := ZFSet.mem_sUnion.mp hy
        have hta := (ZFSet.mem_sep.mp ha).2
        rwa [apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) hta]⟩
  refine ⟨hTξM, ?_⟩
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 4 0 5).and (PureDelta0.isPair 3 2 0)))).and
       (PureDelta0.bex 7 (PureDelta0.bex 8
        ((PureDelta0.bex 4 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 2 6).and (PureDelta0.isPair 12 3 0)))).and
         ((PureDelta0.ball 13 ((PureDelta0.mem 0 4).not.imp (oca_nsv_memApp_pd 0 1 12))).and
          ((PureDelta0.ball 3 (PureDelta0.bex 14
            ((PureDelta0.mem 0 1).not.and (oca_nsv_memApp_pd 0 2 13).not))).and
           (PureDelta0.bex_ran 12 ((PureDelta0.pair_mem 5 0 13).and
            ((PureDelta0.ball 3 ((PureDelta0.mem 0 1).and
              (PureDelta0.bex 5 (PureDelta0.bex 10 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 0 ((PureDelta0.bex 5 (PureDelta0.bex 10
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 4))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [Tξ, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, aleph1In M, ξ, A, codeMap M A,
     apply A ξ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hTξM
      · exact hW
      · exact hFS
      · exact h1M
      · exact hT h1M hξ1
      · exact hAM
      · exact hMapM
      · exact apply_mem hAM (hT h1M hξ1))
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem hTξM (TransitiveModel.prod_mem hW hFS))
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun t => and_congr_right fun htTξ =>
    exists_congr fun K => and_congr_right fun _ =>
    exists_congr fun s => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ?_
  · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
  · intro hp
    exact ⟨{t, ZFSet.pair K s}, hp ▸ ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.pair K s,
      ZFSet.mem_pair.mpr (Or.inr rfl), hp, rfl⟩
  · refine exists_congr fun η => and_congr_right fun _ =>
      exists_congr fun μ => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ?_
    · rintro ⟨_, _, u, _, ht, rfl⟩; exact ht
    · intro ht
      exact ⟨{ZFSet.pair ξ η}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
        ZFSet.mem_singleton.mpr rfl, ht, rfl⟩
    · simp only [oca_nsv_appIff]
      refine and_congr_right fun _ => and_congr_right fun _ => ?_
      have htAll : t ∈ triples M := (ZFSet.mem_sep.mp htTξ).1
      have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
        ((dom_eq_of_isFunc hMapInj.1).symm ▸ htAll)
      have hfBW := (ZFSet.pair_mem_prod.mp (hMapInj.1.1 hPr)).2
      have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp hfBW).2
      constructor
      · rintro ⟨f, _, htf, h1, h2⟩
        have hfEq : f = apply (codeMap M A) t :=
          (isFunction_of_isFunc hMapInj.1).2 t f _ htf hPr
        subst hfEq
        ext z; rw [mem_restrict]; constructor
        · intro hzs
          obtain ⟨hzf, i, hiK, v, _, rfl⟩ := h1 z hzs
          exact ⟨hzf, i, hiK, v, rfl⟩
        · rintro ⟨hzf, i, hiK, v, rfl⟩
          exact h2 _ hzf ⟨i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩
      · rintro rfl
        exact ⟨apply (codeMap M A) t, mem_ran.mpr ⟨t, hPr⟩, hPr,
          fun z hz => by
            obtain ⟨hzf, i, hiK, v, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzf, i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩,
          fun z hzf ⟨i, hiK, v, _, hEq⟩ => mem_restrict.mpr ⟨hzf, i, hiK, v, hEq⟩⟩

/-- Let `H ⊆ ran (codeMap M A)` be `K₀`-homogeneous. For every `ξ ∈ ω₁^M`, the set of triples
`((ξ, η), μ)` whose code belongs to `H` is countable. -/
theorem fibre_countable {A H ξ : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (codeMap M A))
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair colouringBasis.{u} x y)
    (hξ1 : ξ ∈ aleph1In M) :
    IsCountableIn M (ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (codeMap M A) t ∈ H)
      (triples M)) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨_, hMapInj, hMapApply⟩ := codeMap_mem_and_inj hAM hATower
  let Tξ := ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (codeMap M A) t ∈ H)
    (triples M)
  obtain ⟨hTξM, hBndFM⟩ := fibre_and_bounds_mem hAM hATower hHM hHSub hξ1
  by_contra hUnc
  let BndF := ZFSet.sep (fun pr => ∃ t ∈ Tξ, ∃ K ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      pr = ZFSet.pair t (ZFSet.pair K s) ∧
      ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ ∧
        (∀ m ∈ apply A ξ, m ∉ K → m ∈ apply A μ) ∧
        (∀ K' ∈ K, ∃ m ∈ apply A ξ, m ∉ K' ∧ m ∉ apply A μ) ∧
        s = restrict (apply (codeMap M A) t) K)
    (ZFSet.prod Tξ (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})))
  have hBndFFunc : ZFSet.IsFunc Tξ (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})) BndF := by
    refine ⟨ZFSet.sep_subset, fun t ht => ?_⟩
    obtain ⟨htAll, η, hη1, μ, hμ1, htEq, _⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ξ', _, η', _, μ', _, htEq', h1, h2⟩ := mem_triples.mp htAll
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    obtain ⟨hξEq, rfl⟩ := ZFSet.pair_inj.mp h01
    subst hξEq
    have hξμ : ξ ∈ μ := (isOrdinal_aleph1In.mem hμ1).isTransitive _ h2 h1
    obtain ⟨N, hNW, hN⟩ := (hATower.2.2 ξ hξ1 μ hμ1 hξμ).1
    have hK0 : ∀ m ∈ apply A ξ, m ∉ insert N N → m ∈ apply A μ := fun m hm hmn => by
      have hmW := oca_tower_mem_omega hATower hξ1 hm
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
          (isOrdinal_omega.mem hmW) with hlt | rfl | hgt
      · exact hN m hm hlt
      · exact (hmn (ZFSet.mem_insert _ _)).elim
      · exact (hmn (ZFSet.mem_insert_of_mem _ hgt)).elim
    let S : Set Ordinal.{u} :=
      { rk | ∃ K ∈ ZFSet.omega.{u}, rk = K.rank ∧ ∀ m ∈ apply A ξ, m ∉ K → m ∈ apply A μ }
    obtain ⟨K, hKW, hKr, hKGood⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨(insert N N).rank, insert N N, isLimitOrdinal_omega.2.2 N hNW, rfl, hK0⟩
    have hKMin : ∀ K' ∈ K, ∃ m ∈ apply A ξ, m ∉ K' ∧ m ∉ apply A μ := fun K' hK' => by
      by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨K', isOrdinal_omega.isTransitive _ hKW hK', rfl, fun m hm hmn => hNo m hm hmn⟩
        (hKr ▸ ZFSet.rank_lt_of_mem hK')
    let s := restrict (apply (codeMap M A) t) K
    have hfBW := (ZFSet.pair_mem_prod.mp (hMapInj.1.1
      (pair_apply_mem (isFunction_of_isFunc hMapInj.1) ((dom_eq_of_isFunc hMapInj.1).symm ▸
        htAll)))).2
    have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp hfBW).2
    have hsIn : s ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨K, hKW,
      ⟨fun pr hpr => by
        obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hfFunc.1 hp')).2⟩,
       fun i hi => by
        obtain ⟨v, hiv, hu⟩ := hfFunc.2 i (isOrdinal_omega.isTransitive _ hKW hi)
        exact ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩, fun v' hv' =>
            hu v' (mem_restrict.mp hv').1⟩⟩⟩
    refine ⟨ZFSet.pair K s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht,
      ZFSet.pair_mem_prod.mpr ⟨hKW, hsIn⟩⟩, t, ht, K, hKW, s, hsIn, rfl, η, hη1, μ, hμ1, htEq,
      hKGood, hKMin, rfl⟩, fun u hu => ?_⟩
    obtain ⟨_, _, _, K', hK'W, s', _, hEq, η', _, μ', _, htEq'', hG', hM', hs'Eq⟩ :=
        ZFSet.mem_sep.mp hu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h01', rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq'')
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h01'
    have hKEq : K' = K := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hK'W)
          (isOrdinal_omega.mem hKW) with hlt | heq | hgt
      · obtain ⟨m, hm, hmK', hmμ⟩ := hKMin K' hlt
        exact (hmμ (hG' m hm hmK')).elim
      · exact heq
      · obtain ⟨m, hm, hmK, hmμ⟩ := hM' K hgt
        exact (hmμ (hKGood m hm hmK)).elim
    subst hKEq; rw [hs'Eq]
  have hCodCnt : IsCountableIn M (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})) :=
    isCountableIn_prod hW (finSeqs_mem_of_mem hW) isCountableIn_omega
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
        (finSeqs_mem_of_mem hW))
  obtain ⟨Ks, _, hFibUnc⟩ := pigeonhole_uncountable_to_countable hTξM
    (TransitiveModel.prod_mem hW (finSeqs_mem_of_mem hW)) hBndFM hUnc hCodCnt hBndFFunc
  -- Any uncountable set has at least two distinct elements.
  have hEx2 : ∃ t₁ ∈ ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ,
      ∃ t₂ ∈ ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ, t₁ ≠ t₂ := by
    by_contra hNo; push Not at hNo
    apply hFibUnc
    by_cases hE : ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ = ∅
    · rw [hE]; exact isCountableIn_empty
    · obtain ⟨t₀, ht₀⟩ : ∃ t₀, t₀ ∈ ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ := by
        by_contra h; push Not at h
        exact hE (ZFSet.ext fun z => ⟨fun hz => (h z hz).elim, fun hz =>
            (ZFSet.notMem_empty _ hz).elim⟩)
      have hEqSing : ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ = {t₀} := by
        ext z; rw [ZFSet.mem_singleton]
        exact ⟨fun hz => hNo z hz t₀ ht₀, fun hz => hz ▸ ht₀⟩
      rw [hEqSing]
      have ht₀M : t₀ ∈ M := hT hTξM (ZFSet.mem_sep.mp ht₀).1
      exact isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem ht₀M)
        (isFiniteIn_insert ht₀M (TransitiveModel.empty_mem M) isFiniteIn_empty)
  obtain ⟨t₁, ht₁F, t₂, ht₂F, htne⟩ := hEx2
  obtain ⟨ht₁Tξ, ht₁B⟩ := ZFSet.mem_sep.mp ht₁F
  obtain ⟨ht₂Tξ, ht₂B⟩ := ZFSet.mem_sep.mp ht₂F
  obtain ⟨_, _, _, K₁, hK₁W, s₁, _, hEq1, η₁, hη₁1, μ₁, hμ₁1, ht₁Eq, hG₁, _, hs₁Eq⟩ :=
    ZFSet.mem_sep.mp ht₁B
  obtain ⟨_, _, _, K₂, hK₂W, s₂, _, hEq2, η₂, hη₂1, μ₂, hμ₂1, ht₂Eq, hG₂, _, hs₂Eq⟩ :=
    ZFSet.mem_sep.mp ht₂B
  obtain ⟨rfl, hKs1⟩ := ZFSet.pair_inj.mp hEq1
  obtain ⟨rfl, hKs2⟩ := ZFSet.pair_inj.mp hEq2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hKs1.symm.trans hKs2)
  have ht₁All := (ZFSet.mem_sep.mp ht₁Tξ).1
  have ht₂All := (ZFSet.mem_sep.mp ht₂Tξ).1
  obtain ⟨_, _, _, _, _, _, ht₁', h1a, h1b⟩ := mem_triples.mp ht₁All
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  obtain ⟨_, _, _, _, _, _, ht₂', h2a, h2b⟩ := mem_triples.mp ht₂All
  obtain ⟨h02, rfl⟩ := ZFSet.pair_inj.mp (ht₂Eq.symm.trans ht₂')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h02
  have hc₁Eq : apply (codeMap M A) t₁ = tripleCode A ξ η₁ μ₁ :=
    ht₁Eq ▸ hMapApply ξ hξ1 η₁ hη₁1 μ₁ hμ₁1 h1a h1b
  have hc₂Eq : apply (codeMap M A) t₂ = tripleCode A ξ η₂ μ₂ :=
    ht₂Eq ▸ hMapApply ξ hξ1 η₂ hη₂1 μ₂ hμ₂1 h2a h2b
  have hc₁H : tripleCode A ξ η₁ μ₁ ∈ H := by
    rw [← hc₁Eq]; obtain ⟨_, _, _, _, _, _, hIn⟩ := ZFSet.mem_sep.mp ht₁Tξ; exact hIn
  have hc₂H : tripleCode A ξ η₂ μ₂ ∈ H := by
    rw [← hc₂Eq]; obtain ⟨_, _, _, _, _, _, hIn⟩ := ZFSet.mem_sep.mp ht₂Tξ; exact hIn
  have hcNe : tripleCode A ξ η₁ μ₁ ≠ tripleCode A ξ η₂ μ₂ := fun hEq => by
    obtain ⟨_, rfl, rfl⟩ := tripleCode_inj hAM hATower hξ1 hη₁1 hμ₁1 h1a h1b
      hξ1 hη₂1 hμ₂1 h2a h2b hEq
    exact htne (ht₁Eq.trans ht₂Eq.symm)
  have hS1 := tripleCode_mem_and_spec hAM hξ1 hη₁1 hμ₁1
  have hS2 := tripleCode_mem_and_spec hAM hξ1 hη₂1 hμ₂1
  have hF1 := ((TransitiveModel.mem_funsIn hW hW).mp hS1.1).2
  have hF2 := ((TransitiveModel.mem_funsIn hW hW).mp hS2.1).2
  have hPrefEq : restrict (tripleCode A ξ η₁ μ₁) K₁ =
      restrict (tripleCode A ξ η₂ μ₂) K₁ := by
    rw [← hc₁Eq, ← hc₂Eq, ← hs₁Eq, ← hs₂Eq]
  have hKill : ∀ {a₁ b₁ c₁ a₂ b₂ c₂ : ZFSet.{u}},
      (∀ m ∈ apply A ξ, m ∉ K₁ → m ∈ apply A c₁) →
      restrict (tripleCode A a₁ b₁ c₁) K₁ = restrict (tripleCode A a₂ b₂ c₂) K₁ →
      a₁ = ξ → a₂ = ξ → b₁ ∈ aleph1In M → c₁ ∈ aleph1In M → b₂ ∈ aleph1In M → c₂ ∈ aleph1In M →
      ¬ DirectedEdge (tripleCode A a₁ b₁ c₁) (tripleCode A a₂ b₂ c₂) := by
    intro a₁ b₁ c₁ a₂ b₂ c₂ hG hPr ha₁ ha₂ hb₁ hc₁ hb₂ hc₂ ⟨_, m, hmW, hm3, hm0⟩
    rw [ha₁] at hPr hm0
    rw [ha₂] at hPr hm3
    have hSa := tripleCode_mem_and_spec hAM hξ1 hb₁ hc₁
    have hSb := tripleCode_mem_and_spec hAM hξ1 hb₂ hc₂
    have hFa := ((TransitiveModel.mem_funsIn hW hW).mp hSa.1).2
    have hFb := ((TransitiveModel.mem_funsIn hW hW).mp hSb.1).2
    have hmU2 := (hSb.2 m hmW).2.2.2.mp (apply_eq_of_mem (isFunction_of_isFunc hFb) hm3)
    have hmW1 := (hSa.2 m hmW).1.mp (apply_eq_of_mem (isFunction_of_isFunc hFa) hm0)
    have hmK : m ∈ K₁ := by
      by_contra hnotK
      exact hmW1 (hG m hmU2.2.2 hnotK)
    have hInR2 : ZFSet.pair m (zfNat.{u} 3) ∈ restrict (tripleCode A ξ b₂ c₂) K₁ :=
      mem_restrict.mpr ⟨hm3, m, hmK, zfNat 3, rfl⟩
    have hIn1 : ZFSet.pair m (zfNat.{u} 3) ∈ tripleCode A ξ b₁ c₁ :=
      (mem_restrict.mp (hPr.symm ▸ hInR2)).1
    exact hmW1 ((hSa.2 m hmW).2.2.2.mp (apply_eq_of_mem (isFunction_of_isFunc hFa) hIn1)).1
  rcases (openPair_colouringBasis_iff hS1.1 hS2.1).mp (hHHom _ hc₁H _ hc₂H hcNe) with hE | hE
  · exact hKill hG₁ hPrefEq rfl rfl hη₁1 hμ₁1 hη₂1 hμ₂1 hE
  · exact hKill hG₂ hPrefEq.symm rfl rfl hη₂1 hμ₂1 hη₁1 hμ₁1 hE

end TopologyByExample.Forcing.NSVColouring
