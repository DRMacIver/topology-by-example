/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Trees of positive measure are definable

Being a pruned tree and having positive measure are expressed by bounded formulas.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `PureDelta0` predicate for `dom (ρ s) = ρ n`. -/
theorem rnd_pureDelta0_domEq (s n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ s) = ρ n) :=
  ((PureDelta0.ball n (PureDelta0.mem_dom 0 (s + 1))).and
    (PureDelta0.ball_dom s (PureDelta0.mem 0 (n + 1)))).of_iff fun ρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
      fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- `PureDelta0` characterization of `rndIsPrunedTree T` for `T ⊆ rndBinSeqs`. -/
theorem rnd_pureDelta0_isPrunedTree :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∅ ∈ ρ 0 ∧
      (∀ s ∈ ρ 0, ∀ m ∈ ρ 1, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ ρ 0, dom r = m ∧ r ⊆ s) ∧
      (∀ s ∈ ρ 0, ∀ n ∈ ρ 1, dom s = n →
        ∃ t ∈ ρ 0, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
          n ∈ dom t ∧ s ⊆ t)) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∅ ∈ ρ 0) :=
    PureDelta0.bex 0 (PureDelta0.isEmpty 0) |>.of_iff fun ρ =>
      ⟨fun ⟨e, he0, heE⟩ => heE ▸ he0, fun h => ⟨∅, h, rfl⟩⟩
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 0, ∀ m ∈ ρ 1, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ ρ 0, dom r = m ∧ r ⊆ s) :=
    PureDelta0.ball 0 (PureDelta0.ball 2
      ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).imp
        (PureDelta0.bex 2 ((rnd_pureDelta0_domEq 0 1).and (PureDelta0.subset 0 2)))))
  have h3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 0, ∀ n ∈ ρ 1, dom s = n →
        ∃ t ∈ ρ 0, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
          n ∈ dom t ∧ s ⊆ t) :=
    PureDelta0.ball 0 (PureDelta0.ball 2
      ((rnd_pureDelta0_domEq 1 0).imp
        (PureDelta0.bex 2
          ((PureDelta0.ball_dom 0 ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).and
            ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
              ((PureDelta0.mem_dom 1 0).and (PureDelta0.subset 2 0)))))))
  exact h1.and (h2.and h3)

/-- Equivalence between `rndIsPrunedTree T` (for `T ⊆ rndBinSeqs`) and the `PureDelta0` version. -/
theorem rnd_isPrunedTree_iff_delta0 {T : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs) :
    rndIsPrunedTree T ↔
      (∅ ∈ T ∧
      (∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
      (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
        ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
          n ∈ dom t ∧ s ⊆ t)) := by
  constructor
  · rintro ⟨⟨_, hPref⟩, hEmpty, hExt⟩
    refine ⟨hEmpty, fun s hs m hm hSub => ⟨restrict s m, hPref s hs m hm hSub, ?_, ?_⟩,
      fun s hs n hn hDom => ?_⟩
    · ext x; simp only [mem_dom, mem_restrict]; constructor
      · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
      · intro hx
        obtain ⟨y, hxy⟩ := mem_dom.mp (hSub x hx)
        exact ⟨y, hxy, x, hx, y, rfl⟩
    · intro pr hpr; exact (mem_restrict.mp hpr).1
    · obtain ⟨b, hb2, hInsT⟩ := hExt s hs
      rw [hDom] at hInsT
      refine ⟨insert (ZFSet.pair n b) s, hInsT, ?_, ?_, ?_,
        fun x hx => ZFSet.mem_insert_of_mem _ hx⟩
      · intro i hi
        obtain ⟨y, hiy⟩ := mem_dom.mp hi
        rcases ZFSet.mem_insert_iff.mp hiy with hp | hOld
        · exact Or.inr (ZFSet.pair_inj.mp hp).1
        · exact Or.inl (hDom ▸ mem_dom.mpr ⟨y, hOld⟩)
      · intro i hi
        obtain ⟨y, hiy⟩ := mem_dom.mp (hDom.symm ▸ hi)
        exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hiy⟩
      · exact mem_dom.mpr ⟨b, ZFSet.mem_insert _ _⟩
  · rintro ⟨hEmpty, hPref, hExt⟩
    refine ⟨⟨hTSub, fun s hs m hm hSub => ?_⟩, hEmpty, fun s hs => ?_⟩
    · obtain ⟨r, hrT, hDomR, hrSub⟩ := hPref s hs m hm hSub
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hTSub hs)
      obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp (hTSub hrT)
      have hEq : restrict s m = r := by
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprS, x, hx, y, rfl⟩
          obtain ⟨y', hxy'⟩ := mem_dom.mp (hDomR.symm ▸ hx)
          have hxy'S := hrSub hxy'
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hsF.2 x (dom_eq_of_isFunc hsF ▸ mem_dom.mpr ⟨y, hprS⟩)
            exact (hzu y hprS).trans (hzu y' hxy'S).symm
          exact hyEq ▸ hxy'
        · intro hprR
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hprR)
          exact ⟨hrSub hprR, x, hDomR ▸ dom_eq_of_isFunc hrF ▸ hx, y, rfl⟩
      exact hEq ▸ hrT
    · obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp (hTSub hs)
      have hDom : dom s = n := dom_eq_of_isFunc hsF
      obtain ⟨t, htT, hDomSub, hSubDom, hnDom, hsSub⟩ := hExt s hs n hn hDom
      obtain ⟨_, _, htF⟩ := mem_finSeqs.mp (hTSub htT)
      obtain ⟨b, hnb⟩ := mem_dom.mp hnDom
      have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2
      have hEq : insert (ZFSet.pair n b) s = t := by
        ext pr; rw [ZFSet.mem_insert_iff]; constructor
        · rintro (rfl | hprS)
          · exact hnb
          · exact hsSub hprS
        · intro hprT
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hprT)
          have hxDom : x ∈ dom t := dom_eq_of_isFunc htF ▸ hx
          rcases hDomSub x hxDom with hxn | rfl
          · right
            obtain ⟨y', hxy'⟩ := mem_dom.mp (hDom.symm ▸ hxn)
            have hxy'T := hsSub hxy'
            have hyEq : y = y' := by
              obtain ⟨z, _, hzu⟩ := htF.2 x hx
              exact (hzu y hprT).trans (hzu y' hxy'T).symm
            exact hyEq ▸ hxy'
          · left
            have hyEq : y = b := by
              obtain ⟨z, _, hzu⟩ := htF.2 x hx
              exact (hzu y hprT).trans (hzu b hnb).symm
            rw [hyEq]
      exact ⟨b, hb2, hDom.symm ▸ hEq ▸ htT⟩

