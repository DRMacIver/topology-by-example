/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Examples.DominatingNumberBase
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.TypeStar

/-!
# Random-Real Forcing (`randomPoset`) and Model 9 (`L[Random(ω₂)]`)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Part 2: Random-Real Forcing (`randomPoset`) and Model 9 (`L[Random(ω₂)]`) -/

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Level `n` of the binary tree: `{ s ∈ 2^{<ω} | dom s = n }`. -/
def rndLevel (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => dom s = n) rndBinSeqs.{u}

theorem mem_rndLevel {n s : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
    s ∈ rndLevel n ↔ ZFSet.IsFunc n (zfNat.{u} 2) s := by
  unfold rndLevel rndBinSeqs
  rw [ZFSet.mem_sep, mem_finSeqs]
  constructor
  · rintro ⟨⟨m, _, hsF⟩, hdom⟩
    rw [dom_eq_of_isFunc hsF] at hdom
    exact hdom ▸ hsF
  · intro hsF
    exact ⟨⟨n, hn, hsF⟩, dom_eq_of_isFunc hsF⟩

theorem rndLevel_mem {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : rndLevel n ∈ M := by
  have hnM := TransitiveModel.trans (M := M) (TransitiveModel.omega_mem (M := M)) hn
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) ∧ ∀ i ∈ dom (ρ 0), i ∈ ρ 1) :=
    (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))
  have hD1 := hRaw.toDefinable1 (M := M) [n] (by simp [hnM])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
    fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- Canonical `ZFSet` encoding of a finite binary vector `v : Fin n → Bool` as a function
`zfNat n → zfNat 2`. -/
private def rndOfFinBool : {n : ℕ} → (Fin n → Bool) → ZFSet.{u}
  | 0, _ => ∅
  | n + 1, v =>
    insert (ZFSet.pair (zfNat.{u} n) (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅))
      (rndOfFinBool (fun i : Fin n => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩))

private theorem rndOfFinBool_mem_M : ∀ {n : ℕ} (v : Fin n → Bool), rndOfFinBool.{u} v ∈ M
  | 0, _ => TransitiveModel.empty_mem M
  | n + 1, v => by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hbM : (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅) ∈ M := by
      split_ifs
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
      · exact TransitiveModel.empty_mem M
    exact TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega n)) hbM)
      (rndOfFinBool_mem_M _)

private theorem pair_mem_rndOfFinBool_iff :
    ∀ {n : ℕ} (v : Fin n → Bool) (x b : ZFSet.{u}),
      ZFSet.pair x b ∈ rndOfFinBool.{u} v ↔
        ∃ i : Fin n, x = zfNat.{u} i.val ∧ b = if v i then zfNat.{u} 1 else ∅
  | 0, _, x, b => by
    simp only [rndOfFinBool, ZFSet.notMem_empty, false_iff, not_exists]
    intro i; exact Fin.elim0 i
  | n + 1, v, x, b => by
    simp only [rndOfFinBool, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    rw [pair_mem_rndOfFinBool_iff]
    constructor
    · rintro (⟨rfl, rfl⟩ | ⟨i, rfl, rfl⟩)
      · exact ⟨⟨n, Nat.lt_succ_self n⟩, rfl, rfl⟩
      · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl, rfl⟩
    · rintro ⟨i, rfl, rfl⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp i.isLt with hlt | heq
      · exact Or.inr ⟨⟨i.val, hlt⟩, rfl, rfl⟩
      · left
        have hiEq : (⟨n, Nat.lt_succ_self n⟩ : Fin (n + 1)) = i := Fin.ext heq.symm
        exact ⟨by rw [heq], by rw [hiEq]⟩

private theorem rndOfFinBool_isFunc :
    ∀ {n : ℕ} (v : Fin n → Bool), ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) (rndOfFinBool.{u} v)
  | 0, _ => ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | n + 1, v => by
    have ih := rndOfFinBool_isFunc (fun i : Fin n => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
    refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | h
      · refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ?_⟩
        split_ifs
        · exact zfNat_mem_iff.mpr (by omega)
        · change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
      · obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ih.1 h)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hb⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hx)
      have hi : i < n + 1 := zfNat_mem_iff.mp hx
      let fi : Fin (n + 1) := ⟨i, hi⟩
      refine ⟨if v fi then zfNat.{u} 1 else ∅,
        (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨fi, rfl, rfl⟩, fun b hb => ?_⟩
      obtain ⟨fj, hjeq, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hb
      have hfi : fi = fj := Fin.ext (zfNat_injective hjeq)
      rw [hfi]

private theorem rndOfFinBool_mem_rndLevel {n : ℕ} (v : Fin n → Bool) :
    rndOfFinBool.{u} v ∈ rndLevel (zfNat.{u} n) :=
  (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc v)

private theorem rndOfFinBool_injective {n : ℕ} :
    Function.Injective (rndOfFinBool.{u} (n := n)) := by
  intro v₁ v₂ hEq
  funext i
  have h1 : ZFSet.pair (zfNat.{u} i.val) (if v₁ i then zfNat.{u} 1 else ∅) ∈
      rndOfFinBool.{u} v₂ :=
    hEq ▸ (pair_mem_rndOfFinBool_iff v₁ _ _).mpr ⟨i, rfl, rfl⟩
  obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff v₂ _ _).mp h1
  have hij : i = j := Fin.ext (zfNat_injective hj)
  subst hij
  cases h₁ : v₁ i <;> cases h₂ : v₂ i
  · rfl
  · simp only [h₁, h₂, Bool.false_eq_true, ↓reduceIte] at hb
    exact (ZFSet.notMem_empty (zfNat.{u} 0)
      (hb ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
  · simp only [h₁, h₂, Bool.false_eq_true, ↓reduceIte] at hb
    exact (ZFSet.notMem_empty (zfNat.{u} 0)
      (hb.symm ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
  · rfl

private theorem exists_rndOfFinBool {n : ℕ} {s : ZFSet.{u}}
    (hs : ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) s) :
    ∃ v : Fin n → Bool, s = rndOfFinBool.{u} v := by
  let v : Fin n → Bool := fun i =>
    open Classical in
    if ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s then true else false
  refine ⟨v, ZFSet.ext fun pr => ?_⟩
  constructor
  · intro hpr
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hpr)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    have hi : i < n := zfNat_mem_iff.mp hx
    obtain ⟨bv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
    have hbv : bv < 2 := zfNat_mem_iff.mp hb
    refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨i, hi⟩, rfl, ?_⟩
    dsimp only [v]
    rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
    · have hNot1 : ZFSet.pair (zfNat.{u} i) (zfNat.{u} 1) ∉ s := fun h1 => by
        have := zfNat_injective ((isFunction_of_isFunc hs).2 _ _ _ hpr h1); omega
      simp only [hNot1, ↓reduceIte, Bool.false_eq_true]; rfl
    · simp only [hpr, ↓reduceIte]
  · intro hpr
    obtain ⟨x, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc v).1 hpr)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hpr
    dsimp only [v]
    by_cases h1 : ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s
    · simp only [h1, ↓reduceIte]
    · simp only [h1, ↓reduceIte, Bool.false_eq_true]
      obtain ⟨b, hib, _⟩ := hs.2 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
      obtain ⟨bv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (ZFSet.pair_mem_prod.mp (hs.1 hib)).2)
      have hbv : bv < 2 := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hs.1 hib)).2
      rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
      · exact hib
      · exact (h1 hib).elim

private theorem rndOfFinBool_restrict {m n : ℕ} (hmn : m ≤ n) (v : Fin n → Bool) :
    restrict (rndOfFinBool.{u} v) (zfNat.{u} m) =
      rndOfFinBool.{u} (fun i : Fin m => v ⟨i.val, lt_of_lt_of_le i.isLt hmn⟩) := by
  ext pr
  constructor
  · intro hpr
    obtain ⟨hprV, x, hx, b, rfl⟩ := mem_restrict.mp hpr
    obtain ⟨j, hxj, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hprV
    subst hxj
    have hjm : j.val < m := zfNat_mem_iff.mp hx
    exact (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨j.val, hjm⟩, rfl, rfl⟩
  · intro hpr
    obtain ⟨x, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc _).1 hpr)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp hpr
    exact mem_restrict.mpr
      ⟨(pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨i.val, lt_of_lt_of_le i.isLt hmn⟩, rfl, rfl⟩,
       zfNat i.val, zfNat_mem_iff.mpr i.isLt, _, rfl⟩

/-- The finite set of binary vectors of length `n` belonging to `T`. -/
private def rndLevelSet (T : ZFSet.{u}) (n : ℕ) : Finset (Fin n → Bool) :=
  open Classical in Finset.univ.filter (fun v => rndOfFinBool.{u} v ∈ T)

private theorem mem_rndLevelSet {T : ZFSet.{u}} {n : ℕ} {v : Fin n → Bool} :
    v ∈ rndLevelSet T n ↔ rndOfFinBool.{u} v ∈ T := by
  unfold rndLevelSet; simp only [Finset.mem_filter, Finset.mem_univ, true_and]

/-- General finite-cardinality bridge: if `X ∈ M` and `Y ∈ M` are bijectively enumerated by
`f : Fin a → ZFSet` and `g : Fin b → ZFSet`, then `HasInjectionIn M X Y ↔ a ≤ b`. -/
private theorem rnd_hasInjectionIn_of_fin_card {X Y : ZFSet.{u}} {a b : ℕ}
    (hXM : X ∈ M) (hYM : Y ∈ M)
    (f : Fin a → ZFSet.{u}) (hfInj : Function.Injective f) (hfRan : ∀ x, x ∈ X ↔ ∃ i, f i = x)
    (g : Fin b → ZFSet.{u}) (hgInj : Function.Injective g) (hgRan : ∀ y, y ∈ Y ↔ ∃ j, g j = y) :
    HasInjectionIn M X Y ↔ a ≤ b := by
  constructor
  · rintro ⟨h, _, hFunc, hInj⟩
    have hMap : ∀ i : Fin a, ∃ j : Fin b, ZFSet.pair (f i) (g j) ∈ h := fun i => by
      obtain ⟨y, hy, _⟩ := hFunc.2 (f i) ((hfRan _).mpr ⟨i, rfl⟩)
      obtain ⟨j, rfl⟩ := (hgRan y).mp (ZFSet.pair_mem_prod.mp (hFunc.1 hy)).2
      exact ⟨j, hy⟩
    let φ : Fin a → Fin b := fun i => Classical.choose (hMap i)
    have hφInj : Function.Injective φ := fun i₁ i₂ heq => by
      have h1 := Classical.choose_spec (hMap i₁)
      have h2 := Classical.choose_spec (hMap i₂)
      change ZFSet.pair (f i₁) (g (φ i₁)) ∈ h at h1
      change ZFSet.pair (f i₂) (g (φ i₂)) ∈ h at h2
      rw [heq] at h1
      exact hfInj (hInj (f i₁) ((hfRan _).mpr ⟨i₁, rfl⟩) (f i₂) ((hfRan _).mpr ⟨i₂, rfl⟩)
        (g (φ i₂)) ((hgRan _).mpr ⟨φ i₂, rfl⟩) h1 h2)
    have := Fintype.card_le_of_injective φ hφInj
    simpa only [Fintype.card_fin] using this
  · intro hab
    have hBuild : ∀ k : ℕ, k ≤ a → ∃ h ∈ M,
        ∀ pr, pr ∈ h ↔ ∃ i : Fin a, i.val < k ∧
          pr = ZFSet.pair (f i) (g ⟨i.val, lt_of_lt_of_le i.isLt hab⟩) := by
      intro k hk; induction k with
      | zero =>
        exact ⟨∅, TransitiveModel.empty_mem M, fun pr => by
          simp only [ZFSet.notMem_empty, false_iff, not_exists]; intro i hi; omega⟩
      | succ k ih =>
        obtain ⟨h, hhM, hhMem⟩ := ih (by omega)
        let ik : Fin a := ⟨k, hk⟩
        have hfkM : f ik ∈ M := TransitiveModel.trans hXM ((hfRan _).mpr ⟨ik, rfl⟩)
        have hgkM : g ⟨k, lt_of_lt_of_le hk hab⟩ ∈ M :=
          TransitiveModel.trans hYM ((hgRan _).mpr ⟨⟨k, lt_of_lt_of_le hk hab⟩, rfl⟩)
        refine ⟨insert (ZFSet.pair (f ik) (g ⟨k, lt_of_lt_of_le hk hab⟩)) h,
          TransitiveModel.insert_mem (TransitiveModel.pair_mem hfkM hgkM) hhM, fun pr => ?_⟩
        rw [ZFSet.mem_insert_iff, hhMem]
        constructor
        · rintro (rfl | ⟨i, hi, rfl⟩)
          · exact ⟨ik, Nat.lt_succ_self k, rfl⟩
          · exact ⟨i, Nat.lt_succ_of_lt hi, rfl⟩
        · rintro ⟨i, hi, rfl⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | heq
          · exact Or.inr ⟨i, hlt, rfl⟩
          · left; congr 1
            · exact congrArg f (Fin.ext heq)
            · exact congrArg g (Fin.ext heq)
    obtain ⟨h, hhM, hhMem⟩ := hBuild a le_rfl
    refine ⟨h, hhM, ⟨fun pr hpr => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨i, _, rfl⟩ := (hhMem pr).mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨(hfRan _).mpr ⟨i, rfl⟩, (hgRan _).mpr ⟨_, rfl⟩⟩
    · obtain ⟨i, rfl⟩ := (hfRan x).mp hx
      refine ⟨g ⟨i.val, lt_of_lt_of_le i.isLt hab⟩,
        (hhMem _).mpr ⟨i, i.isLt, rfl⟩, fun y hy => ?_⟩
      obtain ⟨j, _, hp⟩ := (hhMem _).mp hy
      obtain ⟨hfx, rfl⟩ := ZFSet.pair_inj.mp hp
      have hij : i = j := hfInj hfx
      subst hij; rfl
    · obtain ⟨i₁, _, hp1⟩ := (hhMem _).mp h1
      obtain ⟨i₂, _, hp2⟩ := (hhMem _).mp h2
      obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      have hge := hgInj (hy1.symm.trans hy2)
      exact congrArg f (Fin.ext (Fin.mk.inj hge))

/-- Cardinality bridge for a binary tree level `T ∩ L_n`: `L_n ↪ (k + 1) × (T ∩ L_n)` inside `M`
iff `2^n ≤ (k + 1) * (rndLevelSet T n).card`. -/
private theorem rnd_level_inj_iff {T : ZFSet.{u}} (hTM : T ∈ M) (k n : ℕ) :
    HasInjectionIn M (rndLevel (zfNat.{u} n))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) ↔
    2 ^ n ≤ (k + 1) * (rndLevelSet T n).card := by
  have hLM := rndLevel_mem (M := M) (zfNat_mem_omega n)
  have hTLM := TransitiveModel.inter_mem hTM hLM
  have hkM := TransitiveModel.trans (M := M) TransitiveModel.omega_mem (zfNat_mem_omega (k + 1))
  let eL := (Fintype.equivFin (Fin n → Bool)).symm
  let S := rndLevelSet T n
  let eS := (Fintype.equivFin (Fin (k + 1) × { v : Fin n → Bool // v ∈ S })).symm
  have hCardL : Fintype.card (Fin n → Bool) = 2 ^ n := by simp only [Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  have hCardS : Fintype.card (Fin (k + 1) × { v : Fin n → Bool // v ∈ S }) =
      (k + 1) * S.card := by simp only [Fintype.card_prod, Fintype.card_fin, Fintype.card_coe]
  rw [← hCardL, ← hCardS]
  refine rnd_hasInjectionIn_of_fin_card hLM (TransitiveModel.prod_mem hkM hTLM)
    (fun i => rndOfFinBool (eL i)) (rndOfFinBool_injective.comp eL.injective) (fun x => ?_)
    (fun j => ZFSet.pair (zfNat.{u} (eS j).1.val) (rndOfFinBool (eS j).2.val))
    (fun j₁ j₂ hEq => eS.injective (Prod.ext (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hEq).1))
      (Subtype.ext (rndOfFinBool_injective (ZFSet.pair_inj.mp hEq).2))))
    (fun y => ?_)
  · rw [mem_rndLevel (zfNat_mem_omega n)]; constructor
    · intro hx; obtain ⟨v, rfl⟩ := exists_rndOfFinBool hx
      exact ⟨eL.symm v, by simp only [Equiv.apply_symm_apply]⟩
    · rintro ⟨i, rfl⟩; exact rndOfFinBool_isFunc _
  · constructor
    · intro hy
      obtain ⟨jW, hjW, s, hsTL, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hjW)
      obtain ⟨hsT, hsL⟩ := ZFSet.mem_inter.mp hsTL
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hsL)
      let p : Fin (k + 1) × { v : Fin n → Bool // v ∈ S } :=
        (⟨j, zfNat_mem_iff.mp hjW⟩, ⟨v, mem_rndLevelSet.mpr hsT⟩)
      exact ⟨eS.symm p, by simp only [Equiv.apply_symm_apply, p]⟩
    · rintro ⟨j, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eS j).1.isLt,
        ZFSet.mem_inter.mpr ⟨mem_rndLevelSet.mp (eS j).2.property, rndOfFinBool_mem_rndLevel _⟩⟩

/-- Prefix-closed binary tree predicate (`T ⊆ 2^{<ω}`, closed under prefixes). -/
def rndIsTree (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧
  ∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, m ⊆ dom s → restrict s m ∈ T

/-- Pruned binary tree predicate (`∅ ∈ T`, prefix-closed, every node has a child in `T`). -/
def rndIsPrunedTree (T : ZFSet.{u}) : Prop :=
  rndIsTree T ∧
  ∅ ∈ T ∧
  ∀ s ∈ T, ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom s) b) s ∈ T

/-- Rational level-`n` density `|T ∩ 2^n| / 2^n : ℝ` of a subset `T ⊆ 2^{<ω}`. -/
private def rndDensity (T : ZFSet.{u}) (n : ℕ) : ℝ :=
  ((rndLevelSet T n).card : ℝ) / ((2 : ℝ) ^ n)

/-- Real-valued Haar measure `μ(T) = ⨅ n, |T ∩ 2^n| / 2^n` of a binary tree `T`. -/
private def rndMeas (T : ZFSet.{u}) : ℝ :=
  ⨅ n : ℕ, rndDensity T n

private theorem rndDensity_nonneg (T : ZFSet.{u}) (n : ℕ) : 0 ≤ rndDensity T n :=
  div_nonneg (Nat.cast_nonneg _) (by positivity)

private theorem rndDensity_le_one (T : ZFSet.{u}) (n : ℕ) : rndDensity T n ≤ 1 := by
  unfold rndDensity
  rw [div_le_one (by positivity)]
  have h : (rndLevelSet T n).card ≤ Fintype.card (Fin n → Bool) := Finset.card_le_univ _
  have h2 : Fintype.card (Fin n → Bool) = 2 ^ n := by simp only [Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  exact_mod_cast h2 ▸ h

private theorem rndDensity_antitone_succ {T : ZFSet.{u}} (hT : rndIsTree T) (n : ℕ) :
    rndDensity T (n + 1) ≤ rndDensity T n := by
  unfold rndDensity
  have hPow : (2 : ℝ) ^ (n + 1) = (2 : ℝ) ^ n * 2 := pow_succ (2 : ℝ) n
  rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
  suffices hNat : (rndLevelSet T (n + 1)).card ≤ 2 * (rndLevelSet T n).card by
    have : ((rndLevelSet T (n + 1)).card : ℝ) ≤ 2 * ((rndLevelSet T n).card : ℝ) := by
      exact_mod_cast hNat
    nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
  let proj : (Fin (n + 1) → Bool) → (Fin n → Bool) × Bool :=
    fun v => (fun i => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, v ⟨n, Nat.lt_succ_self n⟩)
  have hProjInj : Function.Injective proj := fun v₁ v₂ hEq => by
    funext i
    rcases Nat.lt_succ_iff_lt_or_eq.mp i.isLt with hlt | heq
    · exact congrFun (Prod.mk.inj hEq).1 ⟨i.val, hlt⟩
    · have hi : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext heq
      rw [hi]; exact (Prod.mk.inj hEq).2
  have hSub : (rndLevelSet T (n + 1)).image proj ⊆
      rndLevelSet T n ×ˢ (Finset.univ : Finset Bool) := by
    intro p hp
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hp
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    have hvT := mem_rndLevelSet.mp hv
    have hDom : dom (rndOfFinBool.{u} v) = zfNat.{u} (n + 1) :=
      dom_eq_of_isFunc (rndOfFinBool_isFunc v)
    have hRes := hT.2 _ hvT (zfNat n) (zfNat_mem_omega n)
      (hDom ▸ fun z hz => ZFSet.mem_insert_of_mem _ hz)
    rwa [rndOfFinBool_restrict (Nat.le_succ n) v] at hRes
  calc (rndLevelSet T (n + 1)).card
      = ((rndLevelSet T (n + 1)).image proj).card :=
        (Finset.card_image_of_injective _ hProjInj).symm
    _ ≤ (rndLevelSet T n ×ˢ (Finset.univ : Finset Bool)).card := Finset.card_le_card hSub
    _ = (rndLevelSet T n).card * 2 := by simp only [Fintype.univ_bool, Finset.card_product,
        Finset.mem_singleton, Bool.true_eq_false, not_false_eq_true, Finset.card_insert_of_notMem,
        Finset.card_singleton, Nat.reduceAdd]
    _ = 2 * (rndLevelSet T n).card := Nat.mul_comm _ _

private theorem rndDensity_antitone {T : ZFSet.{u}} (hT : rndIsTree T) {m n : ℕ} (hmn : m ≤ n) :
    rndDensity T n ≤ rndDensity T m := by
  induction n with
  | zero => rw [Nat.le_zero.mp hmn]
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le hmn with rfl | hlt
    · exact le_rfl
    · exact le_trans (rndDensity_antitone_succ hT k) (ih (Nat.lt_succ_iff.mp hlt))

private theorem rndMeas_nonneg (T : ZFSet.{u}) : 0 ≤ rndMeas T :=
  Real.iInf_nonneg (rndDensity_nonneg T)

private theorem rndMeas_le_density (T : ZFSet.{u}) (n : ℕ) : rndMeas T ≤ rndDensity T n :=
  ciInf_le ⟨0, fun _ ⟨m, hm⟩ => hm ▸ rndDensity_nonneg T m⟩ n

private theorem le_rndMeas_iff {T : ZFSet.{u}} {r : ℝ} :
    r ≤ rndMeas T ↔ ∀ n : ℕ, r ≤ rndDensity T n :=
  le_ciInf_iff ⟨0, fun _ ⟨m, hm⟩ => hm ▸ rndDensity_nonneg T m⟩

private theorem exists_rndDensity_lt {T : ZFSet.{u}} {r : ℝ} (hr : rndMeas T < r) :
    ∃ n : ℕ, rndDensity T n < r := by
  by_contra hAll; push Not at hAll
  exact not_lt_of_ge (le_rndMeas_iff.mpr hAll) hr

private theorem rndMeas_mono {A B : ZFSet.{u}} (hSub : A ⊆ B) : rndMeas A ≤ rndMeas B :=
  le_rndMeas_iff.mpr fun n => le_trans (rndMeas_le_density A n) (by
    unfold rndDensity rndLevelSet
    gcongr)

private theorem rndMeas_pos_iff (T : ZFSet.{u}) :
    0 < rndMeas T ↔ ∃ k : ℕ, ∀ n : ℕ, 2 ^ n ≤ (k + 1) * (rndLevelSet T n).card := by
  constructor
  · intro hPos
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / rndMeas T)
    refine ⟨k, fun n => ?_⟩
    have h1 : (1 : ℝ) / ((k : ℝ) + 1) ≤ rndDensity T n := by
      have h2 : (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T := by
        rw [div_le_iff₀ (by positivity)]
        have h3 : (1 : ℝ) < (k : ℝ) * rndMeas T := (div_lt_iff₀ hPos).mp hk
        nlinarith
      exact le_trans h2 (rndMeas_le_density T n)
    unfold rndDensity at h1
    rw [div_le_div_iff₀ (by positivity) (by positivity)] at h1
    have h2 : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
      push_cast; linarith
    exact_mod_cast h2
  · rintro ⟨k, hk⟩
    have hPos : (0 : ℝ) < (1 : ℝ) / ((k : ℝ) + 1) := by positivity
    refine lt_of_lt_of_le hPos (le_rndMeas_iff.mpr fun n => ?_)
    unfold rndDensity
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h2 : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
      exact_mod_cast hk n
    push_cast at h2; linarith

/-- Pruning a prefix-closed binary tree `A`: keeps nodes with arbitrarily long extensions in `A`. -/
def rndPrune (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ N ∈ ZFSet.omega.{u}, ∃ t ∈ A, N ⊆ dom t ∧ s ⊆ t) A

theorem rndPrune_mem {A : ZFSet.{u}} (hAM : A ∈ M) : rndPrune A ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ N ∈ ρ 1, ∃ t ∈ ρ 2, (∀ i ∈ N, i ∈ dom t) ∧ ρ 0 ⊆ t) :=
    PureDelta0.ball 1 (PureDelta0.bex 3
      ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and (PureDelta0.subset 2 0)))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, A] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]; rfl) hAM

private theorem rndPrune_isTree {A : ZFSet.{u}} (hA : rndIsTree A) : rndIsTree (rndPrune A) := by
  refine ⟨fun s hs => hA.1 (ZFSet.sep_subset hs), fun s hs m hmW hms => ?_⟩
  obtain ⟨hsA, hsExt⟩ := ZFSet.mem_sep.mp hs
  refine ZFSet.mem_sep.mpr ⟨hA.2 s hsA m hmW hms, fun N hNW => ?_⟩
  obtain ⟨t, htA, hNt, hst⟩ := hsExt N hNW
  exact ⟨t, htA, hNt, fun z hz => hst (mem_restrict.mp hz).1⟩

private theorem rndPrune_pruned {A : ZFSet.{u}} (hA : rndIsTree A) :
    ∀ s ∈ rndPrune A, ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom s) b) s ∈ rndPrune A := by
  intro s hs
  obtain ⟨hsA, hsExt⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp (hA.1 hsA)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hDomS : dom s = zfNat.{u} n := dom_eq_of_isFunc hsF
  rw [hDomS]
  by_contra hNo; push Not at hNo
  -- Neither `s^0` nor `s^1` has arbitrarily long extensions in `A`, so `s` stops at finite height!
  have hStop : ∀ b : Fin 2, ∃ M_b : ℕ, ∀ t ∈ A, zfNat.{u} M_b ⊆ dom t →
      ¬ (insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s ⊆ t) := by
    intro b
    have hb2 : zfNat.{u} b.val ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr b.isLt
    have hNot := hNo (zfNat b.val) hb2
    by_contra hAll; push Not at hAll
    apply hNot
    have hExtInA : insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s ∈ A := by
      obtain ⟨t, htA, hNt, hSub⟩ := hAll (n + 1)
      have htRes := hA.2 t htA (zfNat (n + 1)) (zfNat_mem_omega (n + 1)) hNt
      have hEq : restrict t (zfNat.{u} (n + 1)) =
          insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s := by
        obtain ⟨mt, _, htF⟩ := mem_finSeqs.mp (hA.1 htA)
        ext pr; rw [mem_restrict, ZFSet.mem_insert_iff]; constructor
        · rintro ⟨hprt, x, hx, y, rfl⟩
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
          · left; congr 1
            exact (isFunction_of_isFunc htF).2 _ y _ hprt (hSub (ZFSet.mem_insert _ _))
          · right
            obtain ⟨y', hxy', _⟩ := hsF.2 x hxn
            rw [(isFunction_of_isFunc htF).2 x y y' hprt (hSub (ZFSet.mem_insert_of_mem _ hxy'))]
            exact hxy'
        · rintro (rfl | hprs)
          · exact ⟨hSub (ZFSet.mem_insert _ _), zfNat n, ZFSet.mem_insert _ _, zfNat b.val, rfl⟩
          · obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
            exact ⟨hSub (ZFSet.mem_insert_of_mem _ hprs), x, ZFSet.mem_insert_of_mem _ hx, y, rfl⟩
      exact hEq ▸ htRes
    refine ZFSet.mem_sep.mpr ⟨hExtInA, fun N hNW => ?_⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hNW
    exact hAll nv
  obtain ⟨M0, hM0⟩ := hStop ⟨0, by omega⟩
  obtain ⟨M1, hM1⟩ := hStop ⟨1, by omega⟩
  let M_max := max (max M0 M1) (n + 1)
  obtain ⟨t, htA, hMt, hst⟩ := hsExt (zfNat M_max) (zfNat_mem_omega M_max)
  obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp (hA.1 htA)
  have hDomT : dom t = mt := dom_eq_of_isFunc htF
  have hnDomT : zfNat.{u} n ∈ mt :=
    hDomT ▸ hMt (zfNat_mem_iff.mpr (by omega : n < M_max))
  obtain ⟨b, hnb, _⟩ := htF.2 (zfNat n) hnDomT
  obtain ⟨bv, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2)
  have hbv : bv < 2 := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2
  have hSubT : insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} bv)) s ⊆ t := fun z hz =>
    (ZFSet.mem_insert_iff.mp hz).elim (fun h => h ▸ hnb) (fun h => hst h)
  rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
  · exact hM0 t htA (fun z hz => hMt (by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega M0) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega))) hSubT
  · exact hM1 t htA (fun z hz => hMt (by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega M1) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega))) hSubT

/-- Pruning preserves exact Haar measure: `rndMeas (rndPrune A) = rndMeas A`. -/
private theorem rndMeas_rndPrune {A : ZFSet.{u}} (hA : rndIsTree A) :
    rndMeas (rndPrune A) = rndMeas A := by
  refine le_antisymm (rndMeas_mono ZFSet.sep_subset) (le_rndMeas_iff.mpr fun n => ?_)
  -- Every `v ∈ (A ∩ 2^n) \ (rndPrune A ∩ 2^n)` fails at some finite height `N_v`.
  let Bad : Finset (Fin n → Bool) := rndLevelSet A n \ rndLevelSet (rndPrune A) n
  have hBound : ∀ v ∈ Bad, ∃ N : ℕ, ∀ t ∈ A, zfNat.{u} N ⊆ dom t → ¬ (rndOfFinBool.{u} v ⊆ t) := by
    intro v hv
    obtain ⟨hvA, hvNot⟩ := Finset.mem_sdiff.mp hv
    have hvA' := mem_rndLevelSet.mp hvA
    have hvNot' : rndOfFinBool.{u} v ∉ rndPrune A := fun h => hvNot (mem_rndLevelSet.mpr h)
    simp only [rndPrune, ZFSet.mem_sep, not_and, not_forall, not_exists] at hvNot'
    obtain ⟨NW, hNW, hNo⟩ := hvNot' hvA'
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hNW
    exact ⟨N, fun t htA hNt hSub => hNo t htA hNt hSub⟩
  let N_of : (Fin n → Bool) → ℕ := fun v =>
    open Classical in if h : v ∈ Bad then Classical.choose (hBound v h) else 0
  let M_max := max n (Bad.sup N_of)
  have hDensLe : rndDensity A M_max ≤ rndDensity (rndPrune A) n := by
    unfold rndDensity
    have hPow : (2 : ℝ) ^ M_max = (2 : ℝ) ^ n * (2 : ℝ) ^ (M_max - n) := by
      rw [← pow_add, Nat.add_sub_of_le (le_max_left _ _)]
    rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
    suffices hNat : (rndLevelSet A M_max).card ≤
        (rndLevelSet (rndPrune A) n).card * 2 ^ (M_max - n) by
      have : ((rndLevelSet A M_max).card : ℝ) ≤
          ((rndLevelSet (rndPrune A) n).card : ℝ) * ((2 : ℝ) ^ (M_max - n)) := by
        exact_mod_cast hNat
      nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
    let split : (Fin M_max → Bool) → (Fin n → Bool) × (Fin (M_max - n) → Bool) :=
      fun w => (fun i => w ⟨i.val, lt_of_lt_of_le i.isLt (le_max_left _ _)⟩,
                fun j => w ⟨n + j.val, by omega⟩)
    have hSplitInj : Function.Injective split := fun w₁ w₂ hEq => by
      funext i
      by_cases hi : i.val < n
      · exact congrFun (Prod.mk.inj hEq).1 ⟨i.val, hi⟩
      · have h2 := congrFun (Prod.mk.inj hEq).2 ⟨i.val - n, by omega⟩
        have hIdx : (⟨n + (i.val - n), by omega⟩ : Fin M_max) = i :=
          Fin.ext (show n + (i.val - n) = i.val by omega)
        simpa only [hIdx] using h2
    have hSub : (rndLevelSet A M_max).image split ⊆
        rndLevelSet (rndPrune A) n ×ˢ (Finset.univ : Finset (Fin (M_max - n) → Bool)) := by
      intro p hp
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hp
      rw [Finset.mem_product]
      refine ⟨?_, Finset.mem_univ _⟩
      have hwA := mem_rndLevelSet.mp hw
      have hDomW : dom (rndOfFinBool.{u} w) = zfNat.{u} M_max :=
        dom_eq_of_isFunc (rndOfFinBool_isFunc w)
      let v : Fin n → Bool := fun i => w ⟨i.val, lt_of_lt_of_le i.isLt (le_max_left _ _)⟩
      have hvEq : restrict (rndOfFinBool.{u} w) (zfNat.{u} n) = rndOfFinBool.{u} v :=
        rndOfFinBool_restrict (le_max_left _ _) w
      have hvA : v ∈ rndLevelSet A n := mem_rndLevelSet.mpr (hvEq ▸ hA.2 _ hwA (zfNat n)
        (zfNat_mem_omega n) (hDomW ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_left _ _))))
      by_contra hvNot
      have hvBad : v ∈ Bad := Finset.mem_sdiff.mpr ⟨hvA, hvNot⟩
      have hNvLe : N_of v ≤ M_max := le_trans (Finset.le_sup (f := N_of) hvBad) (le_max_right _ _)
      have hSpec := Classical.choose_spec (hBound v hvBad)
      have hNofEq : N_of v = Classical.choose (hBound v hvBad) := by
        open Classical in simp only [N_of, hvBad, ↓reduceDIte]
      rw [← hNofEq] at hSpec
      exact hSpec _ hwA (hDomW ▸ fun z hz => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hNvLe))
        (hvEq ▸ fun z hz => (mem_restrict.mp hz).1)
    calc (rndLevelSet A M_max).card
        = ((rndLevelSet A M_max).image split).card :=
          (Finset.card_image_of_injective _ hSplitInj).symm
      _ ≤ (rndLevelSet (rndPrune A) n ×ˢ
            (Finset.univ : Finset (Fin (M_max - n) → Bool))).card := Finset.card_le_card hSub
      _ = (rndLevelSet (rndPrune A) n).card * 2 ^ (M_max - n) := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Fintype.card_fin]
  exact le_trans (rndMeas_le_density A M_max) hDensLe

private theorem rndPrune_isPrunedTree_of_pos {A : ZFSet.{u}} (hA : rndIsTree A)
    (hPos : 0 < rndMeas A) : rndIsPrunedTree (rndPrune A) := by
  refine ⟨rndPrune_isTree hA, ?_, rndPrune_pruned hA⟩
  have hPos' : 0 < rndMeas (rndPrune A) := (rndMeas_rndPrune hA).symm ▸ hPos
  have hD0 : 0 < rndDensity (rndPrune A) 0 := lt_of_lt_of_le hPos' (rndMeas_le_density _ 0)
  unfold rndDensity at hD0
  have hCardPos : 0 < (rndLevelSet (rndPrune A) 0).card := by
    have : (0 : ℝ) < ((rndLevelSet (rndPrune A) 0).card : ℝ) := by simpa only [Nat.cast_pos,
        Finset.card_pos, pow_zero, div_one] using hD0
    exact_mod_cast this
  obtain ⟨v, hv⟩ := Finset.card_pos.mp hCardPos
  exact mem_rndLevelSet.mp hv

/-- Pullback of a pruned binary tree `T₁` along two support injections `e₁, e₂ : ω ↪ κ` with
`ran e₁ ⊆ ran e₂`. -/
def rndPullbackTree (e₁ e₂ T₁ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∀ n ∈ ZFSet.omega.{u}, ∃ s ∈ T₁, dom s = n ∧
    ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
      ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
      ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s) rndBinSeqs.{u}

theorem rndPullbackTree_mem {e₁ e₂ T₁ : ZFSet.{u}}
    (he₁M : e₁ ∈ M) (he₂M : e₂ ∈ M) (hT₁M : T₁ ∈ M) :
    rndPullbackTree e₁ e₂ T₁ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 1, ∃ s ∈ ρ 2, ((∀ i ∈ n, i ∈ dom s) ∧ (∀ i ∈ dom s, i ∈ n)) ∧
        ∀ j ∈ dom (ρ 0), ∀ i ∈ n, ∀ x ∈ ran (ρ 3),
          ZFSet.pair j x ∈ ρ 4 → ZFSet.pair i x ∈ ρ 3 →
          ∀ b ∈ ρ 5, ZFSet.pair j b ∈ ρ 0 → ZFSet.pair i b ∈ s) :=
    PureDelta0.ball 1 (PureDelta0.bex 3
      (((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))).and
       (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 7
         ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 8).imp
           (PureDelta0.ball 10 ((PureDelta0.pair_mem 3 0 6).imp
             (PureDelta0.pair_mem 2 0 4))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, T₁, e₁, e₂, zfNat.{u} 2] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine forall_congr' fun n => imp_congr_right fun _ => exists_congr fun s =>
    and_congr_right fun _ => and_congr ?_ Iff.rfl
  exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
    fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- Helper: extending a node `s` in a pruned binary tree `T` by `d` steps to height `dom s + d`. -/
private theorem rnd_pruned_extend {T : ZFSet.{u}} (hT : rndIsPrunedTree T) :
    ∀ (d : ℕ) {n : ℕ} {s : ZFSet.{u}}, s ∈ T → dom s = zfNat.{u} n →
      ∃ s' ∈ T, dom s' = zfNat.{u} (n + d) ∧ s ⊆ s' := by
  intro d; induction d with
  | zero => intro n s hs hdom; exact ⟨s, hs, hdom, fun _ h => h⟩
  | succ d ih =>
    intro n s hs hdom
    obtain ⟨s₁, hs₁T, hdom₁, hss₁⟩ := ih hs hdom
    obtain ⟨b, hb2, hIns⟩ := hT.2.2 s₁ hs₁T
    obtain ⟨m, _, hs₁F⟩ := mem_finSeqs.mp (hT.1.1 hs₁T)
    have hEqM : m = zfNat.{u} (n + d) := (dom_eq_of_isFunc hs₁F).symm.trans hdom₁
    subst hEqM
    refine ⟨insert (ZFSet.pair (dom s₁) b) s₁, hIns, ?_,
      fun z hz => ZFSet.mem_insert_of_mem _ (hss₁ hz)⟩
    rw [hdom₁]
    change dom (insert (ZFSet.pair (zfNat.{u} (n + d)) b) s₁) =
      insert (zfNat.{u} (n + d)) (zfNat.{u} (n + d))
    ext x; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
    · rintro ⟨y, hp | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp hp).1
      · exact Or.inr (ZFSet.pair_mem_prod.mp (hs₁F.1 h)).1
    · rintro (rfl | hx)
      · exact ⟨b, Or.inl rfl⟩
      · obtain ⟨y, hxy, _⟩ := hs₁F.2 x hx; exact ⟨y, Or.inr hxy⟩

private theorem rndPullbackTree_isPrunedTree {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hT₁ : rndIsPrunedTree T₁) :
    rndIsPrunedTree (rndPullbackTree e₁ e₂ T₁) := by
  have hTree : rndIsTree (rndPullbackTree e₁ e₂ T₁) := by
    refine ⟨ZFSet.sep_subset, fun t ht m hmW hmt => ?_⟩
    obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp htB
    have hDomT := dom_eq_of_isFunc htF
    have hResB : restrict t m ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨m, hmW,
      ⟨fun pr hpr => let ⟨h1, x, hx, y, hE⟩ := mem_restrict.mp hpr
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (htF.1 (hE ▸ h1))).2⟩,
       fun x hx => let ⟨y, hxy, hu⟩ := htF.2 x (hDomT ▸ hmt hx)
        ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩⟩
    refine ZFSet.mem_sep.mpr ⟨hResB, fun n hnW => ?_⟩
    obtain ⟨s, hsT₁, hDomS, hAgree⟩ := htSpec n hnW
    refine ⟨s, hsT₁, hDomS, fun j hj i hi x hx hjx hix b hb hjb =>
      hAgree j (hmt (by
        obtain ⟨y, hjy⟩ := mem_dom.mp hj
        exact (mem_restrict.mp hjy).2.choose_spec.1 |> fun _ => by
          obtain ⟨_, x', hx', _, hp⟩ := mem_restrict.mp hjy
          exact (ZFSet.pair_inj.mp hp).1 ▸ hx'))
        i hi x hx hjx hix b hb (mem_restrict.mp hjb).1⟩
  refine ⟨hTree, ?_, fun t ht => ?_⟩
  · refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
      fun n hnW => ?_⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hnW
    have hDom0 : dom (∅ : ZFSet.{u}) = zfNat.{u} 0 := by
      ext x; simp only [mem_dom, ZFSet.notMem_empty, exists_false, false_iff]
      exact ZFSet.notMem_empty x
    obtain ⟨s, hsT₁, hDomS, _⟩ := rnd_pruned_extend hT₁ nv hT₁.2.1 hDom0
    exact ⟨s, hsT₁, by simpa only [zero_add] using hDomS, fun j hj => by
      obtain ⟨y, hy⟩ := mem_dom.mp hj
      exact (ZFSet.notMem_empty _ hy).elim⟩
  · obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmtW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    -- Find `n₀ : ℕ` large enough that `{ e₂(j) | j ≤ m } ∩ ran e₁ ⊆ { e₁(i) | i < n₀ }`.
    have hCover : ∃ n₀ : ℕ, ∀ j : Fin (m + 1), ∀ i ∈ ZFSet.omega.{u},
        apply e₂ (zfNat.{u} j.val) = apply e₁ i → i ∈ zfNat.{u} n₀ := by
      let idxOf (j : Fin (m + 1)) : ℕ := open Classical in
        if h : ∃ i : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i)
        then Classical.choose h + 1 else 0
      refine ⟨Finset.univ.sup idxOf, fun j i hiW hEq => ?_⟩
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
      have hex : ∃ k : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} k) := ⟨iv, hEq⟩
      have hch : Classical.choose hex = iv := zfNat_injective
        (he₁.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).symm.trans hEq))
      have hle : idxOf j ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ j)
      have hidx : idxOf j = iv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
      exact zfNat_mem_iff.mpr (by omega)
    obtain ⟨n₀, hn₀⟩ := hCover
    obtain ⟨s₀, hs₀T₁, hDomS₀, hAg₀⟩ := htSpec (zfNat n₀) (zfNat_mem_omega n₀)
    obtain ⟨_, _, hs₀F⟩ := mem_finSeqs.mp (hT₁.1.1 hs₀T₁)
    have hs₀Func : ZFSet.IsFunc (zfNat.{u} n₀) (zfNat.{u} 2) s₀ :=
      (dom_eq_of_isFunc hs₀F ▸ hDomS₀) ▸ hs₀F
    -- Choose the bit `b ∈ 2` for coordinate `e₂(m)` matching `s₀` if `e₂(m) ∈ ran e₁`.
    have hBit : ∃ b ∈ zfNat.{u} 2, ∀ i ∈ zfNat.{u} n₀, ∀ x ∈ ran e₁,
        ZFSet.pair (zfNat.{u} m) x ∈ e₂ → ZFSet.pair i x ∈ e₁ → ZFSet.pair i b ∈ s₀ := by
      by_cases hex : ∃ i ∈ zfNat.{u} n₀, apply e₁ i = apply e₂ (zfNat.{u} m)
      · obtain ⟨i₀, hi₀, hi₀Eq⟩ := hex
        obtain ⟨b, hi₀b, _⟩ := hs₀Func.2 i₀ hi₀
        refine ⟨b, (ZFSet.pair_mem_prod.mp (hs₀Func.1 hi₀b)).2, fun i hi x _ hmx hix => ?_⟩
        have hx1 : apply e₁ i = x := apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix
        have hx2 : apply e₂ (zfNat.{u} m) = x := apply_eq_of_mem (isFunction_of_isFunc he₂.1) hmx
        have hiEq : i = i₀ := he₁.apply_inj
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hi)
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hi₀)
          (hx1.trans (hx2.symm.trans hi₀Eq.symm))
        exact hiEq ▸ hi₀b
      · refine ⟨∅, by change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega),
          fun i hi x _ hmx hix => ?_⟩
        have hx1 : apply e₁ i = x := apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix
        have hx2 : apply e₂ (zfNat.{u} m) = x := apply_eq_of_mem (isFunction_of_isFunc he₂.1) hmx
        exact (hex ⟨i, hi, hx1.trans hx2.symm⟩).elim
    obtain ⟨b, hb2, hbSpec⟩ := hBit
    let t' := insert (ZFSet.pair (dom t) b) t
    have ht'F : ZFSet.IsFunc (zfNat.{u} (m + 1)) (zfNat.{u} 2) t' := by
      refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hpr with rfl | h
        · exact ZFSet.pair_mem_prod.mpr ⟨hDomT ▸ ZFSet.mem_insert _ _, hb2⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (htF.1 h)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
        · refine ⟨b, hDomT ▸ ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hp | h
          · exact (ZFSet.pair_inj.mp hp).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (htF.1 h)).1).elim
        · obtain ⟨y, hxy, hu⟩ := htF.2 x hxm
          refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hp | h
          · exact (ZFSet.mem_irrefl _ (((ZFSet.pair_inj.mp hp).1.trans hDomT) ▸ hxm)).elim
          · exact hu y' h
    refine ⟨b, hb2, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat (m + 1),
      zfNat_mem_omega (m + 1), ht'F⟩, fun nW hnW => ?_⟩⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hnW
    have hAgreeS₀ : ∀ j ∈ dom t', ∀ i ∈ zfNat.{u} n₀, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ t' → ZFSet.pair i c ∈ s₀ := by
      intro j hj i hi x hx hjx hix c hc hjc
      rcases ZFSet.mem_insert_iff.mp hjc with hp | hjcOld
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hbSpec i hi x hx (hDomT ▸ hjx) hix
      · exact hAg₀ j (mem_dom.mpr ⟨c, hjcOld⟩) i hi x hx hjx hix c hc hjcOld
    by_cases hle : nv ≤ n₀
    · refine ⟨restrict s₀ (zfNat.{u} nv), hT₁.1.2 s₀ hs₀T₁ (zfNat nv) (zfNat_mem_omega nv)
        (hDomS₀ ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hle)), ?_,
        fun j hj i hi x hx hjx hix c hc hjc => ?_⟩
      · ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
        · intro hx
          have hx0 : x ∈ zfNat.{u} n₀ := by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hx)
            exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hle)
          obtain ⟨y, hxy, _⟩ := hs₀Func.2 x hx0
          exact ⟨y, hxy, x, hx, y, rfl⟩
      · have hi0 : i ∈ zfNat.{u} n₀ := by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hi)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hi) hle)
        exact mem_restrict.mpr ⟨hAgreeS₀ j hj i hi0 x hx hjx hix c hc hjc, i, hi, c, rfl⟩
    · obtain ⟨s', hs'T₁, hDomS', hs₀s'⟩ := rnd_pruned_extend hT₁ (nv - n₀) hs₀T₁ hDomS₀
      have hEqNv : n₀ + (nv - n₀) = nv := by omega
      rw [hEqNv] at hDomS'
      refine ⟨s', hs'T₁, hDomS', fun j hj i hi x hx hjx hix c hc hjc => ?_⟩
      have hjM1 : j ∈ zfNat.{u} (m + 1) := dom_eq_of_isFunc ht'F ▸ hj
      obtain ⟨jv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hjM1)
      have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hi
      have hEqApp : apply e₂ (zfNat.{u} jv) = apply e₁ i :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hi0 : i ∈ zfNat.{u} n₀ := hn₀ ⟨jv, zfNat_mem_iff.mp hjM1⟩ i hiW hEqApp
      exact hs₀s' (hAgreeS₀ (zfNat jv) hj i hi0 x hx hjx hix c hc hjc)

/-- Upper bound of pullback measure: `rndMeas (rndPullbackTree e₁ e₂ T₁) ≤ rndMeas T₁`. -/
private theorem rndMeas_rndPullbackTree_le {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRanSub : ran e₁ ⊆ ran e₂) (hT₁ : T₁ ⊆ rndBinSeqs) :
    rndMeas (rndPullbackTree e₁ e₂ T₁) ≤ rndMeas T₁ := by
  let S := rndPullbackTree e₁ e₂ T₁
  refine le_rndMeas_iff.mpr fun n => ?_
  have hCov : ∃ m : ℕ, ∀ i : Fin n,
      ∃ j : Fin m, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j.val) := by
    let idxOf (i : Fin n) : ℕ := open Classical in
      if h : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun i => ?_⟩
    have hMem : apply e₁ (zfNat.{u} i.val) ∈ ran e₂ := hRanSub (mem_ran.mpr
      ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc he₁.1)
        ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega i.val)⟩)
    obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
    obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₂.1.1 hjW)).1
    have hEq : apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} jv) :=
      (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjW).symm
    have hex : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j) := ⟨jv, hEq⟩
    have hch : Classical.choose hex = jv := zfNat_injective
      (he₂.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
    have hidx : idxOf i = jv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
    exact ⟨⟨jv, by omega⟩, hEq⟩
  obtain ⟨m, hm⟩ := hCov
  let φ : Fin n → Fin m := fun i => Classical.choose (hm i)
  have hφSpec : ∀ i : Fin n, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} (φ i).val) :=
    fun i => Classical.choose_spec (hm i)
  have hφInj : Function.Injective φ := fun i₁ i₂ hEq => Fin.ext (zfNat_injective (he₁.apply_inj
    (zfNat_mem_omega _) (zfNat_mem_omega _)
    ((hφSpec i₁).trans (by rw [hEq]; exact (hφSpec i₂).symm))))
  let R : Finset (Fin m) := Finset.univ.image φ
  have hRCard : R.card = n := by
    rw [Finset.card_image_of_injective _ hφInj, Finset.card_fin]
  let C : Finset (Fin m) := Finset.univ \ R
  have hCCard : C.card = m - n := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_fin, hRCard]
  have hnLeM : n ≤ m := by
    have := Fintype.card_le_of_injective φ hφInj
    simpa only [Fintype.card_fin] using this
  let split : (Fin m → Bool) → (Fin n → Bool) × ({ j : Fin m // j ∈ C } → Bool) :=
    fun w => (fun i => w (φ i), fun j => w j.val)
  have hSplitInj : Function.Injective split := fun w₁ w₂ hEq => by
    funext j
    by_cases hj : j ∈ R
    · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hj
      exact congrFun (Prod.mk.inj hEq).1 i
    · exact congrFun (Prod.mk.inj hEq).2 ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, hj⟩⟩
  have hSub : (rndLevelSet S m).image split ⊆
      rndLevelSet T₁ n ×ˢ (Finset.univ : Finset ({ j : Fin m // j ∈ C } → Bool)) := by
    intro p hp
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hp
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    obtain ⟨_, hwSpec⟩ := ZFSet.mem_sep.mp (mem_rndLevelSet.mp hw)
    obtain ⟨s, hsT₁, hDomS, hAgree⟩ := hwSpec (zfNat n) (zfNat_mem_omega n)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT₁ hsT₁)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) s :=
      (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
    have hsEq : s = rndOfFinBool.{u} (fun i => w (φ i)) := by
      obtain ⟨u, rfl⟩ := exists_rndOfFinBool hsFunc
      congr 1; funext i
      let x := apply e₁ (zfNat.{u} i.val)
      have hix : ZFSet.pair (zfNat.{u} i.val) x ∈ e₁ :=
        pair_apply_mem (isFunction_of_isFunc he₁.1)
          ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega _)
      have hjx : ZFSet.pair (zfNat.{u} (φ i).val) x ∈ e₂ := by
        have h := pair_apply_mem (isFunction_of_isFunc he₂.1)
          ((dom_eq_of_isFunc he₂.1).symm ▸ zfNat_mem_omega (φ i).val)
        rw [← hφSpec i] at h; exact h
      have hjb : ZFSet.pair (zfNat.{u} (φ i).val) (if w (φ i) then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} w := (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨φ i, rfl, rfl⟩
      have hb2 : (if w (φ i) then zfNat.{u} 1 else ∅) ∈ zfNat.{u} 2 := by
        split_ifs
        · exact zfNat_mem_iff.mpr (by omega)
        · change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
      have hInU := hAgree (zfNat (φ i).val)
        (dom_eq_of_isFunc (rndOfFinBool_isFunc w) ▸ zfNat_mem_iff.mpr (φ i).isLt)
        (zfNat i.val) (zfNat_mem_iff.mpr i.isLt) x (mem_ran.mpr ⟨_, hix⟩) hjx hix _ hb2 hjb
      obtain ⟨i', hi'Eq, hbEq⟩ := (pair_mem_rndOfFinBool_iff u _ _).mp hInU
      have hii : i = i' := Fin.ext (zfNat_injective hi'Eq)
      subst hii
      cases h1 : u i <;> cases h2 : w (φ i)
      · rfl
      · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hbEq
        exact (ZFSet.notMem_empty (zfNat.{u} 0)
          (hbEq.symm ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hbEq
        exact (ZFSet.notMem_empty (zfNat.{u} 0)
          (hbEq ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · rfl
    exact hsEq ▸ hsT₁
  have hCard : (rndLevelSet S m).card ≤ (rndLevelSet T₁ n).card * 2 ^ (m - n) := by
    calc (rndLevelSet S m).card
        = ((rndLevelSet S m).image split).card :=
          (Finset.card_image_of_injective _ hSplitInj).symm
      _ ≤ (rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ C } → Bool))).card :=
          Finset.card_le_card hSub
      _ = (rndLevelSet T₁ n).card * 2 ^ (m - n) := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Finset.univ_eq_attach, Fintype.card_bool,
          Finset.prod_const, Finset.card_attach, hCCard]
  refine le_trans (rndMeas_le_density S m) ?_
  unfold rndDensity
  have hPow : (2 : ℝ) ^ m = (2 : ℝ) ^ n * (2 : ℝ) ^ (m - n) := by
    rw [← pow_add, Nat.add_sub_of_le hnLeM]
  rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
  have hReal : ((rndLevelSet S m).card : ℝ) ≤
      ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ (m - n)) := by exact_mod_cast hCard
  nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]

/-- Lower bound of pullback measure: `rndMeas T₁ ≤ rndMeas (rndPullbackTree e₁ e₂ T₁)`. -/
private theorem rndMeas_rndPullbackTree_ge {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hT₁ : rndIsPrunedTree T₁) :
    rndMeas T₁ ≤ rndMeas (rndPullbackTree e₁ e₂ T₁) := by
  classical
  let S := rndPullbackTree e₁ e₂ T₁
  refine le_rndMeas_iff.mpr fun m => ?_
  have hCov : ∃ n : ℕ, ∀ j : Fin m, ∀ i ∈ ZFSet.omega.{u},
      apply e₂ (zfNat.{u} j.val) = apply e₁ i → i ∈ zfNat.{u} n := by
    let idxOf (j : Fin m) : ℕ :=
      if h : ∃ i : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun j i hiW hEq => ?_⟩
    obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
    have hex : ∃ k : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} k) := ⟨iv, hEq⟩
    have hch : Classical.choose hex = iv := zfNat_injective
      (he₁.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf j ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ j)
    have hidx : idxOf j = iv + 1 := by simp only [idxOf, hex, ↓reduceDIte, hch]
    exact zfNat_mem_iff.mpr (by omega)
  obtain ⟨n, hn⟩ := hCov
  let Shared : Finset (Fin m) :=
    Finset.univ.filter
      (fun j => ∃ i : Fin n, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i.val))
  let Free : Finset (Fin m) := Finset.univ \ Shared
  let matchIdx (j : Fin m) (hj : j ∈ Shared) : Fin n :=
    Classical.choose (Finset.mem_filter.mp hj).2
  have hMatchSpec : ∀ j (hj : j ∈ Shared),
      apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} (matchIdx j hj).val) :=
    fun j hj => Classical.choose_spec (Finset.mem_filter.mp hj).2
  let S_img : Finset (Fin n) := Shared.attach.image (fun j => matchIdx j.val j.property)
  let Free1 : Finset (Fin n) := Finset.univ \ S_img
  have hMatchInj : Function.Injective
      (fun j : { j : Fin m // j ∈ Shared } => matchIdx j.val j.property) := fun j₁ j₂ hEq => by
    dsimp only at hEq
    exact Subtype.ext (Fin.ext (zfNat_injective (he₂.apply_inj
      (zfNat_mem_omega _) (zfNat_mem_omega _) ((hMatchSpec j₁.val j₁.property).trans
        (by rw [hEq]; exact (hMatchSpec j₂.val j₂.property).symm)))))
  have hSimgCard : S_img.card = Shared.card := by
    rw [Finset.card_image_of_injective _ hMatchInj, Finset.card_attach]
  have hFreeCard : Free.card + Shared.card = m := by
    have := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ Shared)
    simpa only [Free, Finset.card_fin] using this
  have hFree1Card : Free1.card + Shared.card = n := by
    have := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ S_img)
    simpa only [Free1, hSimgCard, Finset.card_fin] using this
  let comb : (Fin n → Bool) × ({ j : Fin m // j ∈ Free } → Bool) →
      (Fin m → Bool) × ({ i : Fin n // i ∈ Free1 } → Bool) := fun ⟨u, c⟩ =>
    (fun j =>
      if h : j ∈ Shared then u (matchIdx j h)
      else c ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, h⟩⟩,
     fun i => u i.val)
  have hCombInj : Function.Injective comb := fun ⟨u₁, c₁⟩ ⟨u₂, c₂⟩ hEq => by
    obtain ⟨hW, hF1⟩ := Prod.mk.inj hEq
    have huEq : u₁ = u₂ := by
      funext i
      by_cases hi : i ∈ S_img
      · obtain ⟨⟨j, hj⟩, _, rfl⟩ := Finset.mem_image.mp hi
        have hMj := congrFun hW j
        simpa only [hj, ↓reduceDIte] using hMj
      · exact congrFun hF1 ⟨i, Finset.mem_sdiff.mpr ⟨Finset.mem_univ i, hi⟩⟩
    have hcEq : c₁ = c₂ := by
      funext ⟨j, hj⟩
      have hjNot : j ∉ Shared := (Finset.mem_sdiff.mp hj).2
      have hMj := congrFun hW j
      simpa only [hjNot, ↓reduceDIte] using hMj
    exact Prod.ext huEq hcEq
  have hSub :
      (rndLevelSet T₁ n ×ˢ (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).image comb ⊆
      rndLevelSet S m ×ˢ (Finset.univ : Finset ({ i : Fin n // i ∈ Free1 } → Bool)) := by
    intro p hp
    obtain ⟨⟨u, c⟩, huc, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨huT₁, _⟩ := Finset.mem_product.mp huc
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    let w : Fin m → Bool := (comb (u, c)).1
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, rndOfFinBool_isFunc w⟩,
      fun kW hkW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    have huInT₁ := mem_rndLevelSet.mp huT₁
    have hDomU : dom (rndOfFinBool.{u} u) = zfNat.{u} n := dom_eq_of_isFunc (rndOfFinBool_isFunc u)
    have hAgU : ∀ j ∈ dom (rndOfFinBool.{u} w), ∀ i ∈ zfNat.{u} n, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ rndOfFinBool.{u} w →
          ZFSet.pair i b ∈ rndOfFinBool.{u} u := by
      intro j _ i hi x _ hjx hix b _ hjb
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hEqApp : apply e₂ (zfNat.{u} jf.val) = apply e₁ (zfNat.{u} iv) :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hjSh : jf ∈ Shared := Finset.mem_filter.mpr ⟨Finset.mem_univ jf, ⟨iv, hiv⟩, hEqApp⟩
      have hmiEq : matchIdx jf hjSh = ⟨iv, hiv⟩ := Fin.ext (zfNat_injective (he₁.apply_inj
        (zfNat_mem_omega _) (zfNat_mem_omega _) ((hMatchSpec jf hjSh).symm.trans hEqApp)))
      have hwVal : w jf = u ⟨iv, hiv⟩ := by simp only [w, comb, hjSh, ↓reduceDIte, hmiEq]
      rw [hwVal]; exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩
    by_cases hkn : k ≤ n
    · refine ⟨restrict (rndOfFinBool.{u} u) (zfNat.{u} k),
        hT₁.1.2 _ huInT₁ (zfNat k) (zfNat_mem_omega k) (hDomU ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hkn)),
        by rw [rndOfFinBool_restrict hkn u]; exact dom_eq_of_isFunc (rndOfFinBool_isFunc _),
        fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      have hiN : i ∈ zfNat.{u} n := by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hi) hkn)
      exact mem_restrict.mpr ⟨hAgU j hj i hiN x hx hjx hix b hb hjb, i, hi, b, rfl⟩
    · obtain ⟨s', hs'T₁, hDomS', hus'⟩ := rnd_pruned_extend hT₁ (k - n) huInT₁ hDomU
      have hEqK : n + (k - n) = k := by omega
      rw [hEqK] at hDomS'
      refine ⟨s', hs'T₁, hDomS', fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      obtain ⟨jf, rfl, _⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      have hEqApp : apply e₂ (zfNat.{u} jf.val) = apply e₁ i :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hiN : i ∈ zfNat.{u} n := hn jf i
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi) hEqApp
      exact hus' (hAgU (zfNat jf.val) hj i hiN x hx hjx hix b hb hjb)
  have hCard : (rndLevelSet T₁ n).card * 2 ^ Free.card ≤
      (rndLevelSet S m).card * 2 ^ Free1.card := by
    calc (rndLevelSet T₁ n).card * 2 ^ Free.card
        = (rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).card := by simp only [
                Finset.card_product, Finset.card_univ, Fintype.card_pi, Finset.univ_eq_attach,
                Fintype.card_bool, Finset.prod_const, Finset.card_attach]
      _ = ((rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).image comb).card :=
          (Finset.card_image_of_injective _ hCombInj).symm
      _ ≤ (rndLevelSet S m ×ˢ
            (Finset.univ : Finset ({ i : Fin n // i ∈ Free1 } → Bool))).card :=
          Finset.card_le_card hSub
      _ = (rndLevelSet S m).card * 2 ^ Free1.card := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Finset.univ_eq_attach, Fintype.card_bool,
          Finset.prod_const, Finset.card_attach]
  refine le_trans (rndMeas_le_density T₁ n) ?_
  unfold rndDensity
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hPowEq : (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card = (2 : ℝ) ^ n * (2 : ℝ) ^ Free.card := by
    rw [← pow_add, ← pow_add]; congr 1; omega
  have hReal : ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ Free.card ≤
      ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ Free1.card := by exact_mod_cast hCard
  have hMul : ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card ≤
      ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ n * (2 : ℝ) ^ Free1.card := by
    calc ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card
        = ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card) := by ring
      _ = ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ n * (2 : ℝ) ^ Free.card) := by rw [hPowEq]
      _ = (((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ Free.card) * (2 : ℝ) ^ n := by ring
      _ ≤ (((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ Free1.card) * (2 : ℝ) ^ n := by
          nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
      _ = ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ n * (2 : ℝ) ^ Free1.card := by ring
  exact le_of_mul_le_mul_right hMul (by positivity)

/-- **Pullback measure preservation**: if `ran e₁ ⊆ ran e₂` and `T₁` is a pruned binary tree,
then `rndMeas (rndPullbackTree e₁ e₂ T₁) = rndMeas T₁`. -/
private theorem rndMeas_rndPullbackTree {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRanSub : ran e₁ ⊆ ran e₂) (hT₁ : rndIsPrunedTree T₁) :
    rndMeas (rndPullbackTree e₁ e₂ T₁) = rndMeas T₁ :=
  le_antisymm (rndMeas_rndPullbackTree_le he₁ he₂ hRanSub hT₁.1.1)
    (rndMeas_rndPullbackTree_ge he₁ he₂ hT₁)

/-- Pullback along the same support is the identity on pruned binary trees. -/
private theorem rndPullbackTree_self {κ e T : ZFSet.{u}}
    (he : IsInjection ZFSet.omega.{u} κ e) (hT : rndIsPrunedTree T) :
    rndPullbackTree e e T = T := by
  ext t
  simp only [rndPullbackTree, ZFSet.mem_sep]
  constructor
  · rintro ⟨htBin, hSpec⟩
    obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp htBin
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    obtain ⟨s, hsT, hDomS, hAg⟩ := hSpec (zfNat m) (zfNat_mem_omega m)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT.1.1 hsT)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} m) (zfNat.{u} 2) s := (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
    have hEq : t = s := by
      ext pr
      constructor
      · intro hpr
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
        have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
        have hix : ZFSet.pair i (apply e i) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ hiW)
        exact hAg i (hDomT ▸ hi) i hi (apply e i) (mem_ran.mpr ⟨i, hix⟩) hix hix b hb hpr
      · intro hpr
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hpr)
        obtain ⟨b', hib', _⟩ := htF.2 i hi
        have hb'2 := (ZFSet.pair_mem_prod.mp (htF.1 hib')).2
        have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
        have hix : ZFSet.pair i (apply e i) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ hiW)
        have hInS := hAg i (hDomT ▸ hi) i hi (apply e i) (mem_ran.mpr ⟨i, hix⟩) hix hix b' hb'2 hib'
        have hbb : b' = b := by
          obtain ⟨y, _, hyu⟩ := hsFunc.2 i hi
          exact (hyu b' hInS).trans (hyu b hpr).symm
        exact hbb ▸ hib'
    exact hEq ▸ hsT
  · intro htT
    obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hT.1.1 htT)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    refine ⟨hT.1.1 htT, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    by_cases hnm : n ≤ m
    · have hSubDom : zfNat.{u} n ⊆ dom t := by
        rw [hDomT]; intro z hz
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hnm)
      refine ⟨restrict t (zfNat.{u} n), hT.1.2 t htT (zfNat n) (zfNat_mem_omega n) hSubDom, ?_,
        fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      · ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
        · intro hx
          obtain ⟨y, hxy, _⟩ := htF.2 x (hDomT ▸ hSubDom hx)
          exact ⟨y, hxy, x, hx, y, rfl⟩
      · have hjW := (ZFSet.pair_mem_prod.mp (he.1.1 hjx)).1
        have hiW := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).1
        have hxκ := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).2
        have hjeqi : j = i := he.2 j hjW i hiW x hxκ hjx hix
        exact mem_restrict.mpr ⟨hjeqi ▸ hjb, i, hi, b, rfl⟩
    · obtain ⟨s, hsT, hDomS, hts⟩ := rnd_pruned_extend hT (n - m) htT hDomT
      have hEqN : m + (n - m) = n := by omega
      rw [hEqN] at hDomS
      refine ⟨s, hsT, hDomS, fun j _ i _ x _ hjx hix b _ hjb => ?_⟩
      have hjW := (ZFSet.pair_mem_prod.mp (he.1.1 hjx)).1
      have hiW := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).1
      have hxκ := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).2
      have hjeqi : j = i := he.2 j hjW i hiW x hxκ hjx hix
      exact hts (hjeqi ▸ hjb)

/-- Monotonicity of `rndPullbackTree` in the tree argument. -/
private theorem rndPullbackTree_mono {e₁ e₂ T₁ T₂ : ZFSet.{u}} (hSub : T₁ ⊆ T₂) :
    rndPullbackTree e₁ e₂ T₁ ⊆ rndPullbackTree e₁ e₂ T₂ := by
  intro t ht
  obtain ⟨htBin, hSpec⟩ := ZFSet.mem_sep.mp ht
  refine ZFSet.mem_sep.mpr ⟨htBin, fun n hn => ?_⟩
  obtain ⟨s, hsT₁, hDom, hAg⟩ := hSpec n hn
  exact ⟨s, hSub hsT₁, hDom, hAg⟩

/-- Transitivity of pullback inclusion across three supports `ran e₁ ⊆ ran e₂ ⊆ ran e₃`. -/
private theorem rndPullbackTree_trans {κ e₁ e₂ e₃ T₁ T₂ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRan12 : ran e₁ ⊆ ran e₂) (hSub : T₂ ⊆ rndPullbackTree e₁ e₂ T₁) :
    rndPullbackTree e₂ e₃ T₂ ⊆ rndPullbackTree e₁ e₃ T₁ := by
  intro u hu
  obtain ⟨huBin, huSpec⟩ := ZFSet.mem_sep.mp hu
  refine ZFSet.mem_sep.mpr ⟨huBin, fun nW hnW => ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hCov : ∃ m : ℕ, ∀ i : Fin n,
      ∃ j : Fin m, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j.val) := by
    let idxOf (i : Fin n) : ℕ := open Classical in
      if h : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun i => ?_⟩
    have hMem : apply e₁ (zfNat.{u} i.val) ∈ ran e₂ := hRan12 (mem_ran.mpr
      ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc he₁.1)
        ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega i.val)⟩)
    obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
    obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₂.1.1 hjW)).1
    have hEq : apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} jv) :=
      (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjW).symm
    have hex : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j) := ⟨jv, hEq⟩
    have hch : Classical.choose hex = jv := zfNat_injective
      (he₂.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
    have hidx : idxOf i = jv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
    exact ⟨⟨jv, by omega⟩, hEq⟩
  obtain ⟨m, hm⟩ := hCov
  obtain ⟨t, htT₂, hDomT, hAgUT⟩ := huSpec (zfNat m) (zfNat_mem_omega m)
  obtain ⟨_, htSpec⟩ := ZFSet.mem_sep.mp (hSub htT₂)
  obtain ⟨s, hsT₁, hDomS, hAgTS⟩ := htSpec (zfNat n) (zfNat_mem_omega n)
  refine ⟨s, hsT₁, hDomS, fun l hl i hi x hx hlx hix b hb hlb => ?_⟩
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
  have hiv : iv < n := zfNat_mem_iff.mp hi
  obtain ⟨jf, hjfEq⟩ := hm ⟨iv, hiv⟩
  have hxEq : x = apply e₂ (zfNat.{u} jf.val) :=
    (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm.trans hjfEq
  have hjx : ZFSet.pair (zfNat.{u} jf.val) x ∈ e₂ := by
    rw [hxEq]
    exact pair_apply_mem (isFunction_of_isFunc he₂.1)
      ((dom_eq_of_isFunc he₂.1).symm ▸ zfNat_mem_omega jf.val)
  have hjb : ZFSet.pair (zfNat.{u} jf.val) b ∈ t :=
    hAgUT l hl (zfNat jf.val) (zfNat_mem_iff.mpr jf.isLt) x (mem_ran.mpr ⟨_, hjx⟩) hlx hjx b hb hlb
  exact hAgTS (zfNat jf.val) (hDomT ▸ zfNat_mem_iff.mpr jf.isLt) (zfNat iv) hi x hx hjx hix b hb hjb

/-- Every countably infinite subset `U ∈ M` of `κ` containing `ω` has a bijective enumeration
`e : ω ↪ κ` in `M` with `ran e = U`. -/
private theorem rnd_exists_enum_of_isCountableIn {κ U : ZFSet.{u}}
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

/-- `PureDelta0` predicate for `dom (ρ s) = ρ n`. -/
private theorem rnd_pureDelta0_domEq (s n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ s) = ρ n) :=
  ((PureDelta0.ball n (PureDelta0.mem_dom 0 (s + 1))).and
    (PureDelta0.ball_dom s (PureDelta0.mem 0 (n + 1)))).of_iff fun ρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
      fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- `PureDelta0` characterization of `rndIsPrunedTree T` for `T ⊆ rndBinSeqs`. -/
private theorem rnd_pureDelta0_isPrunedTree :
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
private theorem rnd_isPrunedTree_iff_delta0 {T : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs) :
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
private theorem rnd_pureDelta0_hasK :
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
private theorem rnd_pureDelta0_posMeas :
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
private theorem rnd_posMeas_iff_delta0 {T : ZFSet.{u}} (hTM : T ∈ M) (hTSub : T ⊆ rndBinSeqs) :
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

/-- Condition set of `randomPoset M κ`: pairs `(e, T)` with `e : ω ↪ κ`, `ω ⊆ ran e`,
`T` a pruned binary tree of strictly positive Lebesgue measure (expressed via finite-level
injections in `M`). -/
def rndPosetP (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ZFSet.sep (fun p => ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
    (∀ i₁ ∈ ZFSet.omega.{u}, ∀ i₂ ∈ ZFSet.omega.{u}, ∀ x ∈ κ,
      ZFSet.pair i₁ x ∈ e → ZFSet.pair i₂ x ∈ e → i₁ = i₂) ∧
    (∀ x ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) ∧
    rndIsPrunedTree T ∧
    ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      HasInjectionIn M (rndLevel n) (ZFSet.prod (insert k k) (T ∩ rndLevel n)))
    (ZFSet.prod ESet TSet)

/-- Membership of `rndPosetP M κ` in `M`. -/
theorem rndPosetP_mem {κ : ZFSet.{u}} (hκM : κ ∈ M) : rndPosetP M κ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  have hInj : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ i₁ ∈ σ 2, ∀ i₂ ∈ σ 2, ∀ x ∈ σ 3,
        ZFSet.pair i₁ x ∈ σ 1 → ZFSet.pair i₂ x ∈ σ 1 → i₁ = i₂) :=
    PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.eq 2 1)))))
  have hCovW : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ x ∈ σ 2, ∃ i ∈ σ 2, ZFSet.pair i x ∈ σ 1) :=
    PureDelta0.ball 2 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 3))
  let shInj : ℕ → ℕ := fun i => match i with | 0 => 0 | 1 => 1 | 2 => 5 | _ => 6
  let shPr : ℕ → ℕ := fun i => match i with | 0 => 0 | _ => 5
  let shPm : ℕ → ℕ := fun i =>
    match i with | 0 => 0 | 1 => 5 | 2 => 7 | 3 => 8 | _ => 9
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
        (∀ i₁ ∈ ρ 3, ∀ i₂ ∈ ρ 3, ∀ x ∈ ρ 4,
          ZFSet.pair i₁ x ∈ e → ZFSet.pair i₂ x ∈ e → i₁ = i₂) ∧
        (∀ x ∈ ρ 3, ∃ i ∈ ρ 3, ZFSet.pair i x ∈ e) ∧
        (∅ ∈ T ∧
          (∀ s ∈ T, ∀ m ∈ ρ 3, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
          (∀ s ∈ T, ∀ n ∈ ρ 3, dom s = n →
            ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
              n ∈ dom t ∧ s ⊆ t)) ∧
        (∃ k ∈ ρ 3, ∀ n ∈ ρ 3, ∃ f ∈ ρ 7,
          (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
            ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
          (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
          (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
            ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
          (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
            ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂))) :=
    PureDelta0.bex 1 (PureDelta0.bex 3
      ((PureDelta0.isPair 1 0 2).and
        ((hInj.reindex shInj).and
          ((hCovW.reindex shInj).and
            ((rnd_pureDelta0_isPrunedTree.reindex shPr).and
              (rnd_pureDelta0_posMeas.reindex shPm))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, κ, rndBinSeqs, WSet, FSet]
    (by simp [hESetM, hTSetM, hW, hκM, hB, hWSetM, hFSetM])
  unfold rndPosetP
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hESetM hTSetM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun e => and_congr_right fun _ => exists_congr fun T =>
    and_congr_right fun hTT => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => ?_
  obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
  refine and_congr (rnd_isPrunedTree_iff_delta0 hTSub).symm ?_
  rw [← rnd_posMeas_iff_delta0 hTM hTSub, rndMeas_pos_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    exact (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)
  · rintro ⟨kW, hkW, hkAll⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    exact ⟨k, fun n =>
      (rnd_level_inj_iff (M := M) hTM k n).mp (hkAll (zfNat n) (zfNat_mem_omega n))⟩

private theorem mem_rndPosetP {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ rndPosetP M κ ↔
      ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
        ∃ T ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
          p = ZFSet.pair e T ∧ IsInjection ZFSet.omega.{u} κ e ∧
          ZFSet.omega.{u} ⊆ ran e ∧ rndIsPrunedTree T ∧ 0 < rndMeas T := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  simp only [rndPosetP, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, e, heE, T, hTT, rfl, hInj, hCov, hPr, kW, hkW, hkAll⟩
    obtain ⟨_, heFunc⟩ := (TransitiveModel.mem_funsIn hW hκM).mp heE
    obtain ⟨hTM, _⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    refine ⟨e, heE, T, hTT, rfl,
      ⟨heFunc, fun i₁ hi₁ i₂ hi₂ x hx h1 h2 => hInj i₁ hi₁ i₂ hi₂ x hx h1 h2⟩,
      fun x hx => ?_, hPr, (rndMeas_pos_iff T).mpr ⟨k, fun n =>
        (rnd_level_inj_iff (M := M) hTM k n).mp (hkAll (zfNat n) (zfNat_mem_omega n))⟩⟩
    obtain ⟨i, _, hix⟩ := hCov x hx; exact mem_ran.mpr ⟨i, hix⟩
  · rintro ⟨e, heE, T, hTT, rfl, heInj, hCov, hPr, hPos⟩
    obtain ⟨hTM, _⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
    obtain ⟨k, hk⟩ := (rndMeas_pos_iff T).mp hPos
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨heE, hTT⟩, e, heE, T, hTT, rfl,
      fun i₁ hi₁ i₂ hi₂ x hx h1 h2 => heInj.2 i₁ hi₁ i₂ hi₂ x hx h1 h2, fun x hx => ?_, hPr,
      zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    · obtain ⟨i, hix⟩ := mem_ran.mp (hCov hx)
      exact ⟨i, (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).1, hix⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      exact (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)

/-- Preorder relation of `randomPoset M κ`. -/
def rndPosetLe (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  let P := rndPosetP M κ
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ZFSet.sep (fun pr => ∃ p₂ ∈ P, ∃ p₁ ∈ P, pr = ZFSet.pair p₂ p₁ ∧
    ∃ e₂ ∈ ESet, ∃ T₂ ∈ TSet, p₂ = ZFSet.pair e₂ T₂ ∧
    ∃ e₁ ∈ ESet, ∃ T₁ ∈ TSet, p₁ = ZFSet.pair e₁ T₁ ∧
    (∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ κ, ZFSet.pair i x ∈ e₁ →
      ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair j x ∈ e₂) ∧
    (∀ t ∈ T₂, ∀ n ∈ ZFSet.omega.{u}, ∃ s ∈ T₁, dom s = n ∧
      ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s)) (ZFSet.prod P P)

/-- Membership of `rndPosetLe M κ` in `M`. -/
theorem rndPosetLe_mem {κ : ZFSet.{u}} (hκM : κ ∈ M) : rndPosetLe M κ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let P := rndPosetP M κ
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPM : P ∈ M := rndPosetP_mem hκM
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hRanInc : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ i ∈ σ 10, ∀ x ∈ σ 11, ZFSet.pair i x ∈ σ 1 → ∃ j ∈ σ 10, ZFSet.pair j x ∈ σ 3) :=
    PureDelta0.ball 10 (PureDelta0.ball 12
      ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.bex 12 (PureDelta0.pair_mem 0 1 6))))
  have hPull : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ t ∈ σ 2, ∀ n ∈ σ 10, ∃ s ∈ σ 0, dom s = n ∧
        ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran (σ 1),
          ZFSet.pair j x ∈ σ 3 → ZFSet.pair i x ∈ σ 1 →
          ∀ b ∈ σ 12, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s) :=
    PureDelta0.ball 2 (PureDelta0.ball 11 (PureDelta0.bex 2
      ((rnd_pureDelta0_domEq 0 1).and
        (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 6
          ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball 18
              ((PureDelta0.pair_mem 3 0 6).imp (PureDelta0.pair_mem 2 0 4)))))))))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p₂ ∈ ρ 1, ∃ p₁ ∈ ρ 1, ρ 0 = ZFSet.pair p₂ p₁ ∧
        ∃ e₂ ∈ ρ 2, ∃ T₂ ∈ ρ 3, p₂ = ZFSet.pair e₂ T₂ ∧
        ∃ e₁ ∈ ρ 2, ∃ T₁ ∈ ρ 3, p₁ = ZFSet.pair e₁ T₁ ∧
        (∀ i ∈ ρ 4, ∀ x ∈ ρ 5, ZFSet.pair i x ∈ e₁ → ∃ j ∈ ρ 4, ZFSet.pair j x ∈ e₂) ∧
        (∀ t ∈ T₂, ∀ n ∈ ρ 4, ∃ s ∈ T₁, dom s = n ∧
          ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
            ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
            ∀ b ∈ ρ 6, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s)) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 6 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 4).and
          (hRanInc.and hPull)))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [P, ESet, TSet, ZFSet.omega.{u}, κ, zfNat.{u} 2]
    (by simp [hPM, hESetM, hTSetM, hW, hκM, h2M])
  unfold rndPosetLe
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl) (TransitiveModel.prod_mem hPM hPM)

private theorem mem_rndPosetLe {κ e₂ T₂ e₁ T₁ : ZFSet.{u}} (hκM : κ ∈ M) :
    ZFSet.pair (ZFSet.pair e₂ T₂) (ZFSet.pair e₁ T₁) ∈ rndPosetLe M κ ↔
      ZFSet.pair e₂ T₂ ∈ rndPosetP M κ ∧ ZFSet.pair e₁ T₁ ∈ rndPosetP M κ ∧
      ran e₁ ⊆ ran e₂ ∧ T₂ ⊆ rndPullbackTree e₁ e₂ T₁ := by
  simp only [rndPosetLe, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp₂, hp₁⟩, p₂', _, p₁', _, hpr, e₂', _, T₂', _, hp2, e₁', _, T₁', _, hp1, hRan, hSub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨e₁'', _, T₁'', _, h1Eq, he₁Inj, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
    obtain ⟨e₂'', _, T₂'', hT₂T, h2Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
    have hT₂Bin : T₂ ⊆ rndBinSeqs := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₂T).2
    refine ⟨hp₂, hp₁, fun x hx => ?_, fun t ht => ZFSet.mem_sep.mpr ⟨hT₂Bin ht, hSub t ht⟩⟩
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    obtain ⟨j, _, hjx⟩ := hRan i (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hix)).1
      x (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hix)).2 hix
    exact mem_ran.mpr ⟨j, hjx⟩
  · rintro ⟨hp₂, hp₁, hRan, hSub⟩
    obtain ⟨e₂', he₂E, T₂', hT₂T, h2Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
    obtain ⟨e₁', he₁E, T₁', hT₁T, h1Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
    obtain ⟨e₂'', _, _, _, h2Eq', he₂Inj, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2Eq'
    refine ⟨⟨hp₂, hp₁⟩, _, hp₂, _, hp₁, rfl, e₂, he₂E, T₂, hT₂T, rfl, e₁, he₁E, T₁, hT₁T, rfl,
      fun i _ x _ hix => ?_, fun t ht n hn => (ZFSet.mem_sep.mp (hSub ht)).2 n hn⟩
    obtain ⟨j, hjx⟩ := mem_ran.mp (hRan (mem_ran.mpr ⟨i, hix⟩))
    exact ⟨j, (ZFSet.pair_mem_prod.mp (he₂Inj.1.1 hjx)).1, hjx⟩

private theorem rndBinSeqs_isPrunedTree : rndIsPrunedTree (rndBinSeqs.{u}) := by
  refine ⟨⟨fun _ h => h, fun s hs m hm hSub => ?_⟩,
    mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
    fun s hs => ?_⟩
  · obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
    refine mem_finSeqs.mpr ⟨m, hm, ⟨fun pr hpr => ?_, fun x hx => ?_⟩⟩
    · obtain ⟨hprS, x, hx, y, rfl⟩ := mem_restrict.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hsF.1 hprS)).2⟩
    · obtain ⟨y, hxy, hyu⟩ := hsF.2 x (dom_eq_of_isFunc hsF ▸ hSub hx)
      exact ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩, fun y' hy' => hyu y' (mem_restrict.mp hy').1⟩
  · obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
    have hDom : dom s = n := dom_eq_of_isFunc hsF
    have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
      change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
    rw [hDom]
    refine ⟨∅, h02, mem_finSeqs.mpr ⟨insert n n, ZFSet.omega_succ hn,
      ⟨fun pr hpr => ?_, fun x hx => ?_⟩⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hOld
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h02⟩
      · obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hOld)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hb⟩
    · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
      · refine ⟨∅, ZFSet.mem_insert _ _, fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hOld
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hOld)).1).elim
      · obtain ⟨y, hxy, hyu⟩ := hsF.2 x hxn
        refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | hOld
        · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hxn)).elim
        · exact hyu y' hOld

private theorem rndMeas_rndBinSeqs : rndMeas (rndBinSeqs.{u}) = 1 := by
  have hAll : ∀ n : ℕ, rndDensity (rndBinSeqs.{u}) n = 1 := fun n => by
    unfold rndDensity rndLevelSet
    open Classical in
    have hEq : (Finset.univ.filter fun v : Fin n → Bool => rndOfFinBool.{u} v ∈ rndBinSeqs) =
        Finset.univ := by
      ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
      exact mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc v⟩
    rw [hEq, Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
    push_cast; exact div_self (by positivity)
  exact le_antisymm (hAll 0 ▸ rndMeas_le_density rndBinSeqs 0)
    (le_rndMeas_iff.mpr fun n => by rw [hAll n])

private theorem rnd_idFunc_isInjection {κ : ZFSet.{u}} (hωκ : ZFSet.omega.{u} ⊆ κ) :
    IsInjection ZFSet.omega.{u} κ (idFunc ZFSet.omega.{u}) := by
  have hBij := isBijection_idFunc ZFSet.omega.{u}
  refine ⟨⟨fun pr hpr => ?_, hBij.1.1.2⟩,
    fun x₁ hx₁ x₂ hx₂ y _ h1 h2 =>
      hBij.1.2 x₁ hx₁ x₂ hx₂ y ((pair_mem_idFunc.mp h1).2 ▸ hx₁) h1 h2⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hBij.1.1.1 hpr)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hωκ hy⟩

/-- **Random-real forcing `Random(κ)`** in `M`: conditions are pairs `(e, T)` where
`e : ω ↪ κ` is a countable support enumeration with `ω ⊆ ran e` and `T ⊆ 2^{<ω}` is a pruned
binary tree of strictly positive Lebesgue measure (`0 < rndMeas T`), ordered by reverse
cylinder inclusion (`ran e₁ ⊆ ran e₂` and `T₂ ⊆ rndPullbackTree e₁ e₂ T₁`). -/
def randomPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) : ForcingPoset M where
  P := rndPosetP M κ
  le := rndPosetLe M κ
  one := ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u}
  P_mem := rndPosetP_mem hκM
  le_mem := rndPosetLe_mem hκM
  one_mem := TransitiveModel.pair_mem (idFunc_mem TransitiveModel.omega_mem) rndBinSeqs_mem
  one_mem_P := by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hIdInj := rnd_idFunc_isInjection hωκ
    refine (mem_rndPosetP (M := M) hκM).mpr ⟨idFunc ZFSet.omega.{u},
      (TransitiveModel.mem_funsIn hW hκM).mpr ⟨idFunc_mem hW, hIdInj.1⟩,
      rndBinSeqs,
      (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨rndBinSeqs_mem, fun _ h => h⟩,
      rfl, hIdInj, fun x hx => mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩⟩,
      rndBinSeqs_isPrunedTree, by rw [rndMeas_rndBinSeqs]; norm_num⟩
  le_subset := by unfold rndPosetLe; exact ZFSet.sep_subset
  le_refl := fun p hp => by
    obtain ⟨e, _, T, _, rfl, heInj, _, hPr, _⟩ := (mem_rndPosetP (M := M) hκM).mp hp
    exact (mem_rndPosetLe (M := M) hκM).mpr
      ⟨hp, hp, fun _ h => h, (rndPullbackTree_self heInj hPr).symm ▸ fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    have hLeSub : rndPosetLe M κ ⊆ ZFSet.prod (rndPosetP M κ) (rndPosetP M κ) := by
      unfold rndPosetLe; exact ZFSet.sep_subset
    have hpP := (ZFSet.pair_mem_prod.mp (hLeSub hpq)).1
    have hqP := (ZFSet.pair_mem_prod.mp (hLeSub hpq)).2
    have hrP := (ZFSet.pair_mem_prod.mp (hLeSub hqr)).2
    obtain ⟨ep, _, Tp, _, rfl, _, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hpP
    obtain ⟨eq_, _, Tq, _, rfl, heqInj, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hqP
    obtain ⟨er, _, Tr, _, rfl, herInj, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hrP
    obtain ⟨_, _, hRanQP, hSubPQ⟩ := (mem_rndPosetLe (M := M) hκM).mp hpq
    obtain ⟨_, _, hRanRQ, hSubQR⟩ := (mem_rndPosetLe (M := M) hκM).mp hqr
    exact (mem_rndPosetLe (M := M) hκM).mpr ⟨hpP, hrP, fun x hx => hRanQP (hRanRQ hx),
      fun t ht => rndPullbackTree_trans herInj heqInj hRanRQ hSubQR (hSubPQ ht)⟩
  le_one := fun p hp => by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hIdInj := rnd_idFunc_isInjection hωκ
    have hOneP : ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u} ∈ rndPosetP M κ :=
      (mem_rndPosetP (M := M) hκM).mpr ⟨idFunc ZFSet.omega.{u},
        (TransitiveModel.mem_funsIn hW hκM).mpr ⟨idFunc_mem hW, hIdInj.1⟩,
        rndBinSeqs,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨rndBinSeqs_mem, fun _ h => h⟩,
        rfl, hIdInj, fun x hx => mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩⟩,
        rndBinSeqs_isPrunedTree, by rw [rndMeas_rndBinSeqs]; norm_num⟩
    obtain ⟨e, _, T, _, rfl, heInj, hCovW, hPr, _⟩ := (mem_rndPosetP (M := M) hκM).mp hp
    refine (mem_rndPosetLe (M := M) hκM).mpr ⟨hp, hOneP, fun x hx => ?_, fun t ht => ?_⟩
    · obtain ⟨i, hix⟩ := mem_ran.mp hx
      obtain ⟨hiW, rfl⟩ := pair_mem_idFunc.mp hix
      exact hCovW hiW
    · refine ZFSet.mem_sep.mpr ⟨hPr.1.1 ht, fun nW hnW => ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hPr.1.1 ht)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
      obtain ⟨w, rfl⟩ := exists_rndOfFinBool htF
      let u : Fin n → Bool := fun i => open Classical in
        if h : ∃ j : Fin m, apply e (zfNat.{u} j.val) = zfNat.{u} i.val
        then w (Classical.choose h) else false
      refine ⟨rndOfFinBool.{u} u,
        mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc u⟩,
        dom_eq_of_isFunc (rndOfFinBool_isFunc u),
        fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      obtain ⟨_, rfl⟩ := pair_mem_idFunc.mp hix
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hApp : apply e (zfNat.{u} jf.val) = zfNat.{u} iv :=
        apply_eq_of_mem (isFunction_of_isFunc heInj.1) hjx
      have hex : ∃ j' : Fin m, apply e (zfNat.{u} j'.val) = zfNat.{u} iv := ⟨jf, hApp⟩
      have hch : Classical.choose hex = jf := Fin.ext (zfNat_injective
        (heInj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).trans hApp.symm)))
      have huVal : u ⟨iv, hiv⟩ = w jf := by open Classical in simp only [u, hex, ↓reduceDIte, hch]
      rw [← huVal]
      exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩

/-- Membership characterization for `(randomPoset M κ hκM hωκ).P`. -/
private theorem mem_randomPoset_P {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {p : ZFSet.{u}} :
    p ∈ (randomPoset M κ hκM hωκ).P ↔
      ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
        ∃ T ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
          p = ZFSet.pair e T ∧ IsInjection ZFSet.omega.{u} κ e ∧
          ZFSet.omega.{u} ⊆ ran e ∧ rndIsPrunedTree T ∧ 0 < rndMeas T :=
  mem_rndPosetP (M := M) hκM

/-- Order characterization for `(randomPoset M κ hκM hωκ).Le`. -/
private theorem randomPoset_le_iff {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e₂ T₂ e₁ T₁ : ZFSet.{u}} :
    (randomPoset M κ hκM hωκ).Le (ZFSet.pair e₂ T₂) (ZFSet.pair e₁ T₁) ↔
      ZFSet.pair e₂ T₂ ∈ (randomPoset M κ hκM hωκ).P ∧
      ZFSet.pair e₁ T₁ ∈ (randomPoset M κ hκM hωκ).P ∧
      ran e₁ ⊆ ran e₂ ∧ T₂ ⊆ rndPullbackTree e₁ e₂ T₁ :=
  mem_rndPosetLe (M := M) hκM

/-- Compatibility characterization in `randomPoset`: two conditions pulled back to any common
support `e` are compatible iff their pullback intersection has strictly positive measure. -/
private theorem randomPoset_compat_iff {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e₁ T₁ e₂ T₂ e : ZFSet.{u}}
    (hp₁ : ZFSet.pair e₁ T₁ ∈ (randomPoset M κ hκM hωκ).P)
    (hp₂ : ZFSet.pair e₂ T₂ ∈ (randomPoset M κ hκM hωκ).P)
    (heFuns : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hRan1 : ran e₁ ⊆ ran e) (hRan2 : ran e₂ ⊆ ran e) :
    (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e₁ T₁) (ZFSet.pair e₂ T₂) ↔
      0 < rndMeas (rndPullbackTree e₁ e T₁ ∩ rndPullbackTree e₂ e T₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨heM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp heFuns
  obtain ⟨_, he₁F, _, hT₁P, h1Eq, he₁Inj, hCov₁, hPr₁, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
  obtain ⟨_, he₂F, _, hT₂P, h2Eq, he₂Inj, _, hPr₂, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
  have he₁M : e₁ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₁F).1
  have he₂M : e₂ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₂F).1
  have hT₁M : T₁ ∈ M := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₁P).1
  have hT₂M : T₂ ∈ M := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₂P).1
  let S₁ := rndPullbackTree e₁ e T₁
  let S₂ := rndPullbackTree e₂ e T₂
  have hS₁Pr : rndIsPrunedTree S₁ := rndPullbackTree_isPrunedTree he₁Inj heInj hPr₁
  have hS₂Pr : rndIsPrunedTree S₂ := rndPullbackTree_isPrunedTree he₂Inj heInj hPr₂
  have hS₁M : S₁ ∈ M := rndPullbackTree_mem he₁M heM hT₁M
  have hS₂M : S₂ ∈ M := rndPullbackTree_mem he₂M heM hT₂M
  have hInterTree : rndIsTree (S₁ ∩ S₂) :=
    ⟨fun s hs => hS₁Pr.1.1 (ZFSet.mem_inter.mp hs).1,
     fun s hs m hm hSub => ZFSet.mem_inter.mpr
       ⟨hS₁Pr.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
        hS₂Pr.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
  constructor
  · rintro ⟨r, hrP, hr1, hr2⟩
    obtain ⟨er, herF, Tr, hTrP, rfl, herInj, hCovr, hPrr, hPosr⟩ :=
      (mem_randomPoset_P hκM hωκ).mp hrP
    obtain ⟨_, _, hRan1r, hSub1r⟩ := (randomPoset_le_iff hκM hωκ).mp hr1
    obtain ⟨_, _, hRan2r, hSub2r⟩ := (randomPoset_le_iff hκM hωκ).mp hr2
    have herM : er ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp herF).1
    have hRanECnt : IsCountableIn M (ran e) := by
      refine isCountableIn_of_hasSurjectionIn (ran_mem heM) hW ⟨e, heM,
        ⟨fun pr hpr => by
          obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hpr⟩⟩,
         heInj.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
      obtain ⟨i, hiy⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (heInj.1.1 hiy)).1, hiy⟩
    have hRanRCnt : IsCountableIn M (ran er) := by
      refine isCountableIn_of_hasSurjectionIn (ran_mem herM) hW ⟨er, herM,
        ⟨fun pr hpr => by
          obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (herInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hpr⟩⟩,
         herInj.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
      obtain ⟨i, hiy⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (herInj.1.1 hiy)).1, hiy⟩
    let U := ran e ∪ ran er
    have hUM : U ∈ M := TransitiveModel.union_mem (ran_mem heM) (ran_mem herM)
    have hUκ : U ⊆ κ := fun x hx => by
      rcases ZFSet.mem_union.mp hx with h | h
      · obtain ⟨i, hix⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).2
      · obtain ⟨i, hix⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (herInj.1.1 hix)).2
    obtain ⟨e₄, _, he₄Inj, hRan4⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
      (fun x hx => ZFSet.mem_union.mpr (Or.inr (hCovr hx))) hUκ
      (isCountableIn_union (ran_mem heM) (ran_mem herM) hRanECnt hRanRCnt)
    have hRanE4 : ran e ⊆ ran e₄ := hRan4 ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl h)
    have hRanR4 : ran er ⊆ ran e₄ := hRan4 ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)
    let Sr := rndPullbackTree er e₄ Tr
    have hSrPr : rndIsPrunedTree Sr := rndPullbackTree_isPrunedTree herInj he₄Inj hPrr
    have hSrSub1 : Sr ⊆ rndPullbackTree e₁ e₄ T₁ :=
      rndPullbackTree_trans he₁Inj herInj hRan1r hSub1r
    have hSrSub2 : Sr ⊆ rndPullbackTree e₂ e₄ T₂ :=
      rndPullbackTree_trans he₂Inj herInj hRan2r hSub2r
    have hSrSubInter : Sr ⊆ rndPullbackTree e e₄ (S₁ ∩ S₂) := by
      intro t ht
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hSrPr.1.1 ht)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
      have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
      refine ZFSet.mem_sep.mpr ⟨hSrPr.1.1 ht, fun nW hnW => ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hCov : ∃ k : ℕ, m ≤ k ∧ ∀ i : Fin n,
          ∃ j : Fin k, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j.val) := by
        let idxOf (i : Fin n) : ℕ := open Classical in
          if h : ∃ j : ℕ, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j)
          then Classical.choose h + 1 else 0
        refine ⟨max m (Finset.univ.sup idxOf), le_max_left _ _, fun i => ?_⟩
        have hMem : apply e (zfNat.{u} i.val) ∈ ran e₄ := hRanE4 (mem_ran.mpr
          ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc heInj.1)
            ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega i.val)⟩)
        obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
        obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₄Inj.1.1 hjW)).1
        have hEq := (apply_eq_of_mem (isFunction_of_isFunc he₄Inj.1) hjW).symm
        have hex : ∃ j : ℕ, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j) := ⟨jv, hEq⟩
        have hch : Classical.choose hex = jv := zfNat_injective
          (he₄Inj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
            ((Classical.choose_spec hex).symm.trans hEq))
        have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
        have hidx : idxOf i = jv + 1 := by
          open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
        exact ⟨⟨jv, by omega⟩, hEq⟩
      obtain ⟨k, hmk, hkCov⟩ := hCov
      obtain ⟨t', ht'Sr, hDomT', htt'⟩ := rnd_pruned_extend hSrPr (k - m) ht hDomT
      have hEqK : m + (k - m) = k := by omega
      rw [hEqK] at hDomT'
      obtain ⟨_, _, ht'F⟩ := mem_finSeqs.mp (hSrPr.1.1 ht'Sr)
      have ht'Func : ZFSet.IsFunc (zfNat.{u} k) (zfNat.{u} 2) t' :=
        (dom_eq_of_isFunc ht'F ▸ hDomT') ▸ ht'F
      obtain ⟨w, hwEq⟩ := exists_rndOfFinBool ht'Func
      subst hwEq
      let φ : Fin n → Fin k := fun i => Classical.choose (hkCov i)
      have hφSpec : ∀ i : Fin n, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} (φ i).val) :=
        fun i => Classical.choose_spec (hkCov i)
      let u : Fin n → Bool := fun i => w (φ i)
      have huInPull : ∀ (ea Ta : ZFSet.{u}),
          rndOfFinBool.{u} w ∈ rndPullbackTree ea e₄ Ta →
          rndOfFinBool.{u} u ∈ rndPullbackTree ea e Ta := by
        intro ea Ta hwIn
        obtain ⟨_, hwSpec⟩ := ZFSet.mem_sep.mp hwIn
        refine ZFSet.mem_sep.mpr
          ⟨mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc u⟩,
          fun lW hlW => ?_⟩
        obtain ⟨s, hsTa, hDomS, hAg⟩ := hwSpec lW hlW
        refine ⟨s, hsTa, hDomS, fun j _ i hi x hx hjx hix b hb hjb => ?_⟩
        obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff u _ _).mp hjb
        have hxEq : x = apply e₄ (zfNat.{u} (φ jf).val) :=
          (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hjx).symm.trans (hφSpec jf)
        have hφx : ZFSet.pair (zfNat.{u} (φ jf).val) x ∈ e₄ := by
          rw [hxEq]
          exact pair_apply_mem (isFunction_of_isFunc he₄Inj.1)
            ((dom_eq_of_isFunc he₄Inj.1).symm ▸ zfNat_mem_omega (φ jf).val)
        have hφb : ZFSet.pair (zfNat.{u} (φ jf).val) (if u jf then zfNat.{u} 1 else ∅) ∈
            rndOfFinBool.{u} w := (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨φ jf, rfl, rfl⟩
        exact hAg (zfNat (φ jf).val)
          (dom_eq_of_isFunc (rndOfFinBool_isFunc w) ▸ zfNat_mem_iff.mpr (φ jf).isLt)
          i hi x hx hφx hix _ hb hφb
      refine ⟨rndOfFinBool.{u} u,
        ZFSet.mem_inter.mpr ⟨huInPull e₁ T₁ (hSrSub1 ht'Sr), huInPull e₂ T₂ (hSrSub2 ht'Sr)⟩,
        dom_eq_of_isFunc (rndOfFinBool_isFunc u), fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hjb' : ZFSet.pair j b ∈ rndOfFinBool.{u} w := htt' hjb
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb'
      have hEqApp : apply e₄ (zfNat.{u} jf.val) = apply e₄ (zfNat.{u} (φ ⟨iv, hiv⟩).val) :=
        (apply_eq_of_mem (isFunction_of_isFunc he₄Inj.1) hjx).trans
          ((apply_eq_of_mem (isFunction_of_isFunc heInj.1) hix).symm.trans (hφSpec ⟨iv, hiv⟩))
      have hjEq : jf = φ ⟨iv, hiv⟩ := Fin.ext (zfNat_injective
        (he₄Inj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _) hEqApp))
      rw [hjEq]
      exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩
    have hM1 : rndMeas Tr = rndMeas Sr := (rndMeas_rndPullbackTree herInj he₄Inj hRanR4 hPrr).symm
    have hM2 : rndMeas Sr ≤ rndMeas (rndPullbackTree e e₄ (S₁ ∩ S₂)) := rndMeas_mono hSrSubInter
    have hM3 : rndMeas (rndPullbackTree e e₄ (S₁ ∩ S₂)) ≤ rndMeas (S₁ ∩ S₂) :=
      rndMeas_rndPullbackTree_le heInj he₄Inj hRanE4 hInterTree.1
    linarith
  · intro hPos
    let Q := rndPrune (S₁ ∩ S₂)
    have hQM : Q ∈ M := rndPrune_mem (TransitiveModel.inter_mem hS₁M hS₂M)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hInterTree hPos
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune hInterTree]; exact hPos
    have hQP : ZFSet.pair e Q ∈ (randomPoset M κ hκM hωκ).P :=
      (mem_randomPoset_P hκM hωκ).mpr ⟨e, heFuns, Q,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨hQM, hQPr.1.1⟩,
        rfl, heInj, fun x hx => hRan1 (hCov₁ hx), hQPr, hQPos⟩
    have hQSub : Q ⊆ S₁ ∩ S₂ := ZFSet.sep_subset
    exact ⟨ZFSet.pair e Q, hQP,
      (randomPoset_le_iff hκM hωκ).mpr
        ⟨hQP, hp₁, hRan1, fun t ht => (ZFSet.mem_inter.mp (hQSub ht)).1⟩,
      (randomPoset_le_iff hκM hωκ).mpr
        ⟨hQP, hp₂, hRan2, fun t ht => (ZFSet.mem_inter.mp (hQSub ht)).2⟩⟩

/-- Finite Bonferroni/inclusion-exclusion cardinality inequality for a finite family of finsets. -/
private theorem rnd_finset_bonferroni {α ι : Type*} [DecidableEq α] [DecidableEq ι]
    (I : Finset ι) (B : ι → Finset α) :
    ∑ i ∈ I, (B i).card ≤ (I.biUnion B).card +
      ∑ i ∈ I, ∑ j ∈ I.erase i, (B i ∩ B j).card := by
  induction I using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, Finset.biUnion_empty, Finset.card_empty,
      Finset.notMem_empty, not_false_eq_true, Finset.erase_eq_of_notMem, Finset.sum_const_zero,
      add_zero, Std.le_refl]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.biUnion_insert, Finset.sum_insert ha, Finset.erase_insert ha]
    have hUnion : (B a).card + (s.biUnion B).card =
        (B a ∪ s.biUnion B).card + (B a ∩ s.biUnion B).card :=
      (Finset.card_union_add_card_inter (B a) (s.biUnion B)).symm
    have hInter : (B a ∩ s.biUnion B).card ≤ ∑ j ∈ s, (B a ∩ B j).card := by
      have hEq : B a ∩ s.biUnion B = s.biUnion fun j => B a ∩ B j := Finset.inter_biUnion _ _ _
      rw [hEq]; exact Finset.card_biUnion_le
    have hTail : ∑ i ∈ s, ∑ j ∈ s.erase i, (B i ∩ B j).card ≤
        ∑ i ∈ s, ∑ j ∈ (insert a s).erase i, (B i ∩ B j).card := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum_of_subset ?_
      intro j hj
      exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hj).1,
        Finset.mem_insert_of_mem (Finset.mem_erase.mp hj).2⟩
    omega

/-- No `k + 2` pairwise incompatible conditions in `randomPoset` can all have
measure `≥ 1/(k+1)`. -/
private theorem rnd_no_k_plus_2_antichain {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (k : ℕ) (p : Fin (k + 2) → ZFSet.{u})
    (hpP : ∀ i, p i ∈ (randomPoset M κ hκM hωκ).P)
    (hpMeas : ∀ i, ∃ e T, p i = ZFSet.pair e T ∧ (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T)
    (hpIncompat : ∀ i j, i ≠ j → ¬ (randomPoset M κ hκM hωκ).Compat (p i) (p j)) : False := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let eOf (i : Fin (k + 2)) : ZFSet.{u} := Classical.choose (hpMeas i)
  let TOf (i : Fin (k + 2)) : ZFSet.{u} := Classical.choose (Classical.choose_spec (hpMeas i))
  have hpEq : ∀ i, p i = ZFSet.pair (eOf i) (TOf i) :=
    fun i => (Classical.choose_spec (Classical.choose_spec (hpMeas i))).1
  have hTMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas (TOf i) :=
    fun i => (Classical.choose_spec (Classical.choose_spec (hpMeas i))).2
  have hProps : ∀ i, eOf i ∈ M ∧ IsInjection ZFSet.omega.{u} κ (eOf i) ∧
      ZFSet.omega.{u} ⊆ ran (eOf i) ∧ rndIsPrunedTree (TOf i) := fun i => by
    obtain ⟨e', heF, T', _, hEq, heInj, hCov, hPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hpP i)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hpEq i).symm.trans hEq)
    exact ⟨((TransitiveModel.mem_funsIn hW hκM).mp heF).1, heInj, hCov, hPr⟩
  -- Merge the finitely many countable supports `ran (eOf i)` into a single `e : ω ↪ κ`.
  have hMerge : ∀ (s : Finset (Fin (k + 2))), s.Nonempty →
      ∃ U ∈ M, ZFSet.omega.{u} ⊆ U ∧ U ⊆ κ ∧ IsCountableIn M U ∧
        ∀ i ∈ s, ran (eOf i) ⊆ U := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro h; exact (Finset.not_nonempty_empty h).elim
    | insert a s ha ih =>
      intro _
      have hRanAM : ran (eOf a) ∈ M := ran_mem (hProps a).1
      have hRanACnt : IsCountableIn M (ran (eOf a)) := by
        refine isCountableIn_of_hasSurjectionIn hRanAM hW ⟨eOf a, (hProps a).1,
          ⟨fun pr hpr => by
            obtain ⟨idx, hidx, y, _, rfl⟩ := ZFSet.mem_prod.mp ((hProps a).2.1.1.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hidx, mem_ran.mpr ⟨idx, hpr⟩⟩,
           (hProps a).2.1.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
        obtain ⟨idx, hiy⟩ := mem_ran.mp hy
        exact ⟨idx, (ZFSet.pair_mem_prod.mp ((hProps a).2.1.1.1 hiy)).1, hiy⟩
      have hRanAκ : ran (eOf a) ⊆ κ := fun x hx => by
        obtain ⟨idx, hix⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp ((hProps a).2.1.1.1 hix)).2
      by_cases hs : s.Nonempty
      · obtain ⟨U', hU'M, hωU', hU'κ, hU'Cnt, hCov'⟩ := ih hs
        refine ⟨ran (eOf a) ∪ U', TransitiveModel.union_mem hRanAM hU'M,
          fun x hx => ZFSet.mem_union.mpr (Or.inr (hωU' hx)),
          fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hRanAκ h) (fun h => hU'κ h),
          isCountableIn_union hRanAM hU'M hRanACnt hU'Cnt, fun i hi => ?_⟩
        rcases Finset.mem_insert.mp hi with rfl | his
        · exact fun _ h => ZFSet.mem_union.mpr (Or.inl h)
        · exact fun _ h => ZFSet.mem_union.mpr (Or.inr (hCov' i his h))
      · rw [Finset.not_nonempty_iff_eq_empty] at hs
        subst hs
        refine ⟨ran (eOf a), hRanAM, (hProps a).2.2.1, hRanAκ, hRanACnt, fun i hi => ?_⟩
        rw [Finset.mem_singleton.mp hi]
  obtain ⟨U, hUM, hωU, hUκ, hUCnt, hUCov⟩ :=
    hMerge Finset.univ ⟨⟨0, by omega⟩, Finset.mem_univ _⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM hωU hUκ hUCnt
  let S : Fin (k + 2) → ZFSet.{u} := fun i => rndPullbackTree (eOf i) e (TOf i)
  have hSRan : ∀ i, ran (eOf i) ⊆ ran e := fun i => hRanE ▸ hUCov i (Finset.mem_univ i)
  have hSMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas (S i) := fun i => by
    rw [rndMeas_rndPullbackTree (hProps i).2.1 heInj (hSRan i) (hProps i).2.2.2]
    exact hTMeas i
  have hSTree : ∀ i, rndIsTree (S i) :=
    fun i => (rndPullbackTree_isPrunedTree (hProps i).2.1 heInj (hProps i).2.2.2).1
  have hInterZero : ∀ i j, i ≠ j → rndMeas (S i ∩ S j) = 0 := fun i j hij => by
    have hNotPos : ¬ 0 < rndMeas (S i ∩ S j) := fun hPos =>
      hpIncompat i j hij ((hpEq i).symm ▸ (hpEq j).symm ▸
        (randomPoset_compat_iff hκM hωκ (hpEq i ▸ hpP i) (hpEq j ▸ hpP j)
          heFuns heInj (hSRan i) (hSRan j)).mpr hPos)
    exact le_antisymm (not_lt.mp hNotPos) (le_rndMeas_iff.mpr fun n => rndDensity_nonneg _ n)
  let ε : ℝ := 1 / (((k : ℝ) + 2) ^ 2 * ((k : ℝ) + 1))
  have hεPos : 0 < ε := by positivity
  have hSmall : ∀ p : Fin (k + 2) × Fin (k + 2), p.1 ≠ p.2 →
      ∃ N : ℕ, rndDensity (S p.1 ∩ S p.2) N < ε := fun p hp =>
    exists_rndDensity_lt (by rw [hInterZero p.1 p.2 hp]; exact hεPos)
  let nOf (p : Fin (k + 2) × Fin (k + 2)) : ℕ :=
    if h : p.1 ≠ p.2 then Classical.choose (hSmall p h) else 0
  let N : ℕ := Finset.univ.sup nOf
  have hPairLt : ∀ i j : Fin (k + 2), i ≠ j → rndDensity (S i ∩ S j) N < ε := fun i j hij => by
    have hTreeInter : rndIsTree (S i ∩ S j) :=
      ⟨fun s hs => (hSTree i).1 (ZFSet.mem_inter.mp hs).1,
       fun s hs m hm hSub => ZFSet.mem_inter.mpr
         ⟨(hSTree i).2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
          (hSTree j).2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
    have hLe : nOf (i, j) ≤ N := Finset.le_sup (Finset.mem_univ (i, j))
    have hEq : nOf (i, j) = Classical.choose (hSmall (i, j) hij) := by
      dsimp only [nOf]
      split_ifs
      rfl
    exact lt_of_le_of_lt (rndDensity_antitone hTreeInter (hEq ▸ hLe))
      (Classical.choose_spec (hSmall (i, j) hij))
  let B : Fin (k + 2) → Finset (Fin N → Bool) := fun i => rndLevelSet (S i) N
  have hBonf := rnd_finset_bonferroni Finset.univ B
  have hBiInter : ∀ i j, B i ∩ B j = rndLevelSet (S i ∩ S j) N := fun i j => by
    ext v; simp only [B, Finset.mem_inter, mem_rndLevelSet, ZFSet.mem_inter]
  have hUnionLe : (Finset.univ.biUnion B).card ≤ 2 ^ N := by
    calc (Finset.univ.biUnion B).card
        ≤ (Finset.univ : Finset (Fin N → Bool)).card := Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ N := by simp only [Finset.card_univ, Fintype.card_pi, Fintype.card_bool,
          Finset.prod_const, Fintype.card_fin]
  have hRealBonf : ∑ i : Fin (k + 2), rndDensity (S i) N ≤
      1 + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N := by
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    have hNat : ∑ i : Fin (k + 2), (B i).card ≤
        2 ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
          (rndLevelSet (S i ∩ S j) N).card := by
      calc ∑ i : Fin (k + 2), (B i).card
          ≤ (Finset.univ.biUnion B).card +
              ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, (B i ∩ B j).card := hBonf
        _ = (Finset.univ.biUnion B).card +
              ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
                (rndLevelSet (S i ∩ S j) N).card := by simp only [hBiInter]
        _ ≤ 2 ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
              (rndLevelSet (S i ∩ S j) N).card := by omega
    have hCast : (∑ i : Fin (k + 2), ((B i).card : ℝ)) ≤
        (2 : ℝ) ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
          (((rndLevelSet (S i ∩ S j) N).card : ℝ)) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hNat
      push_cast at hC
      exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [Finset.sum_div, add_div, Finset.sum_div] at hDiv
    have h1 : (2 : ℝ) ^ N / (2 : ℝ) ^ N = 1 := div_self (ne_of_gt h2Pos)
    rw [h1] at hDiv
    simpa only [rndDensity, B, Finset.sum_div] using hDiv
  have hLHS : ((k : ℝ) + 2) / ((k : ℝ) + 1) ≤ ∑ i : Fin (k + 2), rndDensity (S i) N := by
    calc ((k : ℝ) + 2) / ((k : ℝ) + 1)
        = ∑ _i : Fin (k + 2), (1 : ℝ) / ((k : ℝ) + 1) := by
          rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]; push_cast; ring
      _ ≤ ∑ i : Fin (k + 2), rndDensity (S i) N :=
          Finset.sum_le_sum fun i _ => le_trans (hSMeas i) (rndMeas_le_density (S i) N)
  have hRHS : ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N <
      1 / ((k : ℝ) + 2) := by
    have hStrict : ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N <
        ∑ i : Fin (k + 2), ∑ _j ∈ Finset.univ.erase i, ε := by
      refine Finset.sum_lt_sum_of_nonempty ⟨⟨0, by omega⟩, Finset.mem_univ _⟩ fun i _ => ?_
      have hEraseNe : (Finset.univ.erase i).Nonempty := by
        by_cases hi : i.val = 0
        · exact ⟨⟨1, by omega⟩, Finset.mem_erase.mpr
            ⟨fun h => by have hv := congrArg Fin.val h; exact absurd (hv.trans hi) (by simp),
              Finset.mem_univ _⟩⟩
        · exact ⟨⟨0, by omega⟩, Finset.mem_erase.mpr
            ⟨fun h => hi (congrArg Fin.val h).symm, Finset.mem_univ _⟩⟩
      exact Finset.sum_lt_sum_of_nonempty hEraseNe fun j hj =>
        hPairLt i j (Ne.symm (Finset.mem_erase.mp hj).1)
    have hEval : (∑ i : Fin (k + 2), ∑ _j ∈ Finset.univ.erase i, ε) = 1 / ((k : ℝ) + 2) := by
      simp only [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_fin,
        nsmul_eq_mul, ε]
      have hk1 : ((k : ℝ) + 1) ≠ 0 := by positivity
      have hk2 : ((k : ℝ) + 2) ≠ 0 := by positivity
      push_cast; field_simp
    exact hEval ▸ hStrict
  have hGap : (1 : ℝ) + 1 / ((k : ℝ) + 2) < ((k : ℝ) + 2) / ((k : ℝ) + 1) := by
    have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
    have hk2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
    have hDiff : ((k : ℝ) + 2) / ((k : ℝ) + 1) - (1 + 1 / ((k : ℝ) + 2)) =
        1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by field_simp; ring
    have hPos : (0 : ℝ) < 1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by positivity
    linarith
  linarith

/-- Level-`k` lower-measure predicate for a condition `p = (e, T)` in `randomPoset M κ`. -/
private def rndHasK (M : Set ZFSet.{u}) [TransitiveModel M] (κ p k : ZFSet.{u}) : Prop :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
    ∀ n ∈ ZFSet.omega.{u}, ∃ f ∈ FSet,
      (∀ pr ∈ f, ∃ s ∈ rndBinSeqs, ∃ y ∈ WSet, pr = ZFSet.pair s y ∧ dom s = n ∧
        ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
      (∀ s ∈ rndBinSeqs, dom s = n → ∃ y ∈ WSet, ZFSet.pair s y ∈ f) ∧
      (∀ s ∈ rndBinSeqs, ∀ y₁ ∈ WSet, ∀ y₂ ∈ WSet,
        ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
      (∀ s₁ ∈ rndBinSeqs, ∀ s₂ ∈ rndBinSeqs, ∀ y ∈ WSet,
        ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)

/-- Decompose a set `A ∈ M` of conditions into the countable family of level-`k` slices
`{ p ∈ A | rndHasK M κ p k }` inside `M`. -/
private theorem rnd_ccc_slice_family {κ A : ZFSet.{u}} (hκM : κ ∈ M) (hAM : A ∈ M) :
    let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
      (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
      (TransitiveModel.powersetIn M A)
    Fam ∈ M ∧ IsCountableIn M Fam ∧
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ Fam := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  have hSliceM : ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ M := by
    intro k hkW
    have hkM := TransitiveModel.trans hW hkW
    let sh : ℕ → ℕ := fun i => match i with | 0 => 9 | 1 => 0 | 2 => 5 | 3 => 6 | 4 => 7 | _ => 8
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
            (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
              ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ ρ 7 ∨ a = ρ 7) ∧ dom t = n) ∧
            (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
            (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
              ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
    have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, rndBinSeqs, WSet, FSet, k]
      (by simp [hESetM, hTSetM, hW, hB, hWSetM, hFSetM, hkM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) hAM
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
    (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
    (TransitiveModel.powersetIn M A)
  have hPowAM : TransitiveModel.powersetIn M A ∈ M := TransitiveModel.powersetIn_mem hAM
  have hFamM : Fam ∈ M := by
    let sh : ℕ → ℕ := fun i => match i with | 0 => 3 | 1 => 0 | 2 => 7 | 3 => 8 | 4 => 9 | _ => 10
    have hHasKAt : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∃ e ∈ τ 3, ∃ T ∈ τ 4, τ 0 = ZFSet.pair e T ∧
          ∀ n ∈ τ 5, ∃ f ∈ τ 8,
            (∀ pr ∈ f, ∃ s ∈ τ 6, ∃ y ∈ τ 7, pr = ZFSet.pair s y ∧ dom s = n ∧
              ∃ a ∈ τ 5, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ τ 1 ∨ a = τ 1) ∧ dom t = n) ∧
            (∀ s ∈ τ 6, dom s = n → ∃ y ∈ τ 7, ZFSet.pair s y ∈ f) ∧
            (∀ s ∈ τ 6, ∀ y₁ ∈ τ 7, ∀ y₂ ∈ τ 7,
              ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ τ 6, ∀ s₂ ∈ τ 6, ∀ y ∈ τ 7,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
      PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 3,
          (∀ p ∈ ρ 0, ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, p = ZFSet.pair e T ∧
            ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
              (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
              (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) ∧
          (∀ p ∈ ρ 7, (∃ e ∈ ρ 1, ∃ T ∈ ρ 2, p = ZFSet.pair e T ∧
            ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
              (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
              (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) → p ∈ ρ 0)) :=
      PureDelta0.bex 3 ((PureDelta0.ball 1 hHasKAt).and
        (PureDelta0.ball 8 (hHasKAt.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, rndBinSeqs, WSet, FSet, A]
      (by simp [hESetM, hTSetM, hW, hB, hWSetM, hFSetM, hAM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) hPowAM
  have hSkMem : ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ Fam := fun k hk =>
    ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hAM).mpr ⟨hSliceM k hk, ZFSet.sep_subset⟩,
        k, hk, fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hpA hpK => ZFSet.mem_sep.mpr ⟨hpA, hpK⟩⟩
  have hFamCnt : IsCountableIn M Fam := by
    let sur := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ S ∈ Fam, pr = ZFSet.pair k S ∧
      (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
      (ZFSet.prod ZFSet.omega.{u} Fam)
    have hSurM : sur ∈ M := by
      let sh : ℕ → ℕ := fun i =>
        match i with | 0 => 4 | 1 => 0 | 2 => 6 | 3 => 10 | 4 => 11 | _ => 12
      have hHasKAt : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
          ∃ e ∈ τ 6, ∃ T ∈ τ 7, τ 0 = ZFSet.pair e T ∧
            ∀ n ∈ τ 4, ∃ f ∈ τ 10,
              (∀ pr ∈ f, ∃ s ∈ τ 8, ∃ y ∈ τ 9, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ τ 4, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ τ 2 ∨ a = τ 2) ∧ dom t = n) ∧
              (∀ s ∈ τ 8, dom s = n → ∃ y ∈ τ 9, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ τ 8, ∀ y₁ ∈ τ 9, ∀ y₂ ∈ τ 9,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ τ 8, ∀ s₂ ∈ τ 8, ∀ y ∈ τ 9,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
        PureDelta0.bex 6 (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair k S ∧
            (∀ p ∈ S, ∃ e ∈ ρ 3, ∃ T ∈ ρ 4, p = ZFSet.pair e T ∧
              ∀ n ∈ ρ 1, ∃ f ∈ ρ 7,
                (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
                  ∃ a ∈ ρ 1, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
                (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
                (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
                  ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
                (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
                  ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) ∧
            (∀ p ∈ ρ 8, (∃ e ∈ ρ 3, ∃ T ∈ ρ 4, p = ZFSet.pair e T ∧
              ∀ n ∈ ρ 1, ∃ f ∈ ρ 7,
                (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
                  ∃ a ∈ ρ 1, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
                (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
                (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
                  ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
                (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
                  ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) → p ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 hHasKAt).and
            (PureDelta0.ball 10 (hHasKAt.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega.{u}, Fam, ESet, TSet, rndBinSeqs, WSet, FSet, A]
        (by simp [hW, hFamM, hESetM, hTSetM, hB, hWSetM, hFSetM, hAM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]; rfl) (TransitiveModel.prod_mem hW hFamM)
    refine isCountableIn_of_hasSurjectionIn hFamM hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun S hSF => ?_⟩ isCountableIn_omega
    · let Sk := ZFSet.sep (fun p => rndHasK M κ p k) A
      have hSkFam : Sk ∈ Fam := hSkMem k hk
      refine ⟨Sk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSkFam⟩, k, hk, Sk, hSkFam, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hpA hpK => ZFSet.mem_sep.mpr ⟨hpA, hpK⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, k', _, S'', hS''F, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hS''Sub := ((TransitiveModel.mem_powersetIn hAM).mp (ZFSet.mem_sep.mp hS''F).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hS''Sub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, k, hk, h1, h2⟩ := ZFSet.mem_sep.mp hSF
      exact ⟨k, hk, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSF⟩, k, hk, S, hSF, rfl, h1, h2⟩⟩
  exact ⟨hFamM, hFamCnt, hSkMem⟩

/-- **Random-real forcing has the countable chain condition (ccc)** in `M`:
for any `κ ∈ M` with `ω ⊆ κ`, every antichain in `randomPoset M κ` is countable in `M`. -/
theorem randomPoset_hasCCC {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) :
    HasCCC M (randomPoset M κ hκM hωκ) := by
  intro A hAM hAnti
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
    (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
    (TransitiveModel.powersetIn M A)
  obtain ⟨hFamM, hFamCnt, hSkMem⟩ := rnd_ccc_slice_family (M := M) hκM hAM
  -- Every slice `S ∈ Fam` has `< k + 2` elements, hence is countable in `M`.
  have hEachCnt : ∀ S ∈ Fam, IsCountableIn M S := by
    intro S hSF
    obtain ⟨hSPow, kW, hkW, hS1, _⟩ := ZFSet.mem_sep.mp hSF
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hAM).mp hSPow
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    obtain ⟨θ, hθM, hθOrd, b, hbM, hbBij⟩ := exists_hasBijectionIn_ordinal hSM
    have hNotSub : ¬ (zfNat.{u} (k + 2) ⊆ θ) := by
      intro hSub
      let p : Fin (k + 2) → ZFSet.{u} := fun i => apply b (zfNat.{u} i.val)
      have hpS : ∀ i, p i ∈ S := fun i =>
        apply_mem_codomain hbBij.1.1 (hSub (zfNat_mem_iff.mpr i.isLt))
      have hpP : ∀ i, p i ∈ (randomPoset M κ hκM hωκ).P := fun i => hAnti.1 (hSSub (hpS i))
      have hpMeas : ∀ i, ∃ e T, p i = ZFSet.pair e T ∧ (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T := by
        intro i
        obtain ⟨e, _, T, hTT, hEq, hAll⟩ := hS1 (p i) (hpS i)
        obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
        refine ⟨e, T, hEq, le_rndMeas_iff.mpr fun n => ?_⟩
        have hInjN : HasInjectionIn M (rndLevel (zfNat.{u} n))
            (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) := by
          obtain ⟨f, hfPow, hC1, hC2, hC3, hC4⟩ := hAll (zfNat n) (zfNat_mem_omega n)
          obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn
            (TransitiveModel.prod_mem hB hWSetM)).mp hfPow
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
        have hCard := (rnd_level_inj_iff (M := M) hTM k n).mp hInjN
        unfold rndDensity
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have hR : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
          exact_mod_cast hCard
        push_cast at hR; linarith
      have hpInc : ∀ i j, i ≠ j → ¬ (randomPoset M κ hκM hωκ).Compat (p i) (p j) := by
        intro i j hij
        refine hAnti.2 (p i) (hSSub (hpS i)) (p j) (hSSub (hpS j))
          fun hEq => hij (Fin.ext (zfNat_injective ?_))
        exact hbBij.1.apply_inj (hSub (zfNat_mem_iff.mpr i.isLt))
          (hSub (zfNat_mem_iff.mpr j.isLt)) hEq
      exact rnd_no_k_plus_2_antichain hκM hωκ k p hpP hpMeas hpInc
    have hθMem : θ ∈ zfNat.{u} (k + 2) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_zfNat (k + 2)) with h | rfl | h
      · exact h
      · exact (hNotSub fun _ hx => hx).elim
      · exact (hNotSub fun x hx => hθOrd.isTransitive _ h hx).elim
    have hθSubW : θ ⊆ ZFSet.omega.{u} := fun x hx =>
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2))
        ((isOrdinal_zfNat (k + 2)).isTransitive _ hθMem hx)
    obtain ⟨bInv, hbInvM, hbInvBij⟩ := hasBijectionIn_symm hθM hSM ⟨b, hbM, hbBij⟩
    exact hasInjectionIn_trans hSM hθM hW ⟨bInv, hbInvM, hbInvBij.1⟩
      (hasInjectionIn_of_subset hθM hθSubW)
  -- Finally `A ⊆ ⋃₀ Fam`, so `A` is countable in `M`.
  refine isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hFamM) (fun p hpA => ?_)
    (isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt hEachCnt)
  obtain ⟨e, heF, T, hTT, rfl, _, _, _, hPos⟩ := (mem_randomPoset_P hκM hωκ).mp (hAnti.1 hpA)
  obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
  obtain ⟨k, hkW, hkAll⟩ := (rnd_posMeas_iff_delta0 hTM hTSub).mp hPos
  exact ZFSet.mem_sUnion.mpr
    ⟨ZFSet.sep (fun q => rndHasK M κ q k) A, hSkMem k hkW,
      ZFSet.mem_sep.mpr ⟨hpA, e, heF, T, hTT, rfl, hkAll⟩⟩

/-- Under `GCHIn M`, `randomPoset M (aleph2In M)` has size `≤ ℵ₂` in `M`. -/
theorem randomPoset_P_inj_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M
      (randomPoset M (aleph2In M) aleph2In_mem (omega_subset_alephNatIn 2)).P (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hEM : ESet ∈ M := TransitiveModel.funsIn_mem hW h2M
  have hTM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hETo2 : HasInjectionIn M ESet (aleph2In M) := hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH
  have hTToW : HasInjectionIn M TSet (TransitiveModel.powersetIn M ZFSet.omega.{u}) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs
  have hTTo1 : HasInjectionIn M TSet (aleph1In M) :=
    hasInjectionIn_trans hTM (TransitiveModel.powersetIn_mem hW) h1M hTToW (gchIn_implies_chIn hGCH)
  have hTTo2 : HasInjectionIn M TSet (aleph2In M) :=
    hasInjectionIn_trans hTM h1M h2M hTTo1
      (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  have hProdTo2 : HasInjectionIn M (ZFSet.prod ESet TSet) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hEM hTM)
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hEM hTM h2M h2M hETo2 hTTo2)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hPSub : (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P ⊆
      ZFSet.prod ESet TSet := by
    change rndPosetP M (aleph2In M) ⊆ ZFSet.prod ESet TSet
    unfold rndPosetP; exact ZFSet.sep_subset
  exact hasInjectionIn_trans (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P_mem
    (TransitiveModel.prod_mem hEM hTM) h2M
    (hasInjectionIn_of_subset (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P_mem
      hPSub) hProdTo2

/-! ### `ω^ω`-Bounding of Random-Real Forcing -/

/-- The finite set of length-`L'` binary strings whose length-`L` prefix belongs to `A`
but which themselves do not belong to `A`. -/
private def rndExtDiffSet (A : ZFSet.{u}) (L L' : ℕ) : Finset (Fin L' → Bool) :=
  open Classical in
  Finset.univ.filter fun v =>
    restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A ∧ rndOfFinBool.{u} v ∉ A

/-- Exact identity relating `(rndExtDiffSet A L L').card` to `rndDensity A L - rndDensity A L'`. -/
private theorem rndExtDiffSet_density {A : ZFSet.{u}} (hA : rndIsTree A) {L L' : ℕ}
    (hLL' : L ≤ L') :
    ((rndExtDiffSet A L L').card : ℝ) / (2 : ℝ) ^ L' = rndDensity A L - rndDensity A L' := by
  let Ext : Finset (Fin L' → Bool) := open Classical in
    Finset.univ.filter fun v => restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A
  have hSub : rndLevelSet A L' ⊆ Ext := by
    intro v hv
    open Classical in
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ?_⟩
    have hvA : rndOfFinBool.{u} v ∈ A := mem_rndLevelSet.mp hv
    refine hA.2 _ hvA (zfNat L) (zfNat_mem_omega L) ?_
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)]
    intro z hz
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega L) hz)
    exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hLL')
  have hDiffEq : rndExtDiffSet A L L' = Ext \ rndLevelSet A L' := by
    ext v; unfold rndExtDiffSet Ext; open Classical in
    simp only [Finset.mem_filter, Finset.mem_sdiff, Finset.mem_univ, true_and, mem_rndLevelSet]
  let split : (Fin L' → Bool) → (Fin L → Bool) × (Fin (L' - L) → Bool) := fun v =>
    (fun i => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩,
     fun j => v ⟨L + j.val, by have := j.isLt; omega⟩)
  have hSplitInj : Function.Injective split := fun v₁ v₂ hEq => by
    funext k
    by_cases hk : k.val < L
    · exact congrFun (Prod.mk.inj hEq).1 ⟨k.val, hk⟩
    · have hEqIdx : (⟨L + (k.val - L), by have := k.isLt; omega⟩ : Fin L') = k :=
        Fin.ext (by dsimp only; omega)
      have := congrFun (Prod.mk.inj hEq).2 ⟨k.val - L, by have := k.isLt; omega⟩
      simpa only [split, hEqIdx] using this
  have hImgEq : Ext.image split =
      rndLevelSet A L ×ˢ (Finset.univ : Finset (Fin (L' - L) → Bool)) := by
    ext ⟨u, tail⟩
    simp only [Finset.mem_image, Finset.mem_product, Finset.mem_univ, and_true, mem_rndLevelSet]
    constructor
    · rintro ⟨v, hvE, hEq⟩
      have hvR : restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A := by
        open Classical in exact (Finset.mem_filter.mp hvE).2
      rw [rndOfFinBool_restrict hLL' v] at hvR
      have huEq : (fun i : Fin L => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩) = u :=
        (Prod.mk.inj hEq).1
      exact huEq ▸ hvR
    · intro huA
      let v : Fin L' → Bool := fun k =>
        if hk : k.val < L then u ⟨k.val, hk⟩ else tail ⟨k.val - L, by omega⟩
      have hvSplit : split v = (u, tail) := by
        ext i
        · simp only [split, v, i.isLt, ↓reduceDIte]
        · have hge : ¬ (L + i.val < L) := by omega
          simp only [split, v, hge, ↓reduceDIte]
          congr 1; exact Fin.ext (by dsimp only; omega)
      refine ⟨v, ?_, hvSplit⟩
      open Classical in
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ?_⟩
      rw [rndOfFinBool_restrict hLL' v]
      have hFunEq : (fun i : Fin L => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩) = u := by
        funext i; simp only [v, i.isLt, ↓reduceDIte]
      exact hFunEq ▸ huA
  have hExtCard : Ext.card = (rndLevelSet A L).card * 2 ^ (L' - L) := by
    calc Ext.card
        = (Ext.image split).card := (Finset.card_image_of_injective _ hSplitInj).symm
      _ = (rndLevelSet A L ×ˢ (Finset.univ : Finset (Fin (L' - L) → Bool))).card := by rw [hImgEq]
      _ = (rndLevelSet A L).card * 2 ^ (L' - L) := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Fintype.card_fin]
  have hSumNat : (rndExtDiffSet A L L').card + (rndLevelSet A L').card =
      (rndLevelSet A L).card * 2 ^ (L' - L) := by
    rw [hDiffEq, Finset.card_sdiff_add_card_eq_card hSub, hExtCard]
  have hSumR : ((rndExtDiffSet A L L').card : ℝ) + ((rndLevelSet A L').card : ℝ) =
      ((rndLevelSet A L).card : ℝ) * (2 : ℝ) ^ (L' - L) := by exact_mod_cast hSumNat
  have hPow : (2 : ℝ) ^ L' = (2 : ℝ) ^ L * (2 : ℝ) ^ (L' - L) := by
    rw [← pow_add]; congr 1; omega
  unfold rndDensity
  have h2L : (2 : ℝ) ^ L ≠ 0 := by positivity
  have h2L' : (2 : ℝ) ^ L' ≠ 0 := by positivity
  have h2D : (2 : ℝ) ^ (L' - L) ≠ 0 := by positivity
  rw [hPow]
  have hEq1 : ((rndExtDiffSet A L L').card : ℝ) =
      ((rndLevelSet A L).card : ℝ) * (2 : ℝ) ^ (L' - L) - ((rndLevelSet A L').card : ℝ) := by
    linarith
  rw [hEq1]
  field_simp

/-- Finite-level cardinality bridge inside `M`: for a subset `D ⊆ rndLevel (zfNat L')` in `M`
corresponding to a finset `DS : Finset (Fin L' → Bool)`,
`HasInjectionIn M (ZFSet.prod (ZFSet.prod (zfNat c) (rndLevel (zfNat j))) D) (rndLevel (zfNat L'))`
holds iff `c * 2^j * DS.card ≤ 2^L'`. -/
private theorem rnd_mul_level_inj_iff {L' : ℕ} {D : ZFSet.{u}} {DS : Finset (Fin L' → Bool)}
    (hDM : D ∈ M) (hDSub : D ⊆ rndLevel (zfNat.{u} L'))
    (hDChar : ∀ v : Fin L' → Bool, v ∈ DS ↔ rndOfFinBool.{u} v ∈ D)
    (c j : ℕ) :
    HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) D)
      (rndLevel (zfNat.{u} L')) ↔
    c * 2 ^ j * DS.card ≤ 2 ^ L' := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  have hLjM : rndLevel (zfNat.{u} j) ∈ M := rndLevel_mem (zfNat_mem_omega j)
  have hLL'M : rndLevel (zfNat.{u} L') ∈ M := rndLevel_mem (zfNat_mem_omega L')
  let α := (Fin c × (Fin j → Bool)) × { v : Fin L' → Bool // v ∈ DS }
  let eα := (Fintype.equivFin α).symm
  let eL' := (Fintype.equivFin (Fin L' → Bool)).symm
  have hCardA : Fintype.card α = c * 2 ^ j * DS.card := by simp only [Fintype.card_prod,
      Fintype.card_fin, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Finset.card_univ,
      Fintype.card_coe, α]
  have hCardB : Fintype.card (Fin L' → Bool) = 2 ^ L' := by simp only [Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rw [← hCardA, ← hCardB]
  refine rnd_hasInjectionIn_of_fin_card
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem hcM hLjM) hDM) hLL'M
    (fun idx => let p := eα idx
      ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.1.val) (rndOfFinBool.{u} p.1.2))
        (rndOfFinBool.{u} p.2.val))
    (fun i₁ i₂ hEq => eα.injective (by
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨h11, h12⟩ := ZFSet.pair_inj.mp h1
      exact Prod.ext (Prod.ext (Fin.ext (zfNat_injective h11)) (rndOfFinBool_injective h12))
        (Subtype.ext (rndOfFinBool_injective h2))))
    (fun x => ⟨fun hx => by
      obtain ⟨p1, hp1, d, hdD, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨a, ha, s, hsLj, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega c) ha)
      have hav : av < c := zfNat_mem_iff.mp ha
      obtain ⟨u, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega j)).mp hsLj)
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L')).mp (hDSub hdD))
      refine ⟨eα.symm ((⟨av, hav⟩, u), ⟨v, (hDChar v).mpr hdD⟩), ?_⟩
      simp only [Equiv.apply_symm_apply],
      fun ⟨idx, hEq⟩ => hEq ▸ ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eα idx).1.1.isLt,
          rndOfFinBool_mem_rndLevel (eα idx).1.2⟩,
          (hDChar (eα idx).2.val).mp (eα idx).2.property⟩⟩)
    (fun idx => rndOfFinBool.{u} (eL' idx))
    (fun i₁ i₂ hEq => eL'.injective (rndOfFinBool_injective hEq))
    (fun y => ⟨fun hy => by
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L')).mp hy)
      exact ⟨eL'.symm v, by simp only [Equiv.apply_symm_apply]⟩,
      fun ⟨idx, hEq⟩ => hEq ▸ rndOfFinBool_mem_rndLevel _⟩)

/-- `PureDelta0` predicate for `HasInjectionIn M ((c × L_j) × D) L_{L'}` where `D ⊆ L_{L'}` is
defined by a `PureDelta0` predicate `hD`. Parameters in `σ`:
`0 = L'`, `1 = j`, `2 = c`, `3 = rndBinSeqs`, `4 = CProd (= c × rndBinSeqs)`,
`5 = ZProd (= CProd × rndBinSeqs)`, `6 = FInjSet (= 𝒫^M(ZProd × rndBinSeqs))`, plus any extra
parameters at indices `≥ 7`. -/
private theorem rnd_pureDelta0_inj_bound {D : (ℕ → ZFSet.{u}) → Prop}
    (hD : PureDelta0 D) :
    PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ f ∈ σ 6,
        (∀ pr ∈ f, ∃ z ∈ σ 5, ∃ w ∈ σ 3, pr = ZFSet.pair z w ∧ dom w = σ 0 ∧
          ∃ a ∈ σ 2, ∃ u ∈ σ 3, ∃ q ∈ σ 4, ∃ v ∈ σ 3,
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = σ 1 ∧ dom v = σ 0 ∧
            D (envCons v σ)) ∧
        (∀ a ∈ σ 2, ∀ u ∈ σ 3, dom u = σ 1 → ∀ q ∈ σ 4, q = ZFSet.pair a u →
          ∀ v ∈ σ 3, dom v = σ 0 → D (envCons v σ) →
          ∃ z ∈ σ 5, z = ZFSet.pair q v ∧ ∃ w ∈ σ 3, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ σ 5, ∀ w₁ ∈ σ 3, ∀ w₂ ∈ σ 3,
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ σ 5, ∀ z₂ ∈ σ 5, ∀ w ∈ σ 3,
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) := by
  -- Inside `∃ f ∈ σ 6`: 0=f, 1=L', 2=j, 3=c, 4=B, 5=CProd, 6=ZProd, 7=FInjSet, ...
  -- C1: under ∀ pr∈f, ∃ z∈ZProd, ∃ w∈B, ∃ a∈c, ∃ u∈B, ∃ q∈CProd, ∃ v∈B (7 binders -> shift +8):
  -- 0=v, 1=q, 2=u, 3=a, 4=w, 5=z, 6=pr, 7=f, 8=L', 9=j, ...
  let sh1 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 8
  have hD1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => D (envCons (ρ 0) (fun n => ρ (n + 8)))) :=
    (hD.reindex sh1).of_iff fun _ => iff_of_eq (congrArg D (by funext i; cases i <;> rfl))
  have hC1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ τ 0, ∃ z ∈ τ 6, ∃ w ∈ τ 4, pr = ZFSet.pair z w ∧ dom w = τ 1 ∧
        ∃ a ∈ τ 3, ∃ u ∈ τ 4, ∃ q ∈ τ 5, ∃ v ∈ τ 4,
          q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = τ 2 ∧ dom v = τ 1 ∧
          D (envCons v (fun n => τ (n + 1)))) :=
    PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 6
      ((PureDelta0.isPair 1 0 2).and ((rnd_pureDelta0_domEq 0 4).and
        (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 10
          ((PureDelta0.isPair 3 2 1).and ((PureDelta0.isPair 1 0 5).and
            ((rnd_pureDelta0_domEq 2 9).and ((rnd_pureDelta0_domEq 0 8).and hD1))))))))))))
  -- C2: under ∀ a∈c, ∀ u∈B, ∀ q∈CProd, ∀ v∈B (4 binders -> shift +5):
  -- 0=v, 1=q, 2=u, 3=a, 4=f, 5=L', 6=j, 7=c, 8=B, 9=CProd, 10=ZProd
  let sh2 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 5
  have hD2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => D (envCons (ρ 0) (fun n => ρ (n + 5)))) :=
    (hD.reindex sh2).of_iff fun _ => iff_of_eq (congrArg D (by funext i; cases i <;> rfl))
  have hC2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ a ∈ τ 3, ∀ u ∈ τ 4, dom u = τ 2 → ∀ q ∈ τ 5, q = ZFSet.pair a u →
        ∀ v ∈ τ 4, dom v = τ 1 → D (envCons v (fun n => τ (n + 1))) →
        ∃ z ∈ τ 6, z = ZFSet.pair q v ∧ ∃ w ∈ τ 4, ZFSet.pair z w ∈ τ 0) :=
    PureDelta0.ball 3 (PureDelta0.ball 5 ((rnd_pureDelta0_domEq 0 4).imp
      (PureDelta0.ball 7 ((PureDelta0.isPair 2 1 0).imp
        (PureDelta0.ball 7 ((rnd_pureDelta0_domEq 0 5).imp
          (hD2.imp
            (PureDelta0.bex 10 ((PureDelta0.isPair 2 1 0).and
              (PureDelta0.bex 9 (PureDelta0.pair_mem 1 0 6)))))))))))
  have hC3 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z ∈ τ 6, ∀ w₁ ∈ τ 4, ∀ w₂ ∈ τ 4,
        ZFSet.pair z w₁ ∈ τ 0 → ZFSet.pair z w₂ ∈ τ 0 → w₁ = w₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 5 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  have hC4 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z₁ ∈ τ 6, ∀ z₂ ∈ τ 6, ∀ w ∈ τ 4,
        ZFSet.pair z₁ w ∈ τ 0 → ZFSet.pair z₂ w ∈ τ 0 → z₁ = z₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  exact PureDelta0.bex 6 (hC1.and (hC2.and (hC3.and hC4)))

/-- Equivalence between `HasInjectionIn M ((c × L_j) × D) L_{L'}` and the bounded
`PureDelta0` formula of `rnd_pureDelta0_inj_bound`. -/
private theorem rnd_inj_bound_iff {L' : ℕ} {DSet : ZFSet.{u}} {DPred : ZFSet.{u} → Prop}
    (hDSetSub : DSet ⊆ rndLevel (zfNat.{u} L'))
    (hDChar : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' → (v ∈ DSet ↔ DPred v))
    (c j : ℕ) :
    let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
    let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
    let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
    HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) DSet)
      (rndLevel (zfNat.{u} L')) ↔
    ∃ f ∈ FInjSet,
      (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = zfNat.{u} L' ∧
        ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
          q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧ dom v = zfNat.{u} L' ∧
          DPred v) ∧
      (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
        ∀ q ∈ CProd, q = ZFSet.pair a u →
        ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' → DPred v →
        ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
      (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
        ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
      (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
        ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hcM hB) hB
  have hFProdM : ZFSet.prod ZProd rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem hZProdM hB
  constructor
  · rintro ⟨f, hfM, hfInj⟩
    have hfSub : f ⊆ ZFSet.prod ZProd rndBinSeqs.{u} := fun pr hpr => by
      obtain ⟨z, hz, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp huL).1⟩,
          (ZFSet.mem_sep.mp (hDSetSub hvD)).1⟩, (ZFSet.mem_sep.mp hw).1⟩
    refine ⟨f, (TransitiveModel.mem_powersetIn hFProdM).mpr ⟨hfM, hfSub⟩, ?_, ?_, ?_, ?_⟩
    · intro pr hpr
      obtain ⟨z, hz, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      have huB := (ZFSet.mem_sep.mp huL).1
      have hvL := hDSetSub hvD
      have hvB := (ZFSet.mem_sep.mp hvL).1
      have hvDom := (ZFSet.mem_sep.mp hvL).2
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, hvB⟩,
        w, (ZFSet.mem_sep.mp hw).1, rfl, (ZFSet.mem_sep.mp hw).2,
        a, ha, u, huB, ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, v, hvB,
        rfl, rfl, (ZFSet.mem_sep.mp huL).2, hvDom, (hDChar v hvB hvDom).mp hvD⟩
    · intro a ha u huB huDom q _ rfl v hvB hvDom hvP
      have hvD : v ∈ DSet := (hDChar v hvB hvDom).mpr hvP
      have hzDom : ZFSet.pair (ZFSet.pair a u) v ∈
          ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) DSet :=
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨huB, huDom⟩⟩, hvD⟩
      obtain ⟨w, hzw, _⟩ := hfInj.1.2 _ hzDom
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, hvB⟩, rfl,
        w, (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hfInj.1.1 hzw)).2).1, hzw⟩
    · intro z _ w₁ _ w₂ _ h1 h2
      have hzL := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).1
      obtain ⟨w, _, hwu⟩ := hfInj.1.2 z hzL
      exact (hwu w₁ h1).trans (hwu w₂ h2).symm
    · intro z₁ _ z₂ _ w _ h1 h2
      have h1P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
      have h2P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
      exact hfInj.2 z₁ h1P.1 z₂ h2P.1 w h1P.2 h1 h2
  · rintro ⟨f, hfPow, hC1, hC2, hC3, hC4⟩
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn hFProdM).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
    · obtain ⟨z, _, w, hwB, rfl, hwDom, a, ha, u, huB, q, _, v, hvB, rfl, rfl, huDom, hvDom, hvP⟩ :=
        hC1 pr hpr
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨huB, huDom⟩⟩,
          (hDChar v hvB hvDom).mpr hvP⟩, ZFSet.mem_sep.mpr ⟨hwB, hwDom⟩⟩
    · obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      have huB := (ZFSet.mem_sep.mp huL).1
      have hvL := hDSetSub hvD
      have hvB := (ZFSet.mem_sep.mp hvL).1
      have hvDom := (ZFSet.mem_sep.mp hvL).2
      obtain ⟨z', hz'Z, hz'Eq, w, hwB, hzw⟩ := hC2 a ha u huB (ZFSet.mem_sep.mp huL).2
        (ZFSet.pair a u) (ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩) rfl v hvB hvDom
        ((hDChar v hvB hvDom).mp hvD)
      subst hz'Eq
      refine ⟨w, hzw, fun w' hw' => ?_⟩
      obtain ⟨_, _, w'', hw''B, hp, _⟩ := hC1 _ hw'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hC3 _ hz'Z w' hw''B w hwB hw' hzw
    · obtain ⟨z₁', hz₁'Z, w', hw'B, hp1, _⟩ := hC1 _ h1
      obtain ⟨z₂', hz₂'Z, _, _, hp2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
      exact hC4 z₁ hz₁'Z z₂ hz₂'Z w hw'B h1 h2

/-- Elementary geometric series tail bound: `∑ j ∈ Finset.range m, 1 / (2 : ℝ) ^ j < 2`. -/
private theorem rnd_geom_sum_lt_two (m : ℕ) :
    ∑ j ∈ Finset.range m, (1 : ℝ) / (2 : ℝ) ^ j < 2 := by
  induction m with
  | zero => simp only [Finset.range_zero, one_div, Finset.sum_empty, Nat.ofNat_pos]
  | succ k ih =>
    have hExact : ∑ j ∈ Finset.range k, (1 : ℝ) / (2 : ℝ) ^ j = 2 - 2 / (2 : ℝ) ^ k := by
      clear ih
      induction k with
      | zero => simp only [Finset.range_zero, one_div, Finset.sum_empty, pow_zero, div_one,
          sub_self]
      | succ r ihr =>
        rw [Finset.sum_range_succ, ihr, pow_succ]
        have h2r : (2 : ℝ) ^ r ≠ 0 := by positivity
        field_simp; ring
    rw [Finset.sum_range_succ, hExact]
    have hEq : 2 - 2 / (2 : ℝ) ^ k + 1 / (2 : ℝ) ^ k = 2 - 1 / (2 : ℝ) ^ k := by ring
    have hPos : (0 : ℝ) < 1 / (2 : ℝ) ^ k := by positivity
    linarith

/-- Bounded `M`-internal predicate stating that `j ≤ L` and
`rndDensity (U j) L - rndDensity (U j) L' ≤ 1 / (c * 2^j)` for all `L' ≥ L`. -/
private def rndExhaustionGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (U : ZFSet.{u}) (c : ℕ) (j L : ZFSet.{u}) : Prop :=
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  j ⊆ L ∧ ∀ L' ∈ ZFSet.omega.{u}, L ⊆ L' →
    ∃ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U ∧
      ∃ f ∈ FInjSet,
        (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = L' ∧
          ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
            ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
        (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = j →
          ∀ q ∈ CProd, q = ZFSet.pair a u →
          ∀ v ∈ rndBinSeqs.{u}, dom v = L' →
          ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
          ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)

private theorem rnd_exhaustion_good_iff {U : ZFSet.{u}}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    {c : ℕ} (hcPos : 0 < c) (j L : ℕ) :
    rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} L) ↔
      j ≤ L ∧ ∀ L' : ℕ, L ≤ L' →
        rndDensity (apply U (zfNat.{u} j)) L - rndDensity (apply U (zfNat.{u} j)) L' ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ j) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨_, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  have hUjPow : apply U (zfNat.{u} j) ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
    apply_mem_codomain hUFunc (zfNat_mem_omega j)
  have hUjM : apply U (zfNat.{u} j) ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUjPow).1
  have hPairUj : ZFSet.pair (zfNat.{u} j) (apply U (zfNat.{u} j)) ∈ U :=
    pair_apply_mem (isFunction_of_isFunc hUFunc)
      ((dom_eq_of_isFunc hUFunc).symm ▸ zfNat_mem_omega j)
  have hSubNat : ∀ a b : ℕ, zfNat.{u} a ⊆ zfNat.{u} b ↔ a ≤ b := fun a b => by
    constructor
    · intro h; by_contra hgt
      exact ZFSet.mem_irrefl (zfNat b) (h (zfNat_mem_iff.mpr (by omega)))
    · intro h z hz
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
  have hInnerIff : ∀ L' : ℕ, L ≤ L' →
      ((∃ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair (zfNat.{u} j) Uj ∈ U ∧
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} L' ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧
                dom v = zfNat.{u} L' ∧
                ((∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
              ((∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        rndDensity (apply U (zfNat.{u} j)) L - rndDensity (apply U (zfNat.{u} j)) L' ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ j)) := by
    intro L' hLL'
    let Uj := apply U (zfNat.{u} j)
    let DSet := ZFSet.sep (fun v => (∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ v ∉ Uj)
      (rndLevel (zfNat.{u} L'))
    have hDSetM : DSet ∈ M := by
      have hDRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ s ∈ ρ 1, dom s = ρ 2 ∧ s ⊆ ρ 0) ∧ ¬ (ρ 0 ∈ ρ 1)) :=
        (PureDelta0.bex 1 ((rnd_pureDelta0_domEq 0 3).and (PureDelta0.subset 0 1))).and
          (PureDelta0.mem 0 1).not
      have hLM : zfNat.{u} L ∈ M := TransitiveModel.trans hW (zfNat_mem_omega L)
      have hD1 := hDRaw.toDefinable1 (M := M) [Uj, zfNat.{u} L] (by simp [Uj, hUjM, hLM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (rndLevel_mem (zfNat_mem_omega L'))
    have hDChar1 : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
        (v ∈ DSet ↔ (∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ v ∉ Uj) := fun v hvB hvDom => by
      simp only [DSet, ZFSet.mem_sep, rndLevel, hvB, hvDom, and_self, true_and]
    have hDChar2 : ∀ v : Fin L' → Bool,
        v ∈ rndExtDiffSet Uj L L' ↔ rndOfFinBool.{u} v ∈ DSet := by
      intro v
      have hvL' := rndOfFinBool_mem_rndLevel v
      have hvB := (ZFSet.mem_sep.mp hvL').1
      have hvDom := (ZFSet.mem_sep.mp hvL').2
      rw [hDChar1 _ hvB hvDom]
      unfold rndExtDiffSet
      open Classical in simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      refine and_congr_left fun _ => ⟨fun hR => ⟨restrict (rndOfFinBool.{u} v) (zfNat.{u} L), hR,
        by rw [rndOfFinBool_restrict hLL' v]; exact dom_eq_of_isFunc (rndOfFinBool_isFunc _),
        fun pr hpr => (mem_restrict.mp hpr).1⟩, ?_⟩
      rintro ⟨s, hsUj, hDomS, hsSub⟩
      have hsB : s ∈ rndBinSeqs.{u} := (hUTree j).1 hsUj
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsB
      have hsFunc : ZFSet.IsFunc (zfNat.{u} L) (zfNat.{u} 2) s :=
        (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
      have hvFunc := rndOfFinBool_isFunc v
      have hEq : restrict (rndOfFinBool.{u} v) (zfNat.{u} L) = s := by
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprV, x, hxL, y, rfl⟩
          obtain ⟨y', hxy', _⟩ := hsFunc.2 x hxL
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hvFunc.2 x ((hSubNat L L').mpr hLL' hxL)
            exact (hzu y hprV).trans (hzu y' (hsSub hxy')).symm
          exact hyEq ▸ hxy'
        · intro hprS
          obtain ⟨x, hxL, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hprS)
          exact ⟨hsSub hprS, x, hxL, y, rfl⟩
      exact hEq ▸ hsUj
    have hB1 := (rnd_inj_bound_iff (M := M) ZFSet.sep_subset hDChar1 c j).symm
    have hB2 := rnd_mul_level_inj_iff hDSetM ZFSet.sep_subset hDChar2 c j
    have hUniqUj : ∀ Uj', ZFSet.pair (zfNat.{u} j) Uj' ∈ U ↔ Uj' = Uj := fun Uj' => by
      constructor
      · intro h; exact (apply_eq_of_mem (isFunction_of_isFunc hUFunc) h).symm
      · intro h; exact h ▸ hPairUj
    have hEqEx : (∃ Uj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (zfNat.{u} j) Uj' ∈ U ∧
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} L' ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧
                dom v = zfNat.{u} L' ∧
                ((∃ s ∈ Uj', dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
              ((∃ s ∈ Uj', dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        c * 2 ^ j * (rndExtDiffSet Uj L L').card ≤ 2 ^ L' :=
      Iff.trans ⟨fun ⟨Uj', _, hMem, hRest⟩ => (hUniqUj Uj').mp hMem ▸ hRest,
        fun hRest => ⟨Uj, hUjPow, hPairUj, hRest⟩⟩ (Iff.trans hB1 hB2)
    rw [hEqEx, ← rndExtDiffSet_density (hUTree j) hLL']
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    have hCast : ((c * 2 ^ j * (rndExtDiffSet Uj L L').card : ℕ) : ℝ) ≤ ((2 ^ L' : ℕ) : ℝ) ↔
        c * 2 ^ j * (rndExtDiffSet Uj L L').card ≤ 2 ^ L' := Nat.cast_le
    rw [← hCast]; push_cast; constructor <;> intro h <;> linarith
  unfold rndExhaustionGood
  constructor
  · rintro ⟨hSub, hAll⟩
    refine ⟨(hSubNat j L).mp hSub, fun L' hLL' => (hInnerIff L' hLL').mp
      (hAll (zfNat L') (zfNat_mem_omega L') ((hSubNat L L').mpr hLL'))⟩
  · rintro ⟨hjL, hAll⟩
    refine ⟨(hSubNat j L).mpr hjL, fun L'W hL'W hSub => ?_⟩
    obtain ⟨L', rfl⟩ := mem_omega_iff.mp hL'W
    exact (hInnerIff L' ((hSubNat L L').mp hSub)).mpr (hAll L' ((hSubNat L L').mp hSub))

/-- Helper constructing the definable level sequence `L : ω → ω` in `M` for
`rnd_tree_exhaustion_approx`. -/
private theorem rnd_exhaustion_levels {U : ZFSet.{u}}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (M₀ : ℕ) (hM₀ : 0 < M₀) :
    ∃ LFun ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u},
      ∀ j : ℕ, ∃ Lj : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} Lj ∧ j ≤ Lj ∧
        ∀ L' : ℕ, Lj ≤ L' →
          rndDensity (apply U (zfNat.{u} j)) Lj - rndDensity (apply U (zfNat.{u} j)) L' ≤
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUM, _⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  let c : ℕ := 4 * M₀
  have hcPos : 0 < c := by omega
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  have hCProdM : CProd ∈ M := TransitiveModel.prod_mem hcM hB
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem hCProdM hB
  have hFInjSetM : FInjSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZProdM hB)
  have hD : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      (∃ s ∈ τ 9, dom s = τ 8 ∧ s ⊆ τ 0) ∧ ¬ (τ 0 ∈ τ 9)) :=
    (PureDelta0.bex 9 ((rnd_pureDelta0_domEq 0 9).and (PureDelta0.subset 0 1))).and
      (PureDelta0.mem 0 9).not
  have hInjP := rnd_pureDelta0_inj_bound hD
  let sh : ℕ → ℕ := fun i => match i with
    | 0 => 1 | 1 => 3 | 2 => 5 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | 7 => 2 | _ => 0
  have hGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ⊆ ρ 0 ∧ ∀ L' ∈ ρ 2, ρ 0 ⊆ L' →
        ∃ Uj ∈ ρ 9, ZFSet.pair (ρ 1) Uj ∈ ρ 8 ∧
          ∃ f ∈ ρ 7,
            (∀ pr ∈ f, ∃ z ∈ ρ 6, ∃ w ∈ ρ 4, pr = ZFSet.pair z w ∧ dom w = L' ∧
              ∃ a ∈ ρ 3, ∃ u ∈ ρ 4, ∃ q ∈ ρ 5, ∃ v ∈ ρ 4,
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = ρ 1 ∧ dom v = L' ∧
                ((∃ s ∈ Uj, dom s = ρ 0 ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
            (∀ a ∈ ρ 3, ∀ u ∈ ρ 4, dom u = ρ 1 → ∀ q ∈ ρ 5, q = ZFSet.pair a u →
              ∀ v ∈ ρ 4, dom v = L' → ((∃ s ∈ Uj, dom s = ρ 0 ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
              ∃ z ∈ ρ 6, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 4, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ρ 6, ∀ w₁ ∈ ρ 4, ∀ w₂ ∈ ρ 4,
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ρ 6, ∀ z₂ ∈ ρ 6, ∀ w ∈ ρ 4,
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) :=
    (PureDelta0.subset 1 0).and
      (PureDelta0.ball 2 ((PureDelta0.subset 1 0).imp
        (PureDelta0.bex 10 ((PureDelta0.pair_mem 3 0 10).and (hInjP.reindex sh)))))
  let LFun := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u},
    pr = ZFSet.pair j L ∧ rndExhaustionGood M U c j L ∧
    ∀ L₀ ∈ L, ¬ rndExhaustionGood M U c j L₀) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hLFunM : LFun ∈ M := by
    let shG1 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | 7 => 8 | 8 => 9 | _ => 10
    let shG2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9 | 8 => 10 | _ => 11
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ L ∈ ρ 1, ρ 0 = ZFSet.pair j L ∧
          (j ⊆ L ∧ ∀ L' ∈ ρ 1, L ⊆ L' →
            ∃ Uj ∈ ρ 8, ZFSet.pair j Uj ∈ ρ 7 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = L' ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
                    ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = j → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = L' → ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ∧
          ∀ L₀ ∈ L, ¬ (j ⊆ L₀ ∧ ∀ L' ∈ ρ 1, L₀ ⊆ L' →
            ∃ Uj ∈ ρ 8, ZFSet.pair j Uj ∈ ρ 7 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = L' ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
                    ((∃ s ∈ Uj, dom s = L₀ ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = j → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = L' → ((∃ s ∈ Uj, dom s = L₀ ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((hGoodRaw.reindex shG1).and (PureDelta0.ball 0 (hGoodRaw.reindex shG2).not))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} c, rndBinSeqs, CProd, ZProd, FInjSet, U,
        TransitiveModel.powersetIn M rndBinSeqs.{u}]
      (by simp [hW, hcM, hB, hCProdM, hZProdM, hFInjSetM, hUM, hPowBM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndExhaustionGood, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) (TransitiveModel.prod_mem hW hW)
  have hExGood : ∀ j : ℕ, ∃ L : ℕ,
      rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} L) := fun j => by
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    obtain ⟨L₀, hL₀⟩ := exists_rndDensity_lt
      (show rndMeas (apply U (zfNat.{u} j)) <
          rndMeas (apply U (zfNat.{u} j)) + 1 / ((c : ℝ) * (2 : ℝ) ^ j) by
        have : (0 : ℝ) < 1 / ((c : ℝ) * (2 : ℝ) ^ j) := by positivity
        linarith)
    refine ⟨max j L₀, (rnd_exhaustion_good_iff hUFuns hUTree hcPos j (max j L₀)).mpr
      ⟨le_max_left _ _, fun L' _ => ?_⟩⟩
    have h1 := rndDensity_antitone (hUTree j) (le_max_right j L₀)
    have h2 := rndMeas_le_density (apply U (zfNat.{u} j)) L'
    linarith
  have hLFunFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} LFun := by
    refine ⟨ZFSet.sep_subset, fun jW hjW => ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
    let Lmin : ℕ := open Classical in Nat.find (hExGood j)
    have hMinSpec : rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} Lmin) :=
      open Classical in Nat.find_spec (hExGood j)
    have hMinLe : ∀ L₀ ∈ zfNat.{u} Lmin,
        ¬ rndExhaustionGood M U c (zfNat.{u} j) L₀ := fun L₀ hL₀ => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega Lmin) hL₀)
      open Classical in exact Nat.find_min (hExGood j) (zfNat_mem_iff.mp hL₀)
    refine ⟨zfNat Lmin, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hjW, zfNat_mem_omega Lmin⟩,
      zfNat j, hjW, zfNat Lmin, zfNat_mem_omega Lmin, rfl, hMinSpec, hMinLe⟩, fun L' hL' => ?_⟩
    obtain ⟨_, j', _, L'', hL''W, hp, hG', hNo'⟩ := ZFSet.mem_sep.mp hL'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hL''W
    rcases lt_trichotomy r Lmin with hlt | rfl | hgt
    · exact (hMinLe (zfNat r) (zfNat_mem_iff.mpr hlt) hG').elim
    · rfl
    · exact (hNo' (zfNat Lmin) (zfNat_mem_iff.mpr hgt) hMinSpec).elim
  refine ⟨LFun, (TransitiveModel.mem_funsIn hW hW).mpr ⟨hLFunM, hLFunFunc⟩, fun j => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hLFunFunc)
    ((dom_eq_of_isFunc hLFunFunc).symm ▸ zfNat_mem_omega j)
  obtain ⟨_, j', _, L', hL'W, hp, hGood, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hjeq, hLeq⟩ := ZFSet.pair_inj.mp hp
  subst hjeq
  obtain ⟨Lj, rfl⟩ := mem_omega_iff.mp hL'W
  obtain ⟨hjL, hDiff⟩ := (rnd_exhaustion_good_iff hUFuns hUTree hcPos j Lj).mp hGood
  refine ⟨Lj, hLeq, hjL, fun L' hLL' => ?_⟩
  simpa only [c, Nat.cast_mul, Nat.cast_ofNat] using hDiff L' hLL'

/-- Complement tree `R₀` constructed from `S₀`, `U`, and `LFun`: retains all `s ∈ S₀` whose
prefixes at every `LFun(j) ≤ dom s` avoid `U(j)`. -/
private def rndExhaustionCompl (M : Set ZFSet.{u}) [TransitiveModel M]
    (S₀ U LFun : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ j ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u},
    ZFSet.pair j L ∈ LFun → L ⊆ dom s →
    ∀ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U →
    ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ s) S₀

private theorem rndExhaustionCompl_mem_and_tree {S₀ U LFun : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀) (hUM : U ∈ M) (hLFunM : LFun ∈ M) :
    rndExhaustionCompl M S₀ U LFun ∈ M ∧ rndIsTree (rndExhaustionCompl M S₀ U LFun) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M :=
    TransitiveModel.powersetIn_mem rndBinSeqs_mem
  have hR₀M : rndExhaustionCompl M S₀ U LFun ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ j ∈ ρ 1, ∀ L ∈ ρ 1, ZFSet.pair j L ∈ ρ 2 → (∀ i ∈ L, i ∈ dom (ρ 0)) →
          ∀ Uj ∈ ρ 3, ZFSet.pair j Uj ∈ ρ 4 → ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 4).imp
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 3)).imp
            (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 7).imp
              (PureDelta0.bex 0 ((rnd_pureDelta0_domEq 0 2).and (PureDelta0.subset 0 4))).not)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, LFun, TransitiveModel.powersetIn M rndBinSeqs.{u}, U]
      (by simp [hW, hLFunM, hPowBM, hUM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      rfl) hS₀M
  refine ⟨hR₀M, fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub => ?_⟩
  obtain ⟨hsS₀, hsCond⟩ := ZFSet.mem_sep.mp hs
  refine ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s hsS₀ m hm hSub,
    fun j hj L hL hjL hLSub Uj hUj hjUj hEx => ?_⟩
  have hDomRes : dom (restrict s m) = m := by
    ext x; simp only [mem_dom, mem_restrict]; constructor
    · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
    · intro hx; obtain ⟨y, hxy⟩ := mem_dom.mp (hSub hx); exact ⟨y, hxy, x, hx, y, rfl⟩
  obtain ⟨r, hrUj, hrDom, hrSub⟩ := hEx
  exact hsCond j hj L hL hjL (fun x hx => hSub (hDomRes ▸ hLSub hx)) Uj hUj hjUj
    ⟨r, hrUj, hrDom, fun pr hpr => (mem_restrict.mp (hrSub hpr)).1⟩

/-- Density lower bound on `rndExhaustionCompl M S₀ U LFun` under the contradiction hypothesis
`∀ j, rndMeas (U j) ≤ rndMeas S₀ - ε`. -/
private theorem rnd_exhaustion_compl_density {S₀ U LFun : ZFSet.{u}} {M₀ : ℕ} {ε : ℝ}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (hUMono : ∀ j : ℕ, apply U (zfNat.{u} j) ⊆ apply U (zfNat.{u} (j + 1)))
    (hLFunFuns : LFun ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (LOf : ℕ → ℕ) (hLApp : ∀ j : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} (LOf j))
    (hLGe : ∀ j : ℕ, j ≤ LOf j)
    (hLDiff : ∀ j L' : ℕ, LOf j ≤ L' →
      rndDensity (apply U (zfNat.{u} j)) (LOf j) - rndDensity (apply U (zfNat.{u} j)) L' ≤
        1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j))
    (hM₀Pos : 0 < M₀) (hInvLt : (1 : ℝ) / (M₀ : ℝ) < ε / 2)
    (hNo : ∀ j : ℕ, rndMeas (apply U (zfNat.{u} j)) ≤ rndMeas S₀ - ε) (N : ℕ) :
    ε / 2 ≤ rndDensity (rndExhaustionCompl M S₀ U LFun) N := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M :=
    TransitiveModel.powersetIn_mem rndBinSeqs_mem
  obtain ⟨_, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  obtain ⟨_, hLFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hLFunFuns
  have hUMonoLe : ∀ {a b : ℕ}, a ≤ b → apply U (zfNat.{u} a) ⊆ apply U (zfNat.{u} b) := by
    intro a b hab
    induction b with
    | zero =>
      have ha0 : a = 0 := by omega
      subst ha0; exact fun _ h => h
    | succ k ih =>
      rcases eq_or_lt_of_le hab with rfl | hlt
      · exact fun _ h => h
      · exact fun x hx => hUMono k (ih (by omega) hx)
  let R₀ := rndExhaustionCompl M S₀ U LFun
  let Act : Finset (Fin (N + 1)) := Finset.univ.filter fun j => LOf j.val ≤ N
  by_cases hAct : Act.Nonempty
  · let jMax : Fin (N + 1) := Act.max' hAct
    have hjMaxLe : LOf jMax.val ≤ N := (Finset.mem_filter.mp (Finset.max'_mem Act hAct)).2
    have hComplSub : rndLevelSet S₀ N \ rndLevelSet R₀ N ⊆
        rndLevelSet (apply U (zfNat.{u} jMax.val)) N ∪
        Act.biUnion (fun j => rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N) := by
      intro v hv
      obtain ⟨hvS₀, hvNotR₀⟩ := Finset.mem_sdiff.mp hv
      have hvS₀' := mem_rndLevelSet.mp hvS₀
      have hvNotR₀' : rndOfFinBool.{u} v ∉ R₀ := fun h => hvNotR₀ (mem_rndLevelSet.mpr h)
      have hNotCond : ¬ (∀ j ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u},
          ZFSet.pair j L ∈ LFun → L ⊆ dom (rndOfFinBool.{u} v) →
          ∀ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U →
          ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ rndOfFinBool.{u} v) :=
        fun h => hvNotR₀' (ZFSet.mem_sep.mpr ⟨hvS₀', h⟩)
      push Not at hNotCond
      obtain ⟨jW, hjW, LW, hLW, hjL, hLSub, Uj, _, hjUj, r, hrUj, hrDom, hrSub⟩ := hNotCond
      obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
      have hLEq : LW = zfNat.{u} (LOf jv) :=
        (apply_eq_of_mem (isFunction_of_isFunc hLFunFunc) hjL).symm.trans (hLApp jv)
      subst hLEq
      have hUjEq : Uj = apply U (zfNat.{u} jv) :=
        (apply_eq_of_mem (isFunction_of_isFunc hUFunc) hjUj).symm
      subst hUjEq
      have hLOfLeN : LOf jv ≤ N := by
        rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)] at hLSub
        by_contra hgt
        exact ZFSet.mem_irrefl (zfNat N) (hLSub (zfNat_mem_iff.mpr (by omega)))
      have hjvLt : jv < N + 1 := by have := hLGe jv; omega
      let jf : Fin (N + 1) := ⟨jv, hjvLt⟩
      have hjfAct : jf ∈ Act := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hLOfLeN⟩
      have hjfLeMax : jv ≤ jMax.val := Finset.le_max' Act jf hjfAct
      have hResEq : restrict (rndOfFinBool.{u} v) (zfNat.{u} (LOf jv)) = r := by
        obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp ((hUTree jv).1 hrUj)
        have hrFunc : ZFSet.IsFunc (zfNat.{u} (LOf jv)) (zfNat.{u} 2) r :=
          (dom_eq_of_isFunc hrF ▸ hrDom) ▸ hrF
        have hvFunc := rndOfFinBool_isFunc v
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprV, x, hxL, y, rfl⟩
          obtain ⟨y', hxy', _⟩ := hrFunc.2 x hxL
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hvFunc.2 x (dom_eq_of_isFunc hvFunc ▸ hLSub hxL)
            exact (hzu y hprV).trans (hzu y' (hrSub hxy')).symm
          exact hyEq ▸ hxy'
        · intro hprR
          obtain ⟨x, hxL, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrFunc.1 hprR)
          exact ⟨hrSub hprR, x, hxL, y, rfl⟩
      by_cases hvInU : rndOfFinBool.{u} v ∈ apply U (zfNat.{u} jv)
      · exact Finset.mem_union_left _ (mem_rndLevelSet.mpr (hUMonoLe hjfLeMax hvInU))
      · refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨jf, hjfAct, ?_⟩)
        unfold rndExtDiffSet
        open Classical in
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ v, hResEq.symm ▸ hrUj, hvInU⟩
    have hSubR : rndLevelSet R₀ N ⊆ rndLevelSet S₀ N := fun v hv =>
      mem_rndLevelSet.mpr (ZFSet.mem_sep.mp (mem_rndLevelSet.mp hv)).1
    have hCardBound : (rndLevelSet S₀ N).card ≤ (rndLevelSet R₀ N).card +
        (rndLevelSet (apply U (zfNat.{u} jMax.val)) N).card +
        ∑ j ∈ Act, (rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card := by
      have h1 := Finset.card_sdiff_add_card_eq_card hSubR
      have h2 := Finset.card_le_card hComplSub
      have h3 := Finset.card_union_le (rndLevelSet (apply U (zfNat.{u} jMax.val)) N)
        (Act.biUnion (fun j => rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N))
      have h4 : (Act.biUnion (fun j =>
          rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N)).card ≤
          ∑ j ∈ Act, (rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card :=
        Finset.card_biUnion_le
      omega
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    have hCast : ((rndLevelSet S₀ N).card : ℝ) ≤ ((rndLevelSet R₀ N).card : ℝ) +
        ((rndLevelSet (apply U (zfNat.{u} jMax.val)) N).card : ℝ) +
        ∑ j ∈ Act, ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCardBound
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [add_div, add_div, Finset.sum_div] at hDiv
    have hSumDiff : ∑ j ∈ Act,
          ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) / (2 : ℝ) ^ N ≤
        1 / (2 * (M₀ : ℝ)) := by
      calc ∑ j ∈ Act,
            ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) / (2 : ℝ) ^ N
          = ∑ j ∈ Act, (rndDensity (apply U (zfNat.{u} j.val)) (LOf j.val) -
              rndDensity (apply U (zfNat.{u} j.val)) N) := by
            refine Finset.sum_congr rfl fun j hj =>
              rndExtDiffSet_density (hUTree j.val) (Finset.mem_filter.mp hj).2
        _ ≤ ∑ j ∈ Act, 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j.val) :=
            Finset.sum_le_sum fun j hj => hLDiff j.val N (Finset.mem_filter.mp hj).2
        _ ≤ ∑ j : Fin (N + 1), 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j.val) :=
            Finset.sum_le_univ_sum_of_nonneg fun j => by positivity
        _ = (1 / (4 * (M₀ : ℝ))) * ∑ j ∈ Finset.range (N + 1), (1 : ℝ) / (2 : ℝ) ^ j := by
            rw [Fin.sum_univ_eq_sum_range (fun j => 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j)),
              Finset.mul_sum]
            refine Finset.sum_congr rfl fun j _ => by ring
        _ ≤ (1 / (4 * (M₀ : ℝ))) * 2 := by
            exact mul_le_mul_of_nonneg_left (rnd_geom_sum_lt_two (N + 1)).le (by positivity)
        _ = 1 / (2 * (M₀ : ℝ)) := by ring
    have hUJM : rndDensity (apply U (zfNat.{u} jMax.val)) N ≤
        rndMeas (apply U (zfNat.{u} jMax.val)) + 1 / (4 * (M₀ : ℝ)) := by
      have hM : rndDensity (apply U (zfNat.{u} jMax.val)) (LOf jMax.val) -
          rndMeas (apply U (zfNat.{u} jMax.val)) ≤
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) := by
        have hInf : rndDensity (apply U (zfNat.{u} jMax.val)) (LOf jMax.val) -
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) ≤
              rndMeas (apply U (zfNat.{u} jMax.val)) := by
          refine le_rndMeas_iff.mpr fun L' => ?_
          by_cases hle : LOf jMax.val ≤ L'
          · linarith only [hLDiff jMax.val L' hle]
          · have hAnt := rndDensity_antitone (hUTree jMax.val) (show L' ≤ LOf jMax.val by omega)
            have hPos : (0 : ℝ) < 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) := by positivity
            linarith only [hAnt, hPos]
        linarith only [hInf]
      have hAnt := rndDensity_antitone (hUTree jMax.val) hjMaxLe
      have h2Ge1 : (1 : ℝ) ≤ (2 : ℝ) ^ jMax.val := one_le_pow₀ (by norm_num)
      have hFrac : 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) ≤ 1 / (4 * (M₀ : ℝ)) := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith only [h2Ge1, show (0 : ℝ) < 4 * (M₀ : ℝ) by positivity]
      linarith only [hAnt, hM, hFrac]
    have hS₀Le := rndMeas_le_density S₀ N
    have hNoMax := hNo jMax.val
    have hDensEq : rndDensity S₀ N ≤ rndDensity R₀ N +
        rndDensity (apply U (zfNat.{u} jMax.val)) N + 1 / (2 * (M₀ : ℝ)) := by
      unfold rndDensity
      linarith only [hDiv, hSumDiff]
    have hSumFrac : 1 / (2 * (M₀ : ℝ)) + 1 / (4 * (M₀ : ℝ)) ≤ 1 / (M₀ : ℝ) := by
      have hM₀R : (0 : ℝ) < (M₀ : ℝ) := by exact_mod_cast hM₀Pos
      have hFracEq : 1 / (M₀ : ℝ) - (1 / (2 * (M₀ : ℝ)) + 1 / (4 * (M₀ : ℝ))) =
          1 / (4 * (M₀ : ℝ)) := by
        field_simp; ring
      have hFracPos : (0 : ℝ) < 1 / (4 * (M₀ : ℝ)) := by positivity
      linarith only [hFracEq, hFracPos]
    linarith only [hS₀Le, hNoMax, hDensEq, hUJM, hSumFrac, hInvLt]
  · have hEq : rndLevelSet R₀ N = rndLevelSet S₀ N := by
      ext v; simp only [mem_rndLevelSet]; constructor
      · intro h; exact (ZFSet.mem_sep.mp h).1
      · intro hvS₀
        refine ZFSet.mem_sep.mpr ⟨hvS₀, fun jW hjW LW _ hjL hLSub _ _ _ _ => ?_⟩
        obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
        have hLEq : LW = zfNat.{u} (LOf jv) :=
          (apply_eq_of_mem (isFunction_of_isFunc hLFunFunc) hjL).symm.trans (hLApp jv)
        subst hLEq
        rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)] at hLSub
        have hLOfLeN : LOf jv ≤ N := by
          by_contra hgt
          exact ZFSet.mem_irrefl (zfNat N) (hLSub (zfNat_mem_iff.mpr (by omega)))
        have hjvLt : jv < N + 1 := by have := hLGe jv; omega
        exact hAct ⟨⟨jv, hjvLt⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hLOfLeN⟩⟩
    have hD : rndDensity R₀ N = rndDensity S₀ N := by unfold rndDensity; rw [hEq]
    have hU0 := rndMeas_nonneg (apply U (zfNat.{u} 0))
    have hNo0 := hNo 0
    have hεPos : 0 < ε := by
      have : (0 : ℝ) < 1 / (M₀ : ℝ) := by positivity
      linarith only [this, hInvLt]
    change ε / 2 ≤ rndDensity R₀ N
    linarith only [rndMeas_le_density S₀ N, hD, hU0, hNo0, hεPos]

/-- **Tree exhaustion measure approximation inside `M`**: if `U : ω → 𝒫^M(rndBinSeqs)` is an
increasing sequence of subtrees of a pruned tree `S₀ ∈ M` meeting every positive-measure pruned
subtree `R ⊆ S₀` in `M`, then `sup_j rndMeas (U j) = rndMeas S₀`. -/
private theorem rnd_tree_exhaustion_approx {S₀ U : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hS₀Pr : rndIsPrunedTree S₀)
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (hUMono : ∀ j : ℕ, apply U (zfNat.{u} j) ⊆ apply U (zfNat.{u} (j + 1)))
    (hDense : ∀ R ∈ M, rndIsPrunedTree R → R ⊆ S₀ → 0 < rndMeas R →
      ∃ j : ℕ, 0 < rndMeas (R ∩ apply U (zfNat.{u} j)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply U (zfNat.{u} j)) := by
  by_contra hNo; push Not at hNo
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUM, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  obtain ⟨M₀, hM₀Gt⟩ := exists_nat_gt (2 / ε)
  have hM₀Pos : 0 < M₀ := by
    by_contra h0
    have hM0 : M₀ = 0 := by omega
    rw [hM0] at hM₀Gt
    have : (0 : ℝ) < 2 / ε := by positivity
    linarith
  have hInvLt : (1 : ℝ) / (M₀ : ℝ) < ε / 2 := by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have h1 := (div_lt_iff₀ hε).mp hM₀Gt
    linarith
  obtain ⟨LFun, hLFunFuns, hLSpec⟩ := rnd_exhaustion_levels hUFuns hUTree M₀ hM₀Pos
  obtain ⟨hLFunM, hLFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hLFunFuns
  let LOf (j : ℕ) : ℕ := Classical.choose (hLSpec j)
  have hLApp : ∀ j : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} (LOf j) :=
    fun j => (Classical.choose_spec (hLSpec j)).1
  have hLGe : ∀ j : ℕ, j ≤ LOf j := fun j => (Classical.choose_spec (hLSpec j)).2.1
  have hLDiff : ∀ j L' : ℕ, LOf j ≤ L' →
      rndDensity (apply U (zfNat.{u} j)) (LOf j) - rndDensity (apply U (zfNat.{u} j)) L' ≤
        1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j) :=
    fun j => (Classical.choose_spec (hLSpec j)).2.2
  let R₀ := rndExhaustionCompl M S₀ U LFun
  obtain ⟨hR₀M, hR₀Tree⟩ := rndExhaustionCompl_mem_and_tree hS₀M hS₀Pr.1 hUM hLFunM
  have hR₀Dens : ∀ N : ℕ, ε / 2 ≤ rndDensity R₀ N :=
    rnd_exhaustion_compl_density hUFuns hUTree hUMono hLFunFuns LOf hLApp hLGe hLDiff
      hM₀Pos hInvLt hNo
  -- Prune `R₀`: get a positive-measure pruned subtree `R ⊆ S₀` in `M`, contradicting `hDense`.
  let R := rndPrune R₀
  have hRM : R ∈ M := rndPrune_mem hR₀M
  have hR₀Pos : 0 < rndMeas R₀ := lt_of_lt_of_le (by linarith) (le_rndMeas_iff.mpr hR₀Dens)
  have hRPr : rndIsPrunedTree R := rndPrune_isPrunedTree_of_pos hR₀Tree hR₀Pos
  have hRSub : R ⊆ S₀ := fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).1
  have hRPos : 0 < rndMeas R := by rw [rndMeas_rndPrune hR₀Tree]; exact hR₀Pos
  obtain ⟨j, hjPos⟩ := hDense R hRM hRPr hRSub hRPos
  have hEmpty : rndLevelSet (R ∩ apply U (zfNat.{u} j)) (LOf j) = ∅ := by
    rw [Finset.eq_empty_iff_forall_notMem]
    intro v hv
    obtain ⟨hvR, hvUj⟩ := ZFSet.mem_inter.mp (mem_rndLevelSet.mp hv)
    have hvR₀ : rndOfFinBool.{u} v ∈ R₀ := ZFSet.sep_subset hvR
    have hCond := (ZFSet.mem_sep.mp hvR₀).2
    have hjL : ZFSet.pair (zfNat.{u} j) (zfNat.{u} (LOf j)) ∈ LFun :=
      hLApp j ▸ pair_apply_mem (isFunction_of_isFunc hLFunFunc)
        ((dom_eq_of_isFunc hLFunFunc).symm ▸ zfNat_mem_omega j)
    have hUjPow : apply U (zfNat.{u} j) ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      apply_mem_codomain hUFunc (zfNat_mem_omega j)
    have hjUj : ZFSet.pair (zfNat.{u} j) (apply U (zfNat.{u} j)) ∈ U :=
      pair_apply_mem (isFunction_of_isFunc hUFunc)
        ((dom_eq_of_isFunc hUFunc).symm ▸ zfNat_mem_omega j)
    have hDomV : dom (rndOfFinBool.{u} v) = zfNat.{u} (LOf j) :=
      dom_eq_of_isFunc (rndOfFinBool_isFunc v)
    exact hCond (zfNat j) (zfNat_mem_omega j) (zfNat (LOf j)) (zfNat_mem_omega (LOf j))
      hjL (hDomV ▸ fun _ h => h) (apply U (zfNat.{u} j)) hUjPow hjUj
      ⟨rndOfFinBool.{u} v, hvUj, hDomV, fun _ h => h⟩
  have hZero : rndDensity (R ∩ apply U (zfNat.{u} j)) (LOf j) = 0 := by
    unfold rndDensity; rw [hEmpty]; simp only [Finset.card_empty, Nat.cast_zero, zero_div]
  linarith [rndMeas_le_density (R ∩ apply U (zfNat.{u} j)) (LOf j)]

/-- **Finite-union compatibility**: if `u ≤ (e, Q)` in `randomPoset M κ` and `Q` is covered by a
finite union of pullbacks `rndPullbackTree (e_i) e (T_i)` (`i : Fin k`) of conditions
`p_i = (e_i, T_i) ∈ P` with `ran e_i ⊆ ran e`, then `u` is compatible with some `p_i`. -/
private theorem rnd_finite_union_compat {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e Q u : ZFSet.{u}} {k : ℕ} {ei Ti : Fin k → ZFSet.{u}}
    (heQ : ZFSet.pair e Q ∈ (randomPoset M κ hκM hωκ).P)
    (huLe : (randomPoset M κ hκM hωκ).Le u (ZFSet.pair e Q))
    (hpiP : ∀ i : Fin k, ZFSet.pair (ei i) (Ti i) ∈ (randomPoset M κ hκM hωκ).P)
    (hpiRan : ∀ i : Fin k, ran (ei i) ⊆ ran e)
    (hQCov : ∀ s ∈ Q, ∃ i : Fin k, s ∈ rndPullbackTree (ei i) e (Ti i)) :
    ∃ i : Fin k, (randomPoset M κ hκM hωκ).Compat u (ZFSet.pair (ei i) (Ti i)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have huP : u ∈ (randomPoset M κ hκM hωκ).P := (ZFSet.pair_mem_prod.mp
    ((randomPoset M κ hκM hωκ).le_subset huLe)).1
  obtain ⟨eu, heuF, Tu, _, rfl, heuInj, _, hTuPr, hTuPos⟩ := (mem_randomPoset_P hκM hωκ).mp huP
  obtain ⟨_, _, _, _, hEqE, heInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp heQ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqE
  obtain ⟨_, _, hRanEU, hTuSub⟩ := (randomPoset_le_iff hκM hωκ).mp huLe
  have hpiProps : ∀ i : Fin k, IsInjection ZFSet.omega.{u} κ (ei i) ∧ rndIsPrunedTree (Ti i) := by
    intro i
    obtain ⟨_, _, _, _, hEq, hInj, _, hPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hpiP i)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨hInj, hPr⟩
  by_contra hNo; push Not at hNo
  let R : Fin k → ZFSet.{u} := fun i => rndPullbackTree (ei i) eu (Ti i)
  have hRZero : ∀ i : Fin k, rndMeas (Tu ∩ R i) = 0 := fun i => by
    have hNotPos : ¬ 0 < rndMeas (rndPullbackTree eu eu Tu ∩ R i) := fun hPos =>
      hNo i ((randomPoset_compat_iff hκM hωκ huP (hpiP i) heuF heuInj
        (fun _ h => h) (fun x hx => hRanEU (hpiRan i hx))).mpr hPos)
    rw [rndPullbackTree_self heuInj hTuPr] at hNotPos
    exact le_antisymm (not_lt.mp hNotPos) (rndMeas_nonneg _)
  let ε : ℝ := rndMeas Tu / ((k : ℝ) + 1)
  have hεPos : 0 < ε := by positivity
  have hSmall : ∀ i : Fin k, ∃ M : ℕ, rndDensity (Tu ∩ R i) M < ε := fun i =>
    exists_rndDensity_lt (by rw [hRZero i]; exact hεPos)
  let M : ℕ := Finset.univ.sup fun i => Classical.choose (hSmall i)
  have hInterTree : ∀ i : Fin k, rndIsTree (Tu ∩ R i) := fun i =>
    let hRPr := rndPullbackTree_isPrunedTree (hpiProps i).1 heuInj (hpiProps i).2
    ⟨fun s hs => hTuPr.1.1 (ZFSet.mem_inter.mp hs).1,
     fun s hs m hm hSub => ZFSet.mem_inter.mpr
       ⟨hTuPr.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
        hRPr.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
  have hSumLt : ∑ i : Fin k, rndDensity (Tu ∩ R i) M < rndDensity Tu M := by
    have h1 : ∑ i : Fin k, rndDensity (Tu ∩ R i) M ≤ (k : ℝ) * ε := by
      calc ∑ i : Fin k, rndDensity (Tu ∩ R i) M
          ≤ ∑ _i : Fin k, ε := Finset.sum_le_sum fun i _ =>
            le_of_lt (lt_of_le_of_lt
              (rndDensity_antitone (hInterTree i) (Finset.le_sup (Finset.mem_univ i)))
              (Classical.choose_spec (hSmall i)))
        _ = (k : ℝ) * ε := by rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]
    have h2 : (k : ℝ) * ε < rndMeas Tu := by
      have : rndMeas Tu - (k : ℝ) * ε = rndMeas Tu / ((k : ℝ) + 1) := by
        unfold ε; field_simp; ring
      linarith
    linarith [rndMeas_le_density Tu M]
  -- Pick `w ∈ rndLevelSet Tu M` outside `⋃_i rndLevelSet (R i) M`.
  have hExW : ∃ w ∈ rndLevelSet Tu M, ∀ i : Fin k, w ∉ rndLevelSet (R i) M := by
    by_contra hAll; push Not at hAll
    have hSub : rndLevelSet Tu M ⊆
        Finset.univ.biUnion fun i : Fin k => rndLevelSet (Tu ∩ R i) M := by
      intro w hw
      obtain ⟨i, hi⟩ := hAll w hw
      exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i,
        mem_rndLevelSet.mpr (ZFSet.mem_inter.mpr ⟨mem_rndLevelSet.mp hw, mem_rndLevelSet.mp hi⟩)⟩
    have hCard : (rndLevelSet Tu M).card ≤ ∑ i : Fin k, (rndLevelSet (Tu ∩ R i) M).card :=
      le_trans (Finset.card_le_card hSub) Finset.card_biUnion_le
    have hCast : ((rndLevelSet Tu M).card : ℝ) ≤
        ∑ i : Fin k, ((rndLevelSet (Tu ∩ R i) M).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCard
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast (show (0 : ℝ) ≤ (2 : ℝ) ^ M by positivity)
    rw [Finset.sum_div] at hDiv
    change rndDensity Tu M ≤ ∑ i : Fin k, rndDensity (Tu ∩ R i) M at hDiv
    linarith
  obtain ⟨w, hwTu, hwNotR⟩ := hExW
  have htTu : rndOfFinBool.{u} w ∈ Tu := mem_rndLevelSet.mp hwTu
  have hFail : ∀ i : Fin k, ∃ Li : ℕ, ∀ s ∈ Ti i, dom s = zfNat.{u} Li →
      ¬ (∀ j ∈ dom (rndOfFinBool.{u} w), ∀ a ∈ zfNat.{u} Li, ∀ x ∈ ran (ei i),
          ZFSet.pair j x ∈ eu → ZFSet.pair a x ∈ ei i →
          ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ rndOfFinBool.{u} w → ZFSet.pair a b ∈ s) := by
    intro i
    by_contra hAll; push Not at hAll
    refine hwNotR i (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr ⟨hTuPr.1.1 htTu, fun lW hlW => ?_⟩))
    obtain ⟨lv, rfl⟩ := mem_omega_iff.mp hlW
    exact hAll lv
  let LOf : Fin k → ℕ := fun i => Classical.choose (hFail i)
  -- Pick `L : ℕ` so `e[L]` covers `ei i [LOf i]` for every `i : Fin k`.
  have hCovL : ∃ L : ℕ, ∀ i : Fin k, ∀ a : Fin (LOf i),
      ∃ idx : Fin L, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} idx.val) := by
    have hEach : ∀ i : Fin k, ∃ L : ℕ, ∀ a : Fin (LOf i),
        ∃ idx : Fin L, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} idx.val) := by
      intro i
      let idxOf (a : Fin (LOf i)) : ℕ := open Classical in
        if h : ∃ l : ℕ, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} l)
        then Classical.choose h + 1 else 0
      refine ⟨Finset.univ.sup idxOf, fun a => ?_⟩
      have hMem : apply (ei i) (zfNat.{u} a.val) ∈ ran e := hpiRan i (mem_ran.mpr
        ⟨zfNat a.val, pair_apply_mem (isFunction_of_isFunc (hpiProps i).1.1)
          ((dom_eq_of_isFunc (hpiProps i).1.1).symm ▸ zfNat_mem_omega a.val)⟩)
      obtain ⟨lW, hlW⟩ := mem_ran.mp hMem
      obtain ⟨lv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hlW)).1
      have hEq := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hlW).symm
      have hex : ∃ l : ℕ, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} l) := ⟨lv, hEq⟩
      have hch : Classical.choose hex = lv := zfNat_injective
        (heInj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).symm.trans hEq))
      have hle : idxOf a ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ a)
      have hidx : idxOf a = lv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
      exact ⟨⟨lv, by omega⟩, hEq⟩
    let Lbig := Finset.univ.sup fun i : Fin k => Classical.choose (hEach i)
    refine ⟨Lbig, fun i a => ?_⟩
    obtain ⟨idx, hEq⟩ := Classical.choose_spec (hEach i) a
    have hle : Classical.choose (hEach i) ≤ Lbig :=
      Finset.le_sup (f := fun i : Fin k => Classical.choose (hEach i)) (Finset.mem_univ i)
    exact ⟨⟨idx.val, lt_of_lt_of_le idx.isLt hle⟩, hEq⟩
  obtain ⟨L, hLCov⟩ := hCovL
  -- Pull back `t = rndOfFinBool w ∈ Tu ⊆ rndPullbackTree e eu Q` to level `L` of `Q`.
  obtain ⟨r, hrQ, hDomR, hAgTR⟩ := (ZFSet.mem_sep.mp (hTuSub htTu)).2 (zfNat L) (zfNat_mem_omega L)
  obtain ⟨i, hrSi⟩ := hQCov r hrQ
  obtain ⟨s, hsTi, hDomS, hAgRS⟩ :=
    (ZFSet.mem_sep.mp hrSi).2 (zfNat (LOf i)) (zfNat_mem_omega (LOf i))
  refine Classical.choose_spec (hFail i) s hsTi hDomS fun j hj a ha x hx hjx hax b hb hjb => ?_
  obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (LOf i)) ha)
  have hav : av < LOf i := zfNat_mem_iff.mp ha
  obtain ⟨idx, hIdxEq⟩ := hLCov i ⟨av, hav⟩
  have hxEq : x = apply e (zfNat.{u} idx.val) :=
    (apply_eq_of_mem (isFunction_of_isFunc (hpiProps i).1.1) hax).symm.trans hIdxEq
  have hIdxMem : ZFSet.pair (zfNat.{u} idx.val) x ∈ e := by
    rw [hxEq]
    exact pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega idx.val)
  have hrb : ZFSet.pair (zfNat.{u} idx.val) b ∈ r :=
    hAgTR j hj (zfNat idx.val) (zfNat_mem_iff.mpr idx.isLt) x (mem_ran.mpr ⟨_, hIdxMem⟩)
      hjx hIdxMem b hb hjb
  exact hAgRS (zfNat idx.val) (hDomR ▸ zfNat_mem_iff.mpr idx.isLt) (zfNat av) ha x hx
    hIdxMem hax b hb hrb

/-- Build the pullback map `pullMap : P_all → 𝒫^M(rndBinSeqs)` sending `t = (et, Tt) ∈ P_all`
to `rndPullbackTree et e Tt` inside `M`. -/
private theorem rnd_build_pullMap {κ P_all e : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hPAllM : P_all ∈ M)
    (hPAllSub : P_all ⊆ (randomPoset M κ hκM hωκ).P) (heM : e ∈ M) :
    ∃ pullMap ∈ TransitiveModel.funsIn M P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}),
      ∀ et Tt, ZFSet.pair et Tt ∈ P_all →
        apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  let pullMap := ZFSet.sep (fun pr => ∃ t ∈ P_all,
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
    pr = ZFSet.pair t S ∧ ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧
    (∀ s ∈ S, ∀ n ∈ ZFSet.omega.{u}, ∃ r ∈ Tt, dom r = n ∧
      ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ et →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) ∧
    (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, ∃ r ∈ Tt, dom r = n ∧
      ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ et →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) → s ∈ S))
    (ZFSet.prod P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hPullMapM : pullMap ∈ M := by
    have hPB : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∀ n ∈ σ 3, ∃ r ∈ σ 1, dom r = n ∧
          ∀ j ∈ dom (σ 0), ∀ i ∈ n, ∀ x ∈ ran (σ 2),
            ZFSet.pair j x ∈ σ 4 → ZFSet.pair i x ∈ σ 2 →
            ∀ b ∈ σ 5, ZFSet.pair j b ∈ σ 0 → ZFSet.pair i b ∈ r) :=
      PureDelta0.ball 3 (PureDelta0.bex 2
        ((rnd_pureDelta0_domEq 0 1).and
          (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 6
            ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 10
                ((PureDelta0.pair_mem 3 0 6).imp (PureDelta0.pair_mem 2 0 4))))))))))
    let shPB : ℕ → ℕ := fun i =>
      match i with | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 10 | 4 => 11 | _ => 12
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair t S ∧
          ∃ et ∈ ρ 3, ∃ Tt ∈ ρ 4, t = ZFSet.pair et Tt ∧
          (∀ s ∈ S, ∀ n ∈ ρ 5, ∃ r ∈ Tt, dom r = n ∧
            ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ ρ 6 → ZFSet.pair i x ∈ et →
              ∀ b ∈ ρ 7, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) ∧
          (∀ s ∈ ρ 8, (∀ n ∈ ρ 5, ∃ r ∈ Tt, dom r = n ∧
            ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ ρ 6 → ZFSet.pair i x ∈ et →
              ∀ b ∈ ρ 7, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) → s ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 (hPB.reindex shPB)).and
            (PureDelta0.ball 12 ((hPB.reindex shPB).imp (PureDelta0.mem 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [P_all, TransitiveModel.powersetIn M rndBinSeqs.{u}, ESet, TSet, ZFSet.omega.{u},
        e, zfNat.{u} 2, rndBinSeqs.{u}]
      (by simp [hPAllM, hPowBM, hESetM, hTSetM, hW, heM, h2M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hPAllM hPowBM)
  have hPullMapFunc : ZFSet.IsFunc P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}) pullMap := by
    refine ⟨ZFSet.sep_subset, fun t htA => ?_⟩
    obtain ⟨et, hetF, Tt, hTtP, rfl, _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hPAllSub htA)
    have hetM : et ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp hetF).1
    have hTtM : Tt ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hTtP).1
    let St := rndPullbackTree et e Tt
    have hStPow : St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨rndPullbackTree_mem hetM heM hTtM, ZFSet.sep_subset⟩
    refine ⟨St, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htA, hStPow⟩,
      _, htA, St, hStPow, rfl, et, hetF, Tt, hTtP, rfl,
      fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB hSpec => ZFSet.mem_sep.mpr ⟨hsB, hSpec⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, S'', hS''P, hp, et', _, Tt', _, htEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htEq
    have hS''Sub := ((TransitiveModel.mem_powersetIn hB).mp hS''P).2
    exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hS''Sub hs, h1 s hs⟩,
      fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
  refine ⟨pullMap, (TransitiveModel.mem_funsIn hPAllM hPowBM).mpr ⟨hPullMapM, hPullMapFunc⟩,
    fun et Tt htA => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hPullMapFunc)
    ((dom_eq_of_isFunc hPullMapFunc).symm ▸ htA)
  obtain ⟨_, t', _, S, hSP, hp, et', _, Tt', _, htEq, h1, h2⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans htEq)
  have hSSub := ((TransitiveModel.mem_powersetIn hB).mp hSP).2
  rw [hEq2]
  exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hSSub hs, h1 s hs⟩,
    fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩

/-- Merge the supports of a condition `p₀ = (e₀, T₀)` and all conditions appearing in the range
of an antichain map `F : (ω × ω) → antichainsIn M (randomPoset M κ)` into a single countable
enumeration `e : ω ↪ κ` in `M`, together with an injection `g : P_all ↪ ω` and the pullback map
`pullMap : P_all → 𝒫^M(rndBinSeqs)`. -/
private theorem rnd_merge_F_supports {κ F e₀ T₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let poset := randomPoset M κ hκM hωκ
    let P_all := ZFSet.sUnion (ran F)
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧
      P_all ∈ M ∧ P_all ⊆ poset.P ∧
      (∃ g ∈ M, IsInjection P_all ZFSet.omega.{u} g) ∧
      (∀ t ∈ P_all, ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e) ∧
      ∃ pullMap ∈ TransitiveModel.funsIn M P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}),
        ∀ et Tt, ZFSet.pair et Tt ∈ P_all →
          apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let poset := randomPoset M κ hκM hωκ
  obtain ⟨_, he₀F, _, _, h0Eq, he₀Inj, hCov₀, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW)
    (antichainsIn_mem poset)).mp hFFuns
  let P_all := ZFSet.sUnion (ran F)
  have hRanFM : ran F ∈ M := ran_mem hFM
  have hPAllM : P_all ∈ M := TransitiveModel.sUnion_mem hRanFM
  have hPAllSub : P_all ⊆ poset.P := fun t ht => by
    obtain ⟨A, hAF, htA⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    exact ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2).2.1 htA
  have hRanFCnt : IsCountableIn M (ran F) := by
    have hWWCnt : IsCountableIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
      hasInjectionIn_omega_prod_omega
    refine isCountableIn_of_hasSurjectionIn hRanFM (TransitiveModel.prod_mem hW hW)
      ⟨F, hFM, ⟨fun pr hpr => by
        obtain ⟨x, hx, A, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩,
       hFFunc.2⟩, fun A hAF => ?_⟩ hWWCnt
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).1, hxA⟩
  have hPAllCnt : IsCountableIn M P_all := by
    refine isCountableIn_sUnion_of_isCountableIn hRanFM hRanFCnt fun A hAF => ?_
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2
    exact randomPoset_hasCCC hκM hωκ A hAM hAnti
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  let U := ZFSet.sep (fun x => (∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e₀) ∨
    ∃ t ∈ P_all, ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ et) κ
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ ρ 2) ∨
        ∃ t ∈ ρ 3, ∃ et ∈ ρ 4, ∃ Tt ∈ ρ 5, t = ZFSet.pair et Tt ∧
          ∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ et) :=
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).or
        (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 4 (PureDelta0.pair_mem 0 4 2))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, e₀, P_all, ESet, TSet]
      (by simp [hW, he₀M, hPAllM, hESetM, hTSetM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hUCnt : IsCountableIn M U := by
    let P_ext := insert (ZFSet.pair e₀ T₀) P_all
    have hp₀M : ZFSet.pair e₀ T₀ ∈ M := TransitiveModel.trans poset.P_mem hp₀
    have hPExtM : P_ext ∈ M := TransitiveModel.insert_mem hp₀M hPAllM
    have hPExtCnt : IsCountableIn M P_ext := isCountableIn_insert hp₀M hPAllM hPAllCnt
    let DomProd := ZFSet.prod P_ext ZFSet.omega.{u}
    have hDomProdM : DomProd ∈ M := TransitiveModel.prod_mem hPExtM hW
    have hDomProdCnt : IsCountableIn M DomProd :=
      hasInjectionIn_trans hDomProdM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hPExtM hW hW hW hPExtCnt (hasInjectionIn_refl hW))
        hasInjectionIn_omega_prod_omega
    let sur := ZFSet.sep (fun pr => ∃ t ∈ P_ext, ∃ i ∈ ZFSet.omega.{u}, ∃ x ∈ U,
      pr = ZFSet.pair (ZFSet.pair t i) x ∧
      ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧ ZFSet.pair i x ∈ et)
      (ZFSet.prod DomProd U)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ t ∈ ρ 1, ∃ i ∈ ρ 2, ∃ x ∈ ρ 3, ∃ q ∈ ρ 6,
            q = ZFSet.pair t i ∧ ρ 0 = ZFSet.pair q x ∧
            ∃ et ∈ ρ 4, ∃ Tt ∈ ρ 5, t = ZFSet.pair et Tt ∧ ZFSet.pair i x ∈ et) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 9
          ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
            (PureDelta0.bex 8 (PureDelta0.bex 10
              ((PureDelta0.isPair 1 0 5).and (PureDelta0.pair_mem 4 3 1)))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [P_ext, ZFSet.omega.{u}, U, ESet, TSet, DomProd]
        (by simp [hPExtM, hW, hUM, hESetM, hTSetM, hDomProdM])
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
        (TransitiveModel.prod_mem hDomProdM hUM)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨t, ht, i, hi, x, hx, q, _, rfl, hpr, hRest⟩
        exact ⟨t, ht, i, hi, x, hx, hpr, hRest⟩
      · rintro ⟨t, ht, i, hi, x, hx, hpr, hRest⟩
        exact ⟨t, ht, i, hi, x, hx, ZFSet.pair t i, ZFSet.pair_mem_prod.mpr ⟨ht, hi⟩,
          rfl, hpr, hRest⟩
    refine isCountableIn_of_hasSurjectionIn hUM hDomProdM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun q hq => ?_⟩, fun x hxU => ?_⟩ hDomProdCnt
    · obtain ⟨t, htE, i, hiW, rfl⟩ := ZFSet.mem_prod.mp hq
      have htP : t ∈ poset.P := by
        rcases ZFSet.mem_insert_iff.mp htE with rfl | htA
        · exact hp₀
        · exact hPAllSub htA
      obtain ⟨et, hetF, Tt, hTtP, rfl, hetInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp htP
      obtain ⟨x, hix, hxu⟩ := hetInj.1.2 i hiW
      have hxκ := (ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).2
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxκ, by
        rcases ZFSet.mem_insert_iff.mp htE with hEq | htA
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          exact Or.inl ⟨i, hiW, hix⟩
        · exact Or.inr ⟨_, htA, et, hetF, Tt, hTtP, rfl, i, hiW, hix⟩⟩
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hxU⟩,
        _, htE, i, hiW, x, hxU, rfl, et, hetF, Tt, hTtP, rfl, hix⟩, fun x' hx' => ?_⟩
      obtain ⟨_, t', _, i', _, x'', _, hp, et', _, Tt', _, htEq, hi'x'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨hqEq, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htEq
      exact hxu x' hi'x'
    · obtain ⟨_, (⟨i, hiW, hix⟩ | ⟨t, htA, et, hetF, Tt, hTtP, rfl, i, hiW, hix⟩)⟩ :=
        ZFSet.mem_sep.mp hxU
      · obtain ⟨_, he₀F', _, hT₀P, h0Eq', _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq'
        exact ⟨ZFSet.pair (ZFSet.pair e₀ T₀) i,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hiW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hiW⟩, hxU⟩,
            _, ZFSet.mem_insert _ _, i, hiW, x, hxU, rfl, e₀, he₀F', T₀, hT₀P, rfl, hix⟩⟩
      · exact ⟨ZFSet.pair (ZFSet.pair et Tt) i,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ htA, hiW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ htA, hiW⟩, hxU⟩,
            _, ZFSet.mem_insert_of_mem _ htA, i, hiW, x, hxU, rfl, et, hetF, Tt, hTtP, rfl, hix⟩⟩
  have hRan0SubU : ran e₀ ⊆ U := fun x hx => by
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2,
      Or.inl ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1, hix⟩⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => hRan0SubU (hCov₀ hx)) ZFSet.sep_subset hUCnt
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  have hEachRan : ∀ t ∈ P_all, ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e := by
    intro t htA
    obtain ⟨et, hetF, Tt, hTtP, rfl, hetInj, _, _, _⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hPAllSub htA)
    refine ⟨et, Tt, rfl, fun x hx => ?_⟩
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    rw [hRanE]
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).2,
      Or.inr ⟨_, htA, et, hetF, Tt, hTtP, rfl, i, (ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).1, hix⟩⟩
  obtain ⟨pullMap, hPullMapFuns, hPullMapEq⟩ := rnd_build_pullMap hκM hωκ hPAllM hPAllSub heM
  exact ⟨e, heFuns, heInj, hRanE ▸ hRan0SubU, hPAllM, hPAllSub, hPAllCnt, hEachRan,
    pullMap, hPullMapFuns, hPullMapEq⟩

/-- Bounded `M`-internal predicate stating that `∃ N₀ ∈ ω, ∀ N ≥ N₀, rndDensity S₀ N -
rndDensity (UMap(n, j)) N ≤ 1 / (c * 2^n)`. -/
private def rndBoundGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (S₀ UMap : ZFSet.{u}) (c : ℕ) (n j : ZFSet.{u}) : Prop :=
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  ∃ N₀ ∈ ZFSet.omega.{u}, ∀ N ∈ ZFSet.omega.{u}, N₀ ⊆ N →
    ∃ Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair (ZFSet.pair n j) Unj ∈ UMap ∧
      ∃ f ∈ FInjSet,
        (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = N ∧
          ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
            (v ∈ S₀ ∧ ¬ (v ∈ Unj))) ∧
        (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = n →
          ∀ q ∈ CProd, q = ZFSet.pair a u →
          ∀ v ∈ rndBinSeqs.{u}, dom v = N → (v ∈ S₀ ∧ ¬ (v ∈ Unj)) →
          ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)

private theorem rnd_bound_good_iff {S₀ UMap : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hSubS₀ : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    {c : ℕ} (hcPos : 0 < c) (n j : ℕ) :
    rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} j) ↔
      ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
        rndDensity S₀ N - rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) N ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨_, hUMapFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW) hPowBM).mp
    hUMapFuns
  let Unj := apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))
  have hPairIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) ∈
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩
  have hUnjPow : Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
    apply_mem_codomain hUMapFunc hPairIn
  have hUnjM : Unj ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUnjPow).1
  have hPairUnj : ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj ∈ UMap :=
    pair_apply_mem (isFunction_of_isFunc hUMapFunc) ((dom_eq_of_isFunc hUMapFunc).symm ▸ hPairIn)
  have hSubNat : ∀ a b : ℕ, zfNat.{u} a ⊆ zfNat.{u} b ↔ a ≤ b := fun a b => by
    constructor
    · intro h; by_contra hgt
      exact ZFSet.mem_irrefl (zfNat b) (h (zfNat_mem_iff.mpr (by omega)))
    · intro h z hz
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
  have hInner : ∀ N : ℕ,
      (∃ Unj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ∧
          let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
          let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
          let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} N ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} n ∧
                dom v = zfNat.{u} N ∧ (v ∈ S₀ ∧ ¬ (v ∈ Unj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} n →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N → (v ∈ S₀ ∧ ¬ (v ∈ Unj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
      rndDensity S₀ N - rndDensity Unj N ≤ 1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
    intro N
    let DSet := ZFSet.sep (fun v => v ∈ S₀ ∧ v ∉ Unj) (rndLevel (zfNat.{u} N))
    have hDSetM : DSet ∈ M := by
      have hDRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 1 ∧ ¬ (ρ 0 ∈ ρ 2)) :=
        (PureDelta0.mem 0 1).and (PureDelta0.mem 0 2).not
      have hD1 := hDRaw.toDefinable1 (M := M) [S₀, Unj] (by simp [hS₀M, hUnjM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (rndLevel_mem (zfNat_mem_omega N))
    let DS : Finset (Fin N → Bool) := rndLevelSet S₀ N \ rndLevelSet Unj N
    have hDChar1 : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N →
        (v ∈ DSet ↔ v ∈ S₀ ∧ v ∉ Unj) := fun v hvB hvDom => by
      simp only [DSet, ZFSet.mem_sep, rndLevel, hvB, hvDom, and_self, true_and]
    have hDChar2 : ∀ v : Fin N → Bool, v ∈ DS ↔ rndOfFinBool.{u} v ∈ DSet := fun v => by
      have hvL := rndOfFinBool_mem_rndLevel v
      rw [hDChar1 _ (ZFSet.mem_sep.mp hvL).1 (ZFSet.mem_sep.mp hvL).2]
      simp only [DS, Finset.mem_sdiff, mem_rndLevelSet]
    have hB1 := (rnd_inj_bound_iff (M := M) ZFSet.sep_subset hDChar1 c n).symm
    have hB2 := rnd_mul_level_inj_iff hDSetM ZFSet.sep_subset hDChar2 c n
    have hUniq : ∀ Unj', ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ↔
        Unj' = Unj := fun Unj' =>
      ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) h).symm, fun h => h ▸ hPairUnj⟩
    have hStep : (∃ Unj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ∧
          let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
          let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
          let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} N ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} n ∧
                dom v = zfNat.{u} N ∧ (v ∈ S₀ ∧ ¬ (v ∈ Unj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} n →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N → (v ∈ S₀ ∧ ¬ (v ∈ Unj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        c * 2 ^ n * DS.card ≤ 2 ^ N :=
      Iff.trans ⟨fun ⟨Unj', _, hMem, hRest⟩ => (hUniq Unj').mp hMem ▸ hRest,
        fun hRest => ⟨Unj, hUnjPow, hPairUnj, hRest⟩⟩ (Iff.trans hB1 hB2)
    rw [hStep]
    have hSubLvl : rndLevelSet Unj N ⊆ rndLevelSet S₀ N := fun v hv =>
      mem_rndLevelSet.mpr (hSubS₀ n j (mem_rndLevelSet.mp hv))
    have hCardSub : DS.card + (rndLevelSet Unj N).card = (rndLevelSet S₀ N).card :=
      Finset.card_sdiff_add_card_eq_card hSubLvl
    have hCardR : (DS.card : ℝ) = ((rndLevelSet S₀ N).card : ℝ) -
        ((rndLevelSet Unj N).card : ℝ) := by
      have hC : (DS.card : ℝ) + ((rndLevelSet Unj N).card : ℝ) =
          ((rndLevelSet S₀ N).card : ℝ) := by exact_mod_cast hCardSub
      linarith
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    unfold rndDensity
    rw [← sub_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    have hCast : ((c * 2 ^ n * DS.card : ℕ) : ℝ) ≤ ((2 ^ N : ℕ) : ℝ) ↔
        c * 2 ^ n * DS.card ≤ 2 ^ N := Nat.cast_le
    rw [← hCast]; push_cast; rw [hCardR]; constructor <;> intro h <;> linarith
  unfold rndBoundGood
  constructor
  · rintro ⟨N₀W, hN₀W, hAll⟩
    obtain ⟨N₀, rfl⟩ := mem_omega_iff.mp hN₀W
    exact ⟨N₀, fun N hN =>
      (hInner N).mp (hAll (zfNat N) (zfNat_mem_omega N) ((hSubNat N₀ N).mpr hN))⟩
  · rintro ⟨N₀, hAll⟩
    refine ⟨zfNat N₀, zfNat_mem_omega N₀, fun NW hNW hSub => ?_⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hNW
    exact (hInner N).mpr (hAll N ((hSubNat N₀ N).mp hSub))

/-- Build the canonical dominating function `jFun : ω → ω` in `M` picking the least `j` with
`rndBoundGood M S₀ UMap (4*(K+1)) n j`. -/
private theorem rnd_build_jFun {S₀ UMap : ZFSet.{u}} {K : ℕ}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀)
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    (hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)))) :
    ∃ jFun ∈ omegaFunsIn M, ∀ n : ℕ, ∃ jn : ℕ, apply jFun (zfNat.{u} n) = zfNat.{u} jn ∧
      ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
        rndDensity S₀ N - rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} jn))) N ≤
          1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUMapM, _⟩ :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW) hPowBM).mp hUMapFuns
  let c : ℕ := 4 * (K + 1)
  have hcPos : 0 < c := by omega
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  let WWProd := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hCProdM : CProd ∈ M := TransitiveModel.prod_mem hcM hB
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem hCProdM hB
  have hFInjSetM : FInjSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZProdM hB)
  have hWWProdM : WWProd ∈ M := TransitiveModel.prod_mem hW hW
  have hD : PureDelta0 (fun τ : ℕ → ZFSet.{u} => τ 0 ∈ τ 8 ∧ ¬ (τ 0 ∈ τ 9)) :=
    (PureDelta0.mem 0 8).and (PureDelta0.mem 0 9).not
  have hInjP := rnd_pureDelta0_inj_bound hD
  let sh : ℕ → ℕ := fun i => match i with
    | 0 => 2 | 1 => 5 | 2 => 7 | 3 => 8 | 4 => 9 | 5 => 10 | 6 => 11 | 7 => 12 | _ => 0
  have hBGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N₀ ∈ ρ 2, ∀ N ∈ ρ 2, N₀ ⊆ N →
        ∃ p ∈ ρ 11, p = ZFSet.pair (ρ 1) (ρ 0) ∧
        ∃ Unj ∈ ρ 10, ZFSet.pair p Unj ∈ ρ 9 ∧
          ∃ f ∈ ρ 7,
            (∀ pr ∈ f, ∃ z ∈ ρ 6, ∃ w ∈ ρ 4, pr = ZFSet.pair z w ∧ dom w = N ∧
              ∃ a ∈ ρ 3, ∃ u ∈ ρ 4, ∃ q ∈ ρ 5, ∃ v ∈ ρ 4,
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = ρ 1 ∧ dom v = N ∧
                (v ∈ ρ 8 ∧ ¬ (v ∈ Unj))) ∧
            (∀ a ∈ ρ 3, ∀ u ∈ ρ 4, dom u = ρ 1 → ∀ q ∈ ρ 5, q = ZFSet.pair a u →
              ∀ v ∈ ρ 4, dom v = N → (v ∈ ρ 8 ∧ ¬ (v ∈ Unj)) →
              ∃ z ∈ ρ 6, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 4, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ρ 6, ∀ w₁ ∈ ρ 4, ∀ w₂ ∈ ρ 4,
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ρ 6, ∀ z₂ ∈ ρ 6, ∀ w ∈ ρ 4,
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) :=
    PureDelta0.bex 2 (PureDelta0.ball 3 ((PureDelta0.subset 1 0).imp
      (PureDelta0.bex 13 ((PureDelta0.isPair 4 3 0).and
        (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 13).and (hInjP.reindex sh)))))))
  let jFun := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    pr = ZFSet.pair n j ∧ rndBoundGood M S₀ UMap c n j ∧
    ∀ j₀ ∈ j, ¬ rndBoundGood M S₀ UMap c n j₀) WWProd
  have hjFunM : jFun ∈ M := by
    let sh1 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | 7 => 8
      | 8 => 9 | 9 => 10 | 10 => 11 | _ => 12
    let sh2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9
      | 8 => 10 | 9 => 11 | 10 => 12 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ j ∈ ρ 1, ρ 0 = ZFSet.pair n j ∧
          (∃ N₀ ∈ ρ 1, ∀ N ∈ ρ 1, N₀ ⊆ N →
            ∃ p ∈ ρ 10, p = ZFSet.pair n j ∧ ∃ Unj ∈ ρ 9, ZFSet.pair p Unj ∈ ρ 8 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = N ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
                    (v ∈ ρ 7 ∧ ¬ (v ∈ Unj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = n → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = N → (v ∈ ρ 7 ∧ ¬ (v ∈ Unj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ∧
          ∀ j₀ ∈ j, ¬ (∃ N₀ ∈ ρ 1, ∀ N ∈ ρ 1, N₀ ⊆ N →
            ∃ p ∈ ρ 10, p = ZFSet.pair n j₀ ∧ ∃ Unj ∈ ρ 9, ZFSet.pair p Unj ∈ ρ 8 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = N ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
                    (v ∈ ρ 7 ∧ ¬ (v ∈ Unj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = n → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = N → (v ∈ ρ 7 ∧ ¬ (v ∈ Unj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((hBGoodRaw.reindex sh1).and (PureDelta0.ball 0 (hBGoodRaw.reindex sh2).not))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} c, rndBinSeqs, CProd, ZProd, FInjSet, S₀, UMap,
        TransitiveModel.powersetIn M rndBinSeqs.{u}, WWProd]
      (by simp [hW, hcM, hB, hCProdM, hZProdM, hFInjSetM, hS₀M, hUMapM, hPowBM, hWWProdM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hWWProdM
    simp only [rndBoundGood, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => exists_congr fun j =>
      and_congr_right fun hj => and_congr_right fun _ => and_congr ?_ ?_
    · refine exists_congr fun N₀ => and_congr_right fun _ => forall_congr' fun N =>
        imp_congr_right fun _ => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨p, _, hp, h⟩ => hp ▸ h,
        fun h => ⟨ZFSet.pair n j, ZFSet.pair_mem_prod.mpr ⟨hn, hj⟩, rfl, h⟩⟩
    · refine forall_congr' fun j₀ => imp_congr_right fun hj₀ => not_congr ?_
      have hj₀W := isOrdinal_omega.isTransitive _ hj hj₀
      refine exists_congr fun N₀ => and_congr_right fun _ => forall_congr' fun N =>
        imp_congr_right fun _ => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨p, _, hp, h⟩ => hp ▸ h,
        fun h => ⟨ZFSet.pair n j₀, ZFSet.pair_mem_prod.mpr ⟨hn, hj₀W⟩, rfl, h⟩⟩
  have hExGood : ∀ n : ℕ, ∃ j : ℕ, rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} j) := by
    intro n
    have hεPos : (0 : ℝ) < 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) := by
      have : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
      positivity
    obtain ⟨j, hj⟩ := hApprox n (1 / (2 * (c : ℝ) * (2 : ℝ) ^ n)) hεPos
    obtain ⟨N₀, hN₀⟩ := exists_rndDensity_lt
      (show rndMeas S₀ < rndMeas S₀ + 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) by linarith)
    refine ⟨j, (rnd_bound_good_iff hS₀M hUMapFuns hUSub hcPos n j).mpr ⟨N₀, fun N hN => ?_⟩⟩
    have h1 := rndDensity_antitone hS₀Tree hN
    have h2 := rndMeas_le_density (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) N
    have hHalf : 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) + 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) =
        1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
      have : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
      field_simp; ring
    linarith
  have hjFunFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} jFun := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    let jMin : ℕ := open Classical in Nat.find (hExGood n)
    have hMinSpec : rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} jMin) :=
      open Classical in Nat.find_spec (hExGood n)
    have hMinLe : ∀ j₀ ∈ zfNat.{u} jMin, ¬ rndBoundGood M S₀ UMap c (zfNat.{u} n) j₀ :=
      fun j₀ hj₀ => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jMin) hj₀)
        open Classical in exact Nat.find_min (hExGood n) (zfNat_mem_iff.mp hj₀)
    refine ⟨zfNat jMin, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega jMin⟩,
      zfNat n, hnW, zfNat jMin, zfNat_mem_omega jMin, rfl, hMinSpec, hMinLe⟩, fun j' hj' => ?_⟩
    obtain ⟨_, n', _, j'', hj''W, hp, hG', hNo'⟩ := ZFSet.mem_sep.mp hj'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hj''W
    rcases lt_trichotomy r jMin with hlt | rfl | hgt
    · exact (hMinLe (zfNat r) (zfNat_mem_iff.mpr hlt) hG').elim
    · rfl
    · exact (hNo' (zfNat jMin) (zfNat_mem_iff.mpr hgt) hMinSpec).elim
  refine ⟨jFun, (TransitiveModel.mem_funsIn hW hW).mpr ⟨hjFunM, hjFunFunc⟩, fun n => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hjFunFunc)
    ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n)
  obtain ⟨_, n', _, j', hj'W, hp, hG, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hneq, hjeq⟩ := ZFSet.pair_inj.mp hp
  subst hneq
  obtain ⟨jn, rfl⟩ := mem_omega_iff.mp hj'W
  obtain ⟨N₀, hN₀⟩ := (rnd_bound_good_iff hS₀M hUMapFuns hUSub hcPos n jn).mp hG
  refine ⟨jn, hjeq, N₀, fun N hN => ?_⟩
  simpa only [c, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one] using hN₀ N hN

/-- Build the intersection tree `Q₀ := ⋂_{n ∈ ω} UMap(n, jFun(n))` in `M` with measure
`≥ 1 / (2 * (K + 1))`. -/
private theorem rnd_build_bounding_tree {S₀ UMap : ZFSet.{u}} {K : ℕ}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀)
    (hS₀Meas : (1 : ℝ) / ((K : ℝ) + 1) ≤ rndMeas S₀)
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))))
    (hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    (hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)))) :
    ∃ jFun ∈ omegaFunsIn M, ∃ Q₀ ∈ M,
      rndIsTree Q₀ ∧ Q₀ ⊆ S₀ ∧ (1 : ℝ) / (2 * ((K : ℝ) + 1)) ≤ rndMeas Q₀ ∧
      ∀ n : ℕ, Q₀ ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  let WWProd := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hWWProdM : WWProd ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨hUMapM, hUMapFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM hPowBM).mp hUMapFuns
  obtain ⟨jFun, hjFunO, hGoodAt⟩ := rnd_build_jFun hS₀M hS₀Tree hUMapFuns hUSub hApprox
  obtain ⟨hjFunM, hjFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hjFunO
  let Q₀ := ZFSet.sep (fun s => ∀ n ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ZFSet.pair n j ∈ jFun → ∀ p ∈ WWProd, p = ZFSet.pair n j →
    ∀ Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair p Unj ∈ UMap → s ∈ Unj) S₀
  have hQ₀M : Q₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ j ∈ ρ 1, ZFSet.pair n j ∈ ρ 2 →
          ∀ p ∈ ρ 3, p = ZFSet.pair n j →
          ∀ Unj ∈ ρ 4, ZFSet.pair p Unj ∈ ρ 5 → ρ 0 ∈ Unj) :=
      PureDelta0.ball 1 (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 4).imp
          (PureDelta0.ball 5 ((PureDelta0.isPair 2 1 0).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 4 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, jFun, WWProd, TransitiveModel.powersetIn M rndBinSeqs.{u}, UMap]
      (by simp [hW, hjFunM, hWWProdM, hPowBM, hUMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hS₀M
  have hQ₀SubU : ∀ n : ℕ,
      Q₀ ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
    intro n s hs
    have hCond := (ZFSet.mem_sep.mp hs).2
    have hjW := apply_mem_codomain hjFunFunc (zfNat_mem_omega n)
    have hnj := pair_apply_mem (isFunction_of_isFunc hjFunFunc)
      ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n)
    have hpIn : ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n)) ∈ WWProd :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hjW⟩
    exact hCond (zfNat n) (zfNat_mem_omega n) (apply jFun (zfNat.{u} n)) hjW hnj
      _ hpIn rfl _ (apply_mem_codomain hUMapFunc hpIn)
      (pair_apply_mem (isFunction_of_isFunc hUMapFunc) ((dom_eq_of_isFunc hUMapFunc).symm ▸ hpIn))
  have hQ₀Tree : rndIsTree Q₀ := by
    refine ⟨fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub => ?_⟩
    refine ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s (ZFSet.mem_sep.mp hs).1 m hm hSub,
      fun nW hnW jW hjW hnj p _ hp Unj _ hpU => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
    subst hp
    have hUnjEq : Unj = apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) hpU).symm
    subst hUnjEq
    have hsUnj : s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) :=
      (ZFSet.mem_sep.mp hs).2 (zfNat n) hnW (zfNat j) hjW hnj
        (ZFSet.pair (zfNat n) (zfNat j)) (ZFSet.pair_mem_prod.mpr ⟨hnW, hjW⟩) rfl _
        (apply_mem_codomain hUMapFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hjW⟩)) hpU
    exact (hUTree n j).2 s hsUnj m hm hSub
  have hQ₀Meas : (1 : ℝ) / (2 * ((K : ℝ) + 1)) ≤ rndMeas Q₀ := by
    refine le_rndMeas_iff.mpr fun N => ?_
    have hBad : ∀ v : Fin N → Bool, rndOfFinBool.{u} v ∈ S₀ → rndOfFinBool.{u} v ∉ Q₀ →
        ∃ n : ℕ, rndOfFinBool.{u} v ∉
          apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
      intro v hvS₀ hvNotQ₀
      by_contra hAll; push Not at hAll
      refine hvNotQ₀ (ZFSet.mem_sep.mpr ⟨hvS₀, fun nW hnW jW hjW hnj p _ hp Unj _ hpU => ?_⟩)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hjEq : jW = apply jFun (zfNat.{u} n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hjFunFunc) hnj).symm
      subst hjEq; subst hp
      have hUnjEq : Unj = apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) :=
        (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) hpU).symm
      exact hUnjEq ▸ hAll n
    let witN (v : Fin N → Bool) : ℕ := open Classical in
      if h : rndOfFinBool.{u} v ∈ S₀ ∧ rndOfFinBool.{u} v ∉ Q₀
      then Classical.choose (hBad v h.1 h.2) + 1 else 0
    let B : ℕ := Finset.univ.sup witN
    let Un (n : ℕ) : ZFSet.{u} := apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n)))
    let QFin : ZFSet.{u} := ZFSet.sep (fun s => ∀ n : Fin B, s ∈ Un n.val) S₀
    have hQFinTree : rndIsTree QFin := by
      refine ⟨fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub =>
        ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s (ZFSet.mem_sep.mp hs).1 m hm hSub, fun n => ?_⟩⟩
      obtain ⟨jn, hjnEq, _⟩ := hGoodAt n.val
      have hT := hUTree n.val jn
      rw [← hjnEq] at hT
      exact hT.2 s ((ZFSet.mem_sep.mp hs).2 n) m hm hSub
    have hLvlEq : rndLevelSet Q₀ N = rndLevelSet QFin N := by
      ext v; simp only [mem_rndLevelSet]; constructor
      · intro hvQ₀
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hvQ₀).1, fun n => hQ₀SubU n.val hvQ₀⟩
      · intro hvQF
        obtain ⟨hvS₀, hvAll⟩ := ZFSet.mem_sep.mp hvQF
        by_contra hvNotQ₀
        have hex : rndOfFinBool.{u} v ∈ S₀ ∧ rndOfFinBool.{u} v ∉ Q₀ := ⟨hvS₀, hvNotQ₀⟩
        have hle : witN v ≤ B := Finset.le_sup (Finset.mem_univ v)
        have hEqW : witN v = Classical.choose (hBad v hvS₀ hvNotQ₀) + 1 := by
          dsimp only [witN]; exact dite_eq_left hex
        have hLt : Classical.choose (hBad v hvS₀ hvNotQ₀) < B := by omega
        exact Classical.choose_spec (hBad v hvS₀ hvNotQ₀)
          (hvAll ⟨Classical.choose (hBad v hvS₀ hvNotQ₀), hLt⟩)
    let N0Of (n : Fin B) : ℕ := Classical.choose (Classical.choose_spec (hGoodAt n.val)).2
    let M : ℕ := max N (Finset.univ.sup N0Of)
    have hDensStep : rndDensity Q₀ N ≥ rndDensity QFin M := by
      have h1 : rndDensity Q₀ N = rndDensity QFin N := by unfold rndDensity; rw [hLvlEq]
      rw [h1]; exact rndDensity_antitone hQFinTree (le_max_left _ _)
    have hComplSub : rndLevelSet S₀ M \ rndLevelSet QFin M ⊆
        Finset.univ.biUnion fun n : Fin B => rndLevelSet S₀ M \ rndLevelSet (Un n.val) M := by
      intro v hv
      obtain ⟨hvS₀, hvNotQF⟩ := Finset.mem_sdiff.mp hv
      have hNotAll : ¬ ∀ n : Fin B, rndOfFinBool.{u} v ∈ Un n.val := fun h =>
        hvNotQF (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr ⟨mem_rndLevelSet.mp hvS₀, h⟩))
      push Not at hNotAll
      obtain ⟨n, hn⟩ := hNotAll
      exact Finset.mem_biUnion.mpr ⟨n, Finset.mem_univ n,
        Finset.mem_sdiff.mpr ⟨hvS₀, fun h => hn (mem_rndLevelSet.mp h)⟩⟩
    have hSubQF : rndLevelSet QFin M ⊆ rndLevelSet S₀ M := fun v hv =>
      mem_rndLevelSet.mpr (ZFSet.mem_sep.mp (mem_rndLevelSet.mp hv)).1
    have hCardB : (rndLevelSet S₀ M).card ≤ (rndLevelSet QFin M).card +
        ∑ n : Fin B, (rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card := by
      have h1 := Finset.card_sdiff_add_card_eq_card hSubQF
      have h2 := le_trans (Finset.card_le_card hComplSub) Finset.card_biUnion_le
      omega
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ M := by positivity
    have hCast : ((rndLevelSet S₀ M).card : ℝ) ≤ ((rndLevelSet QFin M).card : ℝ) +
        ∑ n : Fin B, ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCardB
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [add_div, Finset.sum_div] at hDiv
    have hSumBound : ∑ n : Fin B,
          ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) / (2 : ℝ) ^ M ≤
        1 / (2 * ((K : ℝ) + 1)) := by
      calc ∑ n : Fin B, ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) / (2 : ℝ) ^ M
          = ∑ n : Fin B, (rndDensity S₀ M - rndDensity (Un n.val) M) := by
            refine Finset.sum_congr rfl fun n _ => ?_
            obtain ⟨jn, hjnEq, _⟩ := hGoodAt n.val
            have hSubN : rndLevelSet (Un n.val) M ⊆ rndLevelSet S₀ M := fun v hv => by
              have hvU : rndOfFinBool.{u} v ∈
                  apply UMap (ZFSet.pair (zfNat.{u} n.val) (zfNat.{u} jn)) := by
                have hv0 := mem_rndLevelSet.mp hv
                change rndOfFinBool.{u} v ∈
                  apply UMap (ZFSet.pair (zfNat.{u} n.val) (apply jFun (zfNat.{u} n.val))) at hv0
                rwa [hjnEq] at hv0
              exact mem_rndLevelSet.mpr (hUSub n.val jn hvU)
            have hAdd : ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) +
                ((rndLevelSet (Un n.val) M).card : ℝ) = ((rndLevelSet S₀ M).card : ℝ) := by
              exact_mod_cast Finset.card_sdiff_add_card_eq_card hSubN
            unfold rndDensity; rw [← sub_div]; congr 1; linarith
        _ ≤ ∑ n : Fin B, 1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n.val) := by
            refine Finset.sum_le_sum fun n _ => ?_
            have hSpec := Classical.choose_spec (Classical.choose_spec (hGoodAt n.val)).2
            have hjnEq := (Classical.choose_spec (hGoodAt n.val)).1
            have hGe : N0Of n ≤ M := le_trans (Finset.le_sup (Finset.mem_univ n)) (le_max_right _ _)
            have h1 := hSpec M hGe
            change rndDensity S₀ M -
              rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n.val)
                (apply jFun (zfNat.{u} n.val)))) M ≤ _
            rw [hjnEq]; exact h1
        _ = (1 / (4 * ((K : ℝ) + 1))) * ∑ n ∈ Finset.range B, (1 : ℝ) / (2 : ℝ) ^ n := by
            rw [Fin.sum_univ_eq_sum_range (fun n => 1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n)),
              Finset.mul_sum]
            refine Finset.sum_congr rfl fun n _ => by
              rw [one_div, one_div, one_div, mul_inv]
        _ ≤ (1 / (4 * ((K : ℝ) + 1))) * 2 := by
            have : (0 : ℝ) < 1 / (4 * ((K : ℝ) + 1)) := by positivity
            nlinarith [rnd_geom_sum_lt_two B]
        _ = 1 / (2 * ((K : ℝ) + 1)) := by
            have : (0 : ℝ) < (K : ℝ) + 1 := by positivity
            field_simp; ring
    have hS₀M_ge := le_trans hS₀Meas (rndMeas_le_density S₀ M)
    have hDensQFin : rndDensity S₀ M ≤ rndDensity QFin M + 1 / (2 * ((K : ℝ) + 1)) := by
      unfold rndDensity; linarith
    have hHalfK : (1 : ℝ) / ((K : ℝ) + 1) - 1 / (2 * ((K : ℝ) + 1)) = 1 / (2 * ((K : ℝ) + 1)) := by
      have : (0 : ℝ) < (K : ℝ) + 1 := by positivity
      field_simp; ring
    linarith
  exact ⟨jFun, hjFunO, Q₀, hQ₀M, hQ₀Tree, ZFSet.sep_subset, hQ₀Meas, hQ₀SubU⟩

/-- Build the finite-union tree map `UMap : (ω × ω) → 𝒫^M(rndBinSeqs)` in `M` for
`rnd_omega_omega_bounding_dense`. -/
private theorem rnd_build_UMap {κ F S₀ g pullMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hS₀M : S₀ ∈ M) (hS₀Sub : S₀ ⊆ rndBinSeqs.{u})
    (hgM : g ∈ M) (hgInj : IsInjection (ZFSet.sUnion (ran F)) ZFSet.omega.{u} g)
    (hPullMapFuns : pullMap ∈ TransitiveModel.funsIn M (ZFSet.sUnion (ran F))
      (TransitiveModel.powersetIn M rndBinSeqs.{u})) :
    ∃ UMap ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}),
      ∀ (n j : ℕ) (s : ZFSet.{u}),
        s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ↔
          s ∈ S₀ ∧ ∃ m ∈ zfNat.{u} j, ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) m),
            apply g t ∈ zfNat.{u} j ∧ s ∈ apply pullMap t := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  let poset := randomPoset M κ hκM hωκ
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  have hRanFM : ran F ∈ M := ran_mem hFM
  have hPAllM : ZFSet.sUnion (ran F) ∈ M := TransitiveModel.sUnion_mem hRanFM
  obtain ⟨hPullMapM, hPullMapFunc⟩ := (TransitiveModel.mem_funsIn hPAllM hPowBM).mp hPullMapFuns
  let USet (n j : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun s => ∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) S₀
  let UMap := ZFSet.sep (fun pr => ∃ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair p S ∧
    ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair n j ∧
    (∀ s ∈ S, s ∈ S₀ ∧ ∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) ∧
    (∀ s ∈ S₀, (∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) →
      s ∈ S)) (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hInU : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ m ∈ σ 1, ∃ q ∈ σ 3, q = ZFSet.pair (σ 2) m ∧ ∃ A ∈ σ 4, ZFSet.pair q A ∈ σ 5 ∧
        ∃ t ∈ A, ∃ k ∈ σ 1, ZFSet.pair t k ∈ σ 6 ∧
        ∃ St ∈ σ 7, ZFSet.pair t St ∈ σ 8 ∧ σ 0 ∈ St) :=
    PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 4 1 0).and
      (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
        (PureDelta0.bex 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 11).and
          (PureDelta0.bex 12 ((PureDelta0.pair_mem 2 0 14).and (PureDelta0.mem 6 0))))))))))
  have hUSetM : ∀ n ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, USet n j ∈ M := by
    intro n hn j hj
    have hnM := TransitiveModel.trans hW hn
    have hjM := TransitiveModel.trans hW hj
    have hD1 := hInU.toDefinable1 (M := M)
      [j, n, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F, F, g,
        TransitiveModel.powersetIn M rndBinSeqs.{u}, pullMap]
      (by simp [hjM, hnM, hWWProdM, hRanFM, hFM, hgM, hPowBM, hPullMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hS₀M
  have hUMapM : UMap ∈ M := by
    let shU : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | 4 => 10 | 5 => 11 | 6 => 12 | 7 => 7 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair p S ∧
          ∃ n ∈ ρ 3, ∃ j ∈ ρ 3, p = ZFSet.pair n j ∧
          (∀ s ∈ S, s ∈ ρ 4 ∧ ∃ m ∈ j, ∃ q ∈ ρ 1, q = ZFSet.pair n m ∧
            ∃ A ∈ ρ 5, ZFSet.pair q A ∈ ρ 6 ∧ ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ ρ 7 ∧
            ∃ St ∈ ρ 2, ZFSet.pair t St ∈ ρ 8 ∧ s ∈ St) ∧
          (∀ s ∈ ρ 4, (∃ m ∈ j, ∃ q ∈ ρ 1, q = ZFSet.pair n m ∧
            ∃ A ∈ ρ 5, ZFSet.pair q A ∈ ρ 6 ∧ ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ ρ 7 ∧
            ∃ St ∈ ρ 2, ZFSet.pair t St ∈ ρ 8 ∧ s ∈ St) → s ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 ((PureDelta0.mem 0 9).and (hInU.reindex shU))).and
            (PureDelta0.ball 8 ((hInU.reindex shU).imp (PureDelta0.mem 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.omega.{u}, S₀, ran F, F, g, pullMap]
      (by simp [hWWProdM, hPowBM, hW, hS₀M, hRanFM, hFM, hgM, hPullMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hWWProdM hPowBM)
  have hUMapFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) UMap := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    obtain ⟨n, hn, j, hj, rfl⟩ := ZFSet.mem_prod.mp hp
    have hUPow : USet n j ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr
        ⟨hUSetM n hn j hj, fun s hs => hS₀Sub (ZFSet.mem_sep.mp hs).1⟩
    refine ⟨USet n j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hUPow⟩,
      _, hp, USet n j, hUPow, rfl, n, hn, j, hj, rfl,
      fun s hs => ZFSet.mem_sep.mp hs, fun s hsS₀ hSpec => ZFSet.mem_sep.mpr ⟨hsS₀, hSpec⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, p', _, S'', _, hpr, n', _, j', _, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨hEq1, rfl⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hpEq)
    exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr (h1 s hs),
      fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
  refine ⟨UMap, (TransitiveModel.mem_funsIn hWWProdM hPowBM).mpr ⟨hUMapM, hUMapFunc⟩,
    fun n j s => ?_⟩
  have hAppEq : apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) =
      USet (zfNat.{u} n) (zfNat.{u} j) := by
    have hp : ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hUMapFunc)
      ((dom_eq_of_isFunc hUMapFunc).symm ▸ hp)
    obtain ⟨_, p', _, S, _, hpr, n', _, j', _, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hpEq)
    rw [hEq2]
    exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_sep.mpr (h1 x hx),
      fun hx => h2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩
  rw [hAppEq]
  simp only [USet, ZFSet.mem_sep]
  refine and_congr_right fun _ => ⟨?_, ?_⟩
  · rintro ⟨m, hmj, q, _, rfl, A, _, hqA, t, htA, k, hkj, htk, St, _, htSt, hsSt⟩
    have hAEq : A = apply F (ZFSet.pair (zfNat.{u} n) m) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hqA).symm
    have hkEq : k = apply g t := (apply_eq_of_mem (isFunction_of_isFunc hgInj.1) htk).symm
    have hStEq : St = apply pullMap t :=
      (apply_eq_of_mem (isFunction_of_isFunc hPullMapFunc) htSt).symm
    exact ⟨m, hmj, t, hAEq ▸ htA, hkEq ▸ hkj, hStEq ▸ hsSt⟩
  · rintro ⟨m, hmj, t, htF, hgtj, hsP⟩
    have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hmj
    have hqIn : ZFSet.pair (zfNat.{u} n) m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hmW⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨apply F (ZFSet.pair (zfNat n) m), mem_ran.mpr ⟨_, hqF⟩, htF⟩
    have htg := pair_apply_mem (isFunction_of_isFunc hgInj.1)
      ((dom_eq_of_isFunc hgInj.1).symm ▸ htAll)
    have htPull := pair_apply_mem (isFunction_of_isFunc hPullMapFunc)
      ((dom_eq_of_isFunc hPullMapFunc).symm ▸ htAll)
    exact ⟨m, hmj, _, hqIn, rfl, _, mem_ran.mpr ⟨_, hqF⟩, hqF, t, htF,
      apply g t, hgtj, htg, _, apply_mem_codomain hPullMapFunc htAll, htPull, hsP⟩

/-- Approximation step for `rnd_omega_omega_bounding_dense`: at each coordinate `n : ℕ`, the
increasing chain `j ↦ UMap(n, j)` exhausts `S₀` in measure. -/
private theorem rnd_um_approx {κ F e₀ T₀ e g pullMap UMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀)
    (heFuns : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e) (hRan0 : ran e₀ ⊆ ran e)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hPAllSub : ZFSet.sUnion (ran F) ⊆ (randomPoset M κ hκM hωκ).P)
    (hgInj : IsInjection (ZFSet.sUnion (ran F)) ZFSet.omega.{u} g)
    (hEachRan : ∀ t ∈ ZFSet.sUnion (ran F), ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e)
    (hPullMapEq : ∀ et Tt, ZFSet.pair et Tt ∈ ZFSet.sUnion (ran F) →
      apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt)
    (hS₀M : rndPullbackTree e₀ e T₀ ∈ M)
    (hS₀Pr : rndIsPrunedTree (rndPullbackTree e₀ e T₀))
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUMapChar : ∀ n j : ℕ, ∀ s : ZFSet.{u},
      s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ↔
        s ∈ rndPullbackTree e₀ e T₀ ∧ ∃ m ∈ zfNat.{u} j,
          ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) m),
            apply g t ∈ zfNat.{u} j ∧ s ∈ apply pullMap t)
    (hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))))
    (hFail : ∀ q ∈ (randomPoset M κ hκM hωκ).P,
      (randomPoset M κ hκM hωκ).Le q (ZFSet.pair e₀ T₀) →
      ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        ∃ t ∈ apply F (ZFSet.pair n m), (randomPoset M κ hκM hωκ).Compat q t)
    (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ j : ℕ, rndMeas (rndPullbackTree e₀ e T₀) - ε <
      rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) := by
  let poset := randomPoset M κ hκM hωκ
  let S₀ := rndPullbackTree e₀ e T₀
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  obtain ⟨hUMapM, hUMapFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM hPowBM).mp hUMapFuns
  let Un := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u},
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair j S ∧
    ∃ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      p = ZFSet.pair (zfNat.{u} n) j ∧ ZFSet.pair p S ∈ UMap)
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hUnM : Un ∈ M := by
    have hnM : zfNat.{u} n ∈ M := TransitiveModel.trans hW (zfNat_mem_omega n)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair j S ∧
          ∃ p ∈ ρ 3, p = ZFSet.pair (ρ 4) j ∧ ZFSet.pair p S ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, zfNat.{u} n, UMap]
      (by simp [hW, hPowBM, hWWProdM, hnM, hUMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW hPowBM)
  have hUnFunc :
      ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) Un := by
    refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
    have hp : ZFSet.pair (zfNat.{u} n) j ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hj⟩
    obtain ⟨S, hpS, hSu⟩ := hUMapFunc.2 _ hp
    have hSP := (ZFSet.pair_mem_prod.mp (hUMapFunc.1 hpS)).2
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hSP⟩, j, hj, S, hSP, rfl,
      _, hp, rfl, hpS⟩, fun S' hS' => ?_⟩
    obtain ⟨_, j', _, S'', _, hpr, p', _, hpEq, hpS'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
    exact hSu S' (hpEq ▸ hpS')
  have hUnApp : ∀ j : ℕ, apply Un (zfNat.{u} j) =
      apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) := fun j => by
    have hMem := pair_apply_mem (isFunction_of_isFunc hUnFunc)
      ((dom_eq_of_isFunc hUnFunc).symm ▸ zfNat_mem_omega j)
    obtain ⟨_, j', _, S, _, hpr, p, _, hpEq, hpS⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpr
    rw [hEq2]
    have hPairEq : p = ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) := by rw [hpEq, ← hEq1]
    exact (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) (hPairEq ▸ hpS)).symm
  have hUnFuns : Un ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) :=
    (TransitiveModel.mem_funsIn hW hPowBM).mpr ⟨hUnM, hUnFunc⟩
  have hUnMono : ∀ j : ℕ, apply Un (zfNat.{u} j) ⊆ apply Un (zfNat.{u} (j + 1)) := by
    intro j s hs
    rw [hUnApp j] at hs; rw [hUnApp (j + 1)]
    obtain ⟨hsS₀, m, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n j s).mp hs
    exact (hUMapChar n (j + 1) s).mpr ⟨hsS₀, m, ZFSet.mem_insert_of_mem _ hmj, t, htF,
      ZFSet.mem_insert_of_mem _ hgtj, hsP⟩
  have hUnDense : ∀ R ∈ M, rndIsPrunedTree R → R ⊆ S₀ → 0 < rndMeas R →
      ∃ j : ℕ, 0 < rndMeas (R ∩ apply Un (zfNat.{u} j)) := by
    intro R hRM hRPr hRSub hRPos
    have hRP : ZFSet.pair e R ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, R, (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM, hRPr.1.1⟩,
        rfl, heInj, fun x hx => hRan0 (hCov₀ hx), hRPr, hRPos⟩
    have hRLe : poset.Le (ZFSet.pair e R) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hRP, hp₀, hRan0, hRSub⟩
    obtain ⟨mW, hmW, t, htF, hCompat⟩ :=
      hFail (ZFSet.pair e R) hRP hRLe (zfNat n) (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} m) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, Tt, rfl, hetRan⟩ := hEachRan t htAll
    have hInterPos : 0 < rndMeas (R ∩ rndPullbackTree et e Tt) := by
      have hC := (randomPoset_compat_iff hκM hωκ hRP (hPAllSub htAll) heFuns heInj
        (fun _ h => h) hetRan).mp hCompat
      rwa [rndPullbackTree_self heInj hRPr] at hC
    obtain ⟨kv, hkv⟩ := mem_omega_iff.mp (apply_mem_codomain hgInj.1 htAll)
    let j := max m kv + 1
    refine ⟨j, lt_of_lt_of_le hInterPos (rndMeas_mono fun s hs => ?_)⟩
    obtain ⟨hsR, hsP⟩ := ZFSet.mem_inter.mp hs
    rw [hUnApp j]
    refine ZFSet.mem_inter.mpr ⟨hsR, (hUMapChar n j s).mpr ⟨hRSub hsR, zfNat m,
      zfNat_mem_iff.mpr (by omega), ZFSet.pair et Tt, htF,
      by rw [hkv]; exact zfNat_mem_iff.mpr (by omega),
      by rw [hPullMapEq et Tt htAll]; exact hsP⟩⟩
  obtain ⟨j, hj⟩ := rnd_tree_exhaustion_approx hS₀M hS₀Pr hUnFuns
    (fun j => hUnApp j ▸ hUTree n j) hUnMono hUnDense hε
  exact ⟨j, hUnApp j ▸ hj⟩

/-- Core density lemma for `ω^ω`-bounding of `randomPoset M κ`: for any antichain map
`F : (ω × ω) → antichainsIn M poset` and any condition `p₀ ∈ P`, either some `q ≤ p₀` forces
some `n` to have no value, or some `q ≤ p₀` and `f ∈ omegaFunsIn M` force `g(n) < f(n)` for all
`n ∈ ω`. -/
private theorem rnd_omega_omega_bounding_dense {κ F p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : p₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let poset := randomPoset M κ hκM hωκ
    ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ((∃ f ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ poset.P, poset.Le u q →
          ∃ v ∈ poset.P, poset.Le v u ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair n k ∈ f ∧ m ∈ k ∧ ∃ t ∈ apply F (ZFSet.pair n m), poset.Le v t) ∨
       (∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ∀ t ∈ apply F (ZFSet.pair n m), ¬ poset.Compat q t)) := by
  let poset := randomPoset M κ hκM hωκ
  by_cases hFail : ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ∀ t ∈ apply F (ZFSet.pair n m), ¬ poset.Compat q t
  · obtain ⟨q, hqP, hqLe, hBranchB⟩ := hFail
    exact ⟨q, hqP, hqLe, Or.inr hBranchB⟩
  push Not at hFail
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  obtain ⟨e, heFuns, heInj, hRan0, hPAllM, hPAllSub, ⟨g, hgM, hgInj⟩, hEachRan,
    pullMap, hPullMapFuns, hPullMapEq⟩ := rnd_merge_F_supports hκM hωκ hp₀ hFFuns
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  let S₀ := rndPullbackTree e₀ e T₀
  have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hS₀Pos : 0 < rndMeas S₀ := by
    rw [rndMeas_rndPullbackTree he₀Inj heInj hRan0 hPr₀]; exact hPos₀
  obtain ⟨K, hK⟩ := exists_nat_gt (1 / rndMeas S₀)
  have hS₀Meas : (1 : ℝ) / ((K : ℝ) + 1) ≤ rndMeas S₀ := by
    rw [div_le_iff₀ (by positivity)]
    have h1 := (div_lt_iff₀ hS₀Pos).mp hK
    nlinarith
  obtain ⟨UMap, hUMapFuns, hUMapChar⟩ :=
    rnd_build_UMap hκM hωκ hFFuns hS₀M hS₀Pr.1.1 hgM hgInj hPullMapFuns
  have hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) := by
    intro n j
    refine ⟨fun s hs => hS₀Pr.1.1 ((hUMapChar n j s).mp hs).1, fun s hs len hlen hSub => ?_⟩
    obtain ⟨hsS₀, m, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n j s).mp hs
    have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hmj
    have hqIn : ZFSet.pair (zfNat.{u} n) m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hmW⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, _, Tt, _, rfl, hetInj, _, hPrt, _⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hPAllSub htAll)
    rw [hPullMapEq et Tt htAll] at hsP
    have hPTr := (rndPullbackTree_isPrunedTree hetInj heInj hPrt).1
    exact (hUMapChar n j _).mpr ⟨hS₀Pr.1.2 s hsS₀ len hlen hSub, m, hmj, ZFSet.pair et Tt, htF,
      hgtj, by rw [hPullMapEq et Tt htAll]; exact hPTr.2 s hsP len hlen hSub⟩
  have hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀ :=
    fun n j s hs => ((hUMapChar n j s).mp hs).1
  have hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) :=
    fun n _ hε => rnd_um_approx hκM hωκ hp₀ hCov₀ heFuns heInj hRan0 hFFuns hPAllSub hgInj
      hEachRan hPullMapEq hS₀M hS₀Pr hUMapFuns hUMapChar hUTree hFail n hε
  obtain ⟨jFun, hjFunO, Q₀, hQ₀M, hQ₀Tree, hQ₀Sub, hQ₀Meas, hQ₀SubU⟩ :=
    rnd_build_bounding_tree hS₀M hS₀Pr.1 hS₀Meas hUMapFuns hUTree hUSub hApprox
  let Q := rndPrune Q₀
  have hQM : Q ∈ M := rndPrune_mem hQ₀M
  have hQ₀Pos : 0 < rndMeas Q₀ := lt_of_lt_of_le (by positivity) hQ₀Meas
  have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hQ₀Tree hQ₀Pos
  have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune hQ₀Tree]; exact hQ₀Pos
  have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
    ⟨e, heFuns, Q, (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩,
      rfl, heInj, fun x hx => hRan0 (hCov₀ hx), hQPr, hQPos⟩
  have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
    (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0, fun s hs => hQ₀Sub (ZFSet.sep_subset hs)⟩
  refine ⟨ZFSet.pair e Q, hQP, hQLe, Or.inl ⟨jFun, hjFunO, fun nW hnW u huP huLe => ?_⟩⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨_, hjFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hjFunO
  obtain ⟨jn, hjnEq⟩ := mem_omega_iff.mp (apply_mem_codomain hjFunFunc (zfNat_mem_omega n))
  have hQSubUnj : Q ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} jn)) := fun s hs => by
    have h1 := hQ₀SubU n (ZFSet.sep_subset hs)
    rwa [hjnEq] at h1
  let Pairs : Finset (Fin jn × Fin jn) := open Classical in
    Finset.univ.filter fun p : Fin jn × Fin jn =>
      ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} p.1.val)), apply g t = zfNat.{u} p.2.val
  let eqv := (Fintype.equivFin { p : Fin jn × Fin jn // p ∈ Pairs }).symm
  have hWit : ∀ idx : Fin (Fintype.card { p : Fin jn × Fin jn // p ∈ Pairs }),
      ∃ et Tt,
        ZFSet.pair et Tt ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val)) ∧
        apply g (ZFSet.pair et Tt) = zfNat.{u} (eqv idx).val.2.val ∧
        ZFSet.pair et Tt ∈ poset.P ∧ ran et ⊆ ran e := by
    intro idx
    have hEx : ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val)),
        apply g t = zfNat.{u} (eqv idx).val.2.val := by
      open Classical in exact (Finset.mem_filter.mp (eqv idx).property).2
    obtain ⟨t, htF, hgt⟩ := hEx
    have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, Tt, rfl, hetRan⟩ := hEachRan t htAll
    exact ⟨et, Tt, htF, hgt, hPAllSub htAll, hetRan⟩
  let ei := fun idx => Classical.choose (hWit idx)
  let Ti := fun idx => Classical.choose (Classical.choose_spec (hWit idx))
  have hWitSpec := fun idx => Classical.choose_spec (Classical.choose_spec (hWit idx))
  have hQCov : ∀ s ∈ Q, ∃ idx, s ∈ rndPullbackTree (ei idx) e (Ti idx) := by
    intro s hsQ
    obtain ⟨_, mW, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n jn s).mp (hQSubUnj hsQ)
    obtain ⟨mv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jn) hmj)
    have hmv : mv < jn := zfNat_mem_iff.mp hmj
    obtain ⟨kv, hkvEq⟩ :=
      mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jn) hgtj)
    have hkv : kv < jn := zfNat_mem_iff.mp (hkvEq ▸ hgtj)
    let pr : Fin jn × Fin jn := (⟨mv, hmv⟩, ⟨kv, hkv⟩)
    have hprIn : pr ∈ Pairs := by
      open Classical in
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ pr, t, htF, hkvEq⟩
    let idx := eqv.symm ⟨pr, hprIn⟩
    have hEqIdx : (eqv idx).val = pr := by simp only [idx, Equiv.apply_symm_apply]
    have htAll : t ∈ ZFSet.sUnion (ran F) := by
      have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} mv) ∈
          ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega mv⟩
      have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    have hTAll' : ZFSet.pair (ei idx) (Ti idx) ∈ ZFSet.sUnion (ran F) := by
      have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val) ∈
          ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _⟩
      have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, (hWitSpec idx).1⟩
    have hTEq : t = ZFSet.pair (ei idx) (Ti idx) := by
      refine hgInj.apply_inj htAll hTAll' ?_
      have h2Eq : (eqv idx).val.2.val = kv := congrArg (fun x : Fin jn × Fin jn => x.2.val) hEqIdx
      rw [hkvEq, (hWitSpec idx).2.1, h2Eq]
    refine ⟨idx, ?_⟩
    rw [hTEq, hPullMapEq (ei idx) (Ti idx) hTAll'] at hsP
    exact hsP
  obtain ⟨idx, v, hvP, hvU, hvT⟩ := rnd_finite_union_compat hκM hωκ hQP huLe
    (fun i => (hWitSpec i).2.2.1) (fun i => (hWitSpec i).2.2.2) hQCov
  refine ⟨v, hvP, hvU, zfNat (eqv idx).val.1.val, zfNat_mem_omega _, zfNat jn, zfNat_mem_omega jn,
    hjnEq ▸ pair_apply_mem (isFunction_of_isFunc hjFunFunc)
      ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n),
    zfNat_mem_iff.mpr (eqv idx).val.1.isLt, ZFSet.pair (ei idx) (Ti idx), (hWitSpec idx).1, hvT⟩

/-- **`ω^ω`-bounding of random-real forcing**: every function `g : ω → ω` in the random-real
generic extension `M[G]` is everywhere dominated by a ground-model function `f ∈ omegaFunsIn M`. -/
theorem randomPoset_omega_omega_bounding (M : CTM.{u}) {κ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let MG := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier
    ∀ g ∈ omegaFunsIn MG, ∃ f ∈ omegaFunsIn M.carrier, EventuallyLe g f := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  dsimp only
  intro g hgMG
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hWWM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hWM hWM
  have hgM : g ∈ MG := ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
    TransitiveModel.omega_mem).mp hgMG).1
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g :=
    ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp hgMG).2
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hgM
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hWWM hτM hτName
  -- Define the dense set `D ∈ M.carrier`.
  let D := ZFSet.sep (fun q =>
    (∃ f ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ poset.P,
      ZFSet.pair u q ∈ poset.le → ∃ v ∈ poset.P, ZFSet.pair v u ∈ poset.le ∧
      ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ f ∧ m ∈ k ∧
      ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m ∧
      ∃ A ∈ ran F, ZFSet.pair pr A ∈ F ∧ ∃ t ∈ A, ZFSet.pair v t ∈ poset.le) ∨
    (∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ∀ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m →
      ∀ A ∈ ran F, ZFSet.pair pr A ∈ F → ∀ t ∈ A,
      ¬ ∃ v ∈ poset.P, ZFSet.pair v q ∈ poset.le ∧ ZFSet.pair v t ∈ poset.le)) poset.P
  have hDM : D ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hFM : F ∈ M.carrier :=
      ((TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns).1
    have hRanFM : ran F ∈ M.carrier := ran_mem hFM
    have hOFM : omegaFunsIn M.carrier ∈ M.carrier := TransitiveModel.funsIn_mem hWM hWM
    -- Params: [omegaFunsIn M, ω, P, le, WWProd, ranF, F] -> 1..7; q is 0.
    have hBranchA : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∀ n ∈ ρ 2, ∀ u ∈ ρ 3, ZFSet.pair u (ρ 0) ∈ ρ 4 →
          ∃ v ∈ ρ 3, ZFSet.pair v u ∈ ρ 4 ∧
          ∃ m ∈ ρ 2, ∃ k ∈ ρ 2, ZFSet.pair n k ∈ f ∧ m ∈ k ∧
          ∃ pr ∈ ρ 5, pr = ZFSet.pair n m ∧
          ∃ A ∈ ρ 6, ZFSet.pair pr A ∈ ρ 7 ∧ ∃ t ∈ A, ZFSet.pair v t ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 0 3 7).imp
          (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
            (PureDelta0.bex 6 (PureDelta0.bex 7 ((PureDelta0.pair_mem 4 0 5).and
              ((PureDelta0.mem 1 0).and
                (PureDelta0.bex 11 ((PureDelta0.isPair 5 2 0).and
                  (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 15).and
                    (PureDelta0.bex 0 (PureDelta0.pair_mem 5 0 13)))))))))))))))
    have hBranchB : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 2, ∀ m ∈ ρ 2, ∀ pr ∈ ρ 5, pr = ZFSet.pair n m →
          ∀ A ∈ ρ 6, ZFSet.pair pr A ∈ ρ 7 → ∀ t ∈ A,
          ¬ ∃ v ∈ ρ 3, ZFSet.pair v (ρ 0) ∈ ρ 4 ∧ ZFSet.pair v t ∈ ρ 4) :=
      PureDelta0.bex 2 (PureDelta0.ball 3 (PureDelta0.ball 7
        ((PureDelta0.isPair 2 1 0).imp
          (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp
            (PureDelta0.ball 0
              (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 6 10).and
                (PureDelta0.pair_mem 0 1 10))).not))))))
    have hD1 := (hBranchA.or hBranchB).toDefinable1 (M := M.carrier)
      [omegaFunsIn M.carrier, ZFSet.omega.{u}, poset.P, poset.le,
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F, F]
      (by simp [hOFM, hWM, poset.P_mem, poset.le_mem, hWWM, hRanFM, hFM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p₀ hp₀
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    obtain ⟨q, hqP, hqLe, hDisj⟩ := rnd_omega_omega_bounding_dense hκM hωκ hp₀ hFFuns
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, ?_⟩, hqLe⟩
    rcases hDisj with ⟨f, hfO, hfSpec⟩ | ⟨n, hnW, hNoC⟩
    · refine Or.inl ⟨f, hfO, fun n hnW u huP huLe => ?_⟩
      obtain ⟨v, hvP, hvU, m, hmW, k, hkW, hnk, hmk, t, htF, hvT⟩ := hfSpec n hnW u huP huLe
      have hprIn : ZFSet.pair n m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩
      have hprF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hprIn)
      exact ⟨v, hvP, hvU, m, hmW, k, hkW, hnk, hmk, _, hprIn, rfl, _, mem_ran.mpr ⟨_, hprF⟩,
        hprF, t, htF, hvT⟩
    · refine Or.inr ⟨n, hnW, fun m hmW pr _ hpr A _ hprA t htA hCompat => ?_⟩
      subst hpr
      have hAEq : A = apply F (ZFSet.pair n m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA).symm
      exact hNoC m hmW t (hAEq ▸ htA) hCompat
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, (⟨f, hfO, hfSpec⟩ | ⟨n, hnW, hNoC⟩)⟩ := ZFSet.mem_sep.mp hqD
  · -- Branch (a): `f ∈ omegaFunsIn M.carrier` dominates `g` everywhere!
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hWM hWM).mp hfO
    refine ⟨f, hfO, ∅, ZFSet.omega_zero, fun n hnW _ => ?_⟩
    -- Build the dense set below `q` witnessing `∃ m < f(n), ∃ t ∈ F(n, m), v ≤ t`.
    let k := apply f n
    have hkW : k ∈ ZFSet.omega.{u} := apply_mem_codomain hfFunc hnW
    have hkM : k ∈ M.carrier := TransitiveModel.trans hWM hkW
    have hnM : n ∈ M.carrier := TransitiveModel.trans hWM hnW
    let En := ZFSet.sep (fun v =>
      (∃ m ∈ k, ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m ∧
        ∃ A ∈ ran F, ZFSet.pair pr A ∈ F ∧ ∃ t ∈ A, ZFSet.pair v t ∈ poset.le) ∨
      ¬ ∃ w ∈ poset.P, ZFSet.pair w v ∈ poset.le ∧ ZFSet.pair w q ∈ poset.le) poset.P
    have hEnM : En ∈ M.carrier := by
      have hFM : F ∈ M.carrier :=
        ((TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns).1
      have hRanFM : ran F ∈ M.carrier := ran_mem hFM
      have hqM : q ∈ M.carrier := TransitiveModel.trans poset.P_mem hqP
      -- Params: [k, WWProd, n, ranF, F, le, P, q] -> 1..8; v is 0.
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ m ∈ ρ 1, ∃ pr ∈ ρ 2, pr = ZFSet.pair (ρ 3) m ∧
            ∃ A ∈ ρ 4, ZFSet.pair pr A ∈ ρ 5 ∧ ∃ t ∈ A, ZFSet.pair (ρ 0) t ∈ ρ 6) ∨
          ¬ ∃ w ∈ ρ 7, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w (ρ 8) ∈ ρ 6) :=
        (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
          (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
            (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 10))))))).or
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.pair_mem 0 9 7))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [k, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, n, ran F, F, poset.le, poset.P, q]
        (by simp [hkM, hWWM, hnM, hRanFM, hFM, poset.le_mem, poset.P_mem, hqM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) poset.P_mem
    have hEnDense : poset.IsDense En := by
      intro u huP
      by_cases hC : poset.Compat u q
      · obtain ⟨w, hwP, hwU, hwQ⟩ := hC
        obtain ⟨v, hvP, hvW, m, _, k', _, hnk', hmk', pr, _, hpr, A, hAF, hprA, t, htA, hvT⟩ :=
          hfSpec n hnW w hwP hwQ
        have hkEq : k' = k := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hnk').symm
        subst hkEq
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, Or.inl ⟨m, hmk', pr,
          hpr.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, isOrdinal_omega.isTransitive _ hkW hmk'⟩, hpr,
          A, hAF, hprA, t, htA, hvT⟩⟩, poset.le_trans hvW hwU⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr hC⟩, poset.le_refl u huP⟩
    obtain ⟨v, hvG, hvEn⟩ := hG.meets_dense En hEnM hEnDense
    obtain ⟨_, (⟨m, hmk, pr, _, hpr, A, _, hprA, t, htA, hvT⟩ | hIncomp)⟩ := ZFSet.mem_sep.mp hvEn
    · have htG : t ∈ G :=
        hG.upward hvG (ZFSet.pair_mem_prod.mp (poset.le_subset hvT)).2 hvT
      have hAEq : A = apply F (ZFSet.pair n m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) (hpr ▸ hprA)).symm
      have hmW := isOrdinal_omega.isTransitive _ hkW hmk
      have hnmG : ZFSet.pair n m ∈ g := by
        rw [← hτVal]
        exact (hFIff (ZFSet.pair n m) (ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩) G hG).mpr
          ⟨t, hAEq ▸ htA, htG⟩
      have hAppEq : apply g n = m := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hnmG
      rw [hAppEq]
      exact fun x hx => (isOrdinal_omega.mem hkW).isTransitive _ hmk hx
    · exact (hIncomp (hG.toIsFilter.compat hvG hqG)).elim
  · -- Branch (b): contradiction since `(n, apply g n) ∈ g` has a witness `t ∈ G`.
    exfalso
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    have hng := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hnW)
    have hmW : apply g n ∈ ZFSet.omega.{u} := apply_mem_codomain hgFunc hnW
    have hprIn : ZFSet.pair n (apply g n) ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩
    obtain ⟨t, htF, htG⟩ := (hFIff _ hprIn G hG).mp (hτVal.symm ▸ hng)
    have hprF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hprIn)
    exact hNoC (apply g n) hmW _ hprIn rfl _ (mem_ran.mpr ⟨_, hprF⟩) hprF t htF
      (hG.toIsFilter.compat hqG htG)

/-- **Random-real forcing preserves `𝔡 = ℵ₁`**: if `DominatingNumberEqAleph1In M` holds (for
instance under `CHIn M`), then `DominatingNumberEqAleph1In M[G]` holds in any generic extension
by `randomPoset M κ`. -/
theorem randomPoset_preserves_dominatingNumberEqAleph1 (M : CTM.{u}) {κ : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hD1 : DominatingNumberEqAleph1In M.carrier) :
    DominatingNumberEqAleph1In (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨𝒟, h𝒟M, ⟨e, heM, heInj⟩, h𝒟Sub, h𝒟Dom⟩ := hD1
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  refine ⟨𝒟, hSubMG h𝒟M, ⟨e, hSubMG heM, h1Eq ▸ heInj⟩, fun f hf => ?_, fun g hg => ?_⟩
  · have : TransitiveModel M.carrier := M.model
    have : TransitiveModel MG := (M.extend poset hG).model
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn (M := M.carrier) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (h𝒟Sub hf)
    exact (TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mpr ⟨hSubMG hfM, hfFunc⟩
  · obtain ⟨f₀, hf₀M, hgf₀⟩ := randomPoset_omega_omega_bounding M hκM hωκ hG g hg
    obtain ⟨f, hf𝒟, hf₀f⟩ := h𝒟Dom f₀ hf₀M
    obtain ⟨N₁, hN₁W, hLe₁⟩ := hgf₀
    obtain ⟨N₂, hN₂W, hLe₂⟩ := hf₀f
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁W
    obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂W
    have hSubNat : ∀ a b : ℕ, a ≤ b → zfNat.{u} a ⊆ zfNat.{u} b := fun a b hab x hx => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hx)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hab)
    refine ⟨f, hf𝒟, zfNat (max n₁ n₂), zfNat_mem_omega (max n₁ n₂), fun n hnW hGe => ?_⟩
    have h1 := hLe₁ n hnW (fun x hx => hGe (hSubNat n₁ (max n₁ n₂) (le_max_left n₁ n₂) hx))
    have h2 := hLe₂ n hnW (fun x hx => hGe (hSubNat n₂ (max n₁ n₂) (le_max_right n₁ n₂) hx))
    exact fun x hx => h2 (h1 hx)

/-- Diagonal-agreement counting bound: if `i, j : Fin m → ℕ` have `j` injective and disjoint from
the range of `i`, and all values are `< N`, then at most `2^(N - m)` binary strings of length `N`
satisfy `v(i r) = v(j r)` for all `r : Fin m`. -/
private theorem rnd_diag_density_le {m N : ℕ} (i j : Fin m → ℕ)
    (hiLt : ∀ r : Fin m, i r < N) (hjLt : ∀ r : Fin m, j r < N)
    (hjInj : Function.Injective j) (hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂) :
    ((Finset.univ.filter fun v : Fin N → Bool =>
        ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩).card : ℝ) / (2 : ℝ) ^ N ≤
      1 / (2 : ℝ) ^ m := by
  let EqFin := Finset.univ.filter fun v : Fin N → Bool =>
    ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
  let J : Finset (Fin N) := Finset.univ.image fun r : Fin m => (⟨j r, hjLt r⟩ : Fin N)
  have hJCard : J.card = m := by
    rw [Finset.card_image_of_injective _ (fun r₁ r₂ h => hjInj (congrArg Fin.val h)),
      Finset.card_univ, Fintype.card_fin]
  let K : Finset (Fin N) := Finset.univ \ J
  have hKAdd : K.card + m = N := by
    have h1 := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ J)
    rw [Finset.card_univ, Fintype.card_fin, hJCard] at h1
    exact h1
  let φ : (Fin N → Bool) → ({ k : Fin N // k ∈ K } → Bool) := fun v k => v k.val
  have hInjOn : Set.InjOn φ (EqFin : Set (Fin N → Bool)) := by
    intro v₁ hv₁ v₂ hv₂ hEq
    have hv₁' := (Finset.mem_filter.mp hv₁).2
    have hv₂' := (Finset.mem_filter.mp hv₂).2
    funext t
    by_cases htK : t ∈ K
    · exact congrFun hEq ⟨t, htK⟩
    · have htJ : t ∈ J := by
        by_contra hNotJ
        exact htK (Finset.mem_sdiff.mpr ⟨Finset.mem_univ t, hNotJ⟩)
      obtain ⟨r, _, rfl⟩ := Finset.mem_image.mp htJ
      have hiK : (⟨i r, hiLt r⟩ : Fin N) ∈ K := by
        refine Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, fun hMem => ?_⟩
        obtain ⟨r', _, hEq'⟩ := Finset.mem_image.mp hMem
        exact hDisj r r' (congrArg Fin.val hEq').symm
      rw [← hv₁' r, ← hv₂' r]
      exact congrFun hEq ⟨⟨i r, hiLt r⟩, hiK⟩
  have hCardLe : EqFin.card ≤ 2 ^ K.card := by
    have h1 : EqFin.card ≤ (Finset.univ : Finset ({ k : Fin N // k ∈ K } → Bool)).card :=
      Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) hInjOn
    rw [Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_coe] at h1
    exact h1
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  calc (EqFin.card : ℝ) * (2 : ℝ) ^ m
      ≤ ((2 ^ K.card : ℕ) : ℝ) * (2 : ℝ) ^ m := by
        gcongr
    _ = (2 : ℝ) ^ (K.card + m) := by push_cast; rw [pow_add]
    _ = (2 : ℝ) ^ N := by rw [hKAdd]

/-- Helper for `rnd_diff_dense`: extends the support injection `e₀` to an injection `e : ω ↪ κ`
whose range covers `ran e₀ ∪ {π(α, n) | n ∈ ω} ∪ {π(β, n) | n ∈ ω}`. -/
private theorem rnd_diff_extend_support {κ π α β e₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ)
    (he₀M : e₀ ∈ M) (he₀Inj : IsInjection ZFSet.omega.{u} κ e₀)
    (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀) :
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧
      ∀ γ ∈ κ, (γ = α ∨ γ = β) → ∀ n : ℕ,
        apply π (ZFSet.pair γ (zfNat.{u} n)) ∈ ran e := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hκM hW
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  have hβM : β ∈ M := TransitiveModel.trans hκM hβκ
  let U := ZFSet.sep (fun x =>
      (∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e₀) ∨
      (∃ n ∈ ZFSet.omega.{u}, ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
        (pr = ZFSet.pair α n ∨ pr = ZFSet.pair β n) ∧ ZFSet.pair pr x ∈ π)) κ
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ ρ 2) ∨
        (∃ n ∈ ρ 1, ∃ pr ∈ ρ 3, (pr = ZFSet.pair (ρ 4) n ∨ pr = ZFSet.pair (ρ 5) n) ∧
          ZFSet.pair pr (ρ 0) ∈ ρ 6)) :=
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).or
        (PureDelta0.bex 1 (PureDelta0.bex 4 (((PureDelta0.isPair 6 1 0).or
          (PureDelta0.isPair 7 1 0)).and (PureDelta0.pair_mem 0 2 8))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, e₀, ZFSet.prod κ ZFSet.omega.{u}, α, β, π]
      (by simp [hW, he₀M, hκWM, hαM, hβM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hUCnt : IsCountableIn M U := by
    let ranE0 := ran e₀
    have hRan0M : ranE0 ∈ M := ran_mem he₀M
    have hRan0Cnt : IsCountableIn M ranE0 := by
      let invE := ZFSet.sep (fun q => ∃ x ∈ ranE0, ∃ i ∈ ZFSet.omega.{u},
        q = ZFSet.pair x i ∧ ZFSet.pair i x ∈ e₀) (ZFSet.prod ranE0 ZFSet.omega.{u})
      have hInvM : invE ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ i ∈ ρ 2, ρ 0 = ZFSet.pair x i ∧ ZFSet.pair i x ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 0 1 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [ranE0, ZFSet.omega.{u}, e₀]
          (by simp [hRan0M, hW, he₀M])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hRan0M hW)
      refine ⟨invE, hInvM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ i _ h1 h2 => ?_⟩
      · obtain ⟨i, hix⟩ := mem_ran.mp hx
        have hiW := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1
        refine ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hiW⟩, x, hx, i, hiW, rfl, hix⟩,
          fun i' hi' => ?_⟩
        obtain ⟨_, _, _, i'', hi'', hEq, hi''x⟩ := ZFSet.mem_sep.mp hi'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact he₀Inj.2 i' hi'' i hiW x (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2 hi''x hix
      · obtain ⟨_, _, _, _, _, hEq1, h1e⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hEq2, h2e⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        exact (apply_eq_of_mem (isFunction_of_isFunc he₀Inj.1) h1e).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc he₀Inj.1) h2e)
    let ASet := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
      ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair α n ∧ ZFSet.pair pr x ∈ π) κ
    let BSet := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
      ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair β n ∧ ZFSet.pair pr x ∈ π) κ
    have hMkSet : ∀ γ ∈ κ, ∀ S, S = ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
        ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) κ →
        S ∈ M ∧ IsCountableIn M S := by
      intro γ hγκ S rfl
      have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
      have hSM : ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
          ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
            pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) κ ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ pr ∈ ρ 2, pr = ZFSet.pair (ρ 3) n ∧ ZFSet.pair pr (ρ 0) ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
            (PureDelta0.pair_mem 0 2 6)))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, γ, π]
          (by simp [hW, hκWM, hγM, hπM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκM
      let f := ZFSet.sep (fun q => ∃ x ∈ κ, ∃ n ∈ ZFSet.omega.{u},
        q = ZFSet.pair x n ∧ ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
          pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) (ZFSet.prod κ ZFSet.omega.{u})
      have hfM : f ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair x n ∧
              ∃ pr ∈ ρ 3, pr = ZFSet.pair (ρ 4) n ∧ ZFSet.pair pr x ∈ ρ 5) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.isPair 7 1 0).and (PureDelta0.pair_mem 0 2 8)))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [κ, ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, γ, π]
          (by simp [hκM, hW, hκWM, hγM, hπM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκWM
      refine ⟨hSM, f, hfM, ⟨fun q hq => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ n _ h1 h2 => ?_⟩
      · obtain ⟨_, x, hxκ, n, hnW, rfl, pr, hpr, hprEq, hprx⟩ := ZFSet.mem_sep.mp hq
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hprEq, hprx⟩, hnW⟩
      · obtain ⟨hxκ, n, hnW, pr, hpr, rfl, hprx⟩ := ZFSet.mem_sep.mp hx
        refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxκ, hnW⟩, x, hxκ, n, hnW, rfl,
          _, hpr, rfl, hprx⟩, fun n' hn' => ?_⟩
        obtain ⟨_, _, _, n'', hn'', hEq, pr', hpr', rfl, hprx'⟩ := ZFSet.mem_sep.mp hn'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp (hπInj.2 _ hpr _ hpr' x hxκ hprx hprx')).2.symm
      · obtain ⟨_, _, _, _, _, hEq1, pr₁, hpr₁, rfl, h1π⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hEq2, pr₂, hpr₂, rfl, h2π⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) h1π).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) h2π)
    obtain ⟨hAM, hACnt⟩ := hMkSet α hακ ASet rfl
    obtain ⟨hBM, hBCnt⟩ := hMkSet β hβκ BSet rfl
    have hABCnt := isCountableIn_union hAM hBM hACnt hBCnt
    have hAllM := TransitiveModel.union_mem hRan0M (TransitiveModel.union_mem hAM hBM)
    have hAllCnt := isCountableIn_union hRan0M (TransitiveModel.union_mem hAM hBM) hRan0Cnt hABCnt
    have hUSub : U ⊆ ranE0 ∪ (ASet ∪ BSet) := fun x hx => by
      obtain ⟨hxκ, (⟨i, _, hix⟩ | ⟨n, hnW, pr, hpr, (hEq | hEq), hprx⟩)⟩ := ZFSet.mem_sep.mp hx
      · exact ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨i, hix⟩))
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hEq, hprx⟩))))
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inr (ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hEq, hprx⟩))))
    exact hasInjectionIn_trans hUM hAllM hW (hasInjectionIn_of_subset hUM hUSub) hAllCnt
  have hRan0SubU : ran e₀ ⊆ U := fun x hx => by
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2,
      Or.inl ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1, hix⟩⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => hRan0SubU (hCov₀ hx)) ZFSet.sep_subset hUCnt
  refine ⟨e, heFuns, heInj, hRanE ▸ hRan0SubU, fun γ hγκ hγ n => ?_⟩
  have hpr : ZFSet.pair γ (zfNat.{u} n) ∈ ZFSet.prod κ ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨hγκ, zfNat_mem_omega n⟩
  have hxκ : apply π (ZFSet.pair γ (zfNat.{u} n)) ∈ κ := apply_mem_codomain hπInj.1 hpr
  have hprx := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpr)
  rw [hRanE]
  exact ZFSet.mem_sep.mpr ⟨hxκ, Or.inr ⟨zfNat n, zfNat_mem_omega n, _, hpr,
    hγ.elim (fun h => Or.inl (by rw [h])) (fun h => Or.inr (by rw [h])), hprx⟩⟩

/-- Measure pigeonhole for `rnd_diff_dense`: if `S` is a tree with `1 / 2^m < rndMeas S` (`m > 0`)
and `i, j : Fin m → ℕ` have `j` injective and disjoint from the range of `i`, then for some `r`,
either the subtree forbidding `(i r, 0), (j r, 1)` or the subtree forbidding `(i r, 1), (j r, 0)`
has strictly positive measure. -/
private theorem rnd_exists_disagree_tree_pos {S : ZFSet.{u}} {m : ℕ} (hmPos : 0 < m)
    (hSPr : rndIsPrunedTree S) (hPowLt : 1 / (2 : ℝ) ^ m < rndMeas S)
    (i j : Fin m → ℕ) (hjInj : Function.Injective j) (hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂) :
    ∃ r : Fin m,
      0 < rndMeas (ZFSet.sep (fun s =>
            ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
            ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S) ∨
      0 < rndMeas (ZFSet.sep (fun s =>
            ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
            ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S) := by
  let D10 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S
  let D01 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S
  have hDTree : ∀ k₁ k₂ b₁ b₂ : ℕ, rndIsTree (ZFSet.sep (fun s =>
      ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
      ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S) := fun k₁ k₂ b₁ b₂ =>
    ⟨fun s hs => hSPr.1.1 (ZFSet.sep_subset hs), fun s hs len hlen hSub => by
      obtain ⟨hsS, h1, h2⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨hSPr.1.2 s hsS len hlen hSub,
        fun h => h1 (ZFSet.sep_subset h), fun h => h2 (ZFSet.sep_subset h)⟩⟩
  by_contra hAllZero
  push Not at hAllZero
  have hZero : ∀ r : Fin m, rndMeas (D10 r) = 0 ∧ rndMeas (D01 r) = 0 := fun r =>
    ⟨le_antisymm (hAllZero r).1 (rndMeas_nonneg _),
     le_antisymm (hAllZero r).2 (rndMeas_nonneg _)⟩
  let ε := (rndMeas S - 1 / (2 : ℝ) ^ m) / (2 * (m : ℝ))
  have hεPos : 0 < ε := by
    have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
    have hNum : 0 < rndMeas S - 1 / (2 : ℝ) ^ m := by linarith
    positivity
  have hN1 : ∀ r : Fin m, ∃ N1, rndDensity (D10 r) N1 < ε := fun r =>
    exists_rndDensity_lt ((hZero r).1.symm ▸ hεPos)
  have hN2 : ∀ r : Fin m, ∃ N2, rndDensity (D01 r) N2 < ε := fun r =>
    exists_rndDensity_lt ((hZero r).2.symm ▸ hεPos)
  let N1 : Fin m → ℕ := fun r => Classical.choose (hN1 r)
  let N2 : Fin m → ℕ := fun r => Classical.choose (hN2 r)
  let N := max (Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1)
    (max (Finset.univ.sup N1) (Finset.univ.sup N2))
  have hiLt : ∀ r : Fin m, i r < N := fun r => by
    have h1 : i r ≤ max (i r) (j r) := le_max_left _ _
    have h2 : max (i r) (j r) ≤ Finset.univ.sup (fun r : Fin m => max (i r) (j r)) :=
      Finset.le_sup (f := fun r : Fin m => max (i r) (j r)) (Finset.mem_univ r)
    have h3 : Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1 ≤ N := le_max_left _ _
    omega
  have hjLt : ∀ r : Fin m, j r < N := fun r => by
    have h1 : j r ≤ max (i r) (j r) := le_max_right _ _
    have h2 : max (i r) (j r) ≤ Finset.univ.sup (fun r : Fin m => max (i r) (j r)) :=
      Finset.le_sup (f := fun r : Fin m => max (i r) (j r)) (Finset.mem_univ r)
    have h3 : Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1 ≤ N := le_max_left _ _
    omega
  let EqFin := Finset.univ.filter fun v : Fin N → Bool =>
    ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
  have hCov : rndLevelSet S N ⊆ EqFin ∪
      Finset.univ.biUnion (fun r : Fin m => rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N) := by
    intro v hv
    by_cases hEqAll : ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ v, hEqAll⟩)
    · push Not at hEqAll
      obtain ⟨r, hrNe⟩ := hEqAll
      refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨r, Finset.mem_univ r, ?_⟩)
      have hNotPair : ∀ (k : Fin N) (b : Bool), v k ≠ b →
          ZFSet.pair (zfNat.{u} k.val) (if b then zfNat.{u} 1 else zfNat.{u} 0) ∉
            rndOfFinBool.{u} v := by
        intro k b hNeB hMem
        obtain ⟨k', hkEq, hbEq⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hMem
        have hkSame : k' = k := Fin.ext (zfNat_injective hkEq).symm
        subst hkSame
        cases hvk : v k' <;> cases hb : b
        · exact hNeB (hvk.trans hb.symm)
        · rw [hvk, hb] at hbEq; exact Nat.one_ne_zero (zfNat_injective hbEq)
        · rw [hvk, hb] at hbEq; exact Nat.zero_ne_one (zfNat_injective hbEq)
        · exact hNeB (hvk.trans hb.symm)
      cases hvi : v ⟨i r, hiLt r⟩ <;> cases hvj : v ⟨j r, hjLt r⟩
      · exact (hrNe (hvi.trans hvj.symm)).elim
      · refine Finset.mem_union_right _ (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr
          ⟨mem_rndLevelSet.mp hv, ?_, ?_⟩))
        · simpa only [↓reduceIte] using hNotPair ⟨i r, hiLt r⟩ true (by rw [hvi]; decide)
        · simpa using hNotPair ⟨j r, hjLt r⟩ false (by rw [hvj]; decide)
      · refine Finset.mem_union_left _ (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr
          ⟨mem_rndLevelSet.mp hv, ?_, ?_⟩))
        · simpa using hNotPair ⟨i r, hiLt r⟩ false (by rw [hvi]; decide)
        · simpa only [↓reduceIte] using hNotPair ⟨j r, hjLt r⟩ true (by rw [hvj]; decide)
      · exact (hrNe (hvi.trans hvj.symm)).elim
  have hCard : (rndLevelSet S N).card ≤ EqFin.card +
      ∑ r : Fin m, ((rndLevelSet (D10 r) N).card + (rndLevelSet (D01 r) N).card) := by
    calc (rndLevelSet S N).card
        ≤ (EqFin ∪ Finset.univ.biUnion fun r : Fin m =>
            rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card := Finset.card_le_card hCov
      _ ≤ EqFin.card + (Finset.univ.biUnion fun r : Fin m =>
            rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card := Finset.card_union_le _ _
      _ ≤ EqFin.card + ∑ r : Fin m, (rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card :=
            Nat.add_le_add_left Finset.card_biUnion_le _
      _ ≤ EqFin.card + ∑ r : Fin m, ((rndLevelSet (D10 r) N).card +
            (rndLevelSet (D01 r) N).card) :=
            Nat.add_le_add_left (Finset.sum_le_sum fun r _ => Finset.card_union_le _ _) _
  have hCast : ((rndLevelSet S N).card : ℝ) ≤ (EqFin.card : ℝ) +
      ∑ r : Fin m, (((rndLevelSet (D10 r) N).card : ℝ) + ((rndLevelSet (D01 r) N).card : ℝ)) := by
    have hC := (Nat.cast_le (α := ℝ)).mpr hCard; push_cast at hC; exact hC
  have hDens : rndDensity S N ≤ (EqFin.card : ℝ) / (2 : ℝ) ^ N +
      ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N) := by
    have hDiv := div_le_div_of_nonneg_right hCast (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ N)
    rw [add_div, Finset.sum_div] at hDiv
    refine le_trans hDiv (add_le_add (le_refl _) (le_of_eq (Finset.sum_congr rfl fun r _ => ?_)))
    unfold rndDensity; rw [add_div]
  have hSumLt : ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N) <
      rndMeas S - 1 / (2 : ℝ) ^ m := by
    have hTerm : ∀ r : Fin m, rndDensity (D10 r) N + rndDensity (D01 r) N < 2 * ε := fun r => by
      have h1 : rndDensity (D10 r) N < ε := lt_of_le_of_lt
        (rndDensity_antitone (hDTree (i r) (j r) 0 1)
          (le_trans (Finset.le_sup (Finset.mem_univ r))
            (le_trans (le_max_left _ _) (le_max_right _ _))))
        (Classical.choose_spec (hN1 r))
      have h2 : rndDensity (D01 r) N < ε := lt_of_le_of_lt
        (rndDensity_antitone (hDTree (i r) (j r) 1 0)
          (le_trans (Finset.le_sup (Finset.mem_univ r))
            (le_trans (le_max_right _ _) (le_max_right _ _))))
        (Classical.choose_spec (hN2 r))
      linarith
    have hNonempty : (Finset.univ : Finset (Fin m)).Nonempty := ⟨⟨0, hmPos⟩, Finset.mem_univ _⟩
    calc ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N)
        < ∑ _r : Fin m, (2 * ε) := Finset.sum_lt_sum_of_nonempty hNonempty fun r _ => hTerm r
      _ = (m : ℝ) * (2 * ε) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      _ = rndMeas S - 1 / (2 : ℝ) ^ m := by
        dsimp only [ε]; have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
        field_simp
  have hDiag := rnd_diag_density_le i j hiLt hjLt hjInj hDisj
  have hSM_le := rndMeas_le_density S N
  linarith

/-- Density lemma for separating two generic random reals `α ≠ β`: below any condition `p₀ ∈ P`,
there is an extension `(e, Q) ≤ p₀` that forces opposite bits at `π(α, n)` and `π(β, n)` for some
`n ∈ ω`. -/
private theorem rnd_diff_dense {κ π α β p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ) (hNe : α ≠ β)
    (hp₀ : p₀ ∈ (randomPoset M κ hκM hωκ).P) :
    let poset := randomPoset M κ hκM hωκ
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      ∃ Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair e Q ∈ poset.P ∧ poset.Le (ZFSet.pair e Q) p₀ ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ZFSet.pair i (apply π (ZFSet.pair α n)) ∈ e ∧
          ZFSet.pair j (apply π (ZFSet.pair β n)) ∈ e ∧
          ((∀ s ∈ Q, ZFSet.pair i (zfNat.{u} 0) ∉ s ∧ ZFSet.pair j (zfNat.{u} 1) ∉ s) ∨
           (∀ s ∈ Q, ZFSet.pair i (zfNat.{u} 1) ∉ s ∧ ZFSet.pair j (zfNat.{u} 0) ∉ s)) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  obtain ⟨e, heFuns, heInj, hRan0Sub, hCovAB⟩ :=
    rnd_diff_extend_support hκM hπM hπInj hακ hβκ he₀M he₀Inj hCov₀
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  let S := rndPullbackTree e₀ e T₀
  have hSM : S ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hSPr : rndIsPrunedTree S := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hSPos : 0 < rndMeas S := by
    rw [rndMeas_rndPullbackTree he₀Inj heInj hRan0Sub hPr₀]; exact hPos₀
  obtain ⟨m, hmGt⟩ := exists_nat_gt (1 / rndMeas S)
  have hmPos : 0 < m := by
    by_contra hm0; push Not at hm0
    have hmEq : m = 0 := Nat.eq_zero_of_le_zero hm0
    rw [hmEq, Nat.cast_zero] at hmGt
    have : (0 : ℝ) < 1 / rndMeas S := by positivity
    linarith
  have hPowLt : 1 / (2 : ℝ) ^ m < rndMeas S := by
    have h2m : (m : ℝ) < (2 : ℝ) ^ m := by exact_mod_cast Nat.lt_two_pow_self
    have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
    have h1 : 1 / (2 : ℝ) ^ m < 1 / (m : ℝ) :=
      div_lt_div_of_pos_left one_pos hmRPos h2m
    have h2 : 1 / (m : ℝ) < rndMeas S := (div_lt_iff₀ hmRPos).mpr (by
      have := (div_lt_iff₀ hSPos).mp hmGt; linarith)
    exact lt_trans h1 h2
  have hExIdx : ∀ γ ∈ κ, (γ = α ∨ γ = β) → ∀ r : Fin m,
      ∃ k : ℕ, ZFSet.pair (zfNat.{u} k) (apply π (ZFSet.pair γ (zfNat.{u} r.val))) ∈ e := by
    intro γ hγκ hγ r
    obtain ⟨kW, hkW⟩ := mem_ran.mp (hCovAB γ hγκ hγ r.val)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hkW)).1
    exact ⟨k, hkW⟩
  let i : Fin m → ℕ := fun r => Classical.choose (hExIdx α hακ (Or.inl rfl) r)
  let j : Fin m → ℕ := fun r => Classical.choose (hExIdx β hβκ (Or.inr rfl) r)
  have hiSpec : ∀ r, ZFSet.pair (zfNat.{u} (i r)) (apply π (ZFSet.pair α (zfNat.{u} r.val))) ∈ e :=
    fun r => Classical.choose_spec (hExIdx α hακ (Or.inl rfl) r)
  have hjSpec : ∀ r, ZFSet.pair (zfNat.{u} (j r)) (apply π (ZFSet.pair β (zfNat.{u} r.val))) ∈ e :=
    fun r => Classical.choose_spec (hExIdx β hβκ (Or.inr rfl) r)
  have hjInj : Function.Injective j := fun r₁ r₂ hEq => by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₁)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₂)
    have hVal : apply π (ZFSet.pair β (zfNat.{u} r₁.val)) =
        apply π (ZFSet.pair β (zfNat.{u} r₂.val)) := by rw [← h1, hEq, h2]
    have hPair := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₁.val⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₂.val⟩) hVal
    exact Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hPair).2)
  have hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂ := fun r₁ r₂ hEq => by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hiSpec r₁)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₂)
    have hVal : apply π (ZFSet.pair α (zfNat.{u} r₁.val)) =
        apply π (ZFSet.pair β (zfNat.{u} r₂.val)) := by rw [← h1, hEq, h2]
    have hPair := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r₁.val⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₂.val⟩) hVal
    exact hNe (ZFSet.pair_inj.mp hPair).1
  let D10 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S
  let D01 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S
  have hDMem : ∀ k₁ k₂ b₁ b₂ : ℕ,
      ZFSet.sep (fun s => ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
        ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S ∈ M := fun k₁ k₂ b₁ b₂ => by
    have hk₁M : zfNat.{u} k₁ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k₁)
    have hk₂M : zfNat.{u} k₂ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k₂)
    have hb₁M : zfNat.{u} b₁ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega b₁)
    have hb₂M : zfNat.{u} b₂ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega b₂)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ¬ (ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 0) ∧ ¬ (ZFSet.pair (ρ 3) (ρ 4) ∈ ρ 0)) :=
      (PureDelta0.pair_mem 1 2 0).not.and (PureDelta0.pair_mem 3 4 0).not
    have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k₁, zfNat.{u} b₁, zfNat.{u} k₂, zfNat.{u} b₂]
      (by simp [hk₁M, hb₁M, hk₂M, hb₂M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hSM
  have hDTree : ∀ k₁ k₂ b₁ b₂ : ℕ, rndIsTree (ZFSet.sep (fun s =>
      ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
      ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S) := fun k₁ k₂ b₁ b₂ =>
    ⟨fun s hs => hSPr.1.1 (ZFSet.sep_subset hs), fun s hs len hlen hSub => by
      obtain ⟨hsS, h1, h2⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨hSPr.1.2 s hsS len hlen hSub,
        fun h => h1 (ZFSet.sep_subset h), fun h => h2 (ZFSet.sep_subset h)⟩⟩
  obtain ⟨r, hPos⟩ := rnd_exists_disagree_tree_pos hmPos hSPr hPowLt i j hjInj hDisj
  rcases hPos with hPos10 | hPos01
  · let Q := rndPrune (D10 r)
    have hQM : Q ∈ M := rndPrune_mem (hDMem (i r) (j r) 0 1)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos (hDTree (i r) (j r) 0 1) hPos10
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune (hDTree (i r) (j r) 0 1)]; exact hPos10
    have hQPow : Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, Q, hQPow, rfl, heInj, fun x hx => hRan0Sub (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0Sub, fun s hs =>
        ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
    exact ⟨e, heFuns, Q, hQPow, hQP, hQLe, zfNat r.val, zfNat_mem_omega r.val,
      zfNat (i r), zfNat_mem_omega (i r), zfNat (j r), zfNat_mem_omega (j r),
      hiSpec r, hjSpec r, Or.inl fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩
  · let Q := rndPrune (D01 r)
    have hQM : Q ∈ M := rndPrune_mem (hDMem (i r) (j r) 1 0)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos (hDTree (i r) (j r) 1 0) hPos01
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune (hDTree (i r) (j r) 1 0)]; exact hPos01
    have hQPow : Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, Q, hQPow, rfl, heInj, fun x hx => hRan0Sub (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0Sub, fun s hs =>
        ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
    exact ⟨e, heFuns, Q, hQPow, hQP, hQLe, zfNat r.val, zfNat_mem_omega r.val,
      zfNat (i r), zfNat_mem_omega (i r), zfNat (j r), zfNat_mem_omega (j r),
      hiSpec r, hjSpec r, Or.inr fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩

/-- Two compatible conditions in `randomPoset M κ` cannot force opposite bits at the same
coordinate `x ∈ κ`. -/
private theorem rnd_forces_bit_consistent {κ e₁ T₁ e₂ T₂ i j x : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hCompat : (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e₁ T₁) (ZFSet.pair e₂ T₂))
    (hi : i ∈ ZFSet.omega.{u}) (hj : j ∈ ZFSet.omega.{u})
    (hix : ZFSet.pair i x ∈ e₁) (hjx : ZFSet.pair j x ∈ e₂)
    (hForb0 : ∀ s ∈ T₁, ZFSet.pair i (zfNat.{u} 0) ∉ s)
    (hForb1 : ∀ s ∈ T₂, ZFSet.pair j (zfNat.{u} 1) ∉ s) : False := by
  obtain ⟨u, huP, huLe1, huLe2⟩ := hCompat
  obtain ⟨eu, _, Tu, _, rfl, heuInj, _, hPru, hPosu⟩ := (mem_randomPoset_P hκM hωκ).mp huP
  obtain ⟨_, _, hRan1, hSub1⟩ := (randomPoset_le_iff hκM hωκ).mp huLe1
  obtain ⟨_, _, hRan2, hSub2⟩ := (randomPoset_le_iff hκM hωκ).mp huLe2
  have hxRan1 : x ∈ ran e₁ := mem_ran.mpr ⟨i, hix⟩
  have hxRan2 : x ∈ ran e₂ := mem_ran.mpr ⟨j, hjx⟩
  obtain ⟨lW, hlx⟩ := mem_ran.mp (hRan1 hxRan1)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heuInj.1.1 hlx)).1
  have hDensPos : 0 < rndDensity Tu (l + 1) := lt_of_lt_of_le hPosu (rndMeas_le_density Tu (l + 1))
  have hCardPos : 0 < (rndLevelSet Tu (l + 1)).card := by
    by_contra h0; push Not at h0
    have hEq0 : (rndLevelSet Tu (l + 1)).card = 0 := Nat.eq_zero_of_le_zero h0
    unfold rndDensity at hDensPos; rw [hEq0, Nat.cast_zero, zero_div] at hDensPos
    exact lt_irrefl 0 hDensPos
  obtain ⟨v, hv⟩ := Finset.card_pos.mp hCardPos
  let t := rndOfFinBool.{u} v
  have htTu : t ∈ Tu := mem_rndLevelSet.mp hv
  have hDomT : dom t = zfNat.{u} (l + 1) := (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).2
  have hlDom : zfNat.{u} l ∈ dom t := hDomT.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self l)
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hj
  have hMemBit : ∀ b : Bool, v ⟨l, Nat.lt_succ_self l⟩ = b →
      ZFSet.pair (zfNat.{u} l) (if b then zfNat.{u} 1 else zfNat.{u} 0) ∈ t := fun b hb =>
    (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨l, Nat.lt_succ_self l⟩, rfl, by rw [hb]; rfl⟩
  cases hvl : v ⟨l, Nat.lt_succ_self l⟩
  · have ht0 : ZFSet.pair (zfNat.{u} l) (zfNat.{u} 0) ∈ t := by simpa using hMemBit false hvl
    obtain ⟨s₁, hs₁T, _, hs₁Rel⟩ :=
      (ZFSet.mem_sep.mp (hSub1 htTu)).2 (zfNat (iv + 1)) (zfNat_mem_omega (iv + 1))
    exact hForb0 s₁ hs₁T (hs₁Rel (zfNat l) hlDom (zfNat iv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self iv))
      x hxRan1 hlx hix (zfNat 0) (zfNat_mem_iff.mpr (by omega)) ht0)
  · have ht1 : ZFSet.pair (zfNat.{u} l) (zfNat.{u} 1) ∈ t := by simpa using hMemBit true hvl
    obtain ⟨s₂, hs₂T, _, hs₂Rel⟩ :=
      (ZFSet.mem_sep.mp (hSub2 htTu)).2 (zfNat (jv + 1)) (zfNat_mem_omega (jv + 1))
    exact hForb1 s₂ hs₂T (hs₂Rel (zfNat l) hlDom (zfNat jv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self jv))
      x hxRan2 hlx hjx (zfNat 1) (zfNat_mem_iff.mpr (by omega)) ht1)

/-- **`randomPoset M κ` adds `κ` distinct random reals**: if `κ × ω` injects into `κ` in `M`, then
`κ` injects into `𝒫^{M[G]}(ω)` in any generic extension `M[G]` by `randomPoset M κ`. -/
theorem randomPoset_adds_kappa_reals (M : CTM.{u}) {κ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let MG := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  dsimp only
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hFunsM : TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ ∈ M.carrier :=
    TransitiveModel.funsIn_mem (M := M.carrier) hWM hκM
  have hPowBM : TransitiveModel.powersetIn M.carrier rndBinSeqs.{u} ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (M := M.carrier) hBM
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hκM hWM
  have h0M : zfNat.{u} 0 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  obtain ⟨π, hπM, hπInj⟩ := hProdInj
  let GSet := genericSet poset G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ GSet ↔ p ∈ G := fun _ => mem_genericSet hG.subset
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem (M := MG)
  have hPowWMG : TransitiveModel.powersetIn MG ZFSet.omega.{u} ∈ MG :=
    TransitiveModel.powersetIn_mem (M := MG) hWMG
  let realOf (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
            ∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s)) ZFSet.omega.{u}
  have hRealPow : ∀ α ∈ κ, realOf α ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u} := by
    intro α hακ
    have hαMG : α ∈ MG := hSubMG (TransitiveModel.trans (M := M.carrier) hκM hακ)
    have hRealMG : realOf α ∈ MG := by
      have : TransitiveModel MG := (M.extend poset hG).model
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ e ∈ ρ 2, ∃ T ∈ ρ 3, p = ZFSet.pair e T ∧
            ∃ i ∈ ρ 4, ∃ pa ∈ ρ 5, pa = ZFSet.pair (ρ 6) (ρ 0) ∧
              ∃ x ∈ ρ 7, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
                ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 11 5 0).and
            (PureDelta0.bex 12 ((PureDelta0.pair_mem 1 0 14).and ((PureDelta0.pair_mem 2 0 4).and
              (PureDelta0.ball 3 (PureDelta0.pair_mem 3 16 0).not))))))))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [GSet, TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
          TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
          ZFSet.prod κ ZFSet.omega.{u}, α, κ, π, zfNat.{u} 0]
        (by simp [hGSetMG, hSubMG hFunsM, hSubMG hPowBM, hWMG, hSubMG hκWM, hαMG, hSubMG hκM,
          hSubMG hπM, hSubMG h0M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hWMG
    exact (TransitiveModel.mem_powersetIn (M := MG) hWMG).mpr ⟨hRealMG, ZFSet.sep_subset⟩
  let R := ZFSet.sep (fun pr =>
    ∃ α ∈ κ, ∃ r ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u}, pr = ZFSet.pair α r ∧
      ∀ n ∈ ZFSet.omega.{u}, (n ∈ r ↔
        ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
          ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
            ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
              ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
                ∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s)))
    (ZFSet.prod κ (TransitiveModel.powersetIn MG ZFSet.omega.{u}))
  have hRMG : R ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∀ n ∈ ρ 3, (n ∈ r ↔
            ∃ p ∈ ρ 4, ∃ e ∈ ρ 5, ∃ T ∈ ρ 6, p = ZFSet.pair e T ∧
              ∃ i ∈ ρ 3, ∃ pa ∈ ρ 7, pa = ZFSet.pair α n ∧
                ∃ x ∈ ρ 1, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
                  ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 9 (PureDelta0.bex 14 ((PureDelta0.isPair 7 5 0).and
              (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 17).and ((PureDelta0.pair_mem 2 0 4).and
                (PureDelta0.ball 3 (PureDelta0.pair_mem 3 19 0).not)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG ZFSet.omega.{u}, ZFSet.omega.{u}, GSet,
        TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u},
        ZFSet.prod κ ZFSet.omega.{u}, π, zfNat.{u} 0]
      (by simp [hSubMG hκM, hPowWMG, hWMG, hGSetMG, hSubMG hFunsM, hSubMG hPowBM, hSubMG hκWM,
        hSubMG hπM, hSubMG h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (hSubMG hκM) hPowWMG)
  have hRChar : ∀ α ∈ κ, ∀ r, ZFSet.pair α r ∈ R ↔ r = realOf α := by
    intro α hακ r
    constructor
    · intro hMem
      obtain ⟨_, α', _, r', hr'Pow, hEq, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hr'Sub : r ⊆ ZFSet.omega.{u} :=
        ((TransitiveModel.mem_powersetIn (M := MG) hWMG).mp hr'Pow).2
      ext n
      rw [ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hr'Sub hn, (hIff n (hr'Sub hn)).mp hn⟩, fun ⟨hnW, h⟩ => (hIff n hnW).mpr h⟩
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hακ, hRealPow α hακ⟩,
        α, hακ, realOf α, hRealPow α hακ, rfl, fun n hnW => ?_⟩
      simp only [realOf, ZFSet.mem_sep, hnW, true_and]
  refine ⟨R, hRMG, ⟨ZFSet.sep_subset, fun α hακ => ⟨realOf α, (hRChar α hακ _).mpr rfl,
    fun r hr => (hRChar α hακ r).mp hr⟩⟩, fun α hακ β hβκ r _ hαr hβr => ?_⟩
  have hRealEq : realOf α = realOf β :=
    ((hRChar α hακ r).mp hαr).symm.trans ((hRChar β hβκ r).mp hβr)
  by_contra hNe
  -- Meet the dense separating set `D_{α,β} ∈ M.carrier`.
  let D := ZFSet.sep (fun p =>
    ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ pb ∈ ZFSet.prod κ ZFSet.omega.{u}, pb = ZFSet.pair β n ∧
          ∃ xa ∈ κ, ZFSet.pair pa xa ∈ π ∧ ZFSet.pair i xa ∈ e ∧
          ∃ xb ∈ κ, ZFSet.pair pb xb ∈ π ∧ ZFSet.pair j xb ∈ e ∧
          ((∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s) ∧ ¬ (ZFSet.pair j (zfNat.{u} 1) ∈ s)) ∨
           (∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 1) ∈ s) ∧ ¬ (ZFSet.pair j (zfNat.{u} 0) ∈ s))))
    poset.P
  have hDM : D ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
    have hβM : β ∈ M.carrier := TransitiveModel.trans hκM hβκ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∃ n ∈ ρ 3, ∃ i ∈ ρ 3, ∃ j ∈ ρ 3,
            ∃ pa ∈ ρ 4, pa = ZFSet.pair (ρ 5) n ∧
            ∃ pb ∈ ρ 4, pb = ZFSet.pair (ρ 6) n ∧
            ∃ xa ∈ ρ 7, ZFSet.pair pa xa ∈ ρ 8 ∧ ZFSet.pair i xa ∈ e ∧
            ∃ xb ∈ ρ 7, ZFSet.pair pb xb ∈ ρ 8 ∧ ZFSet.pair j xb ∈ e ∧
            ((∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s) ∧ ¬ (ZFSet.pair j (ρ 10) ∈ s)) ∨
             (∀ s ∈ T, ¬ (ZFSet.pair i (ρ 10) ∈ s) ∧ ¬ (ZFSet.pair j (ρ 9) ∈ s)))) :=
      let pDisj :=
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 19 0).not.and
          (PureDelta0.pair_mem 5 20 0).not)).or
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 20 0).not.and
          (PureDelta0.pair_mem 5 19 0).not))
      let pXb := PureDelta0.bex 15 ((PureDelta0.pair_mem 2 0 17).and
        ((PureDelta0.pair_mem 4 0 8).and pDisj))
      let pXa := PureDelta0.bex 14 ((PureDelta0.pair_mem 2 0 16).and
        ((PureDelta0.pair_mem 4 0 7).and pXb))
      let pPb := PureDelta0.bex 10 ((PureDelta0.isPair 13 4 0).and pXa)
      let pPa := PureDelta0.bex 9 ((PureDelta0.isPair 11 3 0).and pPb)
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 7 pPa)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
        ZFSet.prod κ ZFSet.omega.{u}, α, β, κ, π, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hFunsM, hPowBM, hWM, hκWM, hαM, hβM, hκM, hπM, h0M, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p₀ hp₀
    have : TransitiveModel M.carrier := M.model
    obtain ⟨e, heF, Q, hQPow, hQP, hQLe, n, hnW, i, hiW, j, hjW, hix, hjx, hDisj⟩ :=
      rnd_diff_dense hκM hωκ hπM hπInj hακ hβκ hNe hp₀
    have hpa : ZFSet.pair α n ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hακ, hnW⟩
    have hpb : ZFSet.pair β n ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hβκ, hnW⟩
    refine ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, n, hnW, i, hiW, j, hjW,
      _, hpa, rfl, _, hpb, rfl,
      _, apply_mem_codomain hπInj.1 hpa,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa), hix,
      _, apply_mem_codomain hπInj.1 hpb,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpb), hjx,
      hDisj⟩, hQLe⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, e, heF, T, hTPow, rfl, n, hnW, i, hiW, j, hjW, pa, hpa, hpaEq, pb, hpb, hpbEq,
    xa, hxaκ, hpaπ, hix, xb, hxbκ, hpbπ, hjx, hCase⟩ := ZFSet.mem_sep.mp hpD
  rcases hCase with h10 | h01
  · have hnInA : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T, (hMemGSet _).mpr hpG,
      e, heF, T, hTPow, rfl, i, hiW, pa, hpa, hpaEq, xa, hxaκ, hpaπ, hix, fun s hs => (h10 s hs).1⟩
    have hnInB : n ∈ realOf β := hRealEq ▸ hnInA
    obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pb', _, hpb'Eq, xb', _, hpb'π, hiqx,
        hForb0⟩ := ZFSet.mem_sep.mp hnInB
    have hxbEq : xb' = xb := by
      have hSame : pb' = pb := hpb'Eq.trans hpbEq.symm
      exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) (hSame ▸ hpb'π)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hpbπ)
    exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
      (hG.toIsFilter.compat ((hMemGSet _).mp hqGSet) hpG) hiqW hjW (hxbEq ▸ hiqx) hjx
      hForb0 (fun s hs => (h10 s hs).2)
  · have hnInB : n ∈ realOf β := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T, (hMemGSet _).mpr hpG,
      e, heF, T, hTPow, rfl, j, hjW, pb, hpb, hpbEq, xb, hxbκ, hpbπ, hjx, fun s hs => (h01 s hs).2⟩
    have hnInA : n ∈ realOf α := hRealEq.symm ▸ hnInB
    obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pa', _, hpa'Eq, xa', _, hpa'π, hiqx,
        hForb0⟩ := ZFSet.mem_sep.mp hnInA
    have hxaEq : xa' = xa := by
      have hSame : pa' = pa := hpa'Eq.trans hpaEq.symm
      exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) (hSame ▸ hpa'π)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hpaπ)
    exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
      (hG.toIsFilter.compat ((hMemGSet _).mp hqGSet) hpG) hiqW hiW (hxaEq ▸ hiqx) hix
      hForb0 (fun s hs => (h01 s hs).1)

end RandomForcingTrees

/-! ### Model 9: Random-Real Extension `L[Random(ω₂)]` -/

/-- **Model 9 (`L[Random(ω₂)]`)**: forcing with `randomPoset` of length `ω₂` over `L ⊨ GCH` yields
a countable transitive model of ZFC separating `𝔡 = ℵ₁ < 𝔠 = ℵ₂` from both `L` (where `CH` holds)
and Cohen Model 2 `L[Add(ω, ω₂)]` (where `𝔟 = 𝔰 = ℵ₁ < 𝔡 = ℵ₂`):
- True: `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔡 = ℵ₁`, `𝔟 = ℵ₁`, `𝔰 = ℵ₁`, `𝔱 = ℵ₁`.
- False: `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔱 = 𝔠`, `𝔭 = 𝔠`, `MA(σ-centred)`, `MA(ℵ₁)`,
  `♢`. -/
theorem exists_ctm_model9_random_aleph2 :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  have hD1₀ : DominatingNumberEqAleph1In M₀.carrier := chIn_implies_dominatingNumberEqAleph1In hCH₀
  let κ := aleph2In M₀.carrier
  have hκM : κ ∈ M₀.carrier := aleph2In_mem
  have hωκ : ZFSet.omega.{u} ⊆ κ := omega_subset_alephNatIn 2
  let poset := randomPoset M₀.carrier κ hκM hωκ
  have hccc : HasCCC M₀.carrier poset := randomPoset_hasCCC (M := M₀.carrier) hκM hωκ
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    randomPoset_P_inj_aleph2_of_gch (M := M₀.carrier) hGCH
  have hProdInj : HasInjectionIn M₀.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ :=
    hasInjectionIn_infinite_ord_prod_omega hκM isOrdinal_aleph2In hωκ
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let MG := (M₀.extend poset hG).carrier
  have h2Eq : aleph2In MG = aleph2In M₀.carrier := ccc_aleph2In_eq M₀ poset hccc hG
  have hRealsGe : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    h2Eq.symm ▸ randomPoset_adds_kappa_reals M₀ hκM hωκ hProdInj hG
  obtain ⟨hRealsLe, hPow1Le, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ poset hccc hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨hRealsGe, hRealsLe⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (M := MG) (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1Le hRealsGe
  have hNotCH : ¬ CHIn MG := continuumEqAleph2In_implies_not_chIn hC2
  have hD1 : DominatingNumberEqAleph1In MG :=
    randomPoset_preserves_dominatingNumberEqAleph1 M₀ hκM hωκ hG hD1₀
  have hB1 : BoundingNumberEqAleph1In MG :=
    dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD1
  have hS1 : SplittingNumberEqAleph1In MG :=
    dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hD1
  have hT1 : TowerNumberEqAleph1In MG :=
    splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hS1
  have hNotTC : ¬ TowerNumberEqContinuumIn MG :=
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn MG := fun h =>
    hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn h)
  have hNotMASig : ¬ MartinAxiomSigmaCentredIn MG := fun h =>
    hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn h)
  have hNotMA1 : ¬ MartinAxiomAleph1In MG := fun h =>
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In h hD1
  have hNotDiam : ¬ DiamondIn MG := fun h => hNotCH (diamondIn_implies_chIn h)
  exact ⟨M₀.extend poset hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hD1, hB1, hS1, hT1, hNotTC, hNotPC, hNotMASig, hNotMA1, hNotDiam⟩


end TopologyByExample.Forcing
