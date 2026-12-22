/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.HNNExtension
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
import Mathlib.Tactic.Group

/-!
# Torsion in an HNN extension

Cyclically reduced words using the stable letter have infinite order by Britton's lemma.
A pinch in a cyclic permutation lets us conjugate to a shorter word. Thus a finite-order
element is conjugate into the base group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.GroupCert

open HNNExtension HNNExtension.NormalWord

variable {G : Type*} [Group G] {A B : Subgroup G} (φ : A ≃* B)

private abbrev K := HNNExtension G A B φ

private def step (a b : ℤˣ × G) : Prop :=
  a.2 ∈ toSubgroup A B a.1 → a.1 = b.1

private def pairValue (a : ℤˣ × G) : K φ :=
  t ^ (a.1 : ℤ) * of a.2

private def value (l : List (ℤˣ × G)) : K φ := (l.map (pairValue φ)).prod

@[simp] private theorem value_nil : value φ [] = 1 := by simp [value]

private theorem value_append (l m : List (ℤˣ × G)) :
    value φ (l ++ m) = value φ l * value φ m := by
  simp [value, List.prod_append]

private theorem value_cons (a : ℤˣ × G) (l : List (ℤˣ × G)) :
    value φ (a :: l) = pairValue φ a * value φ l := rfl

private theorem value_singleton (a : ℤˣ × G) : value φ [a] = pairValue φ a := by simp [value]

private theorem rotate_value (a : ℤˣ × G) (l : List (ℤˣ × G)) :
    (pairValue φ a)⁻¹ * value φ (a :: l) * pairValue φ a = value φ (l ++ [a]) := by
  rw [value_cons, inv_mul_cancel_left, value_append, value_singleton]

private theorem conj_pow_eq_one {x y : K φ} {n : ℕ} (h : x ^ n = 1) :
    (y * x * y⁻¹) ^ n = 1 := by
  simpa only [MulAut.conj_apply, map_one] using (map_pow (MulAut.conj y) x n).symm.trans
    (congrArg (MulAut.conj y) h)

private theorem inv_conj_pow_eq_one (y : K φ) {x : K φ} {n : ℕ} (h : x ^ n = 1) :
    (y⁻¹ * x * y) ^ n = 1 := by
  calc
    _ = ((y⁻¹ : K φ) * x * (y⁻¹)⁻¹) ^ n := congrArg (· ^ n) (by group)
    _ = 1 := conj_pow_eq_one φ h

private def repetitions (l : List (ℤˣ × G)) : ℕ → List (ℤˣ × G)
  | 0 => []
  | n + 1 => l ++ repetitions l n

