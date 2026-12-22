/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Cardinals
public import TopologyByExample.Forcing.PPoint.Recursion
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Examples.CichonCohen

/-!
# Luzin Set Preservation (`ExistsLuzinSetIn`, `non(ℳ) = ℵ₁`) in Iterated Sacks Forcing

This module proves that the length-`ω₂` countable-support iteration of Sacks forcing
`sacksIterPoset M` preserves ground-model Luzin sets:

1. **Binary-sequence and definability utilities** (`binSeqOfFin`, `sacksIter_preserves_uncountable`,
   `definable2_hasInjectionIn`, `definable2_hasBijectionIn`): reusable helpers shared with
   `Sacks.Sierpinski`.
2. **Ground-model covering of nowhere-dense trees** (`sacksIter_nwd_covered_by_ground`): every
   nowhere-dense tree `T ∈ M[G]` has its closed body `[T]` covered by a ground-model nowhere-dense
   tree `T* ∈ M`, built via `sacksIter_slalom` on mega-blocks indexed by `sacksIndexSet M k`.
3. **Luzin preservation and `non(ℳ) = ℵ₁`** (`sacksIter_preserves_luzinSet`,
   `sacksIter_existsLuzinSetIn`, `sacksIter_meagreUniformityEqAleph1In`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ## Section 1: Binary Sequences, Uncountability, and Finite-Cardinality Definability -/

section SharedHelpers

/-- Encode a finite binary function `f : Fin n → Bool` as an element of `rndLevel (zfNat n)`. -/
def binSeqOfFin (n : ℕ) (f : Fin n → Bool) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ i : Fin n,
    pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
    (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2))

theorem binSeqOfFin_mem_rndLevel (n : ℕ) (f : Fin n → Bool) :
    binSeqOfFin.{u} n f ∈ rndLevel (zfNat.{u} n) := by
  rw [mem_rndLevel (zfNat_mem_omega n)]
  refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
  obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp hx
  let b : ZFSet.{u} := if f ⟨k, hk⟩ then zfNat.{u} 1 else ∅
  have hb : b ∈ zfNat.{u} 2 := by
    dsimp only [b]; split
    · exact one_mem_zfNat_two
    · exact empty_mem_zfNat_two
  refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩, ⟨k, hk⟩, rfl⟩, fun y hy => ?_⟩
  obtain ⟨_, i, hEq⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
  have hi : i = ⟨k, hk⟩ := Fin.ext (zfNat_injective h1).symm
  subst hi; exact h2

theorem binSeqOfFin_mem_rndBinSeqs (n : ℕ) (f : Fin n → Bool) :
    binSeqOfFin.{u} n f ∈ rndBinSeqs.{u} :=
  ZFSet.sep_subset (binSeqOfFin_mem_rndLevel n f)

theorem dom_binSeqOfFin (n : ℕ) (f : Fin n → Bool) :
    dom (binSeqOfFin.{u} n f) = zfNat.{u} n :=
  dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega n)).mp (binSeqOfFin_mem_rndLevel n f))

theorem pair_mem_binSeqOfFin_iff (n : ℕ) (f : Fin n → Bool) (i : Fin n) (c : ZFSet.{u}) :
    ZFSet.pair (zfNat.{u} i.val) c ∈ binSeqOfFin.{u} n f ↔
      c = (if f i then zfNat.{u} 1 else ∅) := by
  constructor
  · intro h
    obtain ⟨_, j, hEq⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    have hj : j = i := Fin.ext (zfNat_injective h1).symm
    subst hj; exact h2
  · rintro rfl
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩, i, rfl⟩
    split
    · exact one_mem_zfNat_two
    · exact empty_mem_zfNat_two

theorem binSeqOfFin_injective (n : ℕ) : Function.Injective (binSeqOfFin.{u} n) := by
  intro f g hfg
  funext i
  have h := (pair_mem_binSeqOfFin_iff n g i (if f i then zfNat.{u} 1 else ∅)).mp
    (hfg ▸ (pair_mem_binSeqOfFin_iff n f i _).mpr rfl)
  cases hf : f i <;> cases hg : g i <;> simp only [hf, hg, Bool.false_eq_true, ↓reduceIte] at h ⊢
  · exact (empty_ne_zfNat_one h).elim
  · exact (empty_ne_zfNat_one h.symm).elim

theorem exists_binSeqOfFin_of_mem_rndLevel {n : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) : ∃ f : Fin n → Bool, s = binSeqOfFin.{u} n f := by
  classical
  have hsF := (mem_rndLevel (zfNat_mem_omega n)).mp hs
  let f : Fin n → Bool := fun i => decide (ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s)
  refine ⟨f, ZFSet.ext fun pr => ?_⟩
  constructor
  · intro hpr
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
    obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp ha
    rw [pair_mem_binSeqOfFin_iff n f ⟨k, hk⟩ b]
    dsimp only [f]
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · have hNot : ZFSet.pair (zfNat.{u} k) (zfNat.{u} 1) ∉ s := fun h1 =>
        empty_ne_zfNat_one ((isFunction_of_isFunc hsF).2 _ _ _ hpr h1)
      simp [hNot]
    · simp [hpr]
  · intro hpr
    obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨b, hbi, _⟩ := hsF.2 (zfNat.{u} i.val) (zfNat_mem_iff.mpr i.isLt)
    have hb2 := (ZFSet.pair_mem_prod.mp (hsF.1 hbi)).2
    dsimp only [f]
    rcases mem_zfNat_two_iff.mp hb2 with rfl | rfl
    · have hNot : ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∉ s := fun h1 =>
        empty_ne_zfNat_one ((isFunction_of_isFunc hsF).2 _ _ _ hbi h1)
      simpa [hNot] using hbi
    · simp [hbi]

theorem binSeqOfFin_subset_iff {m n : ℕ} (hmn : m ≤ n) (g : Fin m → Bool) (f : Fin n → Bool) :
    binSeqOfFin.{u} m g ⊆ binSeqOfFin.{u} n f ↔
      ∀ i : Fin m, g i = f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ := by
  constructor
  · intro hsub i
    have h := (pair_mem_binSeqOfFin_iff n f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ _).mp
      (hsub ((pair_mem_binSeqOfFin_iff m g i _).mpr rfl))
    cases hg : g i <;> cases hf : f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ <;>
      simp only [hg, hf, Bool.false_eq_true, ↓reduceIte] at h ⊢
    · exact (empty_ne_zfNat_one h).elim
    · exact (empty_ne_zfNat_one h.symm).elim
  · intro h pr hpr
    obtain ⟨_, i, rfl⟩ := ZFSet.mem_sep.mp hpr
    rw [h i]
    exact (pair_mem_binSeqOfFin_iff n f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ _).mpr rfl

theorem cantorLevelSet_mem_iff (T : ZFSet.{u}) (n : ℕ) (f : Fin n → Bool) :
    f ∈ cantorLevelSet T n ↔ binSeqOfFin.{u} n f ∈ T := by
  simp [cantorLevelSet, binSeqOfFin]

/-- Properness of `sacksIterPoset M` preserves uncountability of any ground-model set `X ∈ M`. -/
theorem sacksIter_preserves_uncountable (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {X : ZFSet.{u}}
    (hXM : X ∈ M.carrier) (hUnc : ¬ IsCountableIn M.carrier X) :
    ¬ IsCountableIn (M.extend (sacksIterPoset M) hG).carrier X := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hSub := subset_genericExtension (sacksIterPoset M) hG.one_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (sacksIterPoset_isProper M) hG
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hXM hUnc
  intro hCnt
  have h1ToX : HasInjectionIn MG (aleph1In MG) X := ⟨e, hSub heM, h1Eq.symm ▸ heInj⟩
  exact not_isCountableIn_aleph1In (M := MG)
    (hasInjectionIn_trans aleph1In_mem (hSub hXM) omega_mem h1ToX hCnt)

/-- `PureDelta0` predicate for `ZFSet.IsFunc (ρ a) (ρ b) (ρ f)`. -/
theorem pureDelta0_isFunc (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.IsFunc (ρ a) (ρ b) (ρ f)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ f, ∃ x ∈ ρ a, ∃ y ∈ ρ b, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ a, ∃ y ∈ ρ b, ZFSet.pair x y ∈ ρ f ∧
        ∀ y' ∈ ρ b, ZFSet.pair x y' ∈ ρ f → y' = y)) :=
    (PureDelta0.ball f (PureDelta0.bex (a + 1) (PureDelta0.bex (b + 2)
      (PureDelta0.isPair 1 0 2)))).and
    (PureDelta0.ball a (PureDelta0.bex (b + 1) ((PureDelta0.pair_mem 1 0 (f + 2)).and
      (PureDelta0.ball (b + 2) ((PureDelta0.pair_mem 2 0 (f + 3)).imp (PureDelta0.eq 0 1))))))
  refine h.of_iff fun ρ => ⟨fun ⟨hSub, hTot⟩ => ⟨fun z hz => ?_, fun x hx => ?_⟩, fun hF => ?_⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := hSub z hz; exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · obtain ⟨y, _, hxy, hUniq⟩ := hTot x hx
    refine ⟨y, hxy, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, hy'b, hEq⟩ := ZFSet.mem_prod.mp (by
      obtain ⟨x', hx', y'', hy'', hE⟩ := hSub _ hy'; exact hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx', hy''⟩)
    exact hUniq y' ((ZFSet.pair_inj.mp hEq).2 ▸ hy'b) hy'
  · refine ⟨fun z hz => let ⟨x, hx, y, hy, hEq⟩ := ZFSet.mem_prod.mp (hF.1 hz); ⟨x, hx, y, hy, hEq⟩,
      fun x hx => ?_⟩
    obtain ⟨y, hxy, hUniq⟩ := hF.2 x hx
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hF.1 hxy)).2, hxy, fun y' _ hy' => hUniq y' hy'⟩

/-- `PureDelta0` predicate for `IsInjection (ρ a) (ρ b) (ρ f)`. -/
theorem pureDelta0_isInjection (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsInjection (ρ a) (ρ b) (ρ f)) :=
  (pureDelta0_isFunc a b f).and
    (PureDelta0.ball a (PureDelta0.ball (a + 1) (PureDelta0.ball (b + 2)
      ((PureDelta0.pair_mem 2 0 (f + 3)).imp
        ((PureDelta0.pair_mem 1 0 (f + 3)).imp (PureDelta0.eq 2 1))))))

/-- `PureDelta0` predicate for `IsBijection (ρ a) (ρ b) (ρ f)`. -/
theorem pureDelta0_isBijection (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsBijection (ρ a) (ρ b) (ρ f)) :=
  ((pureDelta0_isInjection a b f).and
    (PureDelta0.ball b (PureDelta0.bex (a + 1) (PureDelta0.pair_mem 0 1 (f + 2))))).of_iff fun _ =>
    ⟨fun ⟨hInj, hSurj⟩ => ⟨hInj, hInj.1, hSurj⟩, fun ⟨hInj, _, hSurj⟩ => ⟨hInj, hSurj⟩⟩

/-- `HasInjectionIn N A B` is definable in `(A, B)`. -/
theorem definable2_hasInjectionIn {N : Set ZFSet.{u}} [TransitiveModel N] :
    Definable2 N (HasInjectionIn N) :=
  DefinablePred.ex (pureDelta0_isInjection 1 2 0).toDefinablePred

/-- `HasBijectionIn N A B` is definable in `(A, B)`. -/
theorem definable2_hasBijectionIn {N : Set ZFSet.{u}} [TransitiveModel N] :
    Definable2 N (HasBijectionIn N) :=
  DefinablePred.ex (pureDelta0_isBijection 1 2 0).toDefinablePred

/-- `PureDelta0` predicate for `ρ s ∈ rndLevel (ρ d)` when `ρ w = ZFSet.omega` and
`ρ t = zfNat 2` (with `ρ d ∈ ω`). -/
theorem pureDelta0_mem_rndLevel (s d t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.IsFunc (ρ d) (ρ t) (ρ s)) :=
  pureDelta0_isFunc d t s

/-- `PureDelta0` predicate for `ρ p = ZFSet.prod (ρ a) (ρ b)`. -/
theorem pureDelta0_isProd (a b p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ p = ZFSet.prod (ρ a) (ρ b)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ p, ∃ x ∈ ρ a, ∃ y ∈ ρ b, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ a, ∀ y ∈ ρ b, ZFSet.pair x y ∈ ρ p)) :=
    (PureDelta0.ball p (PureDelta0.bex (a + 1) (PureDelta0.bex (b + 2)
      (PureDelta0.isPair 1 0 2)))).and
    (PureDelta0.ball a (PureDelta0.ball (b + 1) (PureDelta0.pair_mem 1 0 (p + 2))))
  refine h.of_iff fun ρ => ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ?_, fun hEq => hEq ▸ ⟨?_, ?_⟩⟩
  · rw [ZFSet.mem_prod]
    exact ⟨h1 z, fun ⟨x, hx, y, hy, hEq⟩ => hEq ▸ h2 x hx y hy⟩
  · intro z hz; exact ZFSet.mem_prod.mp hz
  · intro x hx y hy; exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

