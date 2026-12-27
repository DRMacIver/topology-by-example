/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.MartinAxiom.Unions
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Martin's axiom and unbounded families

Hechler's poset adds a function eventually above every member of a family. So Martin's axiom for
`ℵ₁` dense sets implies `𝔟 > ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section Consequences

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! #### `MA(ℵ₁)` implies `𝔟 > ℵ₁` -/

/-- Hechler forcing poset `H(ℱ)` for a family `ℱ ⊆ ω^ω` in `M`. -/
private def hechlerPoset (M : Set ZFSet.{u}) [TransitiveModel M] {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M) : ForcingPoset M where
  P := ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ)
  le := ZFSet.sep (fun pr =>
      ∃ s' ∈ finSeqs ZFSet.omega, ∃ A' ∈ finSubsetsIn M ℱ,
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        pr = ZFSet.pair (ZFSet.pair s' A') (ZFSet.pair s A) ∧
        s ⊆ s' ∧ A ⊆ A' ∧ ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A, apply f k ⊆ apply s' k)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ))
      (ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ)))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)
    (finSubsetsIn_mem hℱM)
  le_mem := by
    have hFS := finSeqs_mem_of_mem (M := M) TransitiveModel.omega_mem
    have hFℱ := finSubsetsIn_mem (M := M) hℱM
    have hPM := TransitiveModel.prod_mem hFS hFℱ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 3, ∃ p ∈ ρ 3, ρ 0 = ZFSet.pair p' p ∧
          ∃ s' ∈ ρ 1, ∃ A' ∈ ρ 2, p' = ZFSet.pair s' A' ∧
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, p = ZFSet.pair s A ∧
          (∀ z ∈ s, z ∈ s') ∧ (∀ f ∈ A, f ∈ A') ∧
          ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A,
            ∀ y ∈ ran f, ZFSet.pair k y ∈ f →
              ∀ z ∈ ran s', ZFSet.pair k z ∈ s' → ∀ w ∈ y, w ∈ z) :=
      PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball_dom 3 ((PureDelta0.mem_dom 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
                  (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 3 0 7).imp
                    (PureDelta0.ball 1 (PureDelta0.mem 0 1)))))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [finSeqs ZFSet.omega, finSubsetsIn M ℱ,
       ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hFS
        · exact hFℱ
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨p', _, p, _, hpr, s', hs', A', hA', hp', s, hs, A, hA, hp, hss, hAA, hDom⟩
        refine ⟨s', hs', A', hA', s, hs, A, hA, hp' ▸ hp ▸ hpr, hss, hAA,
          fun k hks' hks f hfA => ?_⟩
        obtain ⟨n', hn'W, hs'F⟩ := mem_finSeqs.mp hs'
        have hfF := (mem_omegaFunsIn.mp (hℱSub (((mem_finSubsetsIn hℱM).mp hA).2.1 hfA))).2
        have hkW : k ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ hn'W
          ((dom_eq_of_isFunc hs'F) ▸ hks')
        have hfk := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hkW)
        have hs'k := pair_apply_mem (isFunction_of_isFunc hs'F) hks'
        exact hDom k hks' hks f hfA _ (mem_ran.mpr ⟨k, hfk⟩) hfk _ (mem_ran.mpr ⟨k, hs'k⟩) hs'k
      · rintro ⟨s', hs', A', hA', s, hs, A, hA, hpr, hss, hAA, hDom⟩
        refine ⟨ZFSet.pair s' A', ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩,
          ZFSet.pair s A, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, hpr,
          s', hs', A', hA', rfl, s, hs, A, hA, rfl, hss, hAA,
          fun k hks' hks f hfA y _ hky z _ hkz => ?_⟩
        obtain ⟨_, _, hs'F⟩ := mem_finSeqs.mp hs'
        have hfF := (mem_omegaFunsIn.mp (hℱSub (((mem_finSubsetsIn hℱM).mp hA).2.1 hfA))).2
        rw [← apply_eq_of_mem (isFunction_of_isFunc hfF) hky,
          ← apply_eq_of_mem (isFunction_of_isFunc hs'F) hkz]
        exact hDom k hks' hks f hfA)
      (TransitiveModel.prod_mem hPM hPM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
        ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩⟩,
     (mem_finSubsetsIn hℱM).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩
  le_refl p hp := by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, s, hs, A, hA, s, hs, A, hA, rfl,
      fun _ h => h, fun _ h => h, fun _ hk hnot => (hnot hk).elim⟩
  le_trans p q r hpq hqr := by
    obtain ⟨_, s'', hs'', A'', hA'', s', hs', A', hA', h1, hss1, hAA1, hN1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, s'2, _, A'2, _, s, hs, A, hA, h2, hss2, hAA2, hN2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, hpqE⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨hqrE, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpqE.symm.trans hqrE)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', hA''⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩⟩,
      s'', hs'', A'', hA'', s, hs, A, hA, rfl,
      fun z hz => hss1 (hss2 hz), fun f hf => hAA1 (hAA2 hf), fun k hks'' hks f hfA => ?_⟩
    by_cases hks' : k ∈ dom s'
    · obtain ⟨_, _, hs'F⟩ := mem_finSeqs.mp hs'
      obtain ⟨_, _, hs''F⟩ := mem_finSeqs.mp hs''
      have hApp : apply s'' k = apply s' k := apply_eq_of_mem (isFunction_of_isFunc hs''F)
        (hss1 (pair_apply_mem (isFunction_of_isFunc hs'F) hks'))
      rw [hApp]; exact hN2 k hks' hks f hfA
    · exact hN1 k hks'' hks' f (hAA2 hfA)
  le_one p hp := by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    have h0s : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩⟩
    have h0A : (∅ : ZFSet.{u}) ∈ finSubsetsIn M ℱ := (mem_finSubsetsIn hℱM).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0s, h0A⟩⟩,
      s, hs, A, hA, ∅, h0s, ∅, h0A, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ f hf => (ZFSet.notMem_empty _ hf).elim⟩

private theorem hechlerPoset_le_iff {ℱ s' A' s A : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M)
    (hs' : s' ∈ finSeqs ZFSet.omega) (hA' : A' ∈ finSubsetsIn M ℱ)
    (hs : s ∈ finSeqs ZFSet.omega) (hA : A ∈ finSubsetsIn M ℱ) :
    (hechlerPoset M hℱM hℱSub).Le (ZFSet.pair s' A') (ZFSet.pair s A) ↔
      s ⊆ s' ∧ A ⊆ A' ∧ ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A, apply f k ⊆ apply s' k := by
  rw [ForcingPoset.Le]; simp only [hechlerPoset]
  constructor
  · intro hle
    obtain ⟨_, s'1, _, A'1, _, s1, _, A1, _, hEq, hss, hAA, hNew⟩ := ZFSet.mem_sep.mp hle
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hss, hAA, hNew⟩
  · rintro ⟨hss, hAA, hNew⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩⟩,
      s', hs', A', hA', s, hs, A, hA, rfl, hss, hAA, hNew⟩

/-- Every finite sequence `s` extends to a finite sequence `s'` with `n ∈ dom s'` which is above
each `f ∈ A` at the new coordinates. -/
private theorem hechler_extend_seq {ℱ s A n : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M)
    (hs : s ∈ finSeqs ZFSet.omega) (hA : A ∈ finSubsetsIn M ℱ) (hnW : n ∈ ZFSet.omega) :
    ∃ s' ∈ finSeqs ZFSet.omega, n ∈ dom s' ∧ s ⊆ s' ∧
      ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A, apply f k ⊆ apply s' k := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  by_cases hnm : n ∈ m
  · exact ⟨s, hs, (dom_eq_of_isFunc hsF).symm ▸ hnm, fun _ h => h, fun _ h h' => (h' h).elim⟩
  · have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hFS := finSeqs_mem_of_mem (M := M) hW
    have hsM : s ∈ M := TransitiveModel.trans hFS hs
    obtain ⟨hAM, hASub, hAFin⟩ := (mem_finSubsetsIn hℱM).mp hA
    have hmSubN : m ⊆ n := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hmW)
          (isOrdinal_omega.mem hnW) with hlt | rfl | hgt
      · exact (isOrdinal_omega.mem hnW).isTransitive _ hlt
      · exact fun _ h => h
      · exact (hnm hgt).elim
    let m' := insert n n
    have hm'W : m' ∈ ZFSet.omega := ZFSet.omega_succ hnW
    have hm'M : m' ∈ M := TransitiveModel.trans hW hm'W
    have hmSubM' : m ⊆ m' := fun j hj => ZFSet.mem_insert_of_mem _ (hmSubN hj)
    have hVal (j : ZFSet.{u}) (hjW : j ∈ ZFSet.omega) :
        ZFSet.sUnion (ZFSet.sep (fun y => ∃ f ∈ A, ZFSet.pair j y ∈ f) ZFSet.omega) ∈
          ZFSet.omega := by
      let Y := ZFSet.sep (fun y => ∃ f ∈ A, ZFSet.pair j y ∈ f) ZFSet.omega
      have hYM : Y ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ f ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ f) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
        have hD1 := hRaw.toDefinable1 (M := M) [A, j] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact hAM
          · exact TransitiveModel.trans hW hjW)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hW
      have hYFin : IsFiniteIn M Y := by
        obtain ⟨k, g, hgM, hgBij⟩ := hAFin
        let h := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ y ∈ Y, pr = ZFSet.pair i y ∧
            ∃ f ∈ A, ZFSet.pair i f ∈ g ∧ ZFSet.pair j y ∈ f) (ZFSet.prod (zfNat.{u} k) Y)
        have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
        have hhM : h ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ i ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair i y ∧
                ∃ f ∈ ρ 3, ZFSet.pair i f ∈ ρ 4 ∧ ZFSet.pair (ρ 5) y ∈ f) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 8 1 0)))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, Y, A, g, j] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl
            · exact hkM
            · exact hYM
            · exact hAM
            · exact hgM
            · exact TransitiveModel.trans hW hjW)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hkM hYM)
        have hhFunc : ZFSet.IsFunc (zfNat.{u} k) Y h := by
          refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
          obtain ⟨f, hif, _⟩ := hgBij.1.1.2 i hi
          have hfA : f ∈ A := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hif)).2
          have hfF := (mem_omegaFunsIn.mp (hℱSub (hASub hfA))).2
          obtain ⟨y, hjy, hu⟩ := hfF.2 j hjW
          have hyY : y ∈ Y := ZFSet.mem_sep.mpr
            ⟨(ZFSet.pair_mem_prod.mp (hfF.1 hjy)).2, f, hfA, hjy⟩
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hyY⟩,
            i, hi, y, hyY, rfl, f, hfA, hif, hjy⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hpq, f', _, hif', hjy'⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          have hfEq : f' = f := (isFunction_of_isFunc hgBij.1.1).2 i f' f hif' hif
          exact hu y' (hfEq ▸ hjy')
        have hEqY : Y = ran h := by
          ext y; rw [mem_ran]; constructor
          · intro hy
            obtain ⟨_, f, hfA, hjy⟩ := ZFSet.mem_sep.mp hy
            obtain ⟨i, hi, hif⟩ := hgBij.2.2 f hfA
            exact ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
              i, hi, y, hy, rfl, f, hfA, hif, hjy⟩⟩
          · rintro ⟨i, hiy⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hiy)).2
        rw [hEqY]
        exact isFiniteIn_ran_of_finSeq hhM hhFunc
      exact sUnion_finSubset_omega_mem ((mem_finSubsetsIn hW).mpr ⟨hYM, ZFSet.sep_subset, hYFin⟩)
    let s' := ZFSet.sep (fun pr => ∃ j ∈ m', ∃ y ∈ ZFSet.omega, pr = ZFSet.pair j y ∧
        ((j ∈ m ∧ ZFSet.pair j y ∈ s) ∨
         (j ∉ m ∧ (∀ z ∈ y, ∃ f ∈ A, ∃ v ∈ ZFSet.omega, ZFSet.pair j v ∈ f ∧ z ∈ v) ∧
           (∀ f ∈ A, ∀ v ∈ ZFSet.omega, ZFSet.pair j v ∈ f → ∀ z ∈ v, z ∈ y))))
      (ZFSet.prod m' ZFSet.omega)
    have hs'F : ZFSet.IsFunc m' ZFSet.omega s' := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      have hjW : j ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ hm'W hj
      by_cases hjm : j ∈ m
      · obtain ⟨y, hjy, hu⟩ := hsF.2 j hjm
        have hyW : y ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hsF.1 hjy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hyW⟩,
          j, hj, y, hyW, rfl, Or.inl ⟨hjm, hjy⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨_, hjy'⟩ | ⟨hNot, _⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact hu y' hjy'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNot hjm).elim
      · let y₀ := ZFSet.sUnion (ZFSet.sep (fun v => ∃ f ∈ A, ZFSet.pair j v ∈ f) ZFSet.omega)
        have hy₀W : y₀ ∈ ZFSet.omega := hVal j hjW
        refine ⟨y₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hy₀W⟩,
          j, hj, y₀, hy₀W, rfl, Or.inr ⟨hjm,
            fun z hz => let ⟨v, hv, hzv⟩ := ZFSet.mem_sUnion.mp hz
              let ⟨hvW, f, hfA, hjv⟩ := ZFSet.mem_sep.mp hv; ⟨f, hfA, v, hvW, hjv, hzv⟩,
            fun f hfA v hvW hjv z hzv => ZFSet.mem_sUnion.mpr
              ⟨v, ZFSet.mem_sep.mpr ⟨hvW, f, hfA, hjv⟩, hzv⟩⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨hIn, _⟩ | ⟨_, h1, h2⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hjm hIn).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          ext z; simp only [y₀, ZFSet.mem_sUnion, ZFSet.mem_sep]
          exact ⟨fun hz => let ⟨f, hfA, v, hvW, hjv, hzv⟩ := h1 z hz
              ⟨v, ⟨hvW, f, hfA, hjv⟩, hzv⟩,
            fun ⟨v, ⟨hvW, f, hfA, hjv⟩, hzv⟩ => h2 f hfA v hvW hjv z hzv⟩
    have hs'In : s' ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨m', hm'W, hs'F⟩
    refine ⟨s', hs'In, (dom_eq_of_isFunc hs'F).symm ▸ ZFSet.mem_insert _ _, fun pr hpr => ?_,
      fun k hks' hks f hfA => ?_⟩
    · obtain ⟨j, hjm, y, hyW, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmSubM' hjm, hyW⟩,
        j, hmSubM' hjm, y, hyW, rfl, Or.inl ⟨hjm, hpr⟩⟩
    · have hkM' : k ∈ m' := (dom_eq_of_isFunc hs'F) ▸ hks'
      have hkW : k ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ hm'W hkM'
      have hkm : k ∉ m := fun h => hks ((dom_eq_of_isFunc hsF).symm ▸ h)
      have hPair := pair_apply_mem (isFunction_of_isFunc hs'F) hks'
      obtain ⟨_, _, _, _, _, hpq, ⟨hIn, _⟩ | ⟨_, _, h2⟩⟩ := ZFSet.mem_sep.mp hPair
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hkm hIn).elim
      · obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq
        have hfF := (mem_omegaFunsIn.mp (hℱSub (hASub hfA))).2
        have hfk := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hkW)
        have hfvW : apply f k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hfF.1 hfk)).2
        exact hEq ▸ h2 f hfA (apply f k) hfvW hfk

/-- Two families `𝒟₁, 𝒟₂ ∈ M` of size at most `ℵ₁`: the sets of conditions `(s, A)` with `f ∈ A`,
for `f ∈ ℱ`, and the sets of conditions `(s, A)` with `n ∈ dom s`, for `n ∈ ω`. -/
private theorem hechler_dense_parts {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱInj : HasInjectionIn M ℱ (aleph1In M)) (hℱSub : ℱ ⊆ omegaFunsIn M) :
    let poset := hechlerPoset M hℱM hℱSub
    ∃ 𝒟₁ ∈ M, ∃ 𝒟₂ ∈ M, HasInjectionIn M 𝒟₁ (aleph1In M) ∧ HasInjectionIn M 𝒟₂ (aleph1In M) ∧
      (∀ f ∈ ℱ, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ f ∈ A) poset.P ∈ 𝒟₁) ∧
      (∀ n ∈ ZFSet.omega, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ n ∈ dom s) poset.P ∈ 𝒟₂) ∧
      (∀ D ∈ 𝒟₁, ∃ f ∈ ℱ, ∀ p ∈ poset.P,
        (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D) ∧
      (∀ D ∈ 𝒟₂, ∃ n ∈ ZFSet.omega, ∀ p ∈ poset.P,
        (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D) := by
  let poset := hechlerPoset M hℱM hℱSub
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := finSubsetsIn_mem (M := M) hℱM
  let Df (f : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) poset.P
  let En (n : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ n ∈ dom s) poset.P
  let 𝒟₁ := ZFSet.sep (fun D => ∃ f ∈ ℱ,
      (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  let 𝒟₂ := ZFSet.sep (fun D => ∃ n ∈ ZFSet.omega,
      (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  have h𝒟₁M : 𝒟₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ f ∈ A) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ f ∈ A) → p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0)))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hℱM
        · exact hFS
        · exact hFℱ
        · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have h𝒟₂M : 𝒟₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 3 1))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 3 1)))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hW
        · exact hFS
        · exact hFℱ
        · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have hDfMem : ∀ f ∈ ℱ, Df f ∈ 𝒟₁ := by
    intro f hfℱ
    have hM : Df f ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ A) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 5 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, finSubsetsIn M ℱ, f]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hℱM hfℱ)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, f, hfℱ, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hEnMem : ∀ n ∈ ZFSet.omega, En n ∈ 𝒟₂ := by
    intro n hnW
    have hM : En n ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ dom s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 5 1)))
      have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, finSubsetsIn M ℱ, n]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hW hnW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, n, hnW, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hSurj1 : HasSurjectionIn M ℱ 𝒟₁ := by
    let g := ZFSet.sep (fun pr => ∃ f ∈ ℱ, ∃ D ∈ 𝒟₁, pr = ZFSet.pair f D ∧
        (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D)) (ZFSet.prod ℱ 𝒟₁)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ f ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair f D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ f ∈ A) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0)))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ℱ, 𝒟₁, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hℱM
          · exact h𝒟₁M
          · exact hFS
          · exact hFℱ
          · exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hℱM h𝒟₁M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Df f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hDfMem f hf⟩,
        f, hf, Df f, hDfMem f hf, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, f, hf, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨f, hf, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hD⟩, f, hf, D, hD, rfl, h1, h2⟩⟩
  have hSurj2 : HasSurjectionIn M ZFSet.omega 𝒟₂ := by
    let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ D ∈ 𝒟₂, pr = ZFSet.pair n D ∧
        (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D)) (ZFSet.prod ZFSet.omega 𝒟₂)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 4 1))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 4 1)))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega, 𝒟₂, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hW
          · exact h𝒟₂M
          · exact hFS
          · exact hFℱ
          · exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW h𝒟₂M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun D hD => ?_⟩
    · refine ⟨En n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hEnMem n hn⟩,
        n, hn, En n, hEnMem n hn, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, n, hn, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hD⟩, n, hn, D, hD, rfl, h1, h2⟩⟩
  exact ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M,
    hasInjectionIn_trans h𝒟₁M hℱM hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₁M hℱM hSurj1) hℱInj,
    hasInjectionIn_trans h𝒟₂M hW hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₂M hW hSurj2)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)),
    hDfMem, hEnMem,
    fun D hD => let ⟨_, f, hf, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨f, hf, h2⟩,
    fun D hD => let ⟨_, n, hn, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨n, hn, h2⟩⟩

/-- A family `𝒟 ∈ M` of at most `ℵ₁` dense sets which contains the set of `(s, A)` with `f ∈ A` for
each `f ∈ ℱ` and the set of `(s, A)` with `n ∈ dom s` for each `n ∈ ω`. -/
private theorem hechler_dense_family {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱInj : HasInjectionIn M ℱ (aleph1In M)) (hℱSub : ℱ ⊆ omegaFunsIn M) :
    let poset := hechlerPoset M hℱM hℱSub
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, poset.IsDense D) ∧
      (∀ f ∈ ℱ, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ f ∈ A) poset.P ∈ 𝒟) ∧
      (∀ n ∈ ZFSet.omega, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ n ∈ dom s) poset.P ∈ 𝒟) := by
  let poset := hechlerPoset M hℱM hℱSub
  obtain ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M, hInj1, hInj2, hDfMem, hEnMem, hSpec1, hSpec2⟩ :=
    hechler_dense_parts hℱM hℱInj hℱSub
  refine ⟨𝒟₁ ∪ 𝒟₂, TransitiveModel.union_mem h𝒟₁M h𝒟₂M,
    hasInjectionIn_union_aleph1 h𝒟₁M h𝒟₂M hInj1 hInj2,
    fun D hD => ?_, fun f hf => ZFSet.mem_union.mpr (Or.inl (hDfMem f hf)),
    fun n hn => ZFSet.mem_union.mpr (Or.inr (hEnMem n hn))⟩
  rcases ZFSet.mem_union.mp hD with hD1 | hD2
  · obtain ⟨f, hfℱ, h2⟩ := hSpec1 D hD1
    intro p hp
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hAM, hASub, hAFin⟩ := (mem_finSubsetsIn hℱM).mp hA
    have hA' : insert f A ∈ finSubsetsIn M ℱ :=
      (mem_finSubsetsIn hℱM).mpr ⟨TransitiveModel.insert_mem (TransitiveModel.trans hℱM hfℱ) hAM,
        fun g hg => (ZFSet.mem_insert_iff.mp hg).elim (fun h => h ▸ hfℱ) (fun h => hASub h),
        isFiniteIn_insert (TransitiveModel.trans hℱM hfℱ) hAM hAFin⟩
    exact ⟨ZFSet.pair s (insert f A),
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hA'⟩) ⟨s, hs, insert f A, hA', rfl, ZFSet.mem_insert _ _⟩,
      (hechlerPoset_le_iff hℱM hℱSub hs hA' hs hA).mpr
        ⟨fun _ h => h, fun g hg => ZFSet.mem_insert_of_mem _ hg, fun _ h h' => (h' h).elim⟩⟩
  · obtain ⟨n, hnW, h2⟩ := hSpec2 D hD2
    intro p hp
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨s', hs', hns', hss', hDom⟩ := hechler_extend_seq hℱM hℱSub hs hA hnW
    exact ⟨ZFSet.pair s' A,
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs', hA⟩) ⟨s', hs', A, hA, rfl, hns'⟩,
      (hechlerPoset_le_iff hℱM hℱSub hs' hA hs hA).mpr ⟨hss', fun _ h => h, hDom⟩⟩

/-- Martin's axiom for `ℵ₁` dense sets implies `¬ (𝔟 = ℵ₁)`, that is, `𝔟 > ℵ₁`. -/
theorem martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ BoundingNumberEqAleph1In M := by
  rintro ⟨ℱ, hℱM, hℱInj, hℱSub, hℱUnb⟩
  let poset := hechlerPoset M hℱM hℱSub
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := finSubsetsIn_mem (M := M) hℱM
  have hCCC : HasCCC M poset :=
    hasCCC_of_first_coord_compat poset hFS hFℱ isCountableIn_finSeqs_omega
      (fun _ h => h) fun s hs A₁ hA₁ A₂ hA₂ _ _ => by
        obtain ⟨hA₁M, hA₁Sub, hA₁Fin⟩ := (mem_finSubsetsIn hℱM).mp hA₁
        obtain ⟨hA₂M, hA₂Sub, hA₂Fin⟩ := (mem_finSubsetsIn hℱM).mp hA₂
        have hU : A₁ ∪ A₂ ∈ finSubsetsIn M ℱ :=
          (mem_finSubsetsIn hℱM).mpr ⟨TransitiveModel.union_mem hA₁M hA₂M,
            fun f hf => (ZFSet.mem_union.mp hf).elim (fun h => hA₁Sub h) (fun h => hA₂Sub h),
            isFiniteIn_union hA₁M hA₂M hA₁Fin hA₂Fin⟩
        exact ⟨ZFSet.pair s (A₁ ∪ A₂), ZFSet.pair_mem_prod.mpr ⟨hs, hU⟩,
          (hechlerPoset_le_iff hℱM hℱSub hs hU hs hA₁).mpr
            ⟨fun _ h => h, fun f hf => ZFSet.mem_union.mpr (Or.inl hf), fun _ h h' => (h' h).elim⟩,
          (hechlerPoset_le_iff hℱM hℱSub hs hU hs hA₂).mpr
            ⟨fun _ h => h, fun f hf => ZFSet.mem_union.mpr (Or.inr hf), fun _ h h' => (h' h).elim⟩⟩
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (TransitiveModel.prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_prod_map hFS hFℱ hω1M hω1M
        (hasInjectionIn_trans hFS hW hω1M isCountableIn_finSeqs_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_finSubsetsIn hℱM hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
          hℱInj))
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDf, hEn⟩ := hechler_dense_family hℱM hℱInj hℱSub
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let g := ZFSet.sep (fun pr => ∃ p ∈ H, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
      p = ZFSet.pair s A ∧ pr ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 1))))
    have hD1 := hRaw.toDefinable1 (M := M) [H, finSeqs ZFSet.omega, finSubsetsIn M ℱ]
      (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hHM
      · exact hFS
      · exact hFℱ)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
  have hgFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨p, hpH, hpE⟩ := hHMeet _ (hEn n hnW)
    obtain ⟨_, s, hs, A, hA, rfl, hns⟩ := ZFSet.mem_sep.mp hpE
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
    have hny := pair_apply_mem (isFunction_of_isFunc hsF) hns
    have hyW : apply s n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hsF.1 hny)).2
    refine ⟨apply s n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hyW⟩,
      ZFSet.pair s A, hpH, s, hs, A, hA, rfl, hny⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, hp'H, s', hs', A', hA', rfl, hny'⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨p₂, hp₂H, hp₂1, hp₂2⟩ := hHDir _ hpH _ hp'H
    obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
    have hle1 := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs hA).mp hp₂1
    have hle2 := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs' hA').mp hp₂2
    obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
    exact (isFunction_of_isFunc hs₂F).2 n y' (apply s n) (hle2.1 hny') (hle1.1 hny)
  obtain ⟨f, hfℱ, hNotDom⟩ := hℱUnb g (mem_omegaFunsIn.mpr ⟨hgM, hgFunc⟩)
  apply hNotDom
  obtain ⟨p₀, hp₀H, hp₀D⟩ := hHMeet _ (hDf f hfℱ)
  obtain ⟨_, s₀, hs₀, A₀, hA₀, rfl, hfA₀⟩ := ZFSet.mem_sep.mp hp₀D
  obtain ⟨N, hNW, hs₀F⟩ := mem_finSeqs.mp hs₀
  refine ⟨N, hNW, fun n hnW hNn => ?_⟩
  obtain ⟨p₁, hp₁H, hp₁E⟩ := hHMeet _ (hEn n hnW)
  obtain ⟨_, s₁, hs₁, A₁, hA₁, rfl, hns₁⟩ := ZFSet.mem_sep.mp hp₁E
  obtain ⟨p₂, hp₂H, hp₂₀, hp₂₁⟩ := hHDir _ hp₀H _ hp₁H
  obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
  have hle₀ := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs₀ hA₀).mp hp₂₀
  have hle₁ := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs₁ hA₁).mp hp₂₁
  have hns₂ : n ∈ dom s₂ := let ⟨y, hy⟩ := mem_dom.mp hns₁; mem_dom.mpr ⟨y, hle₁.1 hy⟩
  have hnNot : n ∉ dom s₀ := fun h => ZFSet.mem_irrefl n (hNn ((dom_eq_of_isFunc hs₀F) ▸ h))
  obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
  have hs₂n := pair_apply_mem (isFunction_of_isFunc hs₂F) hns₂
  have hgnEq : apply g n = apply s₂ n := apply_eq_of_mem (isFunction_of_isFunc hgFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2⟩,
      ZFSet.pair s₂ A₂, hp₂H, s₂, hs₂, A₂, hA₂, rfl, hs₂n⟩)
  rw [hgnEq]; exact hle₀.2.2 n hns₂ hnNot f hfA₀

end Consequences

end TopologyByExample.Forcing
