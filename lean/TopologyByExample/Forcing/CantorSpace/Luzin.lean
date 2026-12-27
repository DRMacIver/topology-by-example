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
# Luzin sets under CH

Countably many nowhere dense trees do not cover Cantor space. So CH gives a Luzin set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Baire category theorem in `2^ω` inside `M`: every countable family of nowhere-dense trees in
`M` is avoided by some Cantor real `x ∈ cantorRealsIn M`. -/
theorem baire_avoid_countable_nwd {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M)
    (hℱCnt : IsCountableIn M ℱ) (hℱNwd : ∀ T ∈ ℱ, IsNowhereDenseTree T) :
    ∃ x ∈ cantorRealsIn M, ∀ T ∈ ℱ, ¬ InTreeBody x T := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  by_cases hEmp : ∃ T₀, T₀ ∈ ℱ
  · obtain ⟨T₀, hT₀ℱ⟩ := hEmp
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hℱM hW hT₀ℱ hℱCnt
    let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n prev y =>
      prev ⊆ y ∧ n ∈ dom y ∧ ∀ T ∈ ℱ, ZFSet.pair n T ∈ g → y ∉ T
    have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 1 ⊆ ρ 2 ∧ ρ 0 ∈ dom (ρ 2) ∧ ∀ T ∈ ρ 3, ZFSet.pair (ρ 0) T ∈ ρ 4 → ρ 2 ∉ T) :=
      (PureDelta0.subset 1 2).and ((PureDelta0.mem_dom 0 2).and
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 3 0).not)))
    have hStepDef : Definable3 M Step :=
      (hStepRaw.toDefinable3 (M := M) [ℱ, g] (by simp [hℱM, hgM])).of_iff fun ρ _ => by
        simp only [Step, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
    have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    have hStepEx : ∀ n ∈ ZFSet.omega.{u}, ∀ prev ∈ rndBinSeqs.{u},
        ∃ y ∈ rndBinSeqs.{u}, Step n prev y := by
      intro n hnW prev hprev
      obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
      obtain ⟨s', hs'B, hps', hLt, _⟩ := extend_const_mem_rndBinSeqs hprev zero_mem_two (nN + 1)
      have hnDomS' : zfNat.{u} nN ∈ dom s' := hLt (zfNat_mem_iff.mpr (Nat.lt_succ_self nN))
      obtain ⟨T, hnT, hTUniq⟩ := hgFunc.2 (zfNat nN) hnW
      have hTℱ : T ∈ ℱ := (ZFSet.pair_mem_prod.mp (hgFunc.1 hnT)).2
      obtain ⟨y, hyB, hs'y, hyNotT⟩ := (hℱNwd T hTℱ).2 s' hs'B
      refine ⟨y, hyB, fun z hz => hs'y (hps' hz), ?_, fun T' _ hnT' => ?_⟩
      · obtain ⟨b, hnb⟩ := mem_dom.mp hnDomS'
        exact mem_dom.mpr ⟨b, hs'y hnb⟩
      · exact (hTUniq T' hnT').symm ▸ hyNotT
    obtain ⟨c, hcFuns, _, hcStep⟩ := exists_omega_chain_of_step hB h0B hStepDef hStepEx
    obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hW hB).mp hcFuns
    have hcMono : ∀ m n : ℕ, m ≤ n → apply c (zfNat.{u} m) ⊆ apply c (zfNat.{u} n) := by
      intro m n hmn
      induction n with
      | zero =>
        have hm0 : m = 0 := by omega
        rw [hm0]
      | succ k ih =>
        rcases Nat.le_succ_iff.mp hmn with hle | rfl
        · exact fun z hz => (hcStep k).1 (ih hle hz)
        · exact fun _ h => h
    let x := ZFSet.sUnion (ran c)
    have hxM : x ∈ M := TransitiveModel.sUnion_mem (ran_mem hcM)
    have hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x := by
      refine ⟨fun pr hpr => ?_, fun n hnW => ?_⟩
      · obtain ⟨s, hsRan, hprs⟩ := ZFSet.mem_sUnion.mp hpr
        obtain ⟨k, hks⟩ := mem_ran.mp hsRan
        have hsB : s ∈ rndBinSeqs.{u} := (ZFSet.pair_mem_prod.mp (hcFunc.1 hks)).2
        obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hmW ha, hb⟩
      · obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
        have hCn1Ran : apply c (zfNat.{u} (nN + 1)) ∈ ran c := mem_ran.mpr ⟨zfNat (nN + 1),
          pair_apply_mem (isFunction_of_isFunc hcFunc)
            ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega (nN + 1))⟩
        obtain ⟨b, hnb⟩ := mem_dom.mp (hcStep nN).2.1
        refine ⟨b, ZFSet.mem_sUnion.mpr ⟨_, hCn1Ran, hnb⟩, fun b' hb' => ?_⟩
        obtain ⟨s', hs'Ran, hnb'⟩ := ZFSet.mem_sUnion.mp hb'
        obtain ⟨kW, hks'⟩ := mem_ran.mp hs'Ran
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcFunc.1 hks')).1
        have hs'Eq : s' = apply c (zfNat.{u} k) :=
          (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hks').symm
        subst hs'Eq
        let M_max := max (nN + 1) k
        have hIn1 := hcMono (nN + 1) M_max (le_max_left _ _) hnb
        have hIn2 := hcMono k M_max (le_max_right _ _) hnb'
        have hMaxB : apply c (zfNat.{u} M_max) ∈ rndBinSeqs.{u} :=
          apply_mem_codomain hcFunc (zfNat_mem_omega M_max)
        obtain ⟨_, _, hMaxF⟩ := mem_finSeqs.mp hMaxB
        exact (isFunction_of_isFunc hMaxF).2 _ b' b hIn2 hIn1
    refine ⟨x, mem_cantorRealsIn.mpr ⟨hxM, hxF⟩, fun T hTℱ hxT => ?_⟩
    obtain ⟨nW, hnW, hnT⟩ := hgSurj T hTℱ
    obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
    have hCn1B : apply c (zfNat.{u} (nN + 1)) ∈ rndBinSeqs.{u} :=
      apply_mem_codomain hcFunc (zfNat_mem_omega (nN + 1))
    have hCn1Sub : apply c (zfNat.{u} (nN + 1)) ⊆ x := fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨zfNat (nN + 1),
        pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega (nN + 1))⟩, hz⟩
    exact (hcStep nN).2.2 T hTℱ hnT (hxT _ hCn1B hCn1Sub)
  · push Not at hEmp
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ cantorRealsIn M := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem h0M),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    exact ⟨z0, hz0In, fun T hT => (hEmp T hT).elim⟩

