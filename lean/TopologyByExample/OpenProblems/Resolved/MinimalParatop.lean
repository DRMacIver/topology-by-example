/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.Algebra.Group.End
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Topology.Instances.ZMod

/-!
# TBE-OP-0895: a minimal Hausdorff paratopological group that is not a topological group

Let `V` be the additive group of formal Laurent series over the field with three elements, and let
`K n` be the subgroup of the series of order at least `n`. Let `H` be the group of additive
automorphisms of `V` that are, with their inverses, continuous and bounded for the filtration
`K`. On the affine group `G = V ⋊ H` take the left translates of the sets of all `(v, h)` with
`v ∈ K n` and `h x - x ∈ K n` for all `x ∈ K (-n)` as a base. This gives a Hausdorff
paratopological group.

The main lemma says that automorphisms arbitrarily close to the identity can map any given point
outside a large compact subgroup `K (-m)` to a fixed point. So inversion is discontinuous. For a
coarser Hausdorff paratopological group topology, compactness of the subgroups `K n` gives
neighbourhoods of the identity whose elements move compact sets off disjoint compact sets, and the
main lemma prevents points from escaping to infinity. So every basic set is a neighbourhood of the
identity in the coarser topology.

The question, attributed to I. Guran, is Question 9.36(a) in the chapter of D. Dikranjan and
M. Megrelishvili in *Recent Progress in General Topology III* (2014).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


open Set Function Topology Filter
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Resolved.MinimalParatop

private abbrev F : Type := ZMod 3

private instance : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩

/-! ### Laurent series and their automorphisms -/

/-- Formal Laurent series over the field with three elements. -/
private def V : AddSubgroup (ℤ → F) where
  carrier := {x | ∃ n : ℤ, ∀ i < n, x i = 0}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro x y ⟨n, hn⟩ ⟨m, hm⟩
    refine ⟨min n m, fun i hi ↦ ?_⟩
    rw [Pi.add_apply, hn i (hi.trans_le (min_le_left _ _)),
      hm i (hi.trans_le (min_le_right _ _)), add_zero]
  neg_mem' := by
    rintro x ⟨n, hn⟩
    exact ⟨n, fun i hi ↦ by rw [Pi.neg_apply, hn i hi, neg_zero]⟩

/-- The series of order at least `n`. -/
private def K (n : ℤ) : AddSubgroup V where
  carrier := {x | ∀ i < n, x.val i = 0}
  zero_mem' _ _ := rfl
  add_mem' {x y} hx hy i hi := by
    change x.val i + y.val i = 0
    rw [hx i hi, hy i hi, add_zero]
  neg_mem' {x} hx i hi := by
    change -x.val i = 0
    rw [hx i hi, neg_zero]

private theorem mem_K {n : ℤ} {x : V} : x ∈ K n ↔ ∀ i < n, x.val i = 0 := Iff.rfl

private theorem K_anti {m n : ℤ} (h : m ≤ n) : K n ≤ K m := fun _ hx i hi ↦ hx i (hi.trans_le h)

private theorem exists_mem_K (x : V) : ∃ n, x ∈ K n := x.property

private theorem eq_zero_of_forall {x : V} (h : ∀ n : ℕ, x ∈ K n) : x = 0 :=
  Subtype.ext (funext fun i ↦ h (i.toNat + 1) i (by omega))

/-- The additive automorphisms of `V`. -/
private abbrev Aut : Type := V ≃+ V

/-- Composition of automorphisms, written multiplicatively. -/
private instance : Group Aut where
  mul g h := h.trans g
  one := AddEquiv.refl V
  inv g := g.symm
  mul_assoc _ _ _ := rfl
  one_mul _ := rfl
  mul_one _ := rfl
  inv_mul_cancel g := AddEquiv.ext g.symm_apply_apply

/-- Automorphisms that are continuous and bounded for the filtration. -/
private def Tame (h : Aut) : Prop :=
  (∀ n, ∃ m, ∀ x ∈ K m, h x ∈ K n) ∧ ∀ n, ∃ m, ∀ x ∈ K n, h x ∈ K m

private theorem Tame.mul {g h : Aut} (hg : Tame g) (hh : Tame h) : Tame (g * h) := by
  refine ⟨fun n ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨m, hm⟩ := hg.1 n
    obtain ⟨k, hk⟩ := hh.1 m
    exact ⟨k, fun x hx ↦ hm _ (hk x hx)⟩
  · obtain ⟨m, hm⟩ := hh.2 n
    obtain ⟨k, hk⟩ := hg.2 m
    exact ⟨k, fun x hx ↦ hk _ (hm x hx)⟩

private theorem Tame.one : Tame 1 := ⟨fun n ↦ ⟨n, fun _ hx ↦ hx⟩, fun n ↦ ⟨n, fun _ hx ↦ hx⟩⟩

/-- The group of tame automorphisms with tame inverses. -/
private def H : Subgroup (Aut) where
  carrier := {h | Tame h ∧ Tame h⁻¹}
  one_mem' := ⟨.one, by rw [inv_one]; exact .one⟩
  mul_mem' {g h} hg hh := ⟨hg.1.mul hh.1, by rw [mul_inv_rev]; exact hh.2.mul hg.2⟩
  inv_mem' {g} hg := ⟨hg.2, by rw [inv_inv]; exact hg.1⟩

/-! ### Three kinds of automorphisms -/

private theorem trans_mem (a : ℤ) (c : F) (w : V) (x : V) :
    (fun i ↦ x.val i + x.val a * c * w.val i) ∈ V := by
  obtain ⟨n, hn⟩ := x.property
  obtain ⟨m, hm⟩ := w.property
  refine ⟨min n m, fun i hi ↦ ?_⟩
  beta_reduce
  rw [hn i (hi.trans_le (min_le_left _ _)), hm i (hi.trans_le (min_le_right _ _)), mul_zero,
    add_zero]

/-- The map `x ↦ x + x a • c • w`. -/
private def tr (a : ℤ) (c : F) (w : V) (x : V) : V := ⟨_, trans_mem a c w x⟩