/-- `S = sacksIndexSet N n` is definable in `(n, S)` inside any `[TransitiveModel N]`. -/
theorem definable2_sacksIndexSet {N : Set ZFSet.{u}} [TransitiveModel N] :
    Definable2 N (fun n S => S = sacksIndexSet N n) := by
  have hTrans := TransitiveModel.trans (M := N)
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ 0) = ρ 1) :=
    ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
      (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun a => ⟨h1 a, h2 a⟩,
          fun h => ⟨fun a ha => h ▸ ha, fun a ha => h.symm ▸ ha⟩⟩
  -- `InIdx h P n B := IsFunc P B h ∧ ∀ x ∈ P, ∀ s ∈ B, (x, s) ∈ h → dom s = n`.
  have hInIdx : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (ρ 1) (ρ 3) (ρ 0) ∧
        ∀ x ∈ ρ 1, ∀ s ∈ ρ 3, ZFSet.pair x s ∈ ρ 0 → dom s = ρ 2) :=
    (pureDelta0_isFunc 1 3 0).and
      (PureDelta0.ball 1 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 2).imp (hDomEq.reindex (fun | 0 => 0 | _ => 4)))))
  have hInIdxD : DefinablePred N (fun ρ =>
      ZFSet.IsFunc (ρ 1) rndBinSeqs.{u} (ρ 0) ∧
        ∀ x ∈ ρ 1, ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair x s ∈ ρ 0 → dom s = ρ 2) :=
    ((hInIdx.toDefinablePred.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec hB).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Variables under `ex P`: `0: P, 1: n, 2: S`.
  have hPart1 : DefinablePred N (fun ρ =>
      ∀ h ∈ ρ 2, ZFSet.IsFunc (ρ 0) rndBinSeqs.{u} h ∧
        ∀ x ∈ ρ 0, ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair x s ∈ h → dom s = ρ 1) :=
    DefinablePred.ball hTrans 2 (hInIdxD.reindex (fun | 0 => 0 | 1 => 1 | _ => 2))
  have hPart2 : DefinablePred N (fun ρ =>
      ∀ h ∈ N, (ZFSet.IsFunc (ρ 0) rndBinSeqs.{u} h ∧
        ∀ x ∈ ρ 0, ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair x s ∈ h → dom s = ρ 1) → h ∈ ρ 2) :=
    ((DefinablePred.ex (((hInIdxD.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).and
      (PureDelta0.mem 0 3).toDefinablePred.not))).not).of_iff fun ρ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, not_exists, not_and, not_not]
  refine (DefinablePred.ex (((pureDelta0_isProd 1 1 0).toDefinablePred).and
    (hPart1.and hPart2))).of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨P, _, rfl, h1, h2⟩
    refine ZFSet.ext fun h => ?_
    rw [sacksIndexSet, ZFSet.mem_sep, mem_funsIn (prod_mem (hρ 0) (hρ 0)) hB]
    exact ⟨fun hh => ⟨⟨hTrans (hρ 1) hh, (h1 h hh).1⟩, (h1 h hh).2⟩,
      fun ⟨⟨hhN, hF⟩, hD⟩ => h2 h hhN ⟨hF, hD⟩⟩
  · intro hEq
    refine ⟨ZFSet.prod (ρ 0) (ρ 0), prod_mem (hρ 0) (hρ 0), rfl, fun h hh => ?_,
      fun h hhN ⟨hF, hD⟩ => ?_⟩
    · rw [hEq, sacksIndexSet, ZFSet.mem_sep, mem_funsIn (prod_mem (hρ 0) (hρ 0)) hB] at hh
      exact ⟨hh.1.2, hh.2⟩
    · rw [hEq, sacksIndexSet, ZFSet.mem_sep, mem_funsIn (prod_mem (hρ 0) (hρ 0)) hB]
      exact ⟨⟨hhN, hF⟩, hD⟩

/-- `HasBijectionIn N (zfNat (r + k) \ zfNat r) (sacksIndexSet N (zfNat k))` holds for every
`r, k : ℕ` with `K = 2 ^ (k ^ 3)`. -/
private theorem exists_bijection_diff_sacksIndexSet {N : Set ZFSet.{u}} [TransitiveModel N]
    (r k : ℕ) :
    let K := 2 ^ (k ^ 3)
    HasBijectionIn N (ZFSet.sep (fun i => i ∉ zfNat.{u} r) (zfNat.{u} (r + K)))
      (sacksIndexSet N (zfNat.{u} k)) := by
  let K := 2 ^ (k ^ 3)
  let I := ZFSet.sep (fun i => i ∉ zfNat.{u} r) (zfNat.{u} (r + K))
  let S := sacksIndexSet N (zfNat.{u} k)
  have hSM : S ∈ N := sacksIndexSet_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
  have hIM : I ∈ N := sep_mem_of_definable
    (((Delta0Pred.mem_const (TransitiveModel.trans omega_mem (zfNat_mem_omega r)) 0).not
      ).toDefinable.of_iff fun _ _ => Iff.rfl)
    (TransitiveModel.trans omega_mem (zfNat_mem_omega (r + K)))
  obtain ⟨e⟩ := sacksIndexSet_equiv (N := N) k
  let f := ZFSet.sUnion (ZFSet.range (fun j : Fin K =>
    ({ZFSet.pair (zfNat.{u} (r + j.val)) (e j).val} : ZFSet.{u})))
  have hfM : f ∈ N := sUnion_mem (finite_range_mem fun j =>
    singleton_mem (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (r + j.val)))
      (TransitiveModel.trans hSM (e j).property)))
  have hfMem : ∀ pr, pr ∈ f ↔ ∃ j : Fin K, pr = ZFSet.pair (zfNat.{u} (r + j.val)) (e j).val := by
    intro pr
    simp only [f, ZFSet.mem_sUnion, ZFSet.mem_range]
    exact ⟨fun ⟨_, ⟨j, rfl⟩, h⟩ => ⟨j, ZFSet.mem_singleton.mp h⟩,
      fun ⟨j, h⟩ => ⟨_, ⟨j, rfl⟩, ZFSet.mem_singleton.mpr h⟩⟩
  have hfFunc : ZFSet.IsFunc I S f := by
    refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
    · obtain ⟨j, rfl⟩ := (hfMem pr).mp hpr
      refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨zfNat_mem_iff.mpr (by omega),
        fun h => by have := zfNat_mem_iff.mp h; omega⟩, (e j).property⟩
    · obtain ⟨hx1, hx2⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hx1
      have hmr : r ≤ m := by
        by_contra hlt; push Not at hlt; exact hx2 (zfNat_mem_iff.mpr hlt)
      let j : Fin K := ⟨m - r, by omega⟩
      have hjEq : r + j.val = m := by dsimp [j]; omega
      refine ⟨(e j).val, (hfMem _).mpr ⟨j, by rw [hjEq]⟩, fun y' hy' => ?_⟩
      obtain ⟨j', hEq⟩ := (hfMem _).mp hy'
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
      have hjj : j' = j := Fin.ext (by have := zfNat_injective h1; omega)
      subst hjj; exact h2
  refine ⟨f, hfM, ⟨hfFunc, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩, hfFunc, fun y hy => ?_⟩
  · obtain ⟨j₁, hE1⟩ := (hfMem _).mp h1; obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨j₂, hE2⟩ := (hfMem _).mp h2; obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hE2
    have hjj : j₁ = j₂ := e.injective (Subtype.ext (hy1.symm.trans hy2))
    rw [hjj]
  · let j := e.symm ⟨y, hy⟩
    have hej : (e j).val = y := congrArg Subtype.val (e.apply_symm_apply ⟨y, hy⟩)
    exact ⟨zfNat.{u} (r + j.val), ZFSet.mem_sep.mpr ⟨zfNat_mem_iff.mpr (by omega),
      fun h => by have := zfNat_mem_iff.mp h; omega⟩, (hfMem _).mpr ⟨j, by rw [hej]⟩⟩

end SharedHelpers

/-! ## Section 2: Ground-Model Covering of Nowhere-Dense Trees -/

section LuzinPreservation

/-- Helper: given a prefix-closed nowhere-dense tree `T'` and any `m : ℕ`, there exist `d > m`
and a string `v ∈ rndLevel (zfNat d)` such that every `u ∈ rndLevel (zfNat d)` agreeing with `v`
above `m` misses `T'`. -/
private theorem exists_avoiding_level {T' : ZFSet.{u}}
    (hT'Nwd : IsNowhereDenseTree T')
    (hT'Closed : ∀ s ∈ T', ∀ u ∈ rndBinSeqs.{u}, u ⊆ s → u ∈ T') (m : ℕ) :
    ∃ d : ℕ, m < d ∧ ∃ v ∈ rndLevel (zfNat.{u} d),
      ∀ s ∈ rndLevel (zfNat.{u} m), ∀ u ∈ rndLevel (zfNat.{u} d), s ⊆ u →
        (∀ j ∈ zfNat.{u} d, j ∉ zfNat.{u} m → ∀ c ∈ zfNat.{u} 2,
          ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ u) → u ∉ T' := by
  classical
  have hApp : ∀ {a b : ℕ} (x : Fin a → Bool) (y : Fin b → Bool) (i : Fin (a + b)),
      Fin.append x y i = if h : i.val < a then x ⟨i.val, h⟩ else y ⟨i.val - a, by omega⟩ := by
    intro a b x y i
    by_cases h : i.val < a
    · simp [Fin.append, Fin.addCases, h]; rfl
    · simp [Fin.append, Fin.addCases, h]; rfl
  -- Induct over finite subsets `S ⊆ Fin m → Bool` to build a single suffix `b : Fin k → Bool`
  -- such that `binSeqOfFin (m + k) (Fin.append f b) ∉ T'` for all `f ∈ S`.
  have hInd : ∀ S : Finset (Fin m → Bool), ∃ (k : ℕ) (b : Fin k → Bool),
      ∀ f ∈ S, binSeqOfFin.{u} (m + k) (Fin.append f b) ∉ T' := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨0, Fin.elim0, fun _ h => (Finset.notMem_empty _ h).elim⟩
    | @insert g S _ ih =>
      obtain ⟨k, b, hb⟩ := ih
      let u0 := binSeqOfFin.{u} (m + k) (Fin.append g b)
      obtain ⟨w, hwB, hu0w, hwNot⟩ := hT'Nwd.2 u0 (binSeqOfFin_mem_rndBinSeqs (m + k) _)
      obtain ⟨lenW, hlenW, hwF⟩ := mem_finSeqs.mp hwB
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hlenW
      have hwLev : w ∈ rndLevel (zfNat.{u} L) := (mem_rndLevel (zfNat_mem_omega L)).mpr hwF
      obtain ⟨fw, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel hwLev
      have hmkLe : m + k ≤ L := by
        by_contra hlt; push Not at hlt
        have hdomSub : zfNat.{u} (m + k) ⊆ zfNat.{u} L := fun a ha => by
          obtain ⟨y, hy⟩ := mem_dom.mp (dom_binSeqOfFin (m + k) (Fin.append g b) ▸ ha)
          exact dom_binSeqOfFin L fw ▸ mem_dom.mpr ⟨y, hu0w hy⟩
        exact ZFSet.mem_irrefl _ (hdomSub (zfNat_mem_iff.mpr hlt))
      let r := L - (m + k)
      have hEqL : m + (k + r) = L := by omega
      let c : Fin r → Bool := fun i => fw ⟨m + k + i.val, by omega⟩
      let b' : Fin (k + r) → Bool := Fin.append b c
      refine ⟨k + r, b', fun f hf => ?_⟩
      rcases Finset.mem_insert.mp hf with hEq | hfS
      · subst hEq
        -- `binSeqOfFin (m + (k + r)) (Fin.append f b') = binSeqOfFin L fw ∉ T'`.
        have hEqW : binSeqOfFin.{u} (m + (k + r)) (Fin.append f b') = binSeqOfFin.{u} L fw := by
          have hSub1 : binSeqOfFin.{u} (m + (k + r)) (Fin.append f b') ⊆ binSeqOfFin.{u} L fw := by
            rw [binSeqOfFin_subset_iff (le_of_eq hEqL)]
            intro i
            by_cases hi1 : i.val < m + k
            · have hu0Sub := (binSeqOfFin_subset_iff hmkLe (Fin.append f b) fw).mp hu0w ⟨i.val, hi1⟩
              rw [← hu0Sub, hApp, hApp]
              by_cases hi0 : i.val < m
              · simp [hi0]
              · have hkLt : i.val - m < k := by omega
                simp [b', hApp, hi0, hkLt]
            · have hNotM : ¬ i.val < m := by omega
              have hNotK : ¬ i.val - m < k := by omega
              rw [hApp]
              simp only [b', hApp, hNotM, hNotK, ↓reduceDIte, c]
              congr 1; apply Fin.ext; dsimp; omega
          have hSub2 : binSeqOfFin.{u} L fw ⊆ binSeqOfFin.{u} (m + (k + r)) (Fin.append f b') := by
            rw [binSeqOfFin_subset_iff (le_of_eq hEqL.symm)]
            intro i
            exact ((binSeqOfFin_subset_iff (le_of_eq hEqL) _ _).mp hSub1
              ⟨i.val, by omega⟩).symm
          exact ZFSet.ext fun z => ⟨fun hz => hSub1 hz, fun hz => hSub2 hz⟩
        rwa [hEqW]
      · intro hIn
        apply hb f hfS
        refine hT'Closed _ hIn _ (binSeqOfFin_mem_rndBinSeqs (m + k) _) ?_
        rw [binSeqOfFin_subset_iff (by omega)]
        intro i
        rw [hApp, hApp]
        by_cases hi0 : i.val < m
        · simp [hi0]
        · have hkLt : i.val - m < k := by omega
          simp [b', hApp, hi0, hkLt]
  obtain ⟨k, b, hb⟩ := hInd Finset.univ
  let d := m + k + 1
  let vFn : Fin d → Bool := fun i =>
    if h1 : i.val < m then false
    else if h2 : i.val - m < k then b ⟨i.val - m, h2⟩ else false
  refine ⟨d, by omega, binSeqOfFin.{u} d vFn, binSeqOfFin_mem_rndLevel d vFn,
    fun s hs u hu hsu hAgree huT => ?_⟩
  obtain ⟨fs, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel hs
  obtain ⟨fu, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel hu
  apply hb fs (Finset.mem_univ fs)
  refine hT'Closed _ huT _ (binSeqOfFin_mem_rndBinSeqs (m + k) _) ?_
  rw [binSeqOfFin_subset_iff (by omega)]
  intro i
  rw [hApp]
  by_cases hi0 : i.val < m
  · have hEqS := (binSeqOfFin_subset_iff (by omega) fs fu).mp hsu ⟨i.val, hi0⟩
    simpa [hi0] using hEqS
  · have hInV := (pair_mem_binSeqOfFin_iff d vFn ⟨i.val, by omega⟩ _).mpr rfl
    have hInU := hAgree (zfNat.{u} i.val) (zfNat_mem_iff.mpr (by omega))
      (fun hm => hi0 (zfNat_mem_iff.mp hm)) _
      (by split <;> [exact one_mem_zfNat_two; exact empty_mem_zfNat_two]) hInV
    have hBit := (pair_mem_binSeqOfFin_iff d fu ⟨i.val, by omega⟩ _).mp hInU
    have hvEq : vFn ⟨i.val, by omega⟩ = b ⟨i.val - m, by omega⟩ := by
      simp [vFn, hi0, show i.val - m < k by omega]
    rw [hvEq] at hBit
    simp only [hi0, ↓reduceDIte]
    cases hbVal : b ⟨i.val - m, by omega⟩ <;> cases hfu : fu ⟨i.val, by omega⟩ <;>
      simp only [hbVal, hfu, Bool.false_eq_true, ↓reduceIte] at hBit ⊢
    · exact (empty_ne_zfNat_one hBit).elim
    · exact (empty_ne_zfNat_one hBit.symm).elim

/-- Helper: every `d ∈ omegaFunsIn MG` is dominated everywhere by some `g ∈ omegaFunsIn M`. -/
private theorem sacksIter_dominate_everywhere (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {d : ZFSet.{u}}
    (hd : d ∈ omegaFunsIn (M.extend (sacksIterPoset M) hG).carrier) :
    ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega.{u}, apply d n ⊆ apply g n := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨Sl, hSlF, hSlSpec⟩ := sacksIter_slalom M hG hW hd
  obtain ⟨hSlM, hSlIsF⟩ := (mem_funsIn hW (powersetIn_mem hW)).mp hSlF
  let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn M.carrier ZFSet.omega.{u},
      ZFSet.pair n S ∈ Sl ∧ ∃ u ∈ ZFSet.omega.{u},
        (∀ x ∈ u, ∃ a ∈ S, x ∈ a) ∧ (∀ a ∈ S, ∀ x ∈ a, x ∈ u) ∧
        ∃ y ∈ ZFSet.omega.{u}, y = insert u u ∧ pr = ZFSet.pair n y)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hgM : g ∈ M.carrier := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ S ∈ ρ 2, ZFSet.pair n S ∈ ρ 3 ∧
          ∃ u ∈ ρ 1, (∀ x ∈ u, ∃ a ∈ S, x ∈ a) ∧ (∀ a ∈ S, ∀ x ∈ a, x ∈ u) ∧
            ∃ y ∈ ρ 1, y = insert u u ∧ ρ 0 = ZFSet.pair n y) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.bex 3
          ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.mem 1 0))).and
            ((PureDelta0.ball 1 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).and
              (PureDelta0.bex 4 ((PureDelta0.isSucc 1 0).and (PureDelta0.isPair 3 0 4))))))))
    exact sep_mem_of_definable ((hForm.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, powersetIn M.carrier ZFSet.omega.{u}, Sl] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hW
        · exact powersetIn_mem hW
        · exact hSlM).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (prod_mem hW hW)
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨_, f', hf', hSlEq⟩ := hSlSpec k
    have hSU := sUnion_sacksSlalom_omega_mem hf'
    have hPairSl := pair_apply_mem (isFunction_of_isFunc hSlIsF) (dom_eq_of_isFunc hSlIsF ▸ hn)
    let u := ZFSet.sUnion (apply Sl (zfNat.{u} k))
    have huW : u ∈ ZFSet.omega.{u} := by dsimp only [u]; rw [hSlEq]; exact hSU.1
    refine ⟨insert u u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ huW⟩,
      zfNat.{u} k, hn, apply Sl (zfNat.{u} k), apply_mem_codomain hSlIsF hn, hPairSl, u, huW,
      fun x hx => ZFSet.mem_sUnion.mp hx, fun a ha x hx => ZFSet.mem_sUnion.mpr ⟨a, ha, hx⟩,
      insert u u, ZFSet.omega_succ huW, rfl, rfl⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, S', _, hSl', u', _, hu1, hu2, _, _, rfl, hEq⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hSEq := (isFunction_of_isFunc hSlIsF).2 _ S' _ hSl' hPairSl
    have huEq : u' = u := ZFSet.ext fun x => by
      rw [ZFSet.mem_sUnion, ← hSEq]; exact ⟨hu1 x, fun ⟨a, ha, hx⟩ => hu2 a ha x hx⟩
    rw [huEq]
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hgM, hgFunc⟩, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hdIn, f', hf', hSlEq⟩ := hSlSpec k
  have hSU := sUnion_sacksSlalom_omega_mem hf'
  have hPairSl := pair_apply_mem (isFunction_of_isFunc hSlIsF) (dom_eq_of_isFunc hSlIsF ▸ hn)
  let u := ZFSet.sUnion (apply Sl (zfNat.{u} k))
  have huW : u ∈ ZFSet.omega.{u} := by dsimp only [u]; rw [hSlEq]; exact hSU.1
  have hgVal : apply g (zfNat.{u} k) = insert u u :=
    apply_eq_of_mem (isFunction_of_isFunc hgFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ huW⟩, zfNat.{u} k, hn,
        apply Sl (zfNat.{u} k), apply_mem_codomain hSlIsF hn, hPairSl, u, huW,
        fun x hx => ZFSet.mem_sUnion.mp hx, fun a ha x hx => ZFSet.mem_sUnion.mpr ⟨a, ha, hx⟩,
        insert u u, ZFSet.omega_succ huW, rfl, rfl⟩)
  rw [hgVal]
  have := hSU.2 (apply d (zfNat.{u} k)) (hSlEq ▸ hdIn)
  rwa [← hSlEq] at this

