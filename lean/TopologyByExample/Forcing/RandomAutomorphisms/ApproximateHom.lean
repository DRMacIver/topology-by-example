/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Ring.Pi
public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Approximate homomorphisms from finite rings

Let `V` be a finite commutative ring and let `F y : V → W` be maps into a commutative ring, where
`y` ranges over a finite weighted set. Suppose that for any two elements of `V` the maps `F y`
respect their sum and their product, except for a set of points `y` of weight at most `δ`. Then
there are ring homomorphisms `g y : V → W` such that for each element `u` of `V` the values `F y u`
and `g y u` are equal, except for a set of points of weight at most `32 δ`. The bound does not
depend on the sizes of the ring and of the weighted set.

For the ring of subsets of a finite set `X` and the ring of subsets of a finite set `K`, the
homomorphisms are given by maps from `K` to `X`.

* `exists_addMonoidHom_of_card`: the linearity test of Blum, Luby and Rubinfeld, for maps between
  commutative groups;
* `map_mul_of_card`: an additive map which respects more than three quarters of all products
  respects all products;
* `exists_ringHom_near`: the theorem for families of maps;
* `exists_points_near`: the case of finite power sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.RandomAutomorphisms

open Finset

/-! ### One map -/

section OneMap

variable {V W : Type*} [Fintype V]