private theorem tr_apply (a : ℤ) (c : F) (w x : V) (i : ℤ) :
    (tr a c w x).val i = x.val i + x.val a * c * w.val i := rfl

/-- A transvection. -/
private def transvection (a : ℤ) (w : V) (h : 1 + w.val a ≠ 0) : Aut where
  toFun := tr a 1 w
  invFun := tr a (-(1 + w.val a)⁻¹) w
  left_inv x := by
    refine Subtype.ext (funext fun i ↦ ?_)
    simp only [tr_apply]
    field_simp
    ring
  right_inv x := by
    refine Subtype.ext (funext fun i ↦ ?_)
    simp only [tr_apply]
    field_simp
    ring
  map_add' x y := by
    refine Subtype.ext (funext fun i ↦ ?_)
    change x.val i + y.val i + (x.val a + y.val a) * 1 * w.val i
      = (x.val i + x.val a * 1 * w.val i) + (y.val i + y.val a * 1 * w.val i)
    ring

private theorem tame_tr (a : ℤ) (c : F) (w : V) (h : Aut) (hh : ∀ x, h x = tr a c w x) :
    Tame h := by
  obtain ⟨k, hk⟩ := w.property
  refine ⟨fun n ↦ ⟨max n (a + 1), fun x hx i hi ↦ ?_⟩, fun n ↦ ⟨min n k, fun x hx i hi ↦ ?_⟩⟩
  · rw [hh, tr_apply, hx i (hi.trans_le (le_max_left _ _)),
      hx a (lt_of_lt_of_le (lt_add_one a) (le_max_right _ _)), zero_mul, zero_mul, zero_add]
  · rw [hh, tr_apply, hx i (hi.trans_le (min_le_left _ _)),
      hk i (hi.trans_le (min_le_right _ _)), mul_zero, zero_add]

private theorem transvection_mem (a : ℤ) (w : V) (h : 1 + w.val a ≠ 0) :
    transvection a w h ∈ H :=
  ⟨tame_tr a 1 w _ fun _ ↦ rfl, tame_tr a (-(1 + w.val a)⁻¹) w _ fun _ ↦ rfl⟩

/-- Permuting the coordinates by a permutation of bounded displacement. -/
private def permute (π : Equiv.Perm ℤ) (C : ℤ) (hC : ∀ i, |π i - i| ≤ C) : Aut where
  toFun x := ⟨fun i ↦ x.val (π.symm i), by
    obtain ⟨n, hn⟩ := x.property
    refine ⟨n - C, fun i hi ↦ hn _ ?_⟩
    have := abs_le.1 (hC (π.symm i))
    rw [Equiv.apply_symm_apply] at this
    omega⟩
  invFun x := ⟨fun i ↦ x.val (π i), by
    obtain ⟨n, hn⟩ := x.property
    refine ⟨n - C, fun i hi ↦ hn _ ?_⟩
    have := abs_le.1 (hC i)
    omega⟩
  left_inv x := Subtype.ext (funext fun i ↦ by simp)
  right_inv x := Subtype.ext (funext fun i ↦ by simp)
  map_add' x y := rfl

private theorem permute_apply (π : Equiv.Perm ℤ) (C : ℤ) (hC : ∀ i, |π i - i| ≤ C) (x : V) (i : ℤ) :
    (permute π C hC x).val i = x.val (π.symm i) := rfl

private theorem permute_mem (π : Equiv.Perm ℤ) (C : ℤ) (hC : ∀ i, |π i - i| ≤ C) :
    permute π C hC ∈ H := by
  have h1 (n : ℤ) (x : V) (hx : x ∈ K n) : permute π C hC x ∈ K (n - C) := fun i hi ↦ by
    refine hx _ ?_
    have := abs_le.1 (hC (π.symm i))
    rw [Equiv.apply_symm_apply] at this
    omega
  have h2 (n : ℤ) (x : V) (hx : x ∈ K n) : (permute π C hC)⁻¹ x ∈ K (n - C) := fun i hi ↦ by
    refine hx (π i) ?_
    have := abs_le.1 (hC i)
    omega
  exact ⟨⟨fun n ↦ ⟨n + C, fun x hx ↦ by simpa using h1 _ x hx⟩, fun n ↦ ⟨_, h1 n⟩⟩,
    fun n ↦ ⟨n + C, fun x hx ↦ by simpa using h2 _ x hx⟩, fun n ↦ ⟨_, h2 n⟩⟩

/-- The shift of the integers outside the interval from `-m` to `m`. -/
private def shift (m : ℕ) : Equiv.Perm ℤ where
  toFun i := if -(m : ℤ) ≤ i ∧ i < m then i else if i = -m - 1 then m else i + 1
  invFun i := if -(m : ℤ) ≤ i ∧ i < m then i else if i = m then -m - 1 else i - 1
  left_inv i := by
    dsimp only
    split_ifs <;> omega
  right_inv i := by
    dsimp only
    split_ifs <;> omega

/-- A monomial. -/
private def δ (a : ℤ) : V := ⟨fun i ↦ if i = a then 1 else 0, a, fun _ hi ↦ ite_eq_right hi.ne⟩

private theorem δ_apply (a i : ℤ) : (δ a).val i = if i = a then 1 else 0 := rfl