/-- Helper: given a prefix-closed nowhere-dense tree `T' ∈ MG`, build a ground-model strictly
increasing sequence `e ∈ omegaFunsIn M` (`e(0) = 0`) such that every interval `[e(n), e(n+1))`
admits an avoiding string for `T'`. -/
private theorem exists_ground_avoiding_endpoints (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {T' : ZFSet.{u}}
    (hT'MG : T' ∈ (M.extend (sacksIterPoset M) hG).carrier)
    (hT'Nwd : IsNowhereDenseTree T')
    (hT'Closed : ∀ s ∈ T', ∀ u ∈ rndBinSeqs.{u}, u ⊆ s → u ∈ T') :
    ∃ e ∈ omegaFunsIn M.carrier,
      apply e ∅ = ∅ ∧
      (∀ n ∈ ZFSet.omega.{u}, apply e n ∈ apply e (insert n n)) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ rndLevel (apply e (insert n n)),
        ∀ s ∈ rndLevel (apply e n), ∀ u ∈ rndLevel (apply e (insert n n)), s ⊆ u →
          (∀ j ∈ apply e (insert n n), j ∉ apply e n → ∀ c ∈ zfNat.{u} 2,
            ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ u) → u ∉ T' := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hSub := subset_genericExtension (sacksIterPoset M) hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  -- Step 1: Select `d ∈ omegaFunsIn MG` giving avoiding lengths for every `m ∈ ω`.
  let Avoid (m k : ZFSet.{u}) : Prop :=
    m ∈ k ∧ ∃ v ∈ rndBinSeqs.{u}, ZFSet.IsFunc k (zfNat.{u} 2) v ∧
      ∀ s ∈ rndBinSeqs.{u}, ZFSet.IsFunc m (zfNat.{u} 2) s →
      ∀ u ∈ rndBinSeqs.{u}, ZFSet.IsFunc k (zfNat.{u} 2) u →
        s ⊆ u → (∀ j ∈ k, j ∉ m → ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ u) →
          u ∉ T'
  have hAvoidDef : Definable2 MG Avoid := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ∈ ρ 1 ∧ ∃ v ∈ ρ 2, ZFSet.IsFunc (ρ 1) (ρ 3) v ∧
          ∀ s ∈ ρ 2, ZFSet.IsFunc (ρ 0) (ρ 3) s →
          ∀ u ∈ ρ 2, ZFSet.IsFunc (ρ 1) (ρ 3) u →
            s ⊆ u → (∀ j ∈ ρ 1, j ∉ ρ 0 → ∀ c ∈ ρ 3, ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ u) →
              u ∉ ρ 4) :=
      (PureDelta0.mem 0 1).and (PureDelta0.bex 2 ((pureDelta0_isFunc 2 4 0).and
        (PureDelta0.ball 3 ((pureDelta0_isFunc 2 5 0).imp
          (PureDelta0.ball 4 ((pureDelta0_isFunc 4 6 0).imp
            ((PureDelta0.subset 1 0).imp
              ((PureDelta0.ball 4 (((PureDelta0.mem 0 4).not).imp
                (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 4).imp
                  (PureDelta0.pair_mem 1 0 2))))).imp
                (PureDelta0.mem 0 7).not))))))))
    exact (((((hForm.toDefinablePred (M := MG)).reindex
        (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | _ => 2)).spec
        (hSub rndBinSeqs_mem)).spec (hSub h2M)).spec hT'MG).of_iff fun _ _ => by
      simp only [Avoid, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨d, hdMG, hdFunc, hdSpec⟩ := exists_selector_of_definable (M := MG) omega_mem omega_mem
    hAvoidDef fun m hm => by
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨k, hmk, v, hvLev, hvSpec⟩ := exists_avoiding_level hT'Nwd hT'Closed m'
      refine ⟨zfNat.{u} k, zfNat_mem_omega k, zfNat_mem_iff.mpr hmk, v, ZFSet.sep_subset hvLev,
        (mem_rndLevel (zfNat_mem_omega k)).mp hvLev, fun s _ hsF u _ huF hsu hAg =>
          hvSpec s ((mem_rndLevel hm).mpr hsF) u ((mem_rndLevel (zfNat_mem_omega k)).mpr huF)
            hsu hAg⟩
  -- Step 2: Dominate `d` everywhere by a ground-model function `g ∈ omegaFunsIn M`.
  obtain ⟨g, hgFuns, hgDom⟩ := sacksIter_dominate_everywhere M hG
    (mem_omegaFunsIn.mpr ⟨hdMG, hdFunc⟩)
  obtain ⟨hgM, hgFunc⟩ := mem_omegaFunsIn.mp hgFuns
  -- Step 3: Recursively define `e ∈ omegaFunsIn M` with `e(0) = 0`, `e(n+1) = g(e n) + 1`.
  let StepE (n prev y : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ y = ∅) ∨
    ∃ p ∈ ZFSet.omega.{u}, n = insert p p ∧ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair p a ∈ prev ∧
      ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair a b ∈ g ∧ y = insert b b
  have hStepEDef : Definable3 M.carrier StepE := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 0 = ρ 3 ∧ ρ 2 = ρ 3) ∨
        ∃ p ∈ ρ 4, ρ 0 = insert p p ∧ ∃ a ∈ ρ 4, ZFSet.pair p a ∈ ρ 1 ∧
          ∃ b ∈ ρ 4, ZFSet.pair a b ∈ ρ 5 ∧ ρ 2 = insert b b) :=
      ((PureDelta0.eq 0 3).and (PureDelta0.eq 2 3)).or
        (PureDelta0.bex 4 ((PureDelta0.isSucc 0 1).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.isSucc 0 5)))))))
    exact (((((hForm.toDefinablePred.reindex
        (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | _ => 2)).spec
        (empty_mem M.carrier)).spec hW).spec hgM).of_iff fun _ _ => by
      simp only [StepE, Function.comp_apply, envCons_zero, envCons_succ])
  obtain ⟨e, heM, heFunc, heRec⟩ := exists_recursion_of_definable (M := M.carrier)
    hW isOrdinal_omega hW ZFSet.omega_zero hStepEDef
  have he0 : apply e ∅ = ∅ := by
    have h := heRec ∅ ZFSet.omega_zero ⟨∅, ZFSet.omega_zero, Or.inl ⟨rfl, rfl⟩⟩
    rcases h with ⟨_, h0⟩ | ⟨p, _, h0, _⟩
    · exact h0
    · exact (ZFSet.notMem_empty p (h0 ▸ ZFSet.mem_insert p p)).elim
  have heSucc : ∀ n ∈ ZFSet.omega.{u},
      apply e (insert n n) = insert (apply g (apply e n)) (apply g (apply e n)) := by
    intro n hn
    have hen : apply e n ∈ ZFSet.omega.{u} := apply_mem_codomain heFunc hn
    have hgen : apply g (apply e n) ∈ ZFSet.omega.{u} := apply_mem_codomain hgFunc hen
    have hPairR : ZFSet.pair n (apply e n) ∈ restrict e (insert n n) :=
      mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hn),
        n, ZFSet.mem_insert n n, apply e n, rfl⟩
    have hPairG := pair_apply_mem (isFunction_of_isFunc hgFunc) (dom_eq_of_isFunc hgFunc ▸ hen)
    have h := heRec (insert n n) (ZFSet.omega_succ hn) ⟨insert (apply g (apply e n))
      (apply g (apply e n)), ZFSet.omega_succ hgen,
      Or.inr ⟨n, hn, rfl, apply e n, hen, hPairR, apply g (apply e n), hgen, hPairG, rfl⟩⟩
    rcases h with ⟨h0, _⟩ | ⟨p, _, hEq, a, _, hpa, b, _, hab, hy⟩
    · exact (ZFSet.notMem_empty n (h0 ▸ ZFSet.mem_insert n n)).elim
    · have hpn : p = n := by
        obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨p', rfl⟩ := mem_omega_iff.mp ‹p ∈ ZFSet.omega.{u}›
        exact congrArg zfNat (Nat.succ.inj (zfNat_injective hEq.symm))
      subst hpn
      have haEq : a = apply e p :=
        (isFunction_of_isFunc heFunc).2 p a (apply e p) (mem_restrict.mp hpa).1
          (pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hn))
      subst haEq
      have hbEq : b = apply g (apply e p) :=
        (isFunction_of_isFunc hgFunc).2 (apply e p) b _ hab hPairG
      rw [hy, hbEq]
  refine ⟨e, mem_omegaFunsIn.mpr ⟨heM, heFunc⟩, he0, fun n hn => ?_, fun n hn => ?_⟩
  · have hen := apply_mem_codomain heFunc hn
    have h1 := (hdSpec (apply e n) hen).1
    have h2 := hgDom (apply e n) hen h1
    rw [heSucc n hn]
    exact ZFSet.mem_insert_of_mem _ h2
  · have hen := apply_mem_codomain heFunc hn
    obtain ⟨hLtD, v0, _, hv0F, hv0Avoid⟩ := hdSpec (apply e n) hen
    have hdnW : apply d (apply e n) ∈ ZFSet.omega.{u} := apply_mem_codomain hdFunc hen
    have hSub : apply d (apply e n) ⊆ apply e (insert n n) := fun a ha => by
      rw [heSucc n hn]; exact ZFSet.mem_insert_of_mem _ (hgDom (apply e n) hen ha)
    obtain ⟨k0, hk0⟩ := mem_omega_iff.mp hdnW
    obtain ⟨k1, hEqK1⟩ := mem_omega_iff.mp (apply_mem_codomain heFunc (ZFSet.omega_succ hn))
    rw [hk0] at hSub hLtD hv0F hv0Avoid
    rw [hEqK1] at hSub ⊢
    obtain ⟨fv0, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel
      ((mem_rndLevel (zfNat_mem_omega k0)).mpr hv0F)
    have hk0Le : k0 ≤ k1 := by
      by_contra hlt; push Not at hlt
      exact ZFSet.mem_irrefl _ (hSub (zfNat_mem_iff.mpr hlt))
    let fv1 : Fin k1 → Bool := fun i => if h : i.val < k0 then fv0 ⟨i.val, h⟩ else false
    refine ⟨binSeqOfFin.{u} k1 fv1, binSeqOfFin_mem_rndLevel k1 fv1,
      fun s hs u hu hsu hAgree huT => ?_⟩
    obtain ⟨fu, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel hu
    let fu0 : Fin k0 → Bool := fun i => fu ⟨i.val, Nat.lt_of_lt_of_le i.isLt hk0Le⟩
    have hu0Sub : binSeqOfFin.{u} k0 fu0 ⊆ binSeqOfFin.{u} k1 fu :=
      (binSeqOfFin_subset_iff hk0Le fu0 fu).mpr fun _ => rfl
    have hu0T : binSeqOfFin.{u} k0 fu0 ∈ T' :=
      hT'Closed _ huT _ (binSeqOfFin_mem_rndBinSeqs k0 fu0) hu0Sub
    have hsSubU0 : s ⊆ binSeqOfFin.{u} k0 fu0 := by
      obtain ⟨m', hmEq⟩ := mem_omega_iff.mp hen
      rw [hmEq] at hs hLtD
      obtain ⟨fs, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel hs
      have hmLe0 : m' ≤ k0 := Nat.le_of_lt (zfNat_mem_iff.mp hLtD)
      rw [binSeqOfFin_subset_iff hmLe0]
      intro i
      exact (binSeqOfFin_subset_iff (hmLe0.trans hk0Le) fs fu).mp hsu i
    refine hv0Avoid s (ZFSet.sep_subset hs) ((mem_rndLevel hen).mp hs)
      (binSeqOfFin.{u} k0 fu0) (binSeqOfFin_mem_rndBinSeqs k0 fu0)
      ((mem_rndLevel (zfNat_mem_omega k0)).mp (binSeqOfFin_mem_rndLevel k0 fu0)) hsSubU0
      (fun j hj hjNot c hc hjv0 => ?_) hu0T
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hj
    have hEqC := (pair_mem_binSeqOfFin_iff k0 fv0 ⟨i, hi⟩ c).mp hjv0
    have hInV1 : ZFSet.pair (zfNat.{u} i) c ∈ binSeqOfFin.{u} k1 fv1 := by
      rw [pair_mem_binSeqOfFin_iff k1 fv1 ⟨i, Nat.lt_of_lt_of_le hi hk0Le⟩ c]
      simpa [fv1, hi] using hEqC
    have hInU := hAgree (zfNat.{u} i) (zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le hi hk0Le))
      hjNot c hc hInV1
    have hC2 := (pair_mem_binSeqOfFin_iff k1 fu ⟨i, Nat.lt_of_lt_of_le hi hk0Le⟩ c).mp hInU
    exact (pair_mem_binSeqOfFin_iff k0 fu0 ⟨i, hi⟩ c).mpr hC2

