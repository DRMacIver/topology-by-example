/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Size
public import Mathlib.Data.Fin.Tuple.Basic

/-!
# Simultaneously avoiding small sets of labels

At each position at most κ labels are forbidden. The forbidden set
may depend on all the other choices. For n positions use a supply of
the n-th successor of κ many labels. Reserve the smaller supply for the
last n − 1 positions. Even the union of the forbidden sets over all
choices from that smaller supply leaves a label for the first position.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal Order Set

namespace TopologyByExample.Forcing.Thinning

namespace Avoidance

variable {A : Type u} {κ : Cardinal.{u}}

/-- Size of a sufficient supply of labels. -/
def supply (κ : Cardinal.{u}) : ℕ → Cardinal.{u}
  | 0 => κ
  | n + 1 => succ (supply κ n)

theorem le_supply (κ : Cardinal.{u}) (n : ℕ) : κ ≤ supply κ n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih => exact ih.trans (le_succ _)

/-- The forbidden labels at a coordinate are independent of that coordinate. -/
def Independent {I : Type*} (bad : (I → A) → I → Set A) : Prop :=
  ∀ i x y, (∀ j, j ≠ i → x j = y j) → bad x i = bad y i

private theorem first {n : ℕ} (hk : ℵ₀ ≤ κ) (ha : supply κ (n + 1) ≤ #A)
    (bad : (Fin (n + 1) → A) → Fin (n + 1) → Set A)
    (hb : ∀ x i, #(bad x i) ≤ κ) (hi : Independent bad)
    (e : (supply κ n).ord.ToType ↪ A) :
    ∃ a : A, ∀ x : Fin n → (supply κ n).ord.ToType, a ∉ bad (Fin.cons a (e ∘ x)) 0 := by
  let ρ := supply κ n
  have hκρ := le_supply κ n
  have hρ := hk.trans hκρ
  have hlt : ρ < #A := (lt_succ _).trans_le ha
  obtain ⟨a₀⟩ : Nonempty A := mk_ne_zero_iff.mp ((aleph0_pos.trans_le hρ).trans hlt).ne'
  let S (x : Fin n → ρ.ord.ToType) := bad (Fin.cons a₀ (e ∘ x)) 0
  have hm : #(Fin n → ρ.ord.ToType) ≤ ρ := by
    rw [mk_arrow, lift_uzero, mk_ord_toType, lift_mk_fin, power_natCast]
    exact power_nat_le hρ
  have hs : #(⋃ x, S x) ≤ ρ :=
    Size.indexed hρ hm fun _ => (hb _ _).trans hκρ
  obtain ⟨a, h⟩ : ∃ a, a ∉ ⋃ x, S x := by
    by_contra! he
    rw [Set.eq_univ_of_forall he, mk_univ] at hs
    exact hlt.not_ge hs
  refine ⟨a, fun x => ?_⟩
  have he : bad (Fin.cons a (e ∘ x)) 0 = S x := by
    apply hi
    intro j hj
    cases j using Fin.cases with
    | zero => exact (hj rfl).elim
    | succ i => rw [Fin.cons_succ, Fin.cons_succ]
  rw [he]
  exact fun h' => h (Set.mem_iUnion.mpr ⟨_, h'⟩)

private theorem finite {n : ℕ} (hk : ℵ₀ ≤ κ) (ha : supply κ n ≤ #A)
    (bad : (Fin n → A) → Fin n → Set A)
    (hb : ∀ x i, #(bad x i) ≤ κ) (hi : Independent bad) :
    ∃ x, ∀ i, x i ∉ bad x i := by
  induction n generalizing A with
  | zero => exact ⟨Fin.elim0, fun i => Fin.elim0 i⟩
  | succ n ih =>
    let D := (supply κ n).ord.ToType
    obtain ⟨e⟩ : Nonempty (D ↪ A) := by
      change #D ≤ #A
      exact (mk_ord_toType _).le.trans ((le_succ _).trans ha)
    obtain ⟨a, ha'⟩ := first hk ha bad hb hi e
    let insert (x : Fin n → D) : Fin (n + 1) → A := Fin.cons a (e ∘ x)
    let bad' (x : Fin n → D) (i : Fin n) := e ⁻¹' bad (insert x) i.succ
    have hb' : ∀ x i, #(bad' x i) ≤ κ := fun x i =>
      (mk_preimage_of_injective _ _ e.injective).trans (hb _ _)
    have hi' : Independent bad' := by
      intro i x y h
      unfold bad'
      apply congrArg (Set.preimage e)
      apply hi
      intro j hj
      cases j using Fin.cases with
      | zero => simp only [insert, Fin.cons_zero]
      | succ k =>
        have hk : k ≠ i := fun he => hj (congrArg Fin.succ he)
        simp only [insert, Fin.cons_succ, Function.comp_apply, h k hk]
    obtain ⟨x, hx⟩ := ih (mk_ord_toType _).ge bad' hb' hi'
    refine ⟨insert x, fun i => ?_⟩
    cases i using Fin.cases with
    | zero => simpa only [insert, Fin.cons_zero] using ha' x
    | succ j =>
      have h := hx j
      change e (x j) ∉ bad (insert x) j.succ at h
      simpa only [insert, Fin.cons_succ, Function.comp_apply] using h

/-- Avoid all forbidden labels at once. The choices fed to each of the
other forbidden sets are the actual labels selected. -/
theorem choose {I : Type*} [Fintype I] (hk : ℵ₀ ≤ κ) (ha : supply κ (Fintype.card I) ≤ #A)
    (bad : (I → A) → I → Set A) (hb : ∀ x i, #(bad x i) ≤ κ) (hi : Independent bad) :
    ∃ x, ∀ i, x i ∉ bad x i := by
  let e := Fintype.equivFin I
  let b (x : Fin (Fintype.card I) → A) i := bad (x ∘ e) (e.symm i)
  have hi' : Independent b := by
    intro i x y h
    refine hi _ _ _ fun j hj => h _ ?_
    exact fun he => hj (e.eq_symm_apply.mpr he)
  obtain ⟨x, hx⟩ := finite hk ha b (fun _ _ => hb _ _) hi'
  refine ⟨x ∘ e, fun i => ?_⟩
  simpa only [b, e.symm_apply_apply, Function.comp_apply] using hx (e i)

end Avoidance

end TopologyByExample.Forcing.Thinning
