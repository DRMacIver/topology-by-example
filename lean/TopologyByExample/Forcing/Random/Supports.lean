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
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Enumerations of countable supports

Every countable set of coordinates which contains `ω` has an injective enumeration in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every countably infinite subset `U ∈ M` of `κ` containing `ω` has a bijective enumeration
`e : ω ↪ κ` in `M` with `ran e = U`. -/
theorem rnd_exists_enum_of_isCountableIn {κ U : ZFSet.{u}}
    (hκM : κ ∈ M) (hUM : U ∈ M) (hωU : ZFSet.omega.{u} ⊆ U) (hUκ : U ⊆ κ)
    (hUCnt : IsCountableIn M U) :
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e = U := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨g, hgM, hgInj⟩ := hUCnt
  let S := ran g
  have hSM : S ∈ M := ran_mem hgM
  have hSSubW : S ⊆ ZFSet.omega.{u} := fun y hy => by
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hgInj.1.1 hxy)).2
  have hUnb : ∀ m : ℕ, ∃ k : ℕ, m < k ∧ zfNat.{u} k ∈ S := by
    intro m; by_contra hNo; push Not at hNo
    have hSubM1 : S ⊆ zfNat.{u} (m + 1) := fun y hy => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hSSubW hy)
      have hle : k ≤ m := by by_contra hlt; exact hNo k (by omega) hy
      exact zfNat_mem_iff.mpr (by omega)
    let r := restrict g (zfNat.{u} (m + 2))
    have hM2M : zfNat.{u} (m + 2) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (m + 2))
    have hM1M : zfNat.{u} (m + 1) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (m + 1))
    have hrM : r ∈ M := restrict_mem hgM hM2M
    have hrInj : IsInjection (zfNat.{u} (m + 2)) (zfNat.{u} (m + 1)) r := by
      refine ⟨⟨fun pr hpr => ?_, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y hy h1 h2 =>
        hgInj.2 x₁ (hωU (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hx₁))
          x₂ (hωU (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hx₂))
          y (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hy)
          (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
      · obtain ⟨hprG, a, ha, b, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hSubM1 (mem_ran.mpr ⟨a, hprG⟩)⟩
      · have hxU : x ∈ U := hωU (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hx)
        obtain ⟨y, hxy, hyu⟩ := hgInj.1.2 x hxU
        exact ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩,
          fun y' hy' => hyu y' (mem_restrict.mp hy').1⟩
    have hLe := (rnd_hasInjectionIn_of_fin_card (M := M) hM2M hM1M
      (fun i : Fin (m + 2) => zfNat.{u} i.val)
      (fun i₁ i₂ h => Fin.ext (zfNat_injective h))
      (fun x => ⟨fun hx => by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hx)
        exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩,
        fun ⟨i, hi⟩ => hi ▸ zfNat_mem_iff.mpr i.isLt⟩)
      (fun j : Fin (m + 1) => zfNat.{u} j.val)
      (fun j₁ j₂ h => Fin.ext (zfNat_injective h))
      (fun y => ⟨fun hy => by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hy)
        exact ⟨⟨k, zfNat_mem_iff.mp hy⟩, rfl⟩,
        fun ⟨j, hj⟩ => hj ▸ zfNat_mem_iff.mpr j.isLt⟩)).mp ⟨r, hrM, hrInj⟩
    omega
  obtain ⟨kAny, _, hkAny⟩ := hUnb 0
  let k₀ : ℕ := open Classical in Nat.find (⟨kAny, hkAny⟩ : ∃ k, zfNat.{u} k ∈ S)
  have hk₀S : zfNat.{u} k₀ ∈ S := open Classical in Nat.find_spec (⟨kAny, hkAny⟩ : ∃ k, zfNat k ∈ S)
  have hk₀Min : ∀ k : ℕ, zfNat.{u} k ∈ S → k₀ ≤ k := fun k hk =>
    open Classical in Nat.find_min' (⟨kAny, hkAny⟩ : ∃ k, zfNat k ∈ S) hk
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun _ prev y =>
    prev ∈ y ∧ ∀ z ∈ S, prev ∈ z → z = y ∨ y ∈ z
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∈ ρ 2 ∧ ∀ z ∈ ρ 3, ρ 1 ∈ z → z = ρ 2 ∨ ρ 2 ∈ z) :=
    (PureDelta0.mem 1 2).and
      (PureDelta0.ball 3 ((PureDelta0.mem 2 0).imp ((PureDelta0.eq 0 3).or (PureDelta0.mem 3 0))))
  have hStepDef : Definable3 M Step :=
    (hStepRaw.toDefinable3 (M := M) [S] (by simp [hSM])).of_iff fun ρ _ => by
      simp only [Step, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  have hStepEx : ∀ n ∈ ZFSet.omega.{u}, ∀ prev ∈ S, ∃ y ∈ S, Step n prev y := by
    intro _ _ prev hprev
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hSSubW hprev)
    have hEx : ∃ k : ℕ, m < k ∧ zfNat.{u} k ∈ S := hUnb m
    let k1 : ℕ := open Classical in Nat.find hEx
    have hk1Spec : m < k1 ∧ zfNat.{u} k1 ∈ S := open Classical in Nat.find_spec hEx
    refine ⟨zfNat k1, hk1Spec.2, zfNat_mem_iff.mpr hk1Spec.1, fun z hz hmz => ?_⟩
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (hSSubW hz)
    have hmr : m < r := zfNat_mem_iff.mp hmz
    have hk1Le : k1 ≤ r := open Classical in Nat.find_min' hEx ⟨hmr, hz⟩
    rcases eq_or_lt_of_le hk1Le with rfl | hlt
    · exact Or.inl rfl
    · exact Or.inr (zfNat_mem_iff.mpr hlt)
  obtain ⟨c, hcFuns, hc0, hcStep⟩ := exists_omega_chain_of_step hSM hk₀S hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hW hSM).mp hcFuns
  have hcMono : ∀ m n : ℕ, m < n → apply c (zfNat.{u} m) ∈ apply c (zfNat.{u} n) := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · exact (isOrdinal_omega.mem (hSSubW (apply_mem_codomain hcFunc
          (zfNat_mem_omega (k + 1))))).isTransitive _ (hcStep k).1 (ih hlt)
      · exact (hcStep m).1
  have hcSurj : ∀ k : ℕ, zfNat.{u} k ∈ S → ∃ n : ℕ, apply c (zfNat.{u} n) = zfNat.{u} k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hkS
      by_cases hEq0 : k = k₀
      · exact ⟨0, by rw [hEq0]; exact hc0⟩
      · have hgt : k₀ < k := lt_of_le_of_ne (hk₀Min k hkS) (Ne.symm hEq0)
        let prevs : Finset (Fin k) :=
          open Classical in Finset.univ.filter fun j : Fin k => zfNat.{u} j.val ∈ S
        have hNe : prevs.Nonempty := ⟨⟨k₀, hgt⟩, by
          open Classical in exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk₀S⟩⟩
        let jMax : Fin k := prevs.max' hNe
        have hjMaxS : zfNat.{u} jMax.val ∈ S := by
          have hm := Finset.max'_mem prevs hNe
          open Classical in exact (Finset.mem_filter.mp hm).2
        obtain ⟨n, hnEq⟩ := ih jMax.val jMax.isLt hjMaxS
        refine ⟨n + 1, ?_⟩
        have hSt := hcStep n
        rw [hnEq] at hSt
        have hMem := hSt.2 (zfNat k) hkS (zfNat_mem_iff.mpr jMax.isLt)
        rcases hMem with hEq | hLt
        · exact hEq.symm
        · exfalso
          obtain ⟨r, hrEq⟩ := mem_omega_iff.mp
            (hSSubW (apply_mem_codomain hcFunc (zfNat_mem_omega (n + 1))))
          rw [hrEq] at hSt hLt
          have hrLtK : r < k := zfNat_mem_iff.mp hLt
          have hrIn : (⟨r, hrLtK⟩ : Fin k) ∈ prevs := by
            open Classical in
            exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
              hrEq ▸ apply_mem_codomain hcFunc (zfNat_mem_omega (n + 1))⟩
          have hrLe : r ≤ jMax.val := Finset.le_max' prevs ⟨r, hrLtK⟩ hrIn
          have hjLtR : jMax.val < r := zfNat_mem_iff.mp hSt.1
          omega
  let e := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ u ∈ U, pr = ZFSet.pair n u ∧
    ∃ s ∈ S, ZFSet.pair n s ∈ c ∧ ZFSet.pair u s ∈ g) (ZFSet.prod ZFSet.omega.{u} U)
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair n u ∧
          ∃ s ∈ ρ 3, ZFSet.pair n s ∈ ρ 4 ∧ ZFSet.pair u s ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, U, S, c, g]
      (by simp [hW, hUM, hSM, hcM, hgM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hUM)
  have heInj : IsInjection ZFSet.omega.{u} κ e := by
    refine ⟨⟨fun pr hpr => ?_, fun n hn => ?_⟩, fun n₁ _ n₂ _ u _ h1 h2 => ?_⟩
    · obtain ⟨hprP, _⟩ := ZFSet.mem_sep.mp hpr
      obtain ⟨n, hn, u, hu, rfl⟩ := ZFSet.mem_prod.mp hprP
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hUκ hu⟩
    · obtain ⟨s, hns, hsu⟩ := hcFunc.2 n hn
      have hsS : s ∈ S := (ZFSet.pair_mem_prod.mp (hcFunc.1 hns)).2
      obtain ⟨u, hus⟩ := mem_ran.mp hsS
      have huU : u ∈ U := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hus)).1
      refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, huU⟩,
        n, hn, u, huU, rfl, s, hsS, hns, hus⟩, fun u' hu' => ?_⟩
      obtain ⟨_, n', _, u'', hu''U, hp, s', _, hn's', hu''s'⟩ := ZFSet.mem_sep.mp hu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hss : s' = s := hsu s' hn's'
      exact hgInj.2 u' hu''U u huU s (hSSubW hsS) (hss ▸ hu''s') hus
    · obtain ⟨_, n₁', hn₁', u₁, _, hp1, s₁, _, hns1, hus1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, n₂', hn₂', u₂, _, hp2, s₂, _, hns2, hus2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, huEq⟩ := ZFSet.pair_inj.mp hp2
      subst huEq
      have hsEq : s₁ = s₂ := by
        obtain ⟨y, _, hyu⟩ := hgInj.1.2 u (ZFSet.pair_mem_prod.mp (hgInj.1.1 hus1)).1
        exact (hyu s₁ hus1).trans (hyu s₂ hus2).symm
      subst hsEq
      obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁'
      obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂'
      have hApp1 := apply_eq_of_mem (isFunction_of_isFunc hcFunc) hns1
      have hApp2 := apply_eq_of_mem (isFunction_of_isFunc hcFunc) hns2
      have hEqApp : apply c (zfNat.{u} m₁) = apply c (zfNat.{u} m₂) := hApp1.trans hApp2.symm
      rcases lt_trichotomy m₁ m₂ with hlt | rfl | hgt
      · exact (ZFSet.mem_irrefl _ (hEqApp ▸ hcMono m₁ m₂ hlt)).elim
      · rfl
      · exact (ZFSet.mem_irrefl _ (hEqApp.symm ▸ hcMono m₂ m₁ hgt)).elim
  have hRanE : ran e = U := by
    ext u; simp only [mem_ran]; constructor
    · rintro ⟨n, hnu⟩
      exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hnu).1).2
    · intro huU
      obtain ⟨s, hus, _⟩ := hgInj.1.2 u huU
      have hsS : s ∈ S := mem_ran.mpr ⟨u, hus⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hSSubW hsS)
      obtain ⟨n, hnEq⟩ := hcSurj k hsS
      have hns : ZFSet.pair (zfNat.{u} n) (zfNat.{u} k) ∈ c :=
        hnEq ▸ pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega n)
      exact ⟨zfNat n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, huU⟩,
        zfNat n, zfNat_mem_omega n, u, huU, rfl, zfNat k, hsS, hns, hus⟩⟩
  exact ⟨e, (TransitiveModel.mem_funsIn hW hκM).mpr ⟨heM, heInj.1⟩, heInj, hRanE⟩

end RandomForcingTrees

end TopologyByExample.Forcing
