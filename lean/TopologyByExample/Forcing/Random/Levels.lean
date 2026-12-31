/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Sequence.Levels
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Sizes of tree levels

The finite set of binary vectors on a level of a tree gives an external count.
Comparing these counts agrees with the injection test in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The sequence lemmas were moved to `Sequence.Levels` by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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