private theorem value_repetitions (l : List (ℤˣ × G)) (n : ℕ) :
    value φ (repetitions l n) = value φ l ^ n := by
  induction n with
  | zero => simp [repetitions]
  | succ n ih => rw [repetitions, value_append, ih, pow_succ']

omit [Group G] in
private theorem head_repetitions (l : List (ℤˣ × G)) (n : ℕ) (hl : l ≠ []) :
    (repetitions l (n + 1)).head? = l.head? := by
  cases l <;> simp_all [repetitions]

private theorem chain_repetitions (l : List (ℤˣ × G)) (hl : l ≠ [])
    (hchain : l.IsChain (step (A := A) (B := B)))
    (hloop : ∀ a ∈ l.getLast?, ∀ b ∈ l.head?, step (A := A) (B := B) a b)
    (n : ℕ) : (repetitions l n).IsChain (step (A := A) (B := B)) := by
  induction n with
  | zero => exact List.isChain_nil
  | succ n ih =>
    rw [repetitions]
    apply hchain.append ih
    intro a ha b hb
    cases n with
    | zero => simp [repetitions] at hb
    | succ n => exact hloop a ha b (head_repetitions l n hl ▸ hb)

private theorem cyclic_power_ne_one (l : List (ℤˣ × G)) (hl : l ≠ [])
    (hchain : l.IsChain (step (A := A) (B := B)))
    (hloop : ∀ a ∈ l.getLast?, ∀ b ∈ l.head?, step (A := A) (B := B) a b)
    (n : ℕ) (hn : n ≠ 0) : value φ l ^ n ≠ 1 := by
  intro h
  let w : ReducedWord G A B := ⟨1, repetitions l n, chain_repetitions l hl hchain hloop n⟩
  have he : w.prod φ = 1 := by
    change of 1 * value φ (repetitions l n) = 1
    rw [map_one, one_mul, value_repetitions, h]
  have hs : w.toList = [] :=
    HNNExtension.ReducedWord.toList_eq_nil_of_mem_of_range φ w ⟨1, (map_one of).trans he.symm⟩
  cases n with
  | zero => exact hn rfl
  | succ n =>
    change l ++ repetitions l n = [] at hs
    exact hl (List.append_eq_nil_iff.mp hs).1

private theorem replace_last (pre : List (ℤˣ × G)) (v : ℤˣ) (b c : G)
    (hchain : (pre ++ [(v, b)]).IsChain (step (A := A) (B := B))) :
    (pre ++ [(v, b * c)]).IsChain (step (A := A) (B := B)) := by
  obtain ⟨hp, -, hb⟩ := List.isChain_append.mp hchain
  refine hp.append (List.isChain_singleton _) fun a ha a' ha' ↦ ?_
  have he : (v, b * c) = a' := by simpa using ha'
  subst a'
  exact hb a ha (v, b) (by simp)

private theorem absorb_last (l : List (ℤˣ × G)) (hl : l ≠ []) (c : G)
    (hchain : l.IsChain (step (A := A) (B := B))) :
    ∃ l' : List (ℤˣ × G), l'.length = l.length ∧ l'.IsChain (step (A := A) (B := B)) ∧
      value φ l' = value φ l * of c := by
  induction l using List.reverseRecOn with
  | nil => exact (hl rfl).elim
  | append_singleton pre a ih =>
    rcases a with ⟨v, b⟩
    refine ⟨pre ++ [(v, b * c)], by simp, replace_last pre v b c hchain, ?_⟩
    simp only [value_append, value_singleton, pairValue, map_mul, mul_assoc]

private theorem pinch (a b : ℤˣ × G) (h : ¬step (A := A) (B := B) a b) :
    ∃ c : G, pairValue φ a * pairValue φ b = of c := by
  have hm : a.2 ∈ toSubgroup A B a.1 := by
    by_contra hg
    exact h (fun ha ↦ (hg ha).elim)
  have he : a.1 ≠ b.1 := fun he ↦ h (fun _ ↦ he)
  have hu := Int.units_eq_one_or a.1
  have hv := Int.units_eq_one_or b.1
  rcases a with ⟨u, a⟩
  rcases b with ⟨v, b⟩
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
  · exact (he rfl).elim
  · change a ∈ A at hm
    refine ⟨(φ ⟨a, hm⟩ : B) * b, ?_⟩
    simp only [pairValue, Units.val_one, Units.val_neg, zpow_one, zpow_neg, map_mul]
    rw [show (t : K φ) * of a * (t⁻¹ * of b) = (t * of a * t⁻¹) * of b by group]
    rw [← equiv_eq_conj (φ := φ) ⟨a, hm⟩]
  · change a ∈ B at hm
    refine ⟨(φ.symm ⟨a, hm⟩ : A) * b, ?_⟩
    simp only [pairValue, Units.val_one, Units.val_neg, zpow_one, zpow_neg, map_mul]
    rw [show (t : K φ)⁻¹ * of a * (t * of b) = (t⁻¹ * of a * t) * of b by group]
    rw [← equiv_symm_eq_conj (φ := φ) ⟨a, hm⟩]
  · exact (he rfl).elim

private theorem base_power_eq_one (hG : TorsionFree G) {g : G} {n : ℕ} (hn : n ≠ 0)
    (hg : (of g : K φ) ^ n = 1) : (of g : K φ) = 1 := by
  rw [← map_pow, ← map_one of] at hg
  rw [hG g n hn (of_injective φ hg), map_one]

private theorem reduced_power_eq_one (hG : TorsionFree G) (n : ℕ) (hn : n ≠ 0) :
    ∀ l : List (ℤˣ × G), l.IsChain (step (A := A) (B := B)) →
      value φ l ^ n = 1 → value φ l = 1 := by
  intro l
  induction hlen : l.length using Nat.strong_induction_on generalizing l with
  | ind k ih =>
    intro hc hp
    cases l with
    | nil => rfl
    | cons a tail =>
      by_cases hab : ∀ x ∈ (a :: tail).getLast?, ∀ y ∈ (a :: tail).head?,
          step (A := A) (B := B) x y
      · exact (cyclic_power_ne_one φ (a :: tail) (by simp) hc hab n hn hp).elim
      induction tail using List.reverseRecOn with
      | nil =>
        exact (hab (by simp [step])).elim
      | append_singleton mid b _ =>
        have hb : ¬step (A := A) (B := B) b a := by
          intro h
          apply hab
          have hlast : (a :: (mid ++ [b])).getLast? = some b := by
            exact List.getLast?_concat (l := a :: mid)
          intro u hu v hv
          rw [hlast] at hu
          have hu' : b = u := by simpa using hu
          have hv' : a = v := by simpa using hv
          rwa [← hu', ← hv']
        obtain ⟨c, hpinch⟩ := pinch φ b a hb
        have rot : (pairValue φ a)⁻¹ * value φ (a :: (mid ++ [b])) * pairValue φ a =
            value φ mid * of c := by
          rw [rotate_value, value_append, value_append, value_singleton, value_singleton,
            mul_assoc, hpinch]
        have hp' : (value φ mid * of c) ^ n = 1 := by
          rw [← rot]
          exact inv_conj_pow_eq_one φ (pairValue φ a) hp
        have hv : value φ mid * of c = 1 := by
          by_cases hmid : mid = []
          · subst mid
            simp only [value, List.map_nil, List.prod_nil, one_mul] at hp' ⊢
            exact base_power_eq_one φ hG hn hp'
          · have hmidChain : mid.IsChain (step (A := A) (B := B)) :=
              hc.tail.left_of_append
            obtain ⟨l', hl', hc', hv'⟩ := absorb_last φ mid hmid c hmidChain
            rw [← hv']
            apply ih l'.length (by simp at hlen; omega) l' rfl hc'
            rwa [hv']
        calc
          _ = pairValue φ a * ((pairValue φ a)⁻¹ * value φ (a :: (mid ++ [b])) *
              pairValue φ a) * (pairValue φ a)⁻¹ := by group
          _ = 1 := by rw [rot, hv, mul_one, mul_inv_cancel]

/-- An HNN extension of a torsion-free group is torsion-free. -/
theorem torsionFree_hnnExtension (hG : TorsionFree G) : TorsionFree (HNNExtension G A B φ) := by
  intro x n hn hp
  obtain ⟨d⟩ := TransversalPair.nonempty G A B
  let w : ReducedWord G A B := ((NormalWord.equiv φ d) x).toReducedWord
  have hw : w.prod φ = x := (NormalWord.equiv φ d).symm_apply_apply x
  by_cases hnil : w.toList = []
  · have he : (of w.head : K φ) = x := by simpa [ReducedWord.prod, hnil] using hw
    rw [← he] at hp ⊢
    exact base_power_eq_one φ hG hn hp
  have hx : of w.head * value φ w.toList = x := hw
  obtain ⟨l, -, hchain, he⟩ := absorb_last φ w.toList hnil w.head w.chain
  have hp' : value φ l ^ n = 1 := by
    rw [he]
    simpa only [← hx, inv_mul_cancel_left] using inv_conj_pow_eq_one φ (of w.head) hp
  have hout := reduced_power_eq_one φ hG n hn l hchain hp'
  rw [he] at hout
  rw [← hx]
  calc
    _ = of w.head * (value φ w.toList * of w.head) * (of w.head)⁻¹ := by group
    _ = 1 := by rw [hout, mul_one, mul_inv_cancel]

assert_standard_axioms torsionFree_hnnExtension

end TopologyByExample.GroupCert