/-- Helper: build the ground-model mega-block index endpoints `a ∈ omegaFunsIn M` with `a(0) = 0`
and `HasBijectionIn M (a(k+1) \ a(k)) (sacksIndexSet M k)`. -/
private theorem exists_ground_megaBlocks (M : CTM.{u}) :
    ∃ a ∈ omegaFunsIn M.carrier,
      apply a ∅ = ∅ ∧
      ∀ k ∈ ZFSet.omega.{u},
        apply a k ∈ apply a (insert k k) ∧
        HasBijectionIn M.carrier
          (ZFSet.sep (fun i => i ∉ apply a k) (apply a (insert k k)))
          (sacksIndexSet M.carrier k) := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  -- Define `StepA (k prev y)` so `a(0) = 0` and `a(p+1) = y` with `a(p) ∈ y` and
  -- `HasBijectionIn M (y \ a(p)) (sacksIndexSet M p)`.
  let StepA (n prev y : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ y = ∅) ∨
    ∃ p ∈ ZFSet.omega.{u}, n = insert p p ∧ ∃ r ∈ ZFSet.omega.{u}, ZFSet.pair p r ∈ prev ∧
      r ∈ y ∧ ∃ I ∈ M.carrier, (∀ i ∈ I, i ∈ y ∧ i ∉ r) ∧ (∀ i ∈ y, i ∉ r → i ∈ I) ∧
        ∃ S ∈ M.carrier, S = sacksIndexSet M.carrier p ∧ HasBijectionIn M.carrier I S
  have hStepADef : Definable3 M.carrier StepA := by
    have hTrans := TransitiveModel.trans (M := M.carrier)
    -- Inner vars under `p, r, I, S`:
    -- 0: S, 1: I, 2: r, 3: p, 4: n, 5: prev, 6: y
    have hDiffI : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ i ∈ ρ 1, i ∈ ρ 6 ∧ i ∉ ρ 2) ∧ (∀ i ∈ ρ 6, i ∉ ρ 2 → i ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 7).and (PureDelta0.mem 0 3).not)).and
        (PureDelta0.ball 6 ((PureDelta0.mem 0 3).not.imp (PureDelta0.mem 0 2)))
    have hZero : DefinablePred M.carrier (fun ρ => ρ 0 = ∅ ∧ ρ 2 = ∅) :=
      (((PureDelta0.eq 1 0).and (PureDelta0.eq 3 0)).toDefinablePred.spec
        (empty_mem M.carrier)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hSucc :=
      DefinablePred.bex_const hTrans hW
        ((PureDelta0.isSucc 0 1).toDefinablePred.and
          (DefinablePred.bex_const hTrans hW
            ((PureDelta0.pair_mem 1 0 3).toDefinablePred.and
              ((PureDelta0.mem 0 4).toDefinablePred.and
                (DefinablePred.ex
                  (DefinablePred.ex
                    ((hDiffI.toDefinablePred).and
                      ((definable2_sacksIndexSet.reindex (fun | 0 => 3 | _ => 0)).and
                        (definable2_hasBijectionIn.reindex (fun | 0 => 1 | _ => 0))))))))))
    refine (hZero.or hSucc).of_iff fun ρ _ => ?_
    simp only [StepA, Function.comp_apply, envCons_zero, envCons_succ]
    refine or_congr Iff.rfl (exists_congr fun p => and_congr_right fun _ =>
      and_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun I => and_congr_right fun _ => ?_)
    constructor
    · rintro ⟨S, hSM, ⟨hI1, hI2⟩, hSEq, hBij⟩
      exact ⟨hI1, hI2, S, hSM, hSEq, hBij⟩
    · rintro ⟨hI1, hI2, S, hSM, hSEq, hBij⟩
      exact ⟨S, hSM, ⟨hI1, hI2⟩, hSEq, hBij⟩
  obtain ⟨a, haM, haFunc, haRec⟩ := exists_recursion_of_definable (M := M.carrier)
    hW isOrdinal_omega hW ZFSet.omega_zero hStepADef
  have ha0 : apply a ∅ = ∅ := by
    rcases haRec ∅ ZFSet.omega_zero ⟨∅, ZFSet.omega_zero, Or.inl ⟨rfl, rfl⟩⟩ with
      ⟨_, h0⟩ | ⟨p, _, h0, _⟩
    · exact h0
    · exact (ZFSet.notMem_empty p (h0 ▸ ZFSet.mem_insert p p)).elim
  refine ⟨a, mem_omegaFunsIn.mpr ⟨haM, haFunc⟩, ha0, fun k hk => ?_⟩
  obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
  have hakW : apply a (zfNat.{u} k') ∈ ZFSet.omega.{u} := apply_mem_codomain haFunc hk
  obtain ⟨r, hrEq⟩ := mem_omega_iff.mp hakW
  let K := 2 ^ (k' ^ 3)
  have hKpos : 0 < K := Nat.one_le_pow _ _ (by omega)
  let I0 := ZFSet.sep (fun i => i ∉ zfNat.{u} r) (zfNat.{u} (r + K))
  have hI0M : I0 ∈ M.carrier := sep_mem_of_definable
    (((Delta0Pred.mem_const (M.model.trans hW (zfNat_mem_omega r)) 0).not.toDefinable).of_iff
      fun _ _ => Iff.rfl)
    (M.model.trans hW (zfNat_mem_omega (r + K)))
  have hPairA : ZFSet.pair (zfNat.{u} k') (zfNat.{u} r) ∈ restrict a (zfNat.{u} (k' + 1)) :=
    mem_restrict.mpr ⟨hrEq ▸ pair_apply_mem (isFunction_of_isFunc haFunc)
      (dom_eq_of_isFunc haFunc ▸ hk), zfNat.{u} k', ZFSet.mem_insert _ _, zfNat.{u} r, rfl⟩
  have hStep := haRec (zfNat.{u} (k' + 1)) (zfNat_mem_omega (k' + 1))
    ⟨zfNat.{u} (r + K), zfNat_mem_omega (r + K), Or.inr ⟨zfNat.{u} k', hk, rfl,
      zfNat.{u} r, zfNat_mem_omega r, hPairA, zfNat_mem_iff.mpr (by omega), I0, hI0M,
      fun i hi => ZFSet.mem_sep.mp hi, fun i hi hni => ZFSet.mem_sep.mpr ⟨hi, hni⟩,
      sacksIndexSet M.carrier (zfNat.{u} k'),
      sacksIndexSet_mem (M.model.trans hW hk), rfl,
      exists_bijection_diff_sacksIndexSet r k'⟩⟩
  rcases hStep with ⟨h0, _⟩ | ⟨p, hpW, hEq, r', _, hpr, hr'y, I, _, hI1, hI2, S, _, hSEq, hBij⟩
  · exact (ZFSet.notMem_empty (zfNat.{u} k') (h0 ▸ ZFSet.mem_insert _ _)).elim
  · have hpk : p = zfNat.{u} k' := by
      obtain ⟨p', rfl⟩ := mem_omega_iff.mp hpW
      exact congrArg zfNat (Nat.succ.inj (zfNat_injective hEq.symm))
    subst hpk
    have hr'Eq : r' = apply a (zfNat.{u} k') :=
      (isFunction_of_isFunc haFunc).2 _ r' _ (mem_restrict.mp hpr).1
        (pair_apply_mem (isFunction_of_isFunc haFunc) (dom_eq_of_isFunc haFunc ▸ hk))
    subst hr'Eq
    have hIEq : I = ZFSet.sep (fun i => i ∉ apply a (zfNat.{u} k'))
        (apply a (zfNat.{u} (k' + 1))) := ZFSet.ext fun i => by
      rw [ZFSet.mem_sep]; exact ⟨hI1 i, fun ⟨h1, h2⟩ => hI2 i h1 h2⟩
    exact ⟨hr'y, hIEq ▸ hSEq ▸ hBij⟩

/-- Helper: given a finite avoiding family on mega-block `k`, splice them into a single binary
sequence `F_k ∈ rndLevel (e (a (k + 1)))` avoiding `T'` on every sub-interval `[e i, e (i+1))`
for `i ∈ a (k + 1) \ a k`. -/
private theorem exists_megaBlock_avoiding_seq {e a T' : ZFSet.{u}}
    (heFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} e)
    (heInc : ∀ n ∈ ZFSet.omega.{u}, apply e n ∈ apply e (insert n n))
    (haFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} a)
    (haInc : ∀ k ∈ ZFSet.omega.{u}, apply a k ∈ apply a (insert k k))
    (hAvoid : ∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ rndLevel (apply e (insert n n)),
      ∀ s ∈ rndLevel (apply e n), ∀ u ∈ rndLevel (apply e (insert n n)), s ⊆ u →
        (∀ j ∈ apply e (insert n n), j ∉ apply e n → ∀ c ∈ zfNat.{u} 2,
          ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ u) → u ∉ T')
    (k : ℕ) :
    ∃ fk ∈ rndLevel (apply e (apply a (zfNat.{u} (k + 1)))),
      ∀ i ∈ apply a (zfNat.{u} (k + 1)), i ∉ apply a (zfNat.{u} k) →
        ∀ s ∈ rndLevel (apply e i), ∀ u ∈ rndLevel (apply e (insert i i)), s ⊆ u →
          (∀ j ∈ apply e (insert i i), j ∉ apply e i → ∀ c ∈ zfNat.{u} 2,
            ZFSet.pair j c ∈ fk → ZFSet.pair j c ∈ u) → u ∉ T' := by
  classical
  have hEmono : ∀ n₁ n₂ : ℕ, n₁ ≤ n₂ →
      ∀ x, x ∈ apply e (zfNat.{u} n₁) → x ∈ apply e (zfNat.{u} n₂) := by
    intro n₁ n₂ hle
    induction n₂, hle using Nat.le_induction with
    | base => exact fun _ h => h
    | succ m _ ih =>
      intro x hx
      have h1 := ih x hx
      have h2 : apply e (zfNat.{u} m) ∈ apply e (zfNat.{u} (m + 1)) :=
        heInc (zfNat.{u} m) (zfNat_mem_omega m)
      obtain ⟨r, hr⟩ := mem_omega_iff.mp (apply_mem_codomain heFunc (zfNat_mem_omega (m + 1)))
      rw [hr] at h2 ⊢
      exact (isOrdinal_zfNat r).isTransitive _ h2 h1
  have heNat : ∀ n : ℕ, ∃ m : ℕ, apply e (zfNat.{u} n) = zfNat.{u} m := fun n =>
    mem_omega_iff.mp (apply_mem_codomain heFunc (zfNat_mem_omega n))
  choose eN heN using heNat
  have heNMono : ∀ n₁ n₂ : ℕ, n₁ ≤ n₂ → eN n₁ ≤ eN n₂ := fun n₁ n₂ hle => by
    by_contra hlt; push Not at hlt
    have h1 := hEmono n₁ n₂ hle (zfNat.{u} (eN n₂)) (heN n₁ ▸ zfNat_mem_iff.mpr hlt)
    rw [heN n₂] at h1; exact ZFSet.mem_irrefl _ h1
  have heNStrict : ∀ n : ℕ, eN n < eN (n + 1) := fun n => by
    have h : apply e (zfNat.{u} n) ∈ apply e (zfNat.{u} (n + 1)) :=
      heInc (zfNat.{u} n) (zfNat_mem_omega n)
    rw [heN n, heN (n + 1)] at h
    exact zfNat_mem_iff.mp h
  obtain ⟨r0, hr0⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega k))
  obtain ⟨r1, hr1⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega (k + 1)))
  have hrLt : r0 < r1 := by
    have h : apply a (zfNat.{u} k) ∈ apply a (zfNat.{u} (k + 1)) :=
      haInc (zfNat.{u} k) (zfNat_mem_omega k)
    rw [hr0, hr1] at h; exact zfNat_mem_iff.mp h
  have hPickV : ∀ i : ℕ, ∃ f : Fin (eN (i + 1)) → Bool,
      ∀ s ∈ rndLevel (zfNat.{u} (eN i)), ∀ u ∈ rndLevel (zfNat.{u} (eN (i + 1))), s ⊆ u →
        (∀ j ∈ zfNat.{u} (eN (i + 1)), j ∉ zfNat.{u} (eN i) → ∀ c ∈ zfNat.{u} 2,
          ZFSet.pair j c ∈ binSeqOfFin.{u} (eN (i + 1)) f → ZFSet.pair j c ∈ u) → u ∉ T' := by
    intro i
    obtain ⟨v, hvLev, hvSpec⟩ := hAvoid (zfNat.{u} i) (zfNat_mem_omega i)
    change v ∈ rndLevel (apply e (zfNat.{u} (i + 1))) at hvLev
    rw [heN (i + 1)] at hvLev
    obtain ⟨f, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel hvLev
    exact ⟨f, fun s hs u hu hsu hAg =>
      hvSpec s (heN i ▸ hs) u (heN (i + 1) ▸ hu) hsu (fun j hj hjNot c hc hjv =>
        hAg j (heN (i + 1) ▸ hj) (fun h => hjNot (heN i ▸ h)) c hc hjv)⟩
  choose vFun hvFun using hPickV
  -- Splice `vFun i` on `[eN i, eN (i + 1))` for `r0 ≤ i < r1`.
  let fkFun : Fin (eN r1) → Bool := fun j =>
    if hEx : ∃ i : Fin r1, eN i.val ≤ j.val ∧ j.val < eN (i.val + 1) then
      vFun hEx.choose.val ⟨j.val, hEx.choose_spec.2⟩
    else false
  refine ⟨binSeqOfFin.{u} (eN r1) fkFun, hr1 ▸ heN r1 ▸ binSeqOfFin_mem_rndLevel (eN r1) fkFun,
    fun i hi1 hi0 s hs u hu hsu hAg => ?_⟩
  rw [hr1] at hi1; rw [hr0] at hi0
  obtain ⟨i', hi'Lt, rfl⟩ := mem_zfNat_nat_iff.mp hi1
  refine hvFun i' s (heN i' ▸ hs) u (heN (i' + 1) ▸ hu) hsu fun j hj hjNot c hc hjv => ?_
  obtain ⟨j', hj'Lt, rfl⟩ := mem_zfNat_nat_iff.mp hj
  have hge : eN i' ≤ j' := by
    by_contra hlt; push Not at hlt; exact hjNot (zfNat_mem_iff.mpr hlt)
  have hjLt1 : j' < eN r1 := Nat.lt_of_lt_of_le hj'Lt (heNMono (i' + 1) r1 hi'Lt)
  have hEx : ∃ idx : Fin r1, eN idx.val ≤ j' ∧ j' < eN (idx.val + 1) :=
    ⟨⟨i', hi'Lt⟩, hge, hj'Lt⟩
  have hUniq : hEx.choose.val = i' := by
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have := heNMono (hEx.choose.val + 1) i' hlt; omega
    · have := heNMono (i' + 1) hEx.choose.val hgt; omega
  have hBit : fkFun ⟨j', hjLt1⟩ = vFun i' ⟨j', hj'Lt⟩ := by
    simp only [fkFun, dite_eq_left hEx]
    have hFinEq : hEx.choose = ⟨i', hi'Lt⟩ := Fin.ext hUniq
    have hApp : ∀ (idx : Fin r1) (h2 : j' < eN (idx.val + 1)), idx = ⟨i', hi'Lt⟩ →
        vFun idx.val ⟨j', h2⟩ = vFun i' ⟨j', hj'Lt⟩ := by
      rintro idx h2 rfl; rfl
    exact hApp hEx.choose hEx.choose_spec.2 hFinEq
  have hInFk : ZFSet.pair (zfNat.{u} j') c ∈ binSeqOfFin.{u} (eN r1) fkFun := by
    rw [pair_mem_binSeqOfFin_iff (eN r1) fkFun ⟨j', hjLt1⟩ c, hBit]
    exact (pair_mem_binSeqOfFin_iff (eN (i' + 1)) (vFun i') ⟨j', hj'Lt⟩ c).mp hjv
  exact hAg (zfNat.{u} j') (heN (i' + 1) ▸ zfNat_mem_iff.mpr hj'Lt)
    (fun h => hjNot (heN i' ▸ h)) c hc hInFk

/-- Helper: given ground-model `e`, `a`, and slalom `Sl : ω → 𝒫^M(rndBinSeqs)` with
`Sl(k) = ran g_k` (`g_k : sacksIndexSet M k → rndBinSeqs`), diagonalize inside `M` to produce
`w ∈ funsIn M ω rndBinSeqs` such that for every `k : ℕ` and every `v ∈ Sl(k)` of length
`e(a(k+1))`, `w(k)` matches `v` on some sub-interval `[e i, e (i+1))` with `i ∈ a(k+1) \ a k`. -/
private theorem exists_ground_diagonal_seq (M : CTM.{u}) {e a Sl : ZFSet.{u}}
    (heM : e ∈ M.carrier) (heFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} e)
    (heInc : ∀ n ∈ ZFSet.omega.{u}, apply e n ∈ apply e (insert n n))
    (haM : a ∈ M.carrier) (haFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} a)
    (haSpec : ∀ k ∈ ZFSet.omega.{u}, apply a k ∈ apply a (insert k k) ∧
      HasBijectionIn M.carrier
        (ZFSet.sep (fun i => i ∉ apply a k) (apply a (insert k k)))
        (sacksIndexSet M.carrier k))
    (hSlM : Sl ∈ M.carrier)
    (hSlF : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn M.carrier rndBinSeqs.{u}) Sl)
    (hSlCard : ∀ k : ℕ, ∃ g ∈ funsIn M.carrier (sacksIndexSet M.carrier (zfNat.{u} k))
      rndBinSeqs.{u}, apply Sl (zfNat.{u} k) = ran g) :
    ∃ w ∈ funsIn M.carrier ZFSet.omega.{u} rndBinSeqs.{u},
      ∀ k : ℕ, apply w (zfNat.{u} k) ∈ rndLevel (apply e (apply a (zfNat.{u} (k + 1)))) ∧
        ∀ v ∈ apply Sl (zfNat.{u} k), v ∈ rndLevel (apply e (apply a (zfNat.{u} (k + 1)))) →
          ∃ i ∈ apply a (zfNat.{u} (k + 1)), i ∉ apply a (zfNat.{u} k) ∧
            ∀ j ∈ apply e (insert i i), j ∉ apply e i → ∀ c ∈ zfNat.{u} 2,
              ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ apply w (zfNat.{u} k) := by
  classical
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := hTrans hW (zfNat_mem_omega 2)
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  let Diag (k wk : ZFSet.{u}) : Prop :=
    ∃ ak ∈ ZFSet.omega.{u}, ZFSet.pair k ak ∈ a ∧
    ∃ ak1 ∈ ZFSet.omega.{u}, ZFSet.pair (insert k k) ak1 ∈ a ∧
    ∃ L ∈ ZFSet.omega.{u}, ZFSet.pair ak1 L ∈ e ∧
      ZFSet.IsFunc L (zfNat.{u} 2) wk ∧
    ∃ S ∈ powersetIn M.carrier rndBinSeqs.{u}, ZFSet.pair k S ∈ Sl ∧
      ∀ v ∈ S, ZFSet.IsFunc L (zfNat.{u} 2) v →
        ∃ i ∈ ak1, i ∉ ak ∧
          ∃ ei ∈ ZFSet.omega.{u}, ZFSet.pair i ei ∈ e ∧
          ∃ ei1 ∈ ZFSet.omega.{u}, ZFSet.pair (insert i i) ei1 ∈ e ∧
            ∀ j ∈ ei1, j ∉ ei → ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ wk
  have hDiagDef : Definable2 M.carrier Diag := by
    -- Build via `PureDelta0` over parameters `[ω, a, e, zfNat 2, powersetIn M rndBinSeqs, Sl]`.
    -- Innermost vars under `k(0), wk(1)` + params `ω(2), a(3), e(4), 2(5), P(B)(6), Sl(7)`:
    have hInner :=
      PureDelta0.bex 3 <| (PureDelta0.mem 0 6).not.and <|
      PureDelta0.bex 9 <| (PureDelta0.isSucc 1 0).and <|
      PureDelta0.bex 10 <| (PureDelta0.pair_mem 2 0 13).and <|
      PureDelta0.bex 11 <| (PureDelta0.pair_mem 2 0 14).and <|
      PureDelta0.ball 0 <| (PureDelta0.mem 0 2).not.imp <|
      PureDelta0.ball 16 <| (PureDelta0.pair_mem 1 0 6).imp (PureDelta0.pair_mem 1 0 13)
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ak ∈ ρ 2, ZFSet.pair (ρ 0) ak ∈ ρ 3 ∧
        ∃ k1 ∈ ρ 2, k1 = insert (ρ 0) (ρ 0) ∧
        ∃ ak1 ∈ ρ 2, ZFSet.pair k1 ak1 ∈ ρ 3 ∧
        ∃ L ∈ ρ 2, ZFSet.pair ak1 L ∈ ρ 4 ∧
          ZFSet.IsFunc L (ρ 5) (ρ 1) ∧
        ∃ S ∈ ρ 6, ZFSet.pair (ρ 0) S ∈ ρ 7 ∧
          ∀ v ∈ S, ZFSet.IsFunc L (ρ 5) v →
            ∃ i ∈ ak1, i ∉ ak ∧
              ∃ i1 ∈ ρ 2, i1 = insert i i ∧
              ∃ ei ∈ ρ 2, ZFSet.pair i ei ∈ ρ 4 ∧
              ∃ ei1 ∈ ρ 2, ZFSet.pair i1 ei1 ∈ ρ 4 ∧
                ∀ j ∈ ei1, j ∉ ei → ∀ c ∈ ρ 5, ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ ρ 1) :=
      PureDelta0.bex 2 <| (PureDelta0.pair_mem 1 0 4).and <|
      PureDelta0.bex 3 <| (PureDelta0.isSucc 2 0).and <|
      PureDelta0.bex 4 <| (PureDelta0.pair_mem 1 0 6).and <|
      PureDelta0.bex 5 <| (PureDelta0.pair_mem 1 0 8).and <|
      (pureDelta0_isFunc 0 9 5).and <|
      PureDelta0.bex 10 <| (PureDelta0.pair_mem 5 0 12).and <|
      PureDelta0.ball 0 <| (pureDelta0_isFunc 2 11 0).imp hInner
    refine (((((((hForm.toDefinablePred.reindex
        (fun | 0 => 6 | 1 => 7 | 2 => 0 | 3 => 1 | 4 => 2 | 5 => 3 | 6 => 4 | _ => 5)).spec
        hW).spec haM).spec heM).spec h2M).spec (powersetIn_mem hBM)).spec hSlM).of_iff fun ρ _ => ?_
    simp only [Diag, Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun ak => and_congr_right fun _ => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨_, _, rfl, ak1, hak1, hpa1, L, hL, hLe, hFw, S, hS, hpS, hAll⟩
      refine ⟨ak1, hak1, hpa1, L, hL, hLe, hFw, S, hS, hpS, fun v hv hFv => ?_⟩
      obtain ⟨i, hi1, hi0, _, _, rfl, ei, hei, hpei, ei1, hei1, hpei1, hAg⟩ := hAll v hv hFv
      exact ⟨i, hi1, hi0, ei, hei, hpei, ei1, hei1, hpei1, hAg⟩
    · rintro ⟨ak1, hak1, hpa1, L, hL, hLe, hFw, S, hS, hpS, hAll⟩
      have hkW : ρ 0 ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (haFunc.1 ‹_›)).1
      refine ⟨insert (ρ 0) (ρ 0), ZFSet.omega_succ hkW, rfl, ak1, hak1, hpa1, L, hL, hLe, hFw,
        S, hS, hpS, fun v hv hFv => ?_⟩
      obtain ⟨i, hi1, hi0, ei, hei, hpei, ei1, hei1, hpei1, hAg⟩ := hAll v hv hFv
      have hiW : i ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hak1 hi1
      exact ⟨i, hi1, hi0, insert i i, ZFSet.omega_succ hiW, rfl, ei, hei, hpei, ei1, hei1,
        hpei1, hAg⟩
  obtain ⟨w, hwM, hwFunc, hwSpec⟩ := exists_selector_of_definable (M := M.carrier) hW hBM hDiagDef
    fun k hk => by
      obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨g, hgFuns, hSlEq⟩ := hSlCard k'
      obtain ⟨_, hgF⟩ := (mem_funsIn (sacksIndexSet_mem (hTrans hW hk)) hBM).mp hgFuns
      obtain ⟨haIncK, bij, hbijM, hbijInj, hbijSurj⟩ := haSpec (zfNat.{u} k') hk
      obtain ⟨r0, hr0⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc hk)
      obtain ⟨r1, hr1⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1)))
      have heNat : ∀ n : ℕ, ∃ m : ℕ, apply e (zfNat.{u} n) = zfNat.{u} m := fun n =>
        mem_omega_iff.mp (apply_mem_codomain heFunc (zfNat_mem_omega n))
      choose eN heN using heNat
      have heNMono : ∀ n₁ n₂ : ℕ, n₁ ≤ n₂ → eN n₁ ≤ eN n₂ := fun n₁ n₂ hle => by
        induction n₂, hle using Nat.le_induction with
        | base => exact le_rfl
        | succ m _ ih =>
          have h : apply e (zfNat.{u} m) ∈ apply e (zfNat.{u} (m + 1)) :=
            heInc (zfNat.{u} m) (zfNat_mem_omega m)
          rw [heN m, heN (m + 1)] at h
          exact ih.trans (Nat.le_of_lt (zfNat_mem_iff.mp h))
      -- Define `wk : Fin (eN r1) → Bool` by copying `g (bij i)` on `[eN i, eN (i + 1))`.
      let wkFun : Fin (eN r1) → Bool := fun j =>
        if hEx : ∃ i : Fin r1, r0 ≤ i.val ∧ eN i.val ≤ j.val ∧ j.val < eN (i.val + 1) then
          let iVal := zfNat.{u} hEx.choose.val
          let v := apply g (apply bij iVal)
          decide (ZFSet.pair (zfNat.{u} j.val) (zfNat.{u} 1) ∈ v)
        else false
      let wk := binSeqOfFin.{u} (eN r1) wkFun
      have hwkB : wk ∈ rndBinSeqs.{u} := binSeqOfFin_mem_rndBinSeqs (eN r1) wkFun
      have hPairAk := pair_apply_mem (isFunction_of_isFunc haFunc) (dom_eq_of_isFunc haFunc ▸ hk)
      have hPairAk1 := pair_apply_mem (isFunction_of_isFunc haFunc)
        (dom_eq_of_isFunc haFunc ▸ zfNat_mem_omega (k' + 1))
      have hPairL := pair_apply_mem (isFunction_of_isFunc heFunc)
        (dom_eq_of_isFunc heFunc ▸ apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1)))
      have hPairSl := pair_apply_mem (isFunction_of_isFunc hSlF) (dom_eq_of_isFunc hSlF ▸ hk)
      have hwkF : ZFSet.IsFunc (apply e (apply a (zfNat.{u} (k' + 1)))) (zfNat.{u} 2) wk := by
        rw [hr1, heN r1]
        exact (mem_rndLevel (zfNat_mem_omega (eN r1))).mp (binSeqOfFin_mem_rndLevel (eN r1) wkFun)
      refine ⟨wk, hwkB, apply a (zfNat.{u} k'), apply_mem_codomain haFunc hk, hPairAk,
        apply a (zfNat.{u} (k' + 1)), apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1)),
        hPairAk1, apply e (apply a (zfNat.{u} (k' + 1))),
        apply_mem_codomain heFunc (apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1))), hPairL,
        hwkF, apply Sl (zfNat.{u} k'), apply_mem_codomain hSlF hk, hPairSl, fun v hv hFv => ?_⟩
      -- Since `v ∈ Sl(k') = ran g`, find `idx` with `g(idx) = v`, then `i` with `bij(i) = idx`.
      obtain ⟨idx, hidxV⟩ := mem_ran.mp (hSlEq ▸ hv)
      have hidxS : idx ∈ sacksIndexSet M.carrier (zfNat.{u} k') :=
        (ZFSet.pair_mem_prod.mp (hgF.1 hidxV)).1
      obtain ⟨i, hiDiff, hiBij⟩ := hbijSurj.2 idx hidxS
      obtain ⟨hi1, hi0⟩ := ZFSet.mem_sep.mp hiDiff
      have hiW : i ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive _ (apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1))) hi1
      refine ⟨i, hi1, hi0, apply e i, apply_mem_codomain heFunc hiW,
        pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hiW),
        apply e (insert i i), apply_mem_codomain heFunc (ZFSet.omega_succ hiW),
        pair_apply_mem (isFunction_of_isFunc heFunc)
          (dom_eq_of_isFunc heFunc ▸ ZFSet.omega_succ hiW),
        fun j hj1 hj0 c hc hjv => ?_⟩
      change i ∈ apply a (zfNat.{u} (k' + 1)) at hi1
      rw [hr1] at hi1; rw [hr0] at hi0
      obtain ⟨i', hi'Lt, rfl⟩ := mem_zfNat_nat_iff.mp hi1
      have hr0Le : r0 ≤ i' := by
        by_contra hlt; push Not at hlt; exact hi0 (zfNat_mem_iff.mpr hlt)
      change j ∈ apply e (zfNat.{u} (i' + 1)) at hj1
      rw [heN (i' + 1)] at hj1; rw [heN i'] at hj0
      obtain ⟨j', hj'Lt, rfl⟩ := mem_zfNat_nat_iff.mp hj1
      have hge : eN i' ≤ j' := by
        by_contra hlt; push Not at hlt; exact hj0 (zfNat_mem_iff.mpr hlt)
      have hjLt1 : j' < eN r1 := Nat.lt_of_lt_of_le hj'Lt (heNMono (i' + 1) r1 hi'Lt)
      have hEx : ∃ t : Fin r1, r0 ≤ t.val ∧ eN t.val ≤ j' ∧ j' < eN (t.val + 1) :=
        ⟨⟨i', hi'Lt⟩, hr0Le, hge, hj'Lt⟩
      have hUniq : hEx.choose.val = i' := by
        by_contra hne
        rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
        · have := heNMono (hEx.choose.val + 1) i' hlt; omega
        · have := heNMono (i' + 1) hEx.choose.val hgt; omega
      have hValEq : apply g (apply bij (zfNat.{u} hEx.choose.val)) = v := by
        rw [hUniq, apply_eq_of_mem (isFunction_of_isFunc hbijInj.1) hiBij,
          apply_eq_of_mem (isFunction_of_isFunc hgF) hidxV]
      have hBit : wkFun ⟨j', hjLt1⟩ = decide (ZFSet.pair (zfNat.{u} j') (zfNat.{u} 1) ∈ v) := by
        simp only [wkFun, dite_eq_left hEx, hValEq]
      rw [pair_mem_binSeqOfFin_iff (eN r1) wkFun ⟨j', hjLt1⟩ c, hBit]
      rcases mem_zfNat_two_iff.mp hc with rfl | rfl
      · have hNot1 : ZFSet.pair (zfNat.{u} j') (zfNat.{u} 1) ∉ v := fun h1 =>
          empty_ne_zfNat_one ((isFunction_of_isFunc hFv).2 _ _ _ hjv h1)
        simp [hNot1]
      · simp [hjv]
  refine ⟨w, (mem_funsIn hW hBM).mpr ⟨hwM, hwFunc⟩, fun k => ?_⟩
  obtain ⟨ak, _, hpa, ak1, _, hpa1, L, hLW, hLe, hFw, S, _, hpS, hAll⟩ :=
    hwSpec (zfNat.{u} k) (zfNat_mem_omega k)
  have hakEq : ak = apply a (zfNat.{u} k) :=
    (isFunction_of_isFunc haFunc).2 _ _ _ hpa
      (pair_apply_mem (isFunction_of_isFunc haFunc) (dom_eq_of_isFunc haFunc ▸ zfNat_mem_omega k))
  have hak1Eq : ak1 = apply a (zfNat.{u} (k + 1)) :=
    (isFunction_of_isFunc haFunc).2 _ _ _ hpa1
      (pair_apply_mem (isFunction_of_isFunc haFunc)
        (dom_eq_of_isFunc haFunc ▸ zfNat_mem_omega (k + 1)))
  have hLEq : L = apply e (apply a (zfNat.{u} (k + 1))) := by
    rw [← hak1Eq]
    have hdom := dom_eq_of_isFunc heFunc ▸
      (hak1Eq ▸ apply_mem_codomain haFunc (zfNat_mem_omega (k + 1)))
    exact (isFunction_of_isFunc heFunc).2 _ _ _ hLe
      (pair_apply_mem (isFunction_of_isFunc heFunc) hdom)
  have hSEq : S = apply Sl (zfNat.{u} k) :=
    (isFunction_of_isFunc hSlF).2 _ _ _ hpS
      (pair_apply_mem (isFunction_of_isFunc hSlF) (dom_eq_of_isFunc hSlF ▸ zfNat_mem_omega k))
  subst hakEq hak1Eq hLEq hSEq
  refine ⟨(mem_rndLevel hLW).mpr hFw, fun v hv hvLev => ?_⟩
  obtain ⟨i, hi1, hi0, ei, _, hpei, ei1, _, hpei1, hAg⟩ := hAll v hv ((mem_rndLevel hLW).mp hvLev)
  have hiW : i ∈ ZFSet.omega.{u} :=
    isOrdinal_omega.isTransitive _ (apply_mem_codomain haFunc (zfNat_mem_omega (k + 1))) hi1
  have heiEq : ei = apply e i :=
    (isFunction_of_isFunc heFunc).2 _ _ _ hpei
      (pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hiW))
  have hei1Eq : ei1 = apply e (insert i i) :=
    (isFunction_of_isFunc heFunc).2 _ _ _ hpei1
      (pair_apply_mem (isFunction_of_isFunc heFunc)
        (dom_eq_of_isFunc heFunc ▸ ZFSet.omega_succ hiW))
  subst heiEq hei1Eq
  exact ⟨i, hi1, hi0, hAg⟩

/-- Helper: build the ground-model nowhere-dense tree `Tstar ∈ M` from ground-model `e`, `a`, `w`
whose blocks avoid the diagonal sequence `w`. -/
private theorem build_ground_nwd_tree (M : CTM.{u}) {e a w : ZFSet.{u}}
    (heM : e ∈ M.carrier) (heFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} e)
    (he0 : apply e ∅ = ∅) (heInc : ∀ n ∈ ZFSet.omega.{u}, apply e n ∈ apply e (insert n n))
    (haM : a ∈ M.carrier) (haFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} a)
    (ha0 : apply a ∅ = ∅) (haInc : ∀ k ∈ ZFSet.omega.{u}, apply a k ∈ apply a (insert k k))
    (hwM : w ∈ M.carrier) (hwF : ZFSet.IsFunc ZFSet.omega.{u} rndBinSeqs.{u} w)
    (hwLev : ∀ k : ℕ, apply w (zfNat.{u} k) ∈ rndLevel (apply e (apply a (zfNat.{u} (k + 1))))) :
    let Tstar := ZFSet.sep (fun t =>
      ∀ k ∈ ZFSet.omega.{u},
        ¬ (apply e (apply a (insert k k)) ⊆ dom t ∧
          ∀ j ∈ apply e (apply a (insert k k)), j ∉ apply e (apply a k) →
            ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ apply w k → ZFSet.pair j c ∈ t))
      rndBinSeqs.{u}
    Tstar ∈ M.carrier ∧ IsNowhereDenseTree Tstar := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := M.model.trans hW (zfNat_mem_omega 2)
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  let Tstar := ZFSet.sep (fun t =>
      ∀ k ∈ ZFSet.omega.{u},
        ¬ (apply e (apply a (insert k k)) ⊆ dom t ∧
          ∀ j ∈ apply e (apply a (insert k k)), j ∉ apply e (apply a k) →
            ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ apply w k → ZFSet.pair j c ∈ t))
    rndBinSeqs.{u}
  have hTstarM : Tstar ∈ M.carrier := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ k ∈ ρ 1, ∀ ak ∈ ρ 1, ZFSet.pair k ak ∈ ρ 2 →
        ∀ k1 ∈ ρ 1, k1 = insert k k →
        ∀ ak1 ∈ ρ 1, ZFSet.pair k1 ak1 ∈ ρ 2 →
        ∀ ea ∈ ρ 1, ZFSet.pair ak ea ∈ ρ 3 →
        ∀ ea1 ∈ ρ 1, ZFSet.pair ak1 ea1 ∈ ρ 3 →
        ∀ wk ∈ ρ 5, ZFSet.pair k wk ∈ ρ 4 →
          ¬ ((∀ j ∈ ea1, j ∈ dom (ρ 0)) ∧
            ∀ j ∈ ea1, j ∉ ea → ∀ c ∈ ρ 6, ZFSet.pair j c ∈ wk → ZFSet.pair j c ∈ ρ 0)) :=
      PureDelta0.ball 1 <|
        PureDelta0.ball 2 <| (PureDelta0.pair_mem 1 0 4).imp <|
        PureDelta0.ball 3 <| (PureDelta0.isSucc 2 0).imp <|
        PureDelta0.ball 4 <| (PureDelta0.pair_mem 1 0 6).imp <|
        PureDelta0.ball 5 <| (PureDelta0.pair_mem 3 0 8).imp <|
        PureDelta0.ball 6 <| (PureDelta0.pair_mem 2 0 9).imp <|
        PureDelta0.ball 11 <| (PureDelta0.pair_mem 6 0 11).imp <|
        ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 8)).and <|
          PureDelta0.ball 1 <| (PureDelta0.mem 0 3).not.imp <|
          PureDelta0.ball 14 <| (PureDelta0.pair_mem 1 0 2).imp (PureDelta0.pair_mem 1 0 9)).not
    refine sep_mem_of_definable ((hForm.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, a, e, w, rndBinSeqs.{u}, zfNat.{u} 2] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact haM
        · exact heM
        · exact hwM
        · exact hBM
        · exact h2M).of_iff fun ρ _ => ?_) hBM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine forall_congr' fun k => imp_congr_right fun hk => ?_
    have hakW := apply_mem_codomain haFunc hk
    have hak1W := apply_mem_codomain haFunc (ZFSet.omega_succ hk)
    have heaW := apply_mem_codomain heFunc hakW
    have hea1W := apply_mem_codomain heFunc hak1W
    have hwkB := apply_mem_codomain hwF hk
    constructor
    · intro h
      exact h _ hakW (pair_apply_mem (isFunction_of_isFunc haFunc) (dom_eq_of_isFunc haFunc ▸ hk))
        (insert k k) (ZFSet.omega_succ hk) rfl _ hak1W
        (pair_apply_mem (isFunction_of_isFunc haFunc)
          (dom_eq_of_isFunc haFunc ▸ ZFSet.omega_succ hk))
        _ heaW (pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hakW))
        _ hea1W (pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hak1W))
        _ hwkB (pair_apply_mem (isFunction_of_isFunc hwF) (dom_eq_of_isFunc hwF ▸ hk))
    · intro h ak _ hpa k1 _ hk1 ak1 _ hpa1 ea _ hpea ea1 _ hpea1 wk _ hpwk
      subst hk1
      have h1 : ak = apply a k := (isFunction_of_isFunc haFunc).2 _ _ _ hpa
        (pair_apply_mem (isFunction_of_isFunc haFunc) (dom_eq_of_isFunc haFunc ▸ hk))
      have h2 : ak1 = apply a (insert k k) := (isFunction_of_isFunc haFunc).2 _ _ _ hpa1
        (pair_apply_mem (isFunction_of_isFunc haFunc)
          (dom_eq_of_isFunc haFunc ▸ ZFSet.omega_succ hk))
      subst h1 h2
      have h3 : ea = apply e (apply a k) := (isFunction_of_isFunc heFunc).2 _ _ _ hpea
        (pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hakW))
      have h4 : ea1 = apply e (apply a (insert k k)) := (isFunction_of_isFunc heFunc).2 _ _ _ hpea1
        (pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hak1W))
      have h5 : wk = apply w k := (isFunction_of_isFunc hwF).2 _ _ _ hpwk
        (pair_apply_mem (isFunction_of_isFunc hwF) (dom_eq_of_isFunc hwF ▸ hk))
      subst h3 h4 h5
      exact h
  have hStep : ∀ n₁ n₂ : ℕ, n₁ < n₂ → ∀ u₁ u₂ : ℕ,
      apply e (zfNat.{u} n₁) = zfNat.{u} u₁ → apply e (zfNat.{u} n₂) = zfNat.{u} u₂ → u₁ < u₂ := by
    intro n₁ n₂ hlt
    induction n₂, hlt using Nat.le_induction with
    | base =>
      intro u₁ u₂ h1 h2
      have h : apply e (zfNat.{u} n₁) ∈ apply e (zfNat.{u} (n₁ + 1)) :=
        heInc (zfNat.{u} n₁) (zfNat_mem_omega n₁)
      rw [h1, h2] at h; exact zfNat_mem_iff.mp h
    | succ p _ ih' =>
      intro u₁ u₂ h1 h2
      obtain ⟨up, hup⟩ := mem_omega_iff.mp (apply_mem_codomain heFunc (zfNat_mem_omega p))
      have hlt1 := ih' u₁ up h1 hup
      have h : apply e (zfNat.{u} p) ∈ apply e (zfNat.{u} (p + 1)) :=
        heInc (zfNat.{u} p) (zfNat_mem_omega p)
      rw [hup, h2] at h
      exact hlt1.trans (zfNat_mem_iff.mp h)
  have hGe : ∀ k : ℕ, ∃ r : ℕ, apply e (apply a (zfNat.{u} k)) = zfNat.{u} r ∧ k ≤ r := by
    intro k
    induction k with
    | zero => exact ⟨0, by change apply e (apply a ∅) = ∅; rw [ha0, he0], le_rfl⟩
    | succ k ih =>
      obtain ⟨r, hr, hkr⟩ := ih
      obtain ⟨r', hr'⟩ := mem_omega_iff.mp
        (apply_mem_codomain heFunc (apply_mem_codomain haFunc (zfNat_mem_omega (k + 1))))
      have haLt : apply a (zfNat.{u} k) ∈ apply a (zfNat.{u} (k + 1)) :=
        haInc (zfNat.{u} k) (zfNat_mem_omega k)
      obtain ⟨ak, hak⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega k))
      obtain ⟨ak1, hak1⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega (k + 1)))
      rw [hak, hak1] at haLt
      have heLt := hStep ak ak1 (zfNat_mem_iff.mp haLt) r r' (hak ▸ hr) (hak1 ▸ hr')
      exact ⟨r', hr', by omega⟩
  refine ⟨hTstarM, ZFSet.sep_subset, fun s hsB => ?_⟩
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨m', rfl⟩ := mem_omega_iff.mp hmW
  obtain ⟨fs, rfl⟩ :=
    exists_binSeqOfFin_of_mem_rndLevel ((mem_rndLevel (zfNat_mem_omega m')).mpr hsF)
  obtain ⟨r0, hr0, hmLe⟩ := hGe m'
  obtain ⟨r1, hr1, _⟩ := hGe (m' + 1)
  have hr0Lt1 : r0 < r1 := by
    have haLt : apply a (zfNat.{u} m') ∈ apply a (zfNat.{u} (m' + 1)) :=
      haInc (zfNat.{u} m') (zfNat_mem_omega m')
    obtain ⟨ak, hak⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega m'))
    obtain ⟨ak1, hak1⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega (m' + 1)))
    rw [hak, hak1] at haLt
    exact hStep ak ak1 (zfNat_mem_iff.mp haLt) r0 r1 (hak ▸ hr0) (hak1 ▸ hr1)
  obtain ⟨fw, hfw⟩ := exists_binSeqOfFin_of_mem_rndLevel (hr1 ▸ hwLev m')
  let ft : Fin r1 → Bool := fun j => if h : j.val < m' then fs ⟨j.val, h⟩ else fw j
  refine ⟨binSeqOfFin.{u} r1 ft, binSeqOfFin_mem_rndBinSeqs r1 ft,
    (binSeqOfFin_subset_iff (hmLe.trans (Nat.le_of_lt hr0Lt1)) fs ft).mpr
      (fun i => by simp [ft, i.isLt]), fun hIn => ?_⟩
  refine (ZFSet.mem_sep.mp hIn).2 (zfNat.{u} m') (zfNat_mem_omega m') ⟨?_, ?_⟩
  · change apply e (apply a (zfNat.{u} (m' + 1))) ⊆ dom (binSeqOfFin.{u} r1 ft)
    rw [hr1, dom_binSeqOfFin]
  · intro j hj1 hj0 c hc hjw
    change j ∈ apply e (apply a (zfNat.{u} (m' + 1))) at hj1
    rw [hr1] at hj1; rw [hr0] at hj0
    obtain ⟨j', hj'Lt, rfl⟩ := mem_zfNat_nat_iff.mp hj1
    have hge : r0 ≤ j' := by
      by_contra hlt; push Not at hlt; exact hj0 (zfNat_mem_iff.mpr hlt)
    have hNotM : ¬ j' < m' := by omega
    rw [hfw] at hjw
    have hEqC := (pair_mem_binSeqOfFin_iff r1 fw ⟨j', hj'Lt⟩ c).mp hjw
    rw [pair_mem_binSeqOfFin_iff r1 ft ⟨j', hj'Lt⟩ c]
    simpa [ft, hNotM] using hEqC

/-- Helper: select `F ∈ funsIn MG ω rndBinSeqs` whose `k`-th value splices avoiding strings
on every sub-interval `[e i, e (i + 1))` of the `k`-th mega-block `i ∈ a(k+1) \ a(k)`. -/
private theorem select_megablock_avoiding_fn {N : Set ZFSet.{u}} [TransitiveModel N]
    {e a T' : ZFSet.{u}} (heN : e ∈ N) (heFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} e)
    (heInc : ∀ n ∈ ZFSet.omega.{u}, apply e n ∈ apply e (insert n n))
    (haN : a ∈ N) (haFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} a)
    (haInc : ∀ k ∈ ZFSet.omega.{u}, apply a k ∈ apply a (insert k k)) (hT'N : T' ∈ N)
    (hAvoid : ∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ rndLevel (apply e (insert n n)),
      ∀ s ∈ rndLevel (apply e n), ∀ u ∈ rndLevel (apply e (insert n n)), s ⊆ u →
        (∀ j ∈ apply e (insert n n), j ∉ apply e n → ∀ c ∈ zfNat.{u} 2,
          ZFSet.pair j c ∈ v → ZFSet.pair j c ∈ u) → u ∉ T') :
    ∃ F ∈ funsIn N ZFSet.omega.{u} rndBinSeqs.{u},
      ∀ k : ℕ, apply F (zfNat.{u} k) ∈ rndLevel (apply e (apply a (zfNat.{u} (k + 1)))) ∧
        ∀ i ∈ apply a (zfNat.{u} (k + 1)), i ∉ apply a (zfNat.{u} k) →
          ∀ s ∈ rndLevel (apply e i), ∀ u ∈ rndLevel (apply e (insert i i)), s ⊆ u →
            (∀ j ∈ apply e (insert i i), j ∉ apply e i → ∀ c ∈ zfNat.{u} 2,
              ZFSet.pair j c ∈ apply F (zfNat.{u} k) → ZFSet.pair j c ∈ u) → u ∉ T' := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h2N : zfNat.{u} 2 ∈ N := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hBN : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  let MegaAvoid (k fk : ZFSet.{u}) : Prop :=
    ∃ ak ∈ ZFSet.omega.{u}, ZFSet.pair k ak ∈ a ∧
    ∃ ak1 ∈ ZFSet.omega.{u}, ZFSet.pair (insert k k) ak1 ∈ a ∧
    ∃ L ∈ ZFSet.omega.{u}, ZFSet.pair ak1 L ∈ e ∧
      ZFSet.IsFunc L (zfNat.{u} 2) fk ∧
      ∀ i ∈ ak1, i ∉ ak →
        ∃ ei ∈ ZFSet.omega.{u}, ZFSet.pair i ei ∈ e ∧
        ∃ ei1 ∈ ZFSet.omega.{u}, ZFSet.pair (insert i i) ei1 ∈ e ∧
          ∀ s ∈ rndBinSeqs.{u}, ZFSet.IsFunc ei (zfNat.{u} 2) s →
          ∀ u ∈ rndBinSeqs.{u}, ZFSet.IsFunc ei1 (zfNat.{u} 2) u → s ⊆ u →
            (∀ j ∈ ei1, j ∉ ei → ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ fk → ZFSet.pair j c ∈ u) →
              u ∉ T'
  have hMegaDef : Definable2 N MegaAvoid := by
    have hInner :=
      PureDelta0.ball 1 <|
        (PureDelta0.mem 0 4).not.imp <|
        PureDelta0.bex 7 <|
        (PureDelta0.isSucc 1 0).and <|
        PureDelta0.bex 8 <|
        (PureDelta0.pair_mem 2 0 11).and <|
        PureDelta0.bex 9 <|
        (PureDelta0.pair_mem 2 0 12).and <|
        PureDelta0.ball 14 <|
        (pureDelta0_isFunc 2 14 0).imp <|
        PureDelta0.ball 15 <|
        (pureDelta0_isFunc 2 15 0).imp <|
        (PureDelta0.subset 1 0).imp <|
        (PureDelta0.ball 2 <|
          (PureDelta0.mem 0 4).not.imp <|
          PureDelta0.ball 16 <|
          (PureDelta0.pair_mem 1 0 13).imp (PureDelta0.pair_mem 1 0 2)).imp
        (PureDelta0.mem 0 17).not
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ak ∈ ρ 2, ZFSet.pair (ρ 0) ak ∈ ρ 3 ∧
        ∃ k1 ∈ ρ 2, k1 = insert (ρ 0) (ρ 0) ∧
        ∃ ak1 ∈ ρ 2, ZFSet.pair k1 ak1 ∈ ρ 3 ∧
        ∃ L ∈ ρ 2, ZFSet.pair ak1 L ∈ ρ 4 ∧
          ZFSet.IsFunc L (ρ 5) (ρ 1) ∧
          ∀ i ∈ ak1, i ∉ ak →
            ∃ i1 ∈ ρ 2, i1 = insert i i ∧
            ∃ ei ∈ ρ 2, ZFSet.pair i ei ∈ ρ 4 ∧
            ∃ ei1 ∈ ρ 2, ZFSet.pair i1 ei1 ∈ ρ 4 ∧
              ∀ s ∈ ρ 6, ZFSet.IsFunc ei (ρ 5) s →
              ∀ u ∈ ρ 6, ZFSet.IsFunc ei1 (ρ 5) u → s ⊆ u →
                (∀ j ∈ ei1, j ∉ ei → ∀ c ∈ ρ 5, ZFSet.pair j c ∈ ρ 1 → ZFSet.pair j c ∈ u) →
                  u ∉ ρ 7) :=
      PureDelta0.bex 2 <|
        (PureDelta0.pair_mem 1 0 4).and <|
        PureDelta0.bex 3 <|
        (PureDelta0.isSucc 2 0).and <|
        PureDelta0.bex 4 <|
        (PureDelta0.pair_mem 1 0 6).and <|
        PureDelta0.bex 5 <|
        (PureDelta0.pair_mem 1 0 8).and <|
        (pureDelta0_isFunc 0 9 5).and hInner
    refine ((((((((hForm.toDefinablePred (M := N)).reindex
        (fun | 0 => 6 | 1 => 7 | 2 => 0 | 3 => 1 | 4 => 2 | 5 => 3 | 6 => 4 | _ => 5)).spec
        hW).spec haN).spec heN).spec h2N).spec hBN).spec hT'N).of_iff fun ρ _ => ?_
    simp only [MegaAvoid, Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun ak => and_congr_right fun _ => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨_, _, rfl, ak1, hak1, hpa1, L, hL, hLe, hFfk, hAll⟩
      refine ⟨ak1, hak1, hpa1, L, hL, hLe, hFfk, fun i hi1 hi0 => ?_⟩
      obtain ⟨_, _, rfl, ei, hei, hpei, ei1, hei1, hpei1, hAv⟩ := hAll i hi1 hi0
      exact ⟨ei, hei, hpei, ei1, hei1, hpei1, hAv⟩
    · rintro ⟨ak1, hak1, hpa1, L, hL, hLe, hFfk, hAll⟩
      have hkW : ρ 0 ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (haFunc.1 ‹_›)).1
      refine ⟨insert (ρ 0) (ρ 0), ZFSet.omega_succ hkW, rfl, ak1, hak1, hpa1, L, hL, hLe, hFfk,
        fun i hi1 hi0 => ?_⟩
      have hiW : i ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hak1 hi1
      obtain ⟨ei, hei, hpei, ei1, hei1, hpei1, hAv⟩ := hAll i hi1 hi0
      exact ⟨insert i i, ZFSet.omega_succ hiW, rfl, ei, hei, hpei, ei1, hei1, hpei1, hAv⟩
  obtain ⟨F, hFN, hFFunc, hFSpec⟩ := exists_selector_of_definable (M := N) hW hBN hMegaDef
    fun k hk => by
      obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨fk, hfkLev, hfkAv⟩ :=
        exists_megaBlock_avoiding_seq heFunc heInc haFunc haInc hAvoid k'
      have hLW := apply_mem_codomain heFunc (apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1)))
      refine ⟨fk, ZFSet.sep_subset hfkLev, apply a (zfNat.{u} k'), apply_mem_codomain haFunc hk,
        pair_apply_mem (isFunction_of_isFunc haFunc) (dom_eq_of_isFunc haFunc ▸ hk),
        apply a (zfNat.{u} (k' + 1)), apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1)),
        pair_apply_mem (isFunction_of_isFunc haFunc)
          (dom_eq_of_isFunc haFunc ▸ zfNat_mem_omega (k' + 1)),
        apply e (apply a (zfNat.{u} (k' + 1))), hLW,
        pair_apply_mem (isFunction_of_isFunc heFunc)
          (dom_eq_of_isFunc heFunc ▸ apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1))),
        (mem_rndLevel hLW).mp hfkLev, fun i hi1 hi0 => ?_⟩
      have hiW : i ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive _ (apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1))) hi1
      refine ⟨apply e i, apply_mem_codomain heFunc hiW,
        pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hiW),
        apply e (insert i i), apply_mem_codomain heFunc (ZFSet.omega_succ hiW),
        pair_apply_mem (isFunction_of_isFunc heFunc)
          (dom_eq_of_isFunc heFunc ▸ ZFSet.omega_succ hiW),
        fun s _ hsF u _ huF hsu hAg =>
          hfkAv i hi1 hi0 s ((mem_rndLevel (apply_mem_codomain heFunc hiW)).mpr hsF)
            u ((mem_rndLevel (apply_mem_codomain heFunc (ZFSet.omega_succ hiW))).mpr huF) hsu hAg⟩
  refine ⟨F, (mem_funsIn hW hBN).mpr ⟨hFN, hFFunc⟩, fun k => ?_⟩
  obtain ⟨ak, _, hpa, ak1, _, hpa1, L, hLW, hLe, hFfk, hAll⟩ :=
    hFSpec (zfNat.{u} k) (zfNat_mem_omega k)
  have hakEq : ak = apply a (zfNat.{u} k) :=
    (isFunction_of_isFunc haFunc).2 _ _ _ hpa
      (pair_apply_mem (isFunction_of_isFunc haFunc) (dom_eq_of_isFunc haFunc ▸ zfNat_mem_omega k))
  have hak1Eq : ak1 = apply a (zfNat.{u} (k + 1)) :=
    (isFunction_of_isFunc haFunc).2 _ _ _ hpa1
      (pair_apply_mem (isFunction_of_isFunc haFunc)
        (dom_eq_of_isFunc haFunc ▸ zfNat_mem_omega (k + 1)))
  have hLEq : L = apply e (apply a (zfNat.{u} (k + 1))) := by
    rw [← hak1Eq]
    have hdom := dom_eq_of_isFunc heFunc ▸
      (hak1Eq ▸ apply_mem_codomain haFunc (zfNat_mem_omega (k + 1)))
    exact (isFunction_of_isFunc heFunc).2 _ _ _ hLe
      (pair_apply_mem (isFunction_of_isFunc heFunc) hdom)
  subst hakEq hak1Eq hLEq
  refine ⟨(mem_rndLevel hLW).mpr hFfk, fun i hi1 hi0 s hs u hu hsu hAg => ?_⟩
  obtain ⟨ei, heiW, hpei, ei1, hei1W, hpei1, hAvoidI⟩ := hAll i hi1 hi0
  have hiW : i ∈ ZFSet.omega.{u} :=
    isOrdinal_omega.isTransitive _ (apply_mem_codomain haFunc (zfNat_mem_omega (k + 1))) hi1
  have heiEq : ei = apply e i :=
    (isFunction_of_isFunc heFunc).2 _ _ _ hpei
      (pair_apply_mem (isFunction_of_isFunc heFunc) (dom_eq_of_isFunc heFunc ▸ hiW))
  have hei1Eq : ei1 = apply e (insert i i) :=
    (isFunction_of_isFunc heFunc).2 _ _ _ hpei1
      (pair_apply_mem (isFunction_of_isFunc heFunc)
        (dom_eq_of_isFunc heFunc ▸ ZFSet.omega_succ hiW))
  subst heiEq hei1Eq
  exact hAvoidI s (ZFSet.sep_subset hs) ((mem_rndLevel heiW).mp hs)
    u (ZFSet.sep_subset hu) ((mem_rndLevel hei1W).mp hu) hsu hAg

/-- **Ground-Model Covering of Nowhere-Dense Trees**: every nowhere-dense tree `T ∈ M[G]` has its
body `[T]` contained in `[T*]` for some ground-model nowhere-dense tree `T* ∈ M`. -/
theorem sacksIter_nwd_covered_by_ground (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {T : ZFSet.{u}}
    (hTMG : T ∈ (M.extend (sacksIterPoset M) hG).carrier) (hTNwd : IsNowhereDenseTree T) :
    ∃ Tstar ∈ M.carrier, IsNowhereDenseTree Tstar ∧
      ∀ x ∈ cantorRealsIn (M.extend (sacksIterPoset M) hG).carrier,
        InTreeBody x T → InTreeBody x Tstar := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hSub := subset_genericExtension (sacksIterPoset M) hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  -- 1. Prefix-closed core `T' ⊆ T` in `MG`.
  let T' := ZFSet.sep (fun s => ∀ u ∈ rndBinSeqs.{u}, u ⊆ s → u ∈ T) rndBinSeqs.{u}
  have hT'MG : T' ∈ MG := sep_mem_of_definable
    (((PureDelta0.ball 1 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3))).toDefinable1
      (M := MG) [rndBinSeqs.{u}, T] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hSub hBM
        · exact hTMG).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (hSub hBM)
  have hT'Sub : T' ⊆ T := fun s hs => (ZFSet.mem_sep.mp hs).2 s (ZFSet.sep_subset hs) (fun _ h => h)
  have hT'Nwd : IsNowhereDenseTree T' :=
    ⟨ZFSet.sep_subset, fun s hs => let ⟨t, htB, hst, htNot⟩ := hTNwd.2 s hs
      ⟨t, htB, hst, fun ht' => htNot (hT'Sub ht')⟩⟩
  have hT'Closed : ∀ s ∈ T', ∀ u ∈ rndBinSeqs.{u}, u ⊆ s → u ∈ T' := fun s hs u hu hus =>
    ZFSet.mem_sep.mpr ⟨hu, fun v hv hvu => (ZFSet.mem_sep.mp hs).2 v hv (fun _ hz => hus (hvu hz))⟩
  -- 2. Ground-model interval endpoints `e` and mega-block endpoints `a`.
  obtain ⟨e, heFuns, he0, heInc, hAvoid⟩ :=
    exists_ground_avoiding_endpoints M hG hT'MG hT'Nwd hT'Closed
  obtain ⟨heM, heFunc⟩ := mem_omegaFunsIn.mp heFuns
  obtain ⟨a, haFuns, ha0, haSpec⟩ := exists_ground_megaBlocks M
  obtain ⟨haM, haFunc⟩ := mem_omegaFunsIn.mp haFuns
  -- 3. Select `F ∈ funsIn MG ω rndBinSeqs`, capture by `Sl`, diagonalize to `w`, build `T*`.
  obtain ⟨F, hFFuns, hFSpec⟩ := select_megablock_avoiding_fn (N := MG) (hSub heM) heFunc heInc
    (hSub haM) haFunc (fun m hm => (haSpec m hm).1) hT'MG hAvoid
  obtain ⟨Sl, hSlFuns, hSlSpec⟩ := sacksIter_slalom M hG hBM hFFuns
  obtain ⟨hSlM, hSlF⟩ := (mem_funsIn hW (powersetIn_mem hBM)).mp hSlFuns
  obtain ⟨w, hwFuns, hwSpec⟩ := exists_ground_diagonal_seq M heM heFunc heInc haM haFunc haSpec
    hSlM hSlF (fun k => (hSlSpec k).2)
  obtain ⟨hwM, hwF⟩ := (mem_funsIn hW hBM).mp hwFuns
  let Tstar := ZFSet.sep (fun t =>
      ∀ k ∈ ZFSet.omega.{u},
        ¬ (apply e (apply a (insert k k)) ⊆ dom t ∧
          ∀ j ∈ apply e (apply a (insert k k)), j ∉ apply e (apply a k) →
            ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ apply w k → ZFSet.pair j c ∈ t))
    rndBinSeqs.{u}
  obtain ⟨hTstarM, hTstarNwd⟩ := build_ground_nwd_tree M heM heFunc he0 heInc haM haFunc ha0
    (fun k hk => (haSpec k hk).1) hwM hwF (fun k => (hwSpec k).1)
  -- 4. Verify `T' ⊆ Tstar`, hence `InTreeBody x T → InTreeBody x Tstar` for all `x ∈ 2^ω`.
  have hSubStar : T' ⊆ Tstar := by
    intro t htT'
    refine ZFSet.mem_sep.mpr ⟨hT'Nwd.1 htT', fun k hk ⟨hDomSub, hAgreeW⟩ => ?_⟩
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨hFkLev, hFAvoid⟩ := hFSpec k'
    obtain ⟨i, hi1, hi0, hMatchI⟩ := (hwSpec k').2 (apply F (zfNat.{u} k')) (hSlSpec k').1 hFkLev
    have hiW : i ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1))) hi1
    have heiW := apply_mem_codomain heFunc hiW
    have hei1W := apply_mem_codomain heFunc (ZFSet.omega_succ hiW)
    -- Show `u := restrict t (e (i + 1)) ∈ T'` and `s := restrict t (e i) ∈ rndLevel (e i)`.
    obtain ⟨dt, hdtW, htF⟩ := mem_finSeqs.mp (hT'Nwd.1 htT')
    have hdtEq : dom t = dt := dom_eq_of_isFunc htF
    have heMono : ∀ n₁ n₂ : ℕ, n₁ ≤ n₂ → apply e (zfNat.{u} n₁) ⊆ apply e (zfNat.{u} n₂) := by
      intro n₁ n₂ hle
      induction n₂, hle using Nat.le_induction with
      | base => exact fun _ h => h
      | succ m _ ih =>
        intro x hx
        obtain ⟨r, hr⟩ := mem_omega_iff.mp (apply_mem_codomain heFunc (zfNat_mem_omega (m + 1)))
        have h : apply e (zfNat.{u} m) ∈ apply e (zfNat.{u} (m + 1)) :=
          heInc (zfNat.{u} m) (zfNat_mem_omega m)
        rw [hr] at h ⊢
        exact (isOrdinal_zfNat r).isTransitive _ h (ih hx)
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiW
    obtain ⟨ak0, hak0⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega k'))
    obtain ⟨ak1, hak1⟩ := mem_omega_iff.mp (apply_mem_codomain haFunc (zfNat_mem_omega (k' + 1)))
    have hiLe1 : i' + 1 ≤ ak1 := zfNat_mem_iff.mp (hak1 ▸ hi1)
    have hak0Le : ak0 ≤ i' := by
      by_contra hlt; push Not at hlt; exact hi0 (hak0 ▸ zfNat_mem_iff.mpr hlt)
    have hei1SubL : apply e (zfNat.{u} (i' + 1)) ⊆ apply e (apply a (zfNat.{u} (k' + 1))) :=
      hak1 ▸ heMono (i' + 1) ak1 hiLe1
    have heaSubEi : apply e (apply a (zfNat.{u} k')) ⊆ apply e (zfNat.{u} i') :=
      hak0 ▸ heMono ak0 i' hak0Le
    have heiSubEi1 : apply e (zfNat.{u} i') ⊆ apply e (zfNat.{u} (i' + 1)) :=
      heMono i' (i' + 1) (Nat.le_succ i')
    let s := restrict t (apply e (zfNat.{u} i'))
    let u := restrict t (apply e (zfNat.{u} (i' + 1)))
    have hRestrictFunc : ∀ {m : ZFSet.{u}}, m ∈ ZFSet.omega.{u} → m ⊆ dom t →
        ZFSet.IsFunc m (zfNat.{u} 2) (restrict t m) := fun {m} _ hmSub =>
      ⟨fun pr hpr => by
        obtain ⟨hprt, a', ha', b', rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha', (ZFSet.pair_mem_prod.mp (htF.1 hprt)).2⟩,
       fun a' ha' => by
        obtain ⟨b', hab', hUniq⟩ := htF.2 a' (hdtEq ▸ hmSub ha')
        exact ⟨b', mem_restrict.mpr ⟨hab', a', ha', b', rfl⟩,
          fun b'' hb'' => hUniq b'' (mem_restrict.mp hb'').1⟩⟩
    have hsF' : ZFSet.IsFunc (apply e (zfNat.{u} i')) (zfNat.{u} 2) s :=
      hRestrictFunc heiW (fun _ h => hDomSub (hei1SubL (heiSubEi1 h)))
    have huF' : ZFSet.IsFunc (apply e (zfNat.{u} (i' + 1))) (zfNat.{u} 2) u :=
      hRestrictFunc hei1W (fun _ h => hDomSub (hei1SubL h))
    have huB : u ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨_, hei1W, huF'⟩
    have hsu : s ⊆ u := fun pr hpr => by
      obtain ⟨hprt, a', ha', b', rfl⟩ := mem_restrict.mp hpr
      exact mem_restrict.mpr ⟨hprt, a', heiSubEi1 ha', b', rfl⟩
    have huT' : u ∈ T' := hT'Closed t htT' u huB (fun _ h => (mem_restrict.mp h).1)
    refine hFAvoid (zfNat.{u} i') hi1 hi0 s ((mem_rndLevel heiW).mpr hsF')
      u ((mem_rndLevel hei1W).mpr huF') hsu (fun j hj1 hj0 c hc hjF => ?_) huT'
    have hjW : ZFSet.pair j c ∈ apply w (zfNat.{u} k') := hMatchI j hj1 hj0 c hc hjF
    have hjT : ZFSet.pair j c ∈ t :=
      hAgreeW j (hei1SubL hj1) (fun h => hj0 (heaSubEi h)) c hc hjW
    exact mem_restrict.mpr ⟨hjT, j, hj1, c, rfl⟩
  refine ⟨Tstar, hTstarM, hTstarNwd, fun x _ hxT s hsB hsx => hSubStar ?_⟩
  exact ZFSet.mem_sep.mpr ⟨hsB, fun u huB hus => hxT u huB (fun _ hz => hsx (hus hz))⟩

/-- **Luzin Set Preservation**: every ground-model Luzin set `L ∈ M` remains a Luzin set in the
generic extension `M[G]` by `sacksIterPoset M`. -/
theorem sacksIter_preserves_luzinSet (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {L : ZFSet.{u}}
    (hLM : L ∈ M.carrier) (hLUnc : ¬ IsCountableIn M.carrier L)
    (hLSub : L ⊆ cantorRealsIn M.carrier)
    (hLLuz : ∀ T ∈ M.carrier, IsNowhereDenseTree T →
      IsCountableIn M.carrier (ZFSet.sep (fun x => InTreeBody x T) L)) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    L ∈ MG ∧ ¬ IsCountableIn MG L ∧ L ⊆ cantorRealsIn MG ∧
      ∀ T ∈ MG, IsNowhereDenseTree T →
        IsCountableIn MG (ZFSet.sep (fun x => InTreeBody x T) L) := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hSub := subset_genericExtension (sacksIterPoset M) hG.one_mem
  have hLSubMG : L ⊆ cantorRealsIn MG := fun x hx =>
    let ⟨hxM, hxF⟩ := mem_cantorRealsIn.mp (hLSub hx)
    mem_cantorRealsIn.mpr ⟨hSub hxM, hxF⟩
  refine ⟨hSub hLM, sacksIter_preserves_uncountable M hG hLM hLUnc, hLSubMG,
    fun T hTMG hTNwd => ?_⟩
  obtain ⟨Tstar, hTstarM, hTstarNwd, hCover⟩ := sacksIter_nwd_covered_by_ground M hG hTMG hTNwd
  have hSepTMG : ZFSet.sep (fun x => InTreeBody x T) L ∈ MG :=
    sep_inTreeBody_mem (hSub hLM) hTMG
  have hSepStarM : ZFSet.sep (fun x => InTreeBody x Tstar) L ∈ M.carrier :=
    sep_inTreeBody_mem hLM hTstarM
  obtain ⟨f, hfM, hfInj⟩ := hLLuz Tstar hTstarM hTstarNwd
  exact isCountableIn_of_subset hSepTMG (hSub hSepStarM)
    (fun x hx => let ⟨hxL, hxT⟩ := ZFSet.mem_sep.mp hx
      ZFSet.mem_sep.mpr ⟨hxL, hCover x (hLSubMG hxL) hxT⟩)
    ⟨f, hSub hfM, hfInj⟩

/-- **`ExistsLuzinSetIn` in Iterated Sacks Forcing** over any ground model of `CH`. -/
theorem sacksIter_existsLuzinSetIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    ExistsLuzinSetIn (M.extend (sacksIterPoset M) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨L, hLM, hLUnc, hLSub, hLLuz⟩ := chIn_implies_existsLuzinSetIn hCH
  exact ⟨L, sacksIter_preserves_luzinSet M hG hLM hLUnc hLSub hLLuz⟩

/-- **`non(ℳ) = ℵ₁` in Iterated Sacks Forcing** over any ground model of `CH`. -/
theorem sacksIter_meagreUniformityEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    MeagreUniformityEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  existsLuzinSetIn_implies_meagreUniformityEqAleph1In (sacksIter_existsLuzinSetIn M hCH hG)

end LuzinPreservation

end TopologyByExample.Forcing