/-- `PureDelta0` predicate for the level-`k` lower-measure bound on a tree `ρ 1` (`k` at `ρ 0`,
`T` at `ρ 1`, `ω` at `ρ 2`, `rndBinSeqs` at `ρ 3`, `W` at `ρ 4`, `FSet` at `ρ 5`). -/
theorem rnd_pureDelta0_hasK :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 2, ∃ f ∈ ρ 5,
        (∀ pr ∈ f, ∃ s ∈ ρ 3, ∃ y ∈ ρ 4, pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ρ 2, ∃ t ∈ ρ 1, y = ZFSet.pair a t ∧ (a ∈ ρ 0 ∨ a = ρ 0) ∧ dom t = n) ∧
        (∀ s ∈ ρ 3, dom s = n → ∃ y ∈ ρ 4, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ ρ 3, ∀ y₁ ∈ ρ 4, ∀ y₂ ∈ ρ 4,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ ρ 3, ∀ s₂ ∈ ρ 3, ∀ y ∈ ρ 4,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) := by
  -- Inside `∀ n ∈ ρ 2, ∃ f ∈ ρ 5`:
  -- indices: 0 = f, 1 = n, 2 = k, 3 = T, 4 = ω, 5 = rndBinSeqs, 6 = W, 7 = FSet
  have hC1 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ σ 0, ∃ s ∈ σ 5, ∃ y ∈ σ 6, pr = ZFSet.pair s y ∧ dom s = σ 1 ∧
        ∃ a ∈ σ 4, ∃ t ∈ σ 3, y = ZFSet.pair a t ∧ (a ∈ σ 2 ∨ a = σ 2) ∧ dom t = σ 1) :=
    PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
      ((PureDelta0.isPair 1 0 2).and ((rnd_pureDelta0_domEq 1 4).and
        (PureDelta0.bex 7 (PureDelta0.bex 7
          ((PureDelta0.isPair 1 0 2).and
            (((PureDelta0.mem 1 7).or (PureDelta0.eq 1 7)).and (rnd_pureDelta0_domEq 0 6)))))))))
  have hC2 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ s ∈ σ 5, dom s = σ 1 → ∃ y ∈ σ 6, ZFSet.pair s y ∈ σ 0) :=
    PureDelta0.ball 5 ((rnd_pureDelta0_domEq 0 2).imp
      (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 2)))
  have hC3 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ s ∈ σ 5, ∀ y₁ ∈ σ 6, ∀ y₂ ∈ σ 6,
        ZFSet.pair s y₁ ∈ σ 0 → ZFSet.pair s y₂ ∈ σ 0 → y₁ = y₂) :=
    PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  have hC4 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ s₁ ∈ σ 5, ∀ s₂ ∈ σ 5, ∀ y ∈ σ 6,
        ZFSet.pair s₁ y ∈ σ 0 → ZFSet.pair s₂ y ∈ σ 0 → s₁ = s₂) :=
    PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  exact PureDelta0.ball 2 (PureDelta0.bex 6 (hC1.and (hC2.and (hC3.and hC4))))

