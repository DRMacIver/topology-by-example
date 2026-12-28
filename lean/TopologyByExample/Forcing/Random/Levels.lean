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
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Levels of the binary tree

The set of binary sequences of length `n` in a model, with codes for functions from a finite set to
the truth values. Comparisons of finite cardinalities hold in the model if and only if they hold
outside.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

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
def rndOfFinBool : {n : ℕ} → (Fin n → Bool) → ZFSet.{u}
  | 0, _ => ∅
  | n + 1, v =>
    insert (ZFSet.pair (zfNat.{u} n) (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅))
      (rndOfFinBool (fun i : Fin n => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩))

theorem rndOfFinBool_mem_M : ∀ {n : ℕ} (v : Fin n → Bool), rndOfFinBool.{u} v ∈ M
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

theorem pair_mem_rndOfFinBool_iff :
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

theorem rndOfFinBool_isFunc :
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

theorem rndOfFinBool_mem_rndLevel {n : ℕ} (v : Fin n → Bool) :
    rndOfFinBool.{u} v ∈ rndLevel (zfNat.{u} n) :=
  (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc v)

theorem rndOfFinBool_injective {n : ℕ} :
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

theorem exists_rndOfFinBool {n : ℕ} {s : ZFSet.{u}}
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

theorem rndOfFinBool_restrict {m n : ℕ} (hmn : m ≤ n) (v : Fin n → Bool) :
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
def rndLevelSet (T : ZFSet.{u}) (n : ℕ) : Finset (Fin n → Bool) :=
  open Classical in Finset.univ.filter (fun v => rndOfFinBool.{u} v ∈ T)

theorem mem_rndLevelSet {T : ZFSet.{u}} {n : ℕ} {v : Fin n → Bool} :
    v ∈ rndLevelSet T n ↔ rndOfFinBool.{u} v ∈ T := by
  unfold rndLevelSet; simp only [Finset.mem_filter, Finset.mem_univ, true_and]

/-- General finite-cardinality bridge: if `X ∈ M` and `Y ∈ M` are bijectively enumerated by
`f : Fin a → ZFSet` and `g : Fin b → ZFSet`, then `HasInjectionIn M X Y ↔ a ≤ b`. -/
theorem rnd_hasInjectionIn_of_fin_card {X Y : ZFSet.{u}} {a b : ℕ}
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
theorem rnd_level_inj_iff {T : ZFSet.{u}} (hTM : T ∈ M) (k n : ℕ) :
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

end RandomForcingTrees

end TopologyByExample.Forcing