/-- The closed singleton tree `{s ∈ 2^{<ω} | s ⊆ y}` of a Cantor real `y`. -/
def singletonTree (y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => s ⊆ y) rndBinSeqs.{u}

theorem singletonTree_mem {y : ZFSet.{u}} (hyM : y ∈ M) : singletonTree y ∈ M := by
  have hD1 := (PureDelta0.subset 0 1).toDefinable1 (M := M) [y] (by simp [hyM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) rndBinSeqs_mem

theorem singletonTree_isNowhereDense {y : ZFSet.{u}}
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) :
    IsNowhereDenseTree (singletonTree y) := by
  classical
  refine ⟨ZFSet.sep_subset, fun s hs => ?_⟩
  obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
  have hdom : dom s = n := dom_eq_of_isFunc hsF
  obtain ⟨yb, hnyb, _⟩ := hyF.2 n hnW
  have hyb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hnyb)).2
  let b : ZFSet.{u} := if yb = ∅ then zfNat.{u} 1 else ∅
  have hb2 : b ∈ zfNat.{u} 2 := by
    dsimp only [b]; split_ifs
    · exact zfNat_mem_iff.mpr (by omega)
    · exact zero_mem_two
  refine ⟨insert (ZFSet.pair (dom s) b) s, extend_mem_rndBinSeqs hs hb2,
    fun _ h => ZFSet.mem_insert_iff.mpr (Or.inr h), fun hIn => ?_⟩
  have hSub := (ZFSet.mem_sep.mp hIn).2
  have hnbY : ZFSet.pair n b ∈ y := hSub (hdom ▸ ZFSet.mem_insert _ _)
  have hEq : b = yb := (isFunction_of_isFunc hyF).2 n b yb hnbY hnyb
  rcases eq_zero_or_one_of_mem_two hyb2 with hy0 | hy1
  · have hb1 : b = zfNat.{u} 1 := by simp only [b, hy0, ↓reduceIte]
    exact zfNat_zero_ne_zfNat_one (hy0.symm.trans (hEq.symm.trans hb1))
  · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_zfNat_one.symm
    have hb0 : b = ∅ := by simp only [b, hy1, hne, ↓reduceIte]
    exact zfNat_zero_ne_zfNat_one (hb0.symm.trans (hEq.trans hy1))