/-- `PureDelta0` characterization of positive tree measure (`0 < rndMeas T`) via finite-level
injections bounded inside `FSet = 𝒫^M(rndBinSeqs × (ω × rndBinSeqs))`. -/
theorem rnd_pureDelta0_posMeas :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ k ∈ ρ 1, ∀ n ∈ ρ 1, ∃ f ∈ ρ 4,
        (∀ pr ∈ f, ∃ s ∈ ρ 2, ∃ y ∈ ρ 3, pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ρ 1, ∃ t ∈ ρ 0, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
        (∀ s ∈ ρ 2, dom s = n → ∃ y ∈ ρ 3, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ ρ 2, ∀ y₁ ∈ ρ 3, ∀ y₂ ∈ ρ 3,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ ρ 2, ∀ s₂ ∈ ρ 2, ∀ y ∈ ρ 3,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
  PureDelta0.bex 1 rnd_pureDelta0_hasK

/-- Equivalence between `0 < rndMeas T` and the bounded `PureDelta0` positive-measure predicate. -/
theorem rnd_posMeas_iff_delta0 {T : ZFSet.{u}} (hTM : T ∈ M) (hTSub : T ⊆ rndBinSeqs) :
    0 < rndMeas T ↔
      ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
        ∃ f ∈ TransitiveModel.powersetIn M
          (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega.{u} rndBinSeqs)),
        (∀ pr ∈ f, ∃ s ∈ rndBinSeqs, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
        (∀ s ∈ rndBinSeqs, dom s = n →
          ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ rndBinSeqs, ∀ y₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          ∀ y₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ rndBinSeqs, ∀ s₂ ∈ rndBinSeqs,
          ∀ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hProdM : ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega.{u} rndBinSeqs) ∈ M :=
    TransitiveModel.prod_mem hB (TransitiveModel.prod_mem hW hB)
  rw [rndMeas_pos_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨f, hfM, hfInj⟩ := (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)
    have hfSub : f ⊆ ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega.{u} rndBinSeqs) := by
      intro pr hpr
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1,
        ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) ha,
          (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2).1⟩⟩
    refine ⟨f, (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hfM, hfSub⟩, ?_, ?_, ?_, ?_⟩
    · intro pr hpr
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      have haW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) ha
      refine ⟨s, (ZFSet.mem_sep.mp hs).1, ZFSet.pair a t,
        ZFSet.pair_mem_prod.mpr ⟨haW, hTSub (ZFSet.mem_inter.mp ht).1⟩, rfl,
        (ZFSet.mem_sep.mp hs).2, a, haW, t, (ZFSet.mem_inter.mp ht).1, rfl,
        (ZFSet.mem_insert_iff.mp ha).symm, (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2).2⟩
    · intro s hs hDom
      obtain ⟨y, hsy, _⟩ := hfInj.1.2 s (ZFSet.mem_sep.mpr ⟨hs, hDom⟩)
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hfSub hsy)).2, hsy⟩
    · intro s _ y₁ _ y₂ _ h1 h2
      have hsL := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).1
      obtain ⟨y, _, hyu⟩ := hfInj.1.2 s hsL
      exact (hyu y₁ h1).trans (hyu y₂ h2).symm
    · intro s₁ _ s₂ _ y _ h1 h2
      have h1P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
      have h2P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
      exact hfInj.2 s₁ h1P.1 s₂ h2P.1 y h1P.2 h1 h2
  · rintro ⟨kW, hkW, hAll⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    refine ⟨k, fun n => (rnd_level_inj_iff (M := M) hTM k n).mp ?_⟩
    obtain ⟨f, hfPow, hC1, hC2, hC3, hC4⟩ := hAll (zfNat n) (zfNat_mem_omega n)
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn hProdM).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨s, hsB, y, _, rfl, hDomS, a, _, t, htT, rfl, hak, hDomT⟩ := hC1 pr hpr
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hak.symm,
          ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
    · obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨y, hyW, hsy⟩ := hC2 s hsB hDomS
      refine ⟨y, hsy, fun y' hy' => ?_⟩
      obtain ⟨_, _, y'', hy''W, hp, _⟩ := hC1 _ hy'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hC3 s hsB y' hy''W y hyW hy' hsy
    · obtain ⟨s₁', hs₁'B, y', hy'W, hp1, _⟩ := hC1 _ h1
      obtain ⟨s₂', hs₂'B, _, _, hp2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
      exact hC4 s₁ hs₁'B s₂ hs₂'B y hy'W h1 h2

end RandomForcingTrees

end TopologyByExample.Forcing