/-- An automorphism close to the identity can map a point outside a large compact subgroup to a
given point. -/
private theorem exists_move (m : ℕ) {e z : V} (he : e.val m ≠ 0) (hz : z ∉ K (-m)) :
    ∃ p ∈ H, (∀ x ∈ K (-m), p x - x ∈ K m) ∧ p z = e := by
  obtain ⟨a, ha, hza⟩ : ∃ a < -(m : ℤ), z.val a ≠ 0 := by
    by_contra! hc
    exact hz hc
  -- first move `z` to a monomial
  let w : V := (tr a (z.val a)⁻¹ (δ a - z) z) - z
  have hw (i : ℤ) : w.val i = (if i = a then 1 else 0) - z.val i := by
    change z.val i + z.val a * (z.val a)⁻¹ * ((if i = a then 1 else 0) - z.val i) - z.val i = _
    rw [mul_inv_cancel₀ hza]
    ring
  let w' : V := tr a (z.val a)⁻¹ w 0 + ⟨fun i ↦ (z.val a)⁻¹ * w.val i, by
    obtain ⟨n, hn⟩ := w.property
    exact ⟨n, fun i hi ↦ by beta_reduce; rw [hn i hi, mul_zero]⟩⟩
  have hw' (i : ℤ) : w'.val i = (z.val a)⁻¹ * ((if i = a then 1 else 0) - z.val i) := by
    change (0 + 0 * _ * w.val i) + (z.val a)⁻¹ * w.val i = _
    rw [hw]
    ring
  have hwa : 1 + w'.val a ≠ 0 := by
    rw [hw', ite_eq_left rfl, mul_sub, inv_mul_cancel₀ hza, mul_one]
    simpa using hza
  let q := transvection a w' hwa
  have hq (x : V) (i : ℤ) : (q x).val i = x.val i + x.val a * 1 * w'.val i := rfl
  -- then permute the coordinates
  let π₁ : Equiv.Perm ℤ := Equiv.swap a (-m - 1)
  have h1 (i : ℤ) : |π₁ i - i| ≤ |a - (-m - 1)| := by
    simp only [π₁, Equiv.swap_apply_def]
    split_ifs with h h
    · rw [h, abs_sub_comm]
    · rw [h]
    · simp
  have h2 (i : ℤ) : |shift m i - i| ≤ 2 * m + 1 := by
    change |(if -(m : ℤ) ≤ i ∧ i < m then i else if i = -m - 1 then m else i + 1) - i| ≤ _
    rw [abs_le]
    split_ifs <;> constructor <;> omega
  let s₁ := permute π₁ _ h1
  let s₂ := permute (shift m) _ h2
  have hs₁ (x : V) (i : ℤ) : (s₁ x).val i = x.val (Equiv.swap a (-m - 1) i) := rfl
  have hs₂ (x : V) (i : ℤ) : (s₂ x).val i =
    x.val (if -(m : ℤ) ≤ i ∧ i < m then i else if i = m then -m - 1 else i - 1) := rfl
  -- finally move a monomial to `e`
  let r := transvection m (e - δ m) (by
    change 1 + (e.val m - if (m : ℤ) = m then 1 else 0) ≠ 0
    rw [ite_eq_left rfl]
    simpa using he)
  have hr (x : V) (i : ℤ) : (r x).val i =
    x.val i + x.val m * 1 * (e.val i - if i = (m : ℤ) then 1 else 0) := rfl
  refine ⟨r * (s₂ * (s₁ * q)), H.mul_mem (transvection_mem _ _ _) (H.mul_mem (permute_mem _ _ _)
    (H.mul_mem (permute_mem _ _ _) (transvection_mem _ _ _))), fun x hx ↦ ?_, ?_⟩
  · have e1 : q x = x := Subtype.ext (funext fun i ↦ by
      rw [hq, hx a ha, zero_mul, zero_mul, add_zero])
    have e2 : s₁ x = x := Subtype.ext (funext fun i ↦ by
      rw [hs₁, Equiv.swap_apply_def]
      split_ifs with h h
      · rw [hx _ (by omega), h, hx a ha]
      · rw [hx a ha, h, hx _ (by omega)]
      · rfl)
    have e3 : (s₂ x).val m = 0 := by
      rw [hs₂, ite_eq_right (by omega), ite_eq_left rfl]
      exact hx _ (by omega)
    have e4 : r (s₂ x) = s₂ x := Subtype.ext (funext fun i ↦ by
      rw [hr, e3, zero_mul, zero_mul, add_zero])
    intro i hi
    change (r (s₂ (s₁ (q x)))).val i - x.val i = 0
    rw [e1, e2, e4, hs₂]
    split_ifs with h1 h2
    · exact sub_self _
    · omega
    · rw [hx _ (by omega), hx _ (by omega), sub_self]
  · have e1 : q z = δ a := Subtype.ext (funext fun i ↦ by
      rw [hq, hw', δ_apply]
      field_simp
      ring)
    have e2 : s₁ (δ a) = δ (-m - 1) := Subtype.ext (funext fun i ↦ by
      rw [hs₁, δ_apply, δ_apply, Equiv.swap_apply_def]
      split_ifs <;> first | rfl | omega)
    have e3 : s₂ (δ (-m - 1)) = δ m := Subtype.ext (funext fun i ↦ by
      rw [hs₂, δ_apply, δ_apply]
      split_ifs <;> first | rfl | omega)
    have e4 : r (δ m) = e := Subtype.ext (funext fun i ↦ by
      rw [hr, δ_apply, δ_apply, ite_eq_left rfl]
      ring)
    change r (s₂ (s₁ (q z))) = e
    rw [e1, e2, e3, e4]

/-- The series with all coefficients one from the index `-n` on. -/
private def ones (n : ℕ) : V :=
  ⟨fun i ↦ if i < -(n : ℤ) then 0 else 1, -n, fun _ hi ↦ ite_eq_left hi⟩

private theorem ones_apply (n m : ℕ) : (ones n).val m ≠ 0 := by
  change (if (m : ℤ) < -(n : ℤ) then (0 : F) else 1) ≠ 0
  rw [ite_eq_right (by omega)]
  exact one_ne_zero

/-! ### The affine group -/

/-- The affine group of `V`. -/
@[ext]
private structure G : Type where
  /-- The translation part. -/
  v : V
  /-- The linear part. -/
  h : H

private instance : Group G where
  mul a b := ⟨a.v + a.h.val b.v, a.h * b.h⟩
  one := ⟨0, 1⟩
  inv a := ⟨-(a.h⁻¹.val a.v), a.h⁻¹⟩
  mul_assoc a b c := G.ext (by
    change a.v + a.h.val b.v + a.h.val (b.h.val c.v) = a.v + a.h.val (b.v + b.h.val c.v)
    rw [map_add, add_assoc]) (mul_assoc _ _ _)
  one_mul a := G.ext (zero_add _) (one_mul _)
  mul_one a := G.ext (by
    change a.v + a.h.val 0 = a.v
    rw [map_zero, add_zero]) (mul_one _)
  inv_mul_cancel a := G.ext (neg_add_cancel _) (inv_mul_cancel _)

private theorem mul_v (a b : G) : (a * b).v = a.v + a.h.val b.v := rfl
private theorem mul_h (a b : G) (x : V) : (a * b).h.val x = a.h.val (b.h.val x) := rfl
private theorem one_v : (1 : G).v = 0 := rfl
private theorem one_h (x : V) : (1 : G).h.val x = x := rfl
private theorem inv_v (a : G) : a⁻¹.v = -(a⁻¹.h.val a.v) := rfl
private theorem h_inv (a : G) (x : V) : a.h.val (a⁻¹.h.val x) = x := by
  rw [← mul_h, mul_inv_cancel, one_h]
private theorem inv_h (a : G) (x : V) : a⁻¹.h.val (a.h.val x) = x := by
  rw [← mul_h, inv_mul_cancel, one_h]

/-- The basic neighbourhoods of the identity. -/
private def U (n : ℕ) : Set G := {g | g.v ∈ K n ∧ ∀ x ∈ K (-n), g.h.val x - x ∈ K n}

private theorem one_mem_U (n : ℕ) : 1 ∈ U n :=
  ⟨(K n).zero_mem, fun x _ ↦ by rw [one_h, sub_self]; exact (K n).zero_mem⟩

private theorem U_anti {m n : ℕ} (h : m ≤ n) : U n ⊆ U m := fun _ hg ↦
  ⟨K_anti (by omega) hg.1, fun x hx ↦ K_anti (by omega) (hg.2 x (K_anti (by omega) hx))⟩

private theorem mul_mem_U {n : ℕ} {a b : G} (ha : a ∈ U n) (hb : b ∈ U n) : a * b ∈ U n := by
  have hle : K n ≤ K (-n) := K_anti (by omega)
  refine ⟨?_, fun x hx ↦ ?_⟩
  · rw [mul_v]
    have := ha.2 _ (hle hb.1)
    have h2 := (K n).add_mem this hb.1
    rw [sub_add_cancel] at h2
    exact (K n).add_mem ha.1 h2
  · rw [mul_h]
    have h1 := hb.2 x hx
    have h2 : b.h.val x ∈ K (-n) := by
      have := (K (-n)).add_mem (hle h1) hx
      rwa [sub_add_cancel] at this
    have := (K n).add_mem (ha.2 _ h2) h1
    rwa [sub_add_sub_cancel] at this

/-- Conjugation is continuous at the identity. -/
private theorem conj (g : G) (n : ℕ) : ∃ m, ∀ u ∈ U m, g * u * g⁻¹ ∈ U n := by
  obtain ⟨m₁, h₁⟩ := g.h.property.1.1 n
  obtain ⟨m₂, h₂⟩ := g.h.property.2.2 (-n)
  obtain ⟨m₃, h₃⟩ := exists_mem_K (g⁻¹.h.val g.v)
  refine ⟨m₁.toNat + m₂.natAbs + m₃.natAbs, fun u hu ↦ ⟨?_, fun x hx ↦ ?_⟩⟩
  · have e : (g * u * g⁻¹).v
        = g.h.val u.v + g.h.val (-(u.h.val (g⁻¹.h.val g.v) - g⁻¹.h.val g.v)) := by
      rw [mul_v, mul_v, mul_h, inv_v, map_neg, map_neg, map_neg, map_sub, h_inv]
      abel
    rw [e]
    refine (K n).add_mem (h₁ _ (K_anti (by omega) hu.1))
      (h₁ _ ((K m₁).neg_mem (K_anti (by omega) (hu.2 _ (K_anti ?_ h₃)))))
    omega
  · have hx' : g⁻¹.h.val x ∈ K m₂ := h₂ x hx
    have := h₁ _ (K_anti (by omega) (hu.2 _ (K_anti (by omega) hx')))
    rwa [map_sub, h_inv, ← mul_h, ← mul_h] at this

/-- The topology with the left translates of the basic sets as a base. -/
@[reducible] private def τ : TopologicalSpace G where
  IsOpen s := ∀ g ∈ s, ∃ n, ∀ u ∈ U n, g * u ∈ s
  isOpen_univ _ _ := ⟨0, fun _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht g hg := by
    obtain ⟨n, hn⟩ := hs g hg.1
    obtain ⟨m, hm⟩ := ht g hg.2
    exact ⟨max n m, fun u hu ↦ ⟨hn u (U_anti (le_max_left _ _) hu),
      hm u (U_anti (le_max_right _ _) hu)⟩⟩
  isOpen_sUnion s hs g := by
    rintro ⟨t, ht, hg⟩
    obtain ⟨n, hn⟩ := hs t ht g hg
    exact ⟨n, fun u hu ↦ ⟨t, ht, hn u hu⟩⟩

private theorem isOpen_translate (g : G) (n : ℕ) : IsOpen[τ] {x | g⁻¹ * x ∈ U n} := fun x hx ↦
  ⟨n, fun u hu ↦ by
    have := mul_mem_U hx hu
    rwa [mul_assoc] at this⟩

private theorem mem_nhds {g : G} {s : Set G} :
    s ∈ @nhds G τ g ↔ ∃ n, ∀ u ∈ U n, g * u ∈ s := by
  let := τ
  constructor
  · intro h
    obtain ⟨t, hts, ht, hg⟩ := mem_nhds_iff.1 h
    obtain ⟨n, hn⟩ := ht g hg
    exact ⟨n, fun u hu ↦ hts (hn u hu)⟩
  · rintro ⟨n, hn⟩
    refine mem_nhds_iff.2 ⟨{x | g⁻¹ * x ∈ U n}, fun x hx ↦ ?_, isOpen_translate g n, ?_⟩
    · have := hn _ hx
      rwa [mul_inv_cancel_left] at this
    · change g⁻¹ * g ∈ U n
      rw [inv_mul_cancel]
      exact one_mem_U n

private theorem isParatopologicalGroup : @IsParatopologicalGroup G _ τ := by
  let := τ
  refine continuous_iff_continuousAt.2 fun p s hs ↦ ?_
  obtain ⟨n, hn⟩ := mem_nhds.1 hs
  obtain ⟨m, hm⟩ := conj p.2⁻¹ n
  rw [nhds_prod_eq]
  refine mem_prod_iff.2 ⟨{x | p.1⁻¹ * x ∈ U m},
    (isOpen_translate p.1 m).mem_nhds (by simpa using one_mem_U m), {x | p.2⁻¹ * x ∈ U n},
    (isOpen_translate p.2 n).mem_nhds (by simpa using one_mem_U n), ?_⟩
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  have := hn _ (mul_mem_U (hm _ hx) hy)
  change x * y ∈ s
  rwa [show p.1 * p.2 * (p.2⁻¹ * (p.1⁻¹ * x) * p.2⁻¹⁻¹ * (p.2⁻¹ * y)) = x * y by group] at this

private theorem separate {g : G} (hg : g ≠ 1) : ∃ n, ∀ p ∈ U n, ∀ q ∈ U n, g * p ≠ q := by
  by_contra! hc
  have hh (x : V) : g.h.val x = x := by
    refine sub_eq_zero.1 (eq_zero_of_forall fun k ↦ ?_)
    obtain ⟨m, hm⟩ := g.h.property.1.1 k
    obtain ⟨l, hl⟩ := exists_mem_K x
    obtain ⟨p, hp, q, hq, he⟩ := hc (k + m.toNat + l.natAbs)
    have hxl : x ∈ K (-((k + m.toNat + l.natAbs : ℕ) : ℤ)) := K_anti (by omega) hl
    have e : g.h.val x - x = (q.h.val x - x) - g.h.val (p.h.val x - x) := by
      rw [← he, mul_h, map_sub]
      abel
    rw [e]
    exact (K k).sub_mem (K_anti (by omega) (hq.2 x hxl))
      (hm _ (K_anti (by omega) (hp.2 x hxl)))
  have hv : g.v = 0 := by
    refine eq_zero_of_forall fun k ↦ ?_
    obtain ⟨p, hp, q, hq, he⟩ := hc k
    have := congrArg G.v he
    rw [mul_v, hh] at this
    rw [eq_sub_of_add_eq this]
    exact (K k).sub_mem hq.1 hp.1
  exact hg (G.ext hv (Subtype.ext (AddEquiv.ext hh)))

private theorem t2 : @T2Space G τ := by
  let := τ
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨n, hn⟩ := separate (g := y⁻¹ * x) fun h ↦ hxy (inv_mul_eq_one.1 h).symm
  refine ⟨_, _, isOpen_translate x n, isOpen_translate y n, by simpa using one_mem_U n,
    by simpa using one_mem_U n, disjoint_left.2 fun z hx hy ↦ hn _ hx _ hy ?_⟩
  group

/-- An automorphism as an element of the affine group. -/
private def lin (p : Aut) (hp : p ∈ H) : G := ⟨0, ⟨p, hp⟩⟩

private theorem lin_mem {m : ℕ} {p : Aut} (hp : p ∈ H) (h : ∀ x ∈ K (-m), p x - x ∈ K m) :
    lin p hp ∈ U m := ⟨(K m).zero_mem, h⟩

private theorem not_isTopologicalGroup : ¬ @IsTopologicalGroup G τ _ := by
  let := τ
  intro h
  have h0 : (fun x : G ↦ x⁻¹) ⁻¹' U 0 ∈ 𝓝 (1 : G) := by
    refine continuous_inv.continuousAt.preimage_mem_nhds ?_
    rw [inv_one]
    exact mem_nhds.2 ⟨0, fun u hu ↦ by rwa [one_mul]⟩
  obtain ⟨m, hm⟩ := mem_nhds.1 h0
  have hz : δ (-m - 1) ∉ K (-m) := fun h ↦ by
    have := h (-m - 1) (by omega)
    rw [δ_apply, ite_eq_left rfl] at this
    exact one_ne_zero this
  obtain ⟨p, hp, hpm, hpz⟩ := exists_move m (ones_apply 0 m) hz
  have h1 := hm _ (lin_mem hp hpm)
  rw [one_mul] at h1
  have h2 := h1.2 (ones 0) (fun i hi ↦ ite_eq_left hi)
  have h3 : (lin p hp)⁻¹.h.val (ones 0) = δ (-m - 1) := by
    rw [← hpz]
    exact inv_h (lin p hp) _
  rw [h3] at h2
  have h4 := h2 (-m - 1) (by omega)
  change (if (-m - 1 : ℤ) = -m - 1 then (1 : F) else 0)
    - (if (-m - 1 : ℤ) < -((0 : ℕ) : ℤ) then 0 else 1) = 0 at h4
  rw [ite_eq_left rfl, ite_eq_left (by omega), sub_zero] at h4
  exact one_ne_zero h4

/-! ### Minimality -/

/-- Translations as elements of the affine group. -/
private def ι (x : V) : G := ⟨x, 1⟩

/-- Closed bounded sets of pairs of translations are compact. -/
private theorem isCompact_pairs (k : ℤ) (S : Set ((ℤ → F) × (ℤ → F))) (hS : IsClosed S)
    (hk : ∀ p ∈ S, (∀ i < k, p.1 i = 0) ∧ ∀ i < k, p.2 i = 0) :
    letI := τ
    IsCompact {q : G × G | ∃ d c : V, (d.val, c.val) ∈ S ∧ q = (ι d, ι c)} := by
  let := τ
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  let f : S → G × G := fun p ↦ (ι ⟨p.val.1, k, (hk _ p.property).1⟩,
    ι ⟨p.val.2, k, (hk _ p.property).2⟩)
  have key (φ : S → V) (hφ : Continuous fun p ↦ (φ p).val) (h0 : ∀ p, φ p ∈ K k) :
      Continuous fun p ↦ ι (φ p) := by
    refine continuous_iff_continuousAt.2 fun p s hs ↦ ?_
    obtain ⟨n, hn⟩ := mem_nhds.1 hs
    have h1 : ∀ᶠ q in 𝓝 p, ∀ i ∈ Finset.Ico k n, (φ q).val i = (φ p).val i :=
      (Finset.eventually_all _).2 fun i _ ↦
        ((continuous_apply i).comp hφ).continuousAt.eventually
          ((isOpen_discrete {(φ p).val i}).mem_nhds rfl)
    refine mem_map.2 (h1.mono fun q hq ↦ ?_)
    have h2 : φ q - φ p ∈ K n := fun i hi ↦ by
      change (φ q).val i - (φ p).val i = 0
      rcases lt_or_ge i k with h | h
      · rw [h0 q i h, h0 p i h, sub_zero]
      · rw [hq i (Finset.mem_Ico.2 ⟨h, hi⟩), sub_self]
    have := hn (ι (φ q - φ p)) ⟨h2, fun x _ ↦ by
      change x - x ∈ _
      rw [sub_self]
      exact (K n).zero_mem⟩
    have e : ι (φ p) * ι (φ q - φ p) = ι (φ q) :=
      G.ext (add_sub_cancel (φ p) (φ q)) (one_mul _)
    rwa [e] at this
  have hf : Continuous f := (key (fun p : S ↦ ⟨p.val.1, k, (hk _ p.property).1⟩)
    (continuous_fst.comp continuous_subtypeVal)
    fun p ↦ (hk _ p.property).1).prodMk (key (fun p : S ↦ ⟨p.val.2, k, (hk _ p.property).2⟩)
    (continuous_snd.comp continuous_subtypeVal)
    fun p ↦ (hk _ p.property).2)
  have : {q : G × G | ∃ d c : V, (d.val, c.val) ∈ S ∧ q = (ι d, ι c)} = range f := by
    ext q
    constructor
    · rintro ⟨d, c, h, rfl⟩
      exact ⟨⟨_, h⟩, rfl⟩
    · rintro ⟨p, rfl⟩
      exact ⟨_, _, p.property, rfl⟩
  rw [this]
  exact isCompact_range hf

section Coarser

variable (t : TopologicalSpace G) (hle : τ ≤ t) (hpt : @IsParatopologicalGroup G _ t)
  (h2 : @T2Space G t)

include hle hpt h2

/-- Elements close to the identity in a coarser topology move compact sets off disjoint compact
sets. -/
private theorem avoid (s : G) (k : ℤ) (S : Set ((ℤ → F) × (ℤ → F))) (hS : IsClosed S)
    (hk : ∀ p ∈ S, (∀ i < k, p.1 i = 0) ∧ ∀ i < k, p.2 i = 0)
    (h : ∀ d c : V, (d.val, c.val) ∈ S → d ≠ c) :
    ∀ᶠ g in @nhds G t 1, ∀ d c : V, (d.val, c.val) ∈ S → g * (ι d * s) ≠ ι c * s * g := by
  have hc0 := isCompact_pairs k S hS hk
  have hc : @IsCompact (G × G) (@instTopologicalSpaceProd _ _ t t)
      {q : G × G | ∃ d c : V, (d.val, c.val) ∈ S ∧ q = (ι d, ι c)} := by
    have hid : @Continuous _ _ (@instTopologicalSpaceProd _ _ τ τ)
        (@instTopologicalSpaceProd _ _ t t) (id : G × G → G × G) :=
      continuous_id_iff_le.2 (inf_le_inf (induced_mono hle) (induced_mono hle))
    have := @IsCompact.image _ _ (@instTopologicalSpaceProd _ _ τ τ)
      (@instTopologicalSpaceProd _ _ t t) _ _ hc0 hid
    rwa [image_id] at this
  let := t
  have hm : Continuous fun p : G × G ↦ p.1 * p.2 := hpt
  have hopen : IsOpen {p : G × (G × G) | p.1 * (p.2.1 * s) ≠ p.2.2 * s * p.1} := by
    refine isOpen_ne_fun (hm.comp (continuous_fst.prodMk
      (hm.comp ((continuous_fst.comp continuous_snd).prodMk continuous_const))))
      (hm.comp ((hm.comp ((continuous_snd.comp continuous_snd).prodMk continuous_const)).prodMk
        continuous_fst))
  have := hc.eventually_forall_of_forall_eventually (x₀ := (1 : G))
    (P := fun g q ↦ g * (q.1 * s) ≠ q.2 * s * g) (by
      rintro _ ⟨d, c, hdc, rfl⟩
      refine hopen.mem_nhds ?_
      change 1 * (ι d * s) ≠ ι c * s * 1
      rw [one_mul, mul_one]
      exact fun he ↦ h d c hdc (congrArg G.v (mul_right_cancel he)))
  exact this.mono fun g hg d c hdc ↦ hg _ ⟨d, c, hdc, rfl⟩

omit hle h2 in
private theorem exists_square {s : Set G} (hs : s ∈ @nhds G t 1) :
    ∃ P ∈ @nhds G t 1, ∀ a ∈ P, ∀ b ∈ P, a * b ∈ s := by
  let := t
  have hm : Continuous fun p : G × G ↦ p.1 * p.2 := hpt
  have := hm.continuousAt.preimage_mem_nhds (x := ((1 : G), (1 : G))) (t := s)
    (by rwa [one_mul])
  rw [nhds_prod_eq] at this
  obtain ⟨a, ha, b, hb, hab⟩ := mem_prod_iff.1 this
  exact ⟨a ∩ b, inter_mem ha hb, fun x hx y hy ↦ hab (mk_mem_prod hx.1 hy.2)⟩

omit hpt h2 in
private theorem exists_U_subset {s : Set G} (hs : s ∈ @nhds G t 1) : ∃ m, U m ⊆ s := by
  obtain ⟨m, hm⟩ := mem_nhds.1 (nhds_mono hle hs)
  exact ⟨m, fun u hu ↦ by simpa using hm u hu⟩

omit hle hpt h2 in
private theorem isClosed_vanish (k : ℤ) : IsClosed {x : ℤ → F | ∀ i < k, x i = 0} := by
  have : {x : ℤ → F | ∀ i < k, x i = 0} = ⋂ i, ⋂ (_ : i < k), {x | x i = 0} := by
    ext x; simp
  rw [this]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

omit hle hpt h2 in
private theorem isOpen_vanish {k n : ℤ} :
    ∃ O : Set (ℤ → F), IsOpen O ∧ ∀ x : ℤ → F,
      (∀ i < k, x i = 0) → (x ∈ O ↔ ∀ i < n, x i = 0) := by
  refine ⟨⋂ i ∈ Finset.Ico k n, {x | x i = 0}, isOpen_biInter_finset fun i _ ↦
    isOpen_discrete ({0} : Set F) |>.preimage
      (continuous_apply (A := fun _ : ℤ ↦ F) i), fun x hx ↦ ?_⟩
  simp only [mem_iInter, Finset.mem_Ico, mem_ofPred_eq]
  refine ⟨fun h i hi ↦ ?_, fun h i hi ↦ h i hi.2⟩
  rcases lt_or_ge i k with h1 | h1
  · exact hx i h1
  · exact h i ⟨h1, hi⟩

/-- Linear parts of elements close to the identity map a compact subgroup into a compact one. -/
private theorem bounded (n : ℕ) : ∃ m : ℕ,
    ∀ᶠ g in @nhds G t 1, ∀ x ∈ K (-n), g.h.val x ∈ K (-m) := by
  have h1 := avoid t hle hpt h2 1 (-n - 1)
    ({x : ℤ → F | ∀ i < -(n : ℤ), x i = 0} ×ˢ {(ones (n + 1)).val})
    ((isClosed_vanish _).prod isClosed_singleton) (by
      rintro ⟨x, y⟩ ⟨hx, hy⟩
      refine ⟨fun i hi ↦ hx i (by omega), fun i hi ↦ ?_⟩
      rw [mem_singleton_iff.1 hy]
      exact ite_eq_left (by omega)) (by
      rintro d c ⟨hd, hc⟩ rfl
      have h3 : d.val (-n - 1) = 0 := hd (-n - 1) (by omega)
      rw [show d.val = (ones (n + 1)).val from hc] at h3
      change (if (-n - 1 : ℤ) < -((n + 1 : ℕ) : ℤ) then (0 : F) else 1) = 0 at h3
      rw [ite_eq_right (by omega)] at h3
      exact one_ne_zero h3)
  obtain ⟨P, hP, hPP⟩ := exists_square t hpt h1
  obtain ⟨m, hm⟩ := exists_U_subset t hle hP
  refine ⟨m, mem_of_superset hP fun g hg x hx ↦ ?_⟩
  by_contra hz
  obtain ⟨p, hp, hpm, hpz⟩ := exists_move m (ones_apply (n + 1) m) hz
  -- move the element so that the translation part does not matter
  have h3 := hPP _ (hm (lin_mem hp hpm)) g hg
  refine h3 x (ones (n + 1)) ⟨hx, rfl⟩ (G.ext ?_ ?_)
  · rw [mul_one, mul_one, mul_v, mul_v, mul_h]
    change _ + p (g.h.val x) = ones (n + 1) + (lin p hp * g).v
    rw [hpz]
    exact add_comm _ _
  · rw [mul_one, mul_one]
    change _ * 1 = 1 * _
    rw [mul_one, one_mul]

private theorem linear_part (n : ℕ) :
    ∀ᶠ g in @nhds G t 1, ∀ x ∈ K (-n), g.h.val x - x ∈ K n := by
  obtain ⟨m, hm⟩ := bounded t hle hpt h2 n
  obtain ⟨O, hO, hOn⟩ := isOpen_vanish (k := -(n + m : ℤ)) (n := n)
  have h1 := avoid t hle hpt h2 1 (-(n + m : ℤ))
    (({x : ℤ → F | ∀ i < -(n : ℤ), x i = 0} ×ˢ {x : ℤ → F | ∀ i < -(m : ℤ), x i = 0}) ∩
      (fun p ↦ p.2 - p.1) ⁻¹' Oᶜ)
    (((isClosed_vanish _).prod (isClosed_vanish _)).inter
      (hO.isClosed_compl.preimage (continuous_snd.sub continuous_fst))) (by
      rintro ⟨x, y⟩ ⟨⟨hx, hy⟩, -⟩
      exact ⟨fun i hi ↦ hx i (by omega), fun i hi ↦ hy i (by omega)⟩) (by
      rintro d c ⟨-, h⟩ rfl
      refine h ((hOn _ fun i _ ↦ ?_).2 fun i _ ↦ ?_) <;>
      · change d.val i - d.val i = 0
        exact sub_self _)
  filter_upwards [hm, h1] with g hg h1 x hx
  by_contra hc
  refine h1 x (g.h.val x) ⟨⟨hx, hg x hx⟩,
    fun hmem ↦ hc ((hOn _ fun i hi ↦ ?_).1 hmem)⟩ (G.ext ?_ ?_)
  · change (g.h.val x).val i - x.val i = 0
    rw [hg x hx i (by omega), hx i (by omega), sub_zero]
  · rw [mul_one, mul_one, mul_v, mul_v]
    exact add_comm _ _
  · rw [mul_one, mul_one]
    change _ * 1 = 1 * _
    rw [mul_one, one_mul]

omit hle hpt h2 in
/-- Negation. -/
private theorem exists_neg : ∃ p ∈ H, ∀ x, p x = -x := by
  refine ⟨AddEquiv.neg V, ⟨⟨fun n ↦ ⟨n, fun x hx ↦ (K n).neg_mem hx⟩,
    fun n ↦ ⟨n, fun x hx ↦ (K n).neg_mem hx⟩⟩, fun n ↦ ⟨n, fun x hx ↦ (K n).neg_mem hx⟩,
    fun n ↦ ⟨n, fun x hx ↦ (K n).neg_mem hx⟩⟩, fun _ ↦ rfl⟩

omit hle hpt h2 in
private theorem three (x : V) : -x = x + x := by
  refine Subtype.ext (funext fun i ↦ ?_)
  change -x.val i = x.val i + x.val i
  generalize x.val i = a
  revert a
  decide

/-- Translation parts of elements close to the identity avoid compact sets without zero. -/
private theorem avoid_translation (k : ℤ) (S : Set (ℤ → F)) (hS : IsClosed S)
    (hk : ∀ x ∈ S, ∀ i < k, x i = 0) (h0 : 0 ∉ S) (hneg : ∀ x ∈ S, -x ∈ S) :
    ∀ᶠ g in @nhds G t 1, g.v.val ∉ S := by
  obtain ⟨p, hp, hpn⟩ := exists_neg
  have h1 := avoid t hle hpt h2 (lin p hp) k ({0} ×ˢ S) (isClosed_singleton.prod hS) (by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    refine ⟨fun i _ ↦ ?_, hk y hy⟩
    rw [mem_singleton_iff.1 hx]
    rfl) (by
    rintro d c ⟨hd, hc⟩ rfl
    exact h0 (mem_singleton_iff.1 hd ▸ hc))
  filter_upwards [h1] with g hg hS'
  refine hg 0 (-g.v) ⟨rfl, hneg _ hS'⟩ (G.ext ?_ (Subtype.ext (AddEquiv.ext fun x ↦ ?_)))
  · have e1 : (ι 0 * lin p hp : G).v = 0 := by
      rw [mul_v]
      exact add_zero _
    have e2 : (ι (-g.v) * lin p hp : G).v = -g.v := by
      rw [mul_v]
      exact add_zero _
    have e3 : (ι (-g.v) * lin p hp : G).h.val g.v = -g.v := by
      rw [mul_h]
      exact hpn _
    rw [mul_v g, mul_v _ g, e1, e2, e3, map_zero, add_zero, three, ← sub_eq_zero]
    rw [show g.v - (g.v + g.v + (g.v + g.v)) = -g.v - (g.v + g.v) by abel, three, sub_self]
  · rw [mul_h, mul_h, mul_h, mul_h]
    change g.h.val (p x) = p (g.h.val x)
    rw [hpn, hpn, map_neg]

private theorem translation_part (n : ℕ) : ∀ᶠ g in @nhds G t 1, g.v ∈ K n := by
  have h1 := avoid_translation t hle hpt h2 0 {(ones 0).val, -(ones 0).val}
    (Set.toFinite _).isClosed (by
      rintro x (rfl | rfl) i hi
      · exact ite_eq_left (by simpa using hi)
      · change -(if i < -((0 : ℕ) : ℤ) then (0 : F) else 1) = 0
        rw [ite_eq_left (by simpa using hi), neg_zero]) (by
      rintro (h | h)
      · exact ones_apply 0 0 (congrFun h.symm _)
      · exact ones_apply 0 0 (neg_eq_zero.1 (congrFun h.symm ((0 : ℕ) : ℤ)))) (by
      rintro x (rfl | rfl)
      · exact Or.inr rfl
      · exact Or.inl (neg_neg _))
  obtain ⟨R, hR, hRR⟩ := exists_square t hpt h1
  obtain ⟨m, hm⟩ := exists_U_subset t hle hR
  have h3 (g : G) (hg : g ∈ R) : g.v ∈ K (-m) := by
    by_contra hz
    obtain ⟨p, hp, hpm, hpz⟩ := exists_move m (ones_apply 0 m) hz
    refine hRR _ (hm (lin_mem hp hpm)) g hg (Or.inl (congrArg Subtype.val ?_))
    rw [mul_v]
    change 0 + p g.v = _
    rw [zero_add, hpz]
  obtain ⟨O, hO, hOn⟩ := isOpen_vanish (k := -(m : ℤ)) (n := n)
  have h4 := avoid_translation t hle hpt h2 (-m)
    ({x : ℤ → F | ∀ i < -(m : ℤ), x i = 0} ∩ Oᶜ) ((isClosed_vanish _).inter hO.isClosed_compl)
    (fun x hx ↦ hx.1) (fun h ↦ h.2 ((hOn 0 h.1).2 fun _ _ ↦ rfl)) (by
      rintro x ⟨hx, hx'⟩
      have h5 : ∀ i < -(m : ℤ), (-x) i = 0 := fun i hi ↦ by rw [Pi.neg_apply, hx i hi, neg_zero]
      refine ⟨h5, fun h ↦ hx' ((hOn x hx).2 fun i hi ↦ ?_)⟩
      exact neg_eq_zero.1 ((hOn _ h5).1 h i hi))
  filter_upwards [hR, h4] with g hg h4
  by_contra hc
  exact h4 ⟨h3 g hg, fun h ↦ hc ((hOn _ (h3 g hg)).1 h)⟩

private theorem eq_τ : t = τ := by
  refine le_antisymm (fun s hs ↦ ?_) hle
  let := t
  have hm : Continuous fun p : G × G ↦ p.1 * p.2 := hpt
  refine isOpen_iff_mem_nhds.2 fun g hg ↦ ?_
  obtain ⟨n, hn⟩ := hs g hg
  have h1 : U n ∈ 𝓝 (1 : G) := by
    filter_upwards [translation_part t hle hpt h2 n, linear_part t hle hpt h2 n] with g h1 h2
    exact ⟨h1, h2⟩
  have h3 : Continuous fun x : G ↦ g⁻¹ * x := hm.comp (continuous_const.prodMk continuous_id)
  have h4 := h3.continuousAt.preimage_mem_nhds (x := g) (t := U n) (by rwa [inv_mul_cancel])
  refine mem_of_superset h4 fun x hx ↦ ?_
  have := hn _ hx
  rwa [mul_inv_cancel_left] at this

end Coarser

/-- **TBE-OP-0895** is true: there is a minimal Hausdorff paratopological group that is not a
topological group. -/
public theorem op0895 : ExistsMinimalHausdorffParatopologicalGroupNotTopologicalGroup :=
  ⟨G, inferInstance, τ, isParatopologicalGroup, t2, not_isTopologicalGroup, eq_τ⟩

end TopologyByExample.OpenProblems.Resolved.MinimalParatop