/-- Abstract CH diagonalization in `2^ω`: given a nonempty family `ℐ ∈ M` of size `≤ ℵ₁` and
a `Definable2 M` avoidance relation `Avoid x I` such that every countable subfamily of `ℐ` is
avoided by some `x ∈ 2^ω` and every `y ∈ 2^ω` fails to avoid some `I ∈ ℐ`, there exists an
uncountable `L ⊆ 2^ω` in `M` such that `{x ∈ L | ¬ Avoid x I}` is countable for every `I ∈ ℐ`. -/
theorem chIn_exists_diagonal_set (hCH : CHIn M)
    {ℐ I₀ : ZFSet.{u}} (hℐM : ℐ ∈ M) (hI₀ : I₀ ∈ ℐ)
    (hℐInj1 : HasInjectionIn M ℐ (aleph1In M))
    {Avoid : ZFSet.{u} → ZFSet.{u} → Prop} (hAvDef : Definable2 M Avoid)
    (hCntAv : ∀ ℱ ∈ M, IsCountableIn M ℱ → ℱ ⊆ ℐ →
      ∃ x ∈ cantorRealsIn M, ∀ I ∈ ℱ, Avoid x I)
    (hSingCov : ∀ y ∈ cantorRealsIn M, ∃ I ∈ ℐ, ¬ Avoid y I) :
    ∃ L ∈ M, ¬ IsCountableIn M L ∧ L ⊆ cantorRealsIn M ∧
      ∀ I ∈ ℐ, IsCountableIn M (ZFSet.sep (fun x => ¬ Avoid x I) L) := by
  have hT := TransitiveModel.trans (M := M); have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨φ, hφM, hφFunc, hφSurj⟩ := hasSurjectionIn_of_hasInjectionIn hℐM hω1M hI₀ hℐInj1
  obtain ⟨w, hwM, hwInj⟩ := hasInjectionIn_trans cantorRealsIn_mem
    (TransitiveModel.powersetIn_mem hW) hω1M hasInjectionIn_cantorRealsIn_powerset_omega hCH
  let AvBefore (x α : ZFSet.{u}) : Prop := ∀ β ∈ α, ∀ I ∈ ℐ, ZFSet.pair β I ∈ φ → Avoid x I
  have hAvBeforeDef : Definable2 M AvBefore := (DefinablePred.ball hT 1
      (DefinablePred.ball_const hT hℐM ((Delta0Pred.pair_mem_const hT hNe hφM 1 0).toDefinable.imp
        (hAvDef.reindex (fun | 0 => 2 | 1 => 0 | n => n))))).of_iff fun ρ _ => by
    simp only [AvBefore, Function.comp_apply, envCons_zero, envCons_succ]
  let IsWitness (α x : ZFSet.{u}) : Prop :=
    AvBefore x α ∧ ∀ y ∈ cantorRealsIn M, AvBefore y α →
      ∃ γ₁ ∈ aleph1In M, ∃ γ₂ ∈ aleph1In M,
        ZFSet.pair x γ₁ ∈ w ∧ ZFSet.pair y γ₂ ∈ w ∧ γ₁ ⊆ γ₂
  have hWitDef : Definable2 M IsWitness := by
    have hCmp : DefinablePred M (fun ρ =>
        ∃ γ₁ ∈ aleph1In M, ∃ γ₂ ∈ aleph1In M,
          ZFSet.pair (ρ 2) γ₁ ∈ w ∧ ZFSet.pair (ρ 0) γ₂ ∈ w ∧ γ₁ ⊆ γ₂) :=
      DefinablePred.bex_const hT hω1M (DefinablePred.bex_const hT hω1M
        ((Delta0Pred.pair_mem_const hT hNe hwM 4 1).toDefinable.and
         ((Delta0Pred.pair_mem_const hT hNe hwM 2 0).toDefinable.and
          (Delta0Pred.subset hT hNe 1 0).toDefinable)))
    have hAllY : DefinablePred M (fun ρ =>
        ∀ y ∈ cantorRealsIn M, AvBefore y (ρ 0) →
          ∃ γ₁ ∈ aleph1In M, ∃ γ₂ ∈ aleph1In M,
            ZFSet.pair (ρ 1) γ₁ ∈ w ∧ ZFSet.pair y γ₂ ∈ w ∧ γ₁ ⊆ γ₂) :=
      DefinablePred.ball_const hT cantorRealsIn_mem
        ((hAvBeforeDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)).imp hCmp)
    exact ((hAvBeforeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and hAllY).of_iff fun ρ _ => by
      simp only [IsWitness, Function.comp_apply]
  let L := ZFSet.sep (fun x => ∃ α ∈ aleph1In M, IsWitness α x) (cantorRealsIn M)
  have hLM : L ∈ M :=
    TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hT hω1M hWitDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) cantorRealsIn_mem
  have hExAt : ∀ α ∈ aleph1In M, ∃ x ∈ L, IsWitness α x ∧
      ∀ y ∈ cantorRealsIn M, AvBefore y α → apply w x ⊆ apply w y := by
    intro α hα1
    have hαM := hT hω1M hα1
    let ℱα := ran (restrict φ α)
    have hℱαM : ℱα ∈ M := ran_mem (restrict_mem hφM hαM)
    have hℱαCnt : IsCountableIn M ℱα := isCountableIn_of_hasSurjectionIn hℱαM hαM
      ⟨restrict φ α, restrict_mem hφM hαM,
        ⟨fun pr hpr => by
          obtain ⟨_, β, hβα, I, rfl⟩ := mem_restrict.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hβα, mem_ran.mpr ⟨β, hpr⟩⟩,
         fun β hβα => by
          obtain ⟨I, hβI, hU⟩ := hφFunc.2 β (isOrdinal_aleph1In.isTransitive _ hα1 hβα)
          exact ⟨I, mem_restrict.mpr ⟨hβI, β, hβα, I, rfl⟩,
            fun I' hI' => hU I' (mem_restrict.mp hI').1⟩⟩,
        fun I hI => by
          obtain ⟨β, hβI⟩ := mem_ran.mp hI
          obtain ⟨_, β', hβ'α, _, hp⟩ := mem_restrict.mp hβI
          exact ⟨β, (ZFSet.pair_inj.mp hp).1 ▸ hβ'α, hβI⟩⟩
      (hasInjectionIn_of_mem_cardSuccIn hW hα1)
    have hℱαSub : ℱα ⊆ ℐ := fun I hI => by
      obtain ⟨β, hβI⟩ := mem_ran.mp hI
      exact (ZFSet.pair_mem_prod.mp (hφFunc.1 (mem_restrict.mp hβI).1)).2
    obtain ⟨x₀, hx₀C, hx₀Av⟩ := hCntAv ℱα hℱαM hℱαCnt hℱαSub
    have hx₀AvB : AvBefore x₀ α := fun β hβα I _ hβI =>
      hx₀Av I (mem_ran.mpr ⟨β, mem_restrict.mpr ⟨hβI, β, hβα, I, rfl⟩⟩)
    let S : Set Ordinal.{u} :=
      { rk | ∃ x ∈ cantorRealsIn M, AvBefore x α ∧ rk = (apply w x).rank }
    obtain ⟨x, hxC, hxAv, hxRk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨(apply w x₀).rank, x₀, hx₀C, hx₀AvB, rfl⟩
    have hMin : ∀ y ∈ cantorRealsIn M, AvBefore y α → apply w x ⊆ apply w y := by
      intro y hyC hyAv
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph1In.mem (apply_mem_codomain hwInj.1 hxC))
          (isOrdinal_aleph1In.mem (apply_mem_codomain hwInj.1 hyC)) with hlt | heq | hgt
      · exact (isOrdinal_aleph1In.mem (apply_mem_codomain hwInj.1 hyC)).isTransitive _ hlt
      · rw [heq]
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨y, hyC, hyAv, rfl⟩ (hxRk ▸ ZFSet.rank_lt_of_mem hgt)).elim
    have hWit : IsWitness α x := ⟨hxAv, fun y hyC hyAv =>
      ⟨apply w x, apply_mem_codomain hwInj.1 hxC, apply w y, apply_mem_codomain hwInj.1 hyC,
        pair_apply_mem (isFunction_of_isFunc hwInj.1) ((dom_eq_of_isFunc hwInj.1).symm ▸ hxC),
        pair_apply_mem (isFunction_of_isFunc hwInj.1) ((dom_eq_of_isFunc hwInj.1).symm ▸ hyC),
        hMin y hyC hyAv⟩⟩
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hxC, α, hα1, hWit⟩, hWit, hMin⟩
  refine ⟨L, hLM, ?_, ZFSet.sep_subset, ?_⟩
  · -- `L` is uncountable: map each `y ∈ L` to the least `β ∈ ω₁` with `¬ Avoid y (φ β)`.
    intro hLCnt
    let PickRel (y β : ZFSet.{u}) : Prop :=
      (∃ I ∈ ℐ, ZFSet.pair β I ∈ φ ∧ ¬ Avoid y I) ∧
      ∀ β' ∈ β, ∀ I ∈ ℐ, ZFSet.pair β' I ∈ φ → Avoid y I
    have hPickDef : Definable2 M PickRel := by
      have h1 : DefinablePred M (fun ρ => ∃ I ∈ ℐ, ZFSet.pair (ρ 1) I ∈ φ ∧ ¬ Avoid (ρ 0) I) :=
        DefinablePred.bex_const hT hℐM
          ((Delta0Pred.pair_mem_const hT hNe hφM 2 0).toDefinable.and
            (hAvDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not)
      exact (h1.and hAvBeforeDef).of_iff fun ρ _ => by
        simp only [PickRel, AvBefore]
    let pick := ZFSet.pairSep PickRel L (aleph1In M)
    have hPickM : pick ∈ M := TransitiveModel.pairSep_mem hPickDef hLM hω1M
    have hPickFunc : ZFSet.IsFunc L (aleph1In M) pick := by
      refine ⟨fun pr hpr => let ⟨y, hy, β, hβ, hp, _⟩ := ZFSet.mem_pairSep.mp hpr
          hp ▸ ZFSet.pair_mem_prod.mpr ⟨hy, hβ⟩, fun y hyL => ?_⟩
      obtain ⟨I, hIℐ, hNotAv⟩ := hSingCov y (ZFSet.sep_subset hyL)
      obtain ⟨β₀, hβ₀1, hβ₀φ⟩ := hφSurj I hIℐ
      let S : Set Ordinal.{u} :=
        { rk | ∃ β ∈ aleph1In M, (∃ I' ∈ ℐ, ZFSet.pair β I' ∈ φ ∧ ¬ Avoid y I') ∧ rk = β.rank }
      obtain ⟨β, hβ1, hβEx, hβRk⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β₀.rank, β₀, hβ₀1, ⟨I, hIℐ, hβ₀φ, hNotAv⟩, rfl⟩
      have hMin : ∀ β' ∈ β, ∀ I' ∈ ℐ, ZFSet.pair β' I' ∈ φ → Avoid y I' := by
        intro β' hβ' I' hI' hβ'I'
        by_contra hNo
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β', isOrdinal_aleph1In.isTransitive _ hβ1 hβ', ⟨I', hI', hβ'I', hNo⟩, rfl⟩
          (hβRk ▸ ZFSet.rank_lt_of_mem hβ')
      refine ⟨β, ZFSet.mem_pairSep.mpr ⟨y, hyL, β, hβ1, rfl, hβEx, hMin⟩, fun β' hβ' => ?_⟩
      obtain ⟨_, _, _, hβ'1, hp, ⟨I', hI', hβ'I', hNo'⟩, hMin'⟩ := ZFSet.mem_pairSep.mp hβ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ'1)
          (isOrdinal_aleph1In.mem hβ1) with hlt | heq | hgt
      · exact (hNo' (hMin β' hlt I' hI' hβ'I')).elim
      · exact heq
      · obtain ⟨I₁, hI₁, hβI₁, hNo₁⟩ := hβEx
        exact (hNo₁ (hMin' β hgt I₁ hI₁ hβI₁)).elim
    let B := ran pick
    have hBM : B ∈ M := ran_mem hPickM
    have hBSub : B ⊆ aleph1In M := fun β hβ => by
      obtain ⟨y, hyβ⟩ := mem_ran.mp hβ
      exact (ZFSet.pair_mem_prod.mp (hPickFunc.1 hyβ)).2
    have hBCnt : IsCountableIn M B := isCountableIn_of_hasSurjectionIn hBM hLM
      ⟨pick, hPickM, ⟨fun pr hpr => by
        obtain ⟨y, hy, β, _, rfl⟩ := ZFSet.mem_prod.mp (hPickFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hy, mem_ran.mpr ⟨y, hpr⟩⟩, hPickFunc.2⟩,
       fun β hβ => let ⟨y, hyβ⟩ := mem_ran.mp hβ
        ⟨y, (ZFSet.pair_mem_prod.mp (hPickFunc.1 hyβ)).1, hyβ⟩⟩ hLCnt
    obtain ⟨α, hα1, hαGt⟩ := exists_bound_of_isCountableIn_aleph1 hBM hBSub hBCnt
    obtain ⟨x, hxL, hxWit, _⟩ := hExAt α hα1
    obtain ⟨β, hxβ, _⟩ := hPickFunc.2 x hxL
    obtain ⟨_, _, _, _, hp, ⟨I, hIℐ, hβI, hNotAv⟩, _⟩ := ZFSet.mem_pairSep.mp hxβ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hNotAv (hxWit.1 β (hαGt β (mem_ran.mpr ⟨x, hxβ⟩)) I hIℐ hβI)
  · -- For every `I ∈ ℐ`, `{x ∈ L | ¬ Avoid x I}` is covered by `{x_α | α ∈ β₀ + 1}`.
    intro I hIℐ
    obtain ⟨β₀, hβ₀1, hβ₀φ⟩ := hφSurj I hIℐ
    have hSM : ZFSet.sep (fun x => ¬ Avoid x I) L ∈ M :=
      TransitiveModel.sep_mem_of_definable
        ((((hAvDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec (hT hℐM hIℐ)).not).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hLM
    let β₁ := insert β₀ β₀
    have hβ₁M : β₁ ∈ M := TransitiveModel.insert_mem (hT hω1M hβ₀1) (hT hω1M hβ₀1)
    have hβ₁In1 : β₁ ∈ aleph1In M := succ_mem_aleph1 hβ₀1
    let eval := ZFSet.pairSep IsWitness β₁ L
    have hEvalM : eval ∈ M := TransitiveModel.pairSep_mem hWitDef hβ₁M hLM
    have hEvalFunc : ZFSet.IsFunc β₁ L eval := by
      refine ⟨fun pr hpr => let ⟨α, hα, x, hx, hp, _⟩ := ZFSet.mem_pairSep.mp hpr
          hp ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hx⟩, fun α hαβ₁ => ?_⟩
      obtain ⟨x, hxL, hxWit, hxMin⟩ := hExAt α (isOrdinal_aleph1In.isTransitive _ hβ₁In1 hαβ₁)
      refine ⟨x, ZFSet.mem_pairSep.mpr ⟨α, hαβ₁, x, hxL, rfl, hxWit⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, hx'L, hp, hx'Wit⟩ := ZFSet.mem_pairSep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hxC : x ∈ cantorRealsIn M := ZFSet.sep_subset hxL
      have hx'C : x' ∈ cantorRealsIn M := ZFSet.sep_subset hx'L
      obtain ⟨γ₁, _, γ₂, _, hx'γ₁, hxγ₂, hγ₁₂⟩ := hx'Wit.2 x hxC hxWit.1
      have h1 : apply w x' ⊆ apply w x := by
        rw [apply_eq_of_mem (isFunction_of_isFunc hwInj.1) hx'γ₁,
          apply_eq_of_mem (isFunction_of_isFunc hwInj.1) hxγ₂]
        exact hγ₁₂
      have h2 := hxMin x' hx'C hx'Wit.1
      exact hwInj.apply_inj hx'C hxC (ZFSet.ext fun z => ⟨fun h => h1 h, fun h => h2 h⟩)
    have hSSubRan : ZFSet.sep (fun x => ¬ Avoid x I) L ⊆ ran eval := by
      intro x hxS
      obtain ⟨hxL, hNotAv⟩ := ZFSet.mem_sep.mp hxS
      obtain ⟨_, α, hα1, hxWit⟩ := ZFSet.mem_sep.mp hxL
      have hαInβ₁ : α ∈ β₁ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
            (isOrdinal_aleph1In.mem hβ₀1) with hlt | heq | hgt
        · exact ZFSet.mem_insert_iff.mpr (Or.inr hlt)
        · exact heq ▸ ZFSet.mem_insert _ _
        · exact (hNotAv (hxWit.1 β₀ hgt I hIℐ hβ₀φ)).elim
      exact mem_ran.mpr ⟨α, ZFSet.mem_pairSep.mpr ⟨α, hαInβ₁, x, hxL, rfl, hxWit⟩⟩
    have hRanCnt := isCountableIn_of_hasSurjectionIn (ran_mem hEvalM) hβ₁M
      ⟨eval, hEvalM, ⟨fun pr hpr =>
        let ⟨α, hα, _, _, hE⟩ := ZFSet.mem_prod.mp (hEvalFunc.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hE ▸ hpr⟩⟩, hEvalFunc.2⟩,
       fun x hx => let ⟨α, hαx⟩ := mem_ran.mp hx
        ⟨α, (ZFSet.pair_mem_prod.mp (hEvalFunc.1 hαx)).1, hαx⟩⟩
      (hasInjectionIn_of_mem_cardSuccIn hW hβ₁In1)
    exact hasInjectionIn_trans hSM (ran_mem hEvalM) hW
      (hasInjectionIn_of_subset hSM hSSubRan) hRanCnt

/-- Under `CHIn M`, there exists a Luzin set in `2^ω` inside `M`. -/
theorem chIn_implies_existsLuzinSetIn (hCH : CHIn M) : ExistsLuzinSetIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  let 𝒩 := ZFSet.sep (fun T => ∀ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ t ∉ T) PowB
  have h𝒩M : 𝒩 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ s ∈ ρ 1, ∃ t ∈ ρ 1, s ⊆ t ∧ t ∉ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.bex 2 ((PureDelta0.subset 1 0).and (PureDelta0.mem 0 2).not))
    have hD1 := hRaw.toDefinable1 (M := M) [rndBinSeqs.{u}] (by simp [hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPowB
  have hMem𝒩 : ∀ T, T ∈ 𝒩 ↔ T ∈ M ∧ IsNowhereDenseTree T := fun T => by
    constructor
    · intro hT; obtain ⟨hTP, hNwd⟩ := ZFSet.mem_sep.mp hT
      obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTP
      exact ⟨hTM, hTSub, hNwd⟩
    · rintro ⟨hTM, hTSub, hNwd⟩
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨hTM, hTSub⟩, hNwd⟩
  have h0𝒩 : (∅ : ZFSet.{u}) ∈ 𝒩 := (hMem𝒩 ∅).mpr
    ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
     fun s hs => ⟨s, hs, fun _ h => h, ZFSet.notMem_empty s⟩⟩
  have h𝒩Inj1 : HasInjectionIn M 𝒩 (aleph1In M) :=
    hasInjectionIn_trans h𝒩M (TransitiveModel.powersetIn_mem hW) aleph1In_mem
      (hasInjectionIn_trans h𝒩M hPowB (TransitiveModel.powersetIn_mem hW)
        (hasInjectionIn_of_subset h𝒩M ZFSet.sep_subset)
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs)) hCH
  have hAvDef : Definable2 M (fun x T => ¬ InTreeBody x T) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 2, s ⊆ ρ 0 ∧ s ∉ ρ 1) :=
      PureDelta0.bex 2 ((PureDelta0.subset 0 1).and (PureDelta0.mem 0 2).not)
    exact (hRaw.toDefinable2 (M := M) [rndBinSeqs.{u}] (by simp [hB])).of_iff fun ρ _ => by
      simp only [InTreeBody, not_forall, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact exists_congr fun _ => by tauto
  obtain ⟨L, hLM, hLUnc, hLSub, hLMeet⟩ := chIn_exists_diagonal_set hCH h𝒩M h0𝒩 h𝒩Inj1 hAvDef
    (fun ℱ hℱM hℱCnt hℱSub => baire_avoid_countable_nwd hℱM hℱCnt fun T hT =>
      ((hMem𝒩 T).mp (hℱSub hT)).2)
    (fun y hy => ⟨singletonTree y, (hMem𝒩 _).mpr
      ⟨singletonTree_mem (mem_cantorRealsIn.mp hy).1,
       singletonTree_isNowhereDense (mem_cantorRealsIn.mp hy).2⟩,
      fun hNot => hNot fun s hs hsy => ZFSet.mem_sep.mpr ⟨hs, hsy⟩⟩)
  refine ⟨L, hLM, hLUnc, hLSub, fun T hTM hTNwd => ?_⟩
  have hEq : ZFSet.sep (fun x => ¬ ¬ InTreeBody x T) L = ZFSet.sep (fun x => InTreeBody x T) L := by
    ext x; simp only [ZFSet.mem_sep, not_not]
  exact hEq ▸ hLMeet T ((hMem𝒩 T).mpr ⟨hTM, hTNwd⟩)

end

end TopologyByExample.Forcing