/-- If a set of pairs is small, then some section of it is small. -/
private theorem exists_small_section (R : V → V → Prop) [∀ v, DecidablePred (R v)] (c : ℕ)
    (h : c * #{p : V × V | R p.1 p.2} < Fintype.card V * Fintype.card V) :
    ∃ v, c * #{x | R v x} < Fintype.card V := by
  by_contra! hc
  have hsum : #{p : V × V | R p.1 p.2} = ∑ v : V, #{x | R v x} := by
    simp only [card_filter, Fintype.sum_prod_type]
  have h1 : ∑ _v : V, Fintype.card V ≤ ∑ v : V, c * #{x | R v x} := sum_le_sum fun v _ ↦ hc v
  rw [← mul_sum, ← hsum] at h1
  simp only [sum_const, card_univ, smul_eq_mul] at h1
  omega

/-- **The linearity test.** Let a map between commutative groups respect more than five sixths of
all sums. Then there is a homomorphism whose value at `u` is, for each `u`, the difference of the
values at `u + v` and at `v`, for more than two thirds of all `v`. -/
theorem exists_addMonoidHom_of_card [AddCommGroup V] [AddCommGroup W] [DecidableEq W] (f : V → W)
    (h : 6 * #{p : V × V | f (p.1 + p.2) ≠ f p.1 + f p.2} < Fintype.card V * Fintype.card V) :
    ∃ g : V →+ W, ∀ u, 3 * #{v | f (u + v) ≠ g u + f v} < Fintype.card V := by
  classical
  have key : ∀ u, ∃ w, 3 * #{v | f (u + v) ≠ w + f v} < Fintype.card V := by
    intro u
    let B : Finset (V × V) := {p | f (p.1 + p.2) ≠ f p.1 + f p.2}
    let B₁ : Finset (V × V) := {p | f (u + p.1 + p.2) ≠ f (u + p.1) + f p.2}
    let B₂ : Finset (V × V) := {p | f (u + p.2 + p.1) ≠ f (u + p.2) + f p.1}
    have h₁ : #B₁ ≤ #B := by
      refine card_le_card_of_injOn (fun p ↦ (u + p.1, p.2)) (fun p hp ↦ ?_) ?_
      · simpa [B, B₁] using hp
      · intro p _ q _ hpq
        simpa [Prod.ext_iff] using hpq
    have h₂ : #B₂ ≤ #B := by
      refine card_le_card_of_injOn (fun p ↦ (u + p.2, p.1)) (fun p hp ↦ ?_) ?_
      · simpa [B, B₂] using hp
      · intro p _ q _ hpq
        simp only [Prod.mk.injEq, add_right_inj] at hpq
        exact Prod.ext hpq.2 hpq.1
    have h₃ : #{p : V × V | f (u + p.2) ≠ f (u + p.1) - f p.1 + f p.2} ≤ #B₁ + #B₂ := by
      refine (card_le_card fun p hp ↦ ?_).trans (card_union_le _ _)
      simp only [mem_filter, mem_univ, true_and, mem_union, B₁, B₂] at hp ⊢
      by_contra! hc
      have h12 : f (u + p.1) + f p.2 = f (u + p.2) + f p.1 := by
        rw [← hc.1, ← hc.2]
        congr 1
        abel
      apply hp
      rw [sub_add_eq_add_sub, h12, add_sub_cancel_right]
    obtain ⟨v, hv⟩ := exists_small_section
      (fun v x ↦ f (u + x) ≠ f (u + v) - f v + f x) 3 (by
        have : 6 * #B < Fintype.card V * Fintype.card V := h
        omega)
    exact ⟨_, hv⟩
  choose g hg using key
  refine ⟨AddMonoidHom.mk' g fun u u' ↦ ?_, hg⟩
  let A₁ : Finset V := {v | f (u + u' + v) ≠ g (u + u') + f v}
  let A₂ : Finset V := {v | f (u' + v) ≠ g u' + f v}
  let A₃ : Finset V := {v | f (u + (u' + v)) ≠ g u + f (u' + v)}
  have h₃ : #A₃ ≤ #{v | f (u + v) ≠ g u + f v} := by
    refine card_le_card_of_injOn (fun v ↦ u' + v) (fun v hv ↦ ?_) ?_
    · simpa [A₃] using hv
    · intro p _ q _ hpq
      simpa using hpq
  have hlt : #(A₁ ∪ (A₂ ∪ A₃)) < #(univ : Finset V) := by
    have h1 : 3 * #A₁ < Fintype.card V := hg (u + u')
    have h2 : 3 * #A₂ < Fintype.card V := hg u'
    have h3 := hg u
    have h4 := card_union_le A₁ (A₂ ∪ A₃)
    have h5 := card_union_le A₂ A₃
    rw [card_univ]
    omega
  obtain ⟨v, -, hv⟩ := exists_mem_notMem_of_card_lt_card hlt
  simp only [mem_union, mem_filter, mem_univ, true_and, not_or, not_not, A₁, A₂, A₃] at hv
  obtain ⟨h1, h2, h3⟩ := hv
  rw [h2, add_assoc u u' v |>.symm, h1, ← add_assoc] at h3
  exact add_right_cancel h3

/-- A homomorphism of finite groups which is not zero is not zero at half of all points. -/
theorem card_le_two_mul_card_ne_zero [AddCommGroup V] [AddCommGroup W] [DecidableEq W]
    (φ : V →+ W) {a : V} (ha : φ a ≠ 0) : Fintype.card V ≤ 2 * #{v | φ v ≠ 0} := by
  have h1 : #{v | φ v = 0} ≤ #{v | φ v ≠ 0} := by
    refine card_le_card_of_injOn (fun v ↦ a + v) (fun v hv ↦ ?_) ?_
    · have hv' : φ v = 0 := by simpa using hv
      simpa [hv'] using ha
    · intro p _ q _ hpq
      simpa using hpq
  have h2 := card_filter_add_card_filter_not (s := (univ : Finset V)) (fun v ↦ φ v = 0)
  rw [card_univ] at h2
  simp only [ne_eq] at h1 ⊢
  omega

/-- Let an additive map between commutative rings respect more than three quarters of all products
of elements of a finite ring. Then it respects all products. -/
theorem map_mul_of_card [CommRing V] [CommRing W] [DecidableEq W] (g : V →+ W)
    (h : 4 * #{p : V × V | g (p.1 * p.2) ≠ g p.1 * g p.2} < Fintype.card V * Fintype.card V)
    (u v : V) : g (u * v) = g u * g v := by
  classical
  let φ : V → V →+ W := fun a ↦
    AddMonoidHom.mk' (fun b ↦ g (a * b) - g a * g b) fun b b' ↦ by
      simp only [mul_add, map_add]
      abel
  have hφ : ∀ a b, φ a b = g (a * b) - g a * g b := fun _ _ ↦ rfl
  have hadd : ∀ a a' b, φ (a + a') b = φ a b + φ a' b := by
    intro a a' b
    simp only [hφ, add_mul, map_add]
    abel
  by_contra hne
  have hu : φ u v ≠ 0 := by
    rw [hφ]
    exact sub_ne_zero.mpr hne
  -- half of all sections are not zero
  have h1 : #{a | ∀ b, φ a b = 0} ≤ #{a | ¬ ∀ b, φ a b = 0} := by
    refine card_le_card_of_injOn (fun a ↦ u + a) (fun a ha ↦ ?_) ?_
    · have ha' : ∀ b, φ a b = 0 := by simpa using ha
      simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq, not_forall]
      exact ⟨v, by rwa [hadd, ha', add_zero]⟩
    · intro p _ q _ hpq
      simpa using hpq
  have h2 := card_filter_add_card_filter_not (s := (univ : Finset V)) (fun a ↦ ∀ b, φ a b = 0)
  rw [card_univ] at h2
  have h3 : #{p : V × V | g (p.1 * p.2) ≠ g p.1 * g p.2} = ∑ a : V, #{b | φ a b ≠ 0} := by
    simp only [card_filter, Fintype.sum_prod_type, hφ, sub_ne_zero]
  have h4 : ∑ a ∈ {a | ¬ ∀ b, φ a b = 0}, Fintype.card V ≤ ∑ a : V, 2 * #{b | φ a b ≠ 0} := by
    refine (sum_le_sum fun a ha ↦ ?_).trans
      (sum_le_sum_of_subset (subset_univ _))
    simp only [mem_filter, mem_univ, true_and, not_forall] at ha
    obtain ⟨b, hb⟩ := ha
    exact card_le_two_mul_card_ne_zero (φ a) hb
  rw [← mul_sum, ← h3, sum_const, smul_eq_mul] at h4
  have h5 : Fintype.card V * Fintype.card V ≤
      2 * #{a | ¬ ∀ b, φ a b = 0} * Fintype.card V := Nat.mul_le_mul_right _ (by omega)
  have h6 : 2 * #{a | ¬ ∀ b, φ a b = 0} * Fintype.card V =
      2 * (#{a | ¬ ∀ b, φ a b = 0} * Fintype.card V) := by ring
  omega

end OneMap

/-! ### Families of maps -/

section Weight

variable {Y : Type*} [Fintype Y]

open scoped Classical in
/-- The weight of the set of all points with a property. -/
@[expose] noncomputable def weight (w : Y → ℝ) (p : Y → Prop) : ℝ :=
  ∑ y, if p y then w y else 0

variable {w : Y → ℝ}

theorem weight_mono (hw : ∀ y, 0 ≤ w y) {p q : Y → Prop} (h : ∀ y, p y → q y) :
    weight w p ≤ weight w q := by
  refine sum_le_sum fun y _ ↦ ?_
  by_cases hp : p y
  · simp [hp, h y hp]
  · by_cases hq : q y <;> simp [hp, hq, hw y]

theorem weight_or_le (hw : ∀ y, 0 ≤ w y) (p q : Y → Prop) :
    weight w (fun y ↦ p y ∨ q y) ≤ weight w p + weight w q := by
  unfold weight
  rw [← sum_add_distrib]
  refine sum_le_sum fun y _ ↦ ?_
  by_cases hp : p y <;> by_cases hq : q y <;> simp [hp, hq, hw y]

/-- Let a set in a product have sections of weight at most `δ`. If each point `y` with the property
`p` has a large section, then the weight of `p` is small. -/
theorem weight_mul_card_le {ι : Type*} [Fintype ι] (hw : ∀ y, 0 ≤ w y) (R : Y → ι → Prop)
    [∀ y, DecidablePred (R y)] {δ : ℝ}
    (hR : ∀ i, weight w (fun y ↦ R y i) ≤ δ) {p : Y → Prop} {m c : ℕ}
    (hp : ∀ y, p y → m * Fintype.card ι ≤ c * #{i | R y i}) (hι : 0 < Fintype.card ι) :
    m * weight w p ≤ c * δ := by
  have h1 : ∑ i : ι, weight w (fun y ↦ R y i) ≤ Fintype.card ι * δ := by
    refine (sum_le_sum fun i _ ↦ hR i).trans ?_
    simp
  have h2 : ∑ i : ι, weight w (fun y ↦ R y i) = ∑ y, w y * #{i | R y i} := by
    unfold weight
    rw [sum_comm]
    refine sum_congr rfl fun y _ ↦ ?_
    rw [card_filter, Nat.cast_sum, mul_sum]
    refine sum_congr rfl fun i _ ↦ ?_
    by_cases h : R y i <;> simp [h]
  have h3 : (m * Fintype.card ι) * weight w p ≤ c * ∑ y, w y * #{i | R y i} := by
    unfold weight
    rw [mul_sum, mul_sum]
    refine sum_le_sum fun y _ ↦ ?_
    by_cases h : p y
    · have h4 : (m * Fintype.card ι : ℝ) ≤ c * #{i | R y i} := by exact_mod_cast hp y h
      have := mul_le_mul_of_nonneg_right h4 (hw y)
      simp only [h, ite_true]
      linarith
    · simp only [h, ite_false, mul_zero]
      have := hw y
      positivity
  rw [← h2] at h3
  have hpos : (0 : ℝ) < Fintype.card ι := by exact_mod_cast hι
  have h5 : (c : ℝ) * ∑ i : ι, weight w (fun y ↦ R y i) ≤ c * (Fintype.card ι * δ) :=
    mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg _)
  refine le_of_mul_le_mul_left ?_ hpos
  linarith

end Weight

section Family

variable {V W Y : Type*} [Finite V] [CommRing V] [CommRing W] [Fintype Y]

/-- **Approximate homomorphisms are near homomorphisms.** Let `F u y` be elements of a commutative
ring, for `u` in a finite commutative ring and `y` in a finite weighted set. Suppose that for all
`u` and `v` the maps `F · y` respect the sum and the product of `u` and `v`, and the unit, except
for points `y` of weight at most `δ`. Then there are ring homomorphisms `g y` such that for each `u`
the elements `F u y` and `g y u` are equal, except for points of weight at most `32 δ`. -/
theorem exists_ringHom_near [Nonempty (V →+* W)] {w : Y → ℝ} (hw : ∀ y, 0 ≤ w y)
    (F : V → Y → W) {δ : ℝ}
    (hadd : ∀ u v, weight w (fun y ↦ F (u + v) y ≠ F u y + F v y) ≤ δ)
    (hmul : ∀ u v, weight w (fun y ↦ F (u * v) y ≠ F u y * F v y) ≤ δ)
    (hone : weight w (fun y ↦ F 1 y ≠ 1) ≤ δ) :
    ∃ g : Y → V →+* W, ∀ u, weight w (fun y ↦ F u y ≠ g y u) ≤ 32 * δ := by
  classical
  have := Fintype.ofFinite V
  have hV : 0 < Fintype.card V := Fintype.card_pos
  have hVV : 0 < Fintype.card (V × V) := Fintype.card_pos
  have hcard : Fintype.card (V × V) = Fintype.card V * Fintype.card V := Fintype.card_prod V V
  -- points at which the linearity test fails
  let bad : Y → Prop := fun y ↦ Fintype.card V * Fintype.card V ≤
    6 * #{p : V × V | F (p.1 + p.2) y ≠ F p.1 y + F p.2 y}
  have hbad : weight w bad ≤ 6 * δ := by
    have := weight_mul_card_le hw (fun y (p : V × V) ↦ F (p.1 + p.2) y ≠ F p.1 y + F p.2 y)
      (fun p ↦ hadd p.1 p.2) (p := bad) (m := 1) (c := 6)
      (fun y hy ↦ by rw [one_mul, hcard]; exact hy) hVV
    simpa using this
  have hex : ∀ y, ∃ g : V →+ W, ¬ bad y →
      ∀ u, 3 * #{v | F (u + v) y ≠ g u + F v y} < Fintype.card V := by
    intro y
    by_cases hy : bad y
    · exact ⟨0, fun h ↦ absurd hy h⟩
    · obtain ⟨g, hg⟩ := exists_addMonoidHom_of_card (fun u ↦ F u y) (not_le.mp hy)
      exact ⟨g, fun _ ↦ hg⟩
  choose g hg using hex
  -- the additive maps are near the given ones
  have hnear : ∀ u, weight w (fun y ↦ ¬ bad y ∧ F u y ≠ g y u) ≤ 3 / 2 * δ := by
    intro u
    have := weight_mul_card_le hw (fun y v ↦ F (u + v) y ≠ F u y + F v y) (hadd u)
      (p := fun y ↦ ¬ bad y ∧ F u y ≠ g y u) (m := 2) (c := 3) (fun y hy ↦ by
        have h1 := hg y hy.1 u
        have h2 := card_filter_add_card_filter_not (s := (univ : Finset V))
          (fun v ↦ F (u + v) y = g y u + F v y)
        have h3 : #{v | F (u + v) y = g y u + F v y} ≤ #{v | F (u + v) y ≠ F u y + F v y} := by
          refine card_le_card fun v hv ↦ ?_
          simp only [mem_filter, mem_univ, true_and] at hv ⊢
          rw [hv]
          exact fun h ↦ hy.2 (add_right_cancel h).symm
        rw [card_univ] at h2
        simp only [ne_eq] at h1 h3 ⊢
        omega) hV
    push_cast at this
    linarith
  -- points at which the additive map does not respect products
  let bad' : Y → Prop := fun y ↦ ¬ bad y ∧ ¬ ∀ u v, g y (u * v) = g y u * g y v
  have hbad' : weight w bad' ≤ 22 * δ := by
    let R : Y → V × V → Prop := fun y p ↦ F (p.1 * p.2) y ≠ F p.1 y * F p.2 y ∨
      (¬ bad y ∧ F (p.1 * p.2) y ≠ g y (p.1 * p.2)) ∨
      (¬ bad y ∧ F p.1 y ≠ g y p.1) ∨ (¬ bad y ∧ F p.2 y ≠ g y p.2)
    have hR : ∀ p, weight w (fun y ↦ R y p) ≤ 11 / 2 * δ := by
      intro p
      have h1 := weight_or_le hw (fun y ↦ F (p.1 * p.2) y ≠ F p.1 y * F p.2 y) (fun y ↦
        (¬ bad y ∧ F (p.1 * p.2) y ≠ g y (p.1 * p.2)) ∨
        (¬ bad y ∧ F p.1 y ≠ g y p.1) ∨ (¬ bad y ∧ F p.2 y ≠ g y p.2))
      have h2 := weight_or_le hw (fun y ↦ ¬ bad y ∧ F (p.1 * p.2) y ≠ g y (p.1 * p.2)) (fun y ↦
        (¬ bad y ∧ F p.1 y ≠ g y p.1) ∨ (¬ bad y ∧ F p.2 y ≠ g y p.2))
      have h3 := weight_or_le hw (fun y ↦ ¬ bad y ∧ F p.1 y ≠ g y p.1)
        (fun y ↦ ¬ bad y ∧ F p.2 y ≠ g y p.2)
      have := hmul p.1 p.2
      have := hnear (p.1 * p.2)
      have := hnear p.1
      have := hnear p.2
      change weight w (fun y ↦ _ ∨ _) ≤ _
      linarith
    have := weight_mul_card_le hw R hR (p := bad') (m := 1) (c := 4) (fun y hy ↦ by
      rw [one_mul, hcard]
      by_contra! hc
      refine hy.2 (map_mul_of_card (g y) (lt_of_le_of_lt ?_ hc))
      refine Nat.mul_le_mul_left _ (card_le_card fun p hp ↦ ?_)
      simp only [mem_filter, mem_univ, true_and, R] at hp ⊢
      by_contra! hn
      obtain ⟨h1, h2, h3, h4⟩ := hn
      apply hp
      rw [← h2 hy.1, ← h3 hy.1, ← h4 hy.1, h1]) hVV
    push_cast at this
    linarith
  -- points at which the unit is not respected
  let bad'' : Y → Prop := fun y ↦ F 1 y ≠ 1 ∨ (¬ bad y ∧ F 1 y ≠ g y 1)
  have hbad'' : weight w bad'' ≤ 5 / 2 * δ := by
    have h1 := weight_or_le hw (fun y ↦ F 1 y ≠ 1) (fun y ↦ ¬ bad y ∧ F 1 y ≠ g y 1)
    have := hnear 1
    change weight w (fun y ↦ _ ∨ _) ≤ _
    linarith
  have hhom : ∀ y, ∃ γ : V →+* W, ¬ bad y → ¬ bad' y → ¬ bad'' y → ∀ u, γ u = g y u := by
    intro y
    by_cases hy : ¬ bad y ∧ ¬ bad' y ∧ ¬ bad'' y
    · obtain ⟨h1, h2, h3⟩ := hy
      have hm : ∀ u v, g y (u * v) = g y u * g y v := by
        by_contra hc
        exact h2 ⟨h1, hc⟩
      have h1' : g y 1 = 1 := by
        simp only [bad'', not_or, not_and, not_not] at h3
        rw [← h3.2 h1, h3.1]
      exact ⟨{ g y with map_one' := h1', map_mul' := hm }, fun _ _ _ _ ↦ rfl⟩
    · exact ⟨Classical.arbitrary _, fun h1 h2 h3 ↦ absurd ⟨h1, h2, h3⟩ hy⟩
  choose γ hγ using hhom
  refine ⟨γ, fun u ↦ ?_⟩
  have h1 : weight w (fun y ↦ F u y ≠ γ y u) ≤
      weight w (fun y ↦ bad y ∨ bad' y ∨ bad'' y ∨ (¬ bad y ∧ F u y ≠ g y u)) := by
    refine weight_mono hw fun y hy ↦ ?_
    by_contra! hc
    obtain ⟨h1, h2, h3, h4⟩ := hc
    exact hy ((h4 h1).trans (hγ y h1 h2 h3 u).symm)
  have h2 := weight_or_le hw bad (fun y ↦ bad' y ∨ bad'' y ∨ (¬ bad y ∧ F u y ≠ g y u))
  have h3 := weight_or_le hw bad' (fun y ↦ bad'' y ∨ (¬ bad y ∧ F u y ≠ g y u))
  have h4 := weight_or_le hw bad'' (fun y ↦ ¬ bad y ∧ F u y ≠ g y u)
  have := hnear u
  linarith

end Family

/-! ### Power sets -/

section Points

variable {X K Y : Type*} [Finite X] [Fintype Y]

/-- A ring homomorphism from the subsets of a finite set to the two-element field is given by a
point. -/
theorem exists_point_of_ringHom (g : (X → ZMod 2) →+* ZMod 2) : ∃ x, ∀ u, g u = u x := by
  classical
  have := Fintype.ofFinite X
  have h1 : ∑ x, g (Pi.single x 1) = 1 := by
    rw [← map_sum, univ_sum_single (fun _ : X ↦ (1 : ZMod 2))]
    exact map_one g
  obtain ⟨x, -, hx⟩ := exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
  have hx1 : g (Pi.single x 1) = 1 := (by decide : ∀ a : ZMod 2, a ≠ 0 → a = 1) _ hx
  refine ⟨x, fun u ↦ ?_⟩
  have h2 : u * Pi.single x 1 = Pi.single x (u x) := by
    ext z
    by_cases hz : z = x
    · subst hz
      simp
    · simp [hz]
  have h3 : g u = g (Pi.single x (u x)) := by
    rw [← h2, map_mul, hx1, mul_one]
  rw [h3]
  rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) (u x) with h | h
  · rw [h, Pi.single_zero, map_zero]
  · rw [h, hx1]

/-- **Approximate homomorphisms between finite power sets are near point maps.** For each subset `u`
of a finite set `X` let `F u y` be a subset of `K`, where `y` ranges over a finite weighted set.
Suppose that for all `u` and `v` the maps `F · y` respect the symmetric difference and the
intersection of `u` and `v`, and the whole set, except for points `y` of weight at most `δ`. Then
there are maps `θ y : K → X` such that for each `u` the set `F u y` is the preimage of `u` under
`θ y`, except for points of weight at most `32 δ`. Here subsets are given by functions with values
in the two-element field. -/
theorem exists_points_near [Nonempty X] {w : Y → ℝ} (hw : ∀ y, 0 ≤ w y)
    (F : (X → ZMod 2) → Y → K → ZMod 2) {δ : ℝ}
    (hadd : ∀ u v, weight w (fun y ↦ F (u + v) y ≠ F u y + F v y) ≤ δ)
    (hmul : ∀ u v, weight w (fun y ↦ F (u * v) y ≠ F u y * F v y) ≤ δ)
    (hone : weight w (fun y ↦ F 1 y ≠ 1) ≤ δ) :
    ∃ θ : Y → K → X, ∀ u, weight w (fun y ↦ F u y ≠ fun k ↦ u (θ y k)) ≤ 32 * δ := by
  have : Nonempty ((X → ZMod 2) →+* (K → ZMod 2)) :=
    ⟨RingHom.pi fun _ ↦ Pi.evalRingHom _ (Classical.arbitrary X)⟩
  obtain ⟨g, hg⟩ := exists_ringHom_near hw F hadd hmul hone
  choose θ hθ using fun y k ↦
    exists_point_of_ringHom ((Pi.evalRingHom (fun _ : K ↦ ZMod 2) k).comp (g y))
  refine ⟨θ, fun u ↦ (weight_mono hw fun y hy h ↦ hy ?_).trans (hg u)⟩
  rw [h]
  exact funext fun k ↦ hθ y k u

end Points

end TopologyByExample.RandomAutomorphisms
