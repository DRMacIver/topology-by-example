/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileRanked
public import TopologyByExample.Cardinals.FiniteProfileGrid
public import TopologyByExample.Spaces.FiniteNonabelian

/-!
# Finite profiles of sign spaces

Rotate the coordinates cyclically, exposing first one sign, then two,
then three. Each resulting flag is a chain. Averaging over these flags
with the level weights counts every point equally. The same averaging in
each coordinate of the cube reduces the width bound to a weighted grid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored.SignRanks

open SignTriples (Sign Sheet)
open SignTriples.Sign
open SignSymmetries (Total)
open Topology
open scoped SignTriples SignSymmetries

private def bit : Sign → ℕ
  | zero => 0
  | mark _ => 1

private def level (x : Sheet) := bit x.val.1 + bit x.val.2.1 + bit x.val.2.2

private abbrev Flag := Fin 3 × Bool × Bool × Bool

private def line (u : Flag) (i : Fin 3) : Sheet :=
  let a := mark u.2.1
  let b := if i.val = 0 then zero else mark u.2.2.1
  let c := if i.val = 2 then mark u.2.2.2 else zero
  match u.1 with
  | 0 => ⟨(a, b, c), Or.inl (by simp [a])⟩
  | 1 => ⟨(c, a, b), Or.inr (.inl (by simp [a]))⟩
  | 2 => ⟨(b, c, a), Or.inr (.inr (by simp [a]))⟩

/-- Comparing signs amounts to testing for zero or equality. -/
local instance : DecidableLE Sign :=
  fun a b ↦ inferInstanceAs (Decidable (a = zero ∨ a = b))

private theorem aligned : ∀ u i, level (line u i) = i.val + 1 := by decide

private theorem rises : ∀ u i j, i < j → line u i ≤ line u j := by decide

private theorem proper : ∀ x y : Sheet, y ≤ x → x ≠ y → level y < level x := by decide

private theorem reaches : ∀ x : Sheet,
    (∃ y : Sheet, level y = 3 ∧ x ≤ y) ∧ (∃ y : Sheet, level y = 1 ∧ y ≤ x) := by decide

private theorem frequency : ∀ x : Sheet,
    (∑ u : Flag, weigh fun i ↦ if line u i = x then 1 else 0) = 12 := by decide

private theorem exchange {ι : Type} [Fintype ι] (f : ι → Fin 3 → ℕ) :
    (∑ k, weigh (f k)) = weigh (fun i ↦ ∑ k, f k i) := by
  simp only [weigh, Finset.sum_add_distrib, Finset.mul_sum]

private theorem average (f : Sheet → ℕ) :
    (∑ u : Flag, weigh fun i ↦ f (line u i)) = 12 * ∑ x, f x := by
  have basis (x : Sheet) : (∑ u : Flag, weigh fun i ↦ if line u i = x then f x else 0) =
      12 * f x := by
    rw [← frequency x, Finset.sum_mul]
    refine Finset.sum_congr rfl fun u _ ↦ ?_
    simp only [weigh, add_mul, mul_assoc, ite_mul, one_mul, zero_mul]
  rw [Finset.mul_sum]
  simp_rw [← basis]
  rw [Finset.sum_comm]
  simp_rw [exchange]
  simp

private theorem sum_bound (f : Sheet → ℕ) {m : ℕ}
    (h : ∀ u, (weigh fun i ↦ f (line u i)) ≤ m) : ∑ x, f x ≤ 2 * m := by
  have hh := Finset.sum_le_sum (s := Finset.univ) fun u _ ↦ h u
  rw [average, Finset.sum_const, Finset.card_univ, show Fintype.card Flag = 24 by decide,
    smul_eq_mul] at hh
  omega

private theorem sum_exact (f : Sheet → ℕ) {m : ℕ}
    (h : ∀ u, (weigh fun i ↦ f (line u i)) = m) : ∑ x, f x = 2 * m := by
  have hh := average f
  simp_rw [h] at hh
  rw [Finset.sum_const, Finset.card_univ, show Fintype.card Flag = 24 by decide, smul_eq_mul] at hh
  omega

open Classical in
private def up {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) : ℕ :=
  if ∃ y, p y ∧ x ⤳ y then 1 else 0

open Classical in
private theorem start {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) :
    (if p x then 1 else 0) ≤ up p x := by
  unfold up
  split
  next h => rw [ite_eq_left ⟨x, h, specializes_refl x⟩]
  exact Nat.zero_le _

private theorem finish {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) :
    up p x ≤ 1 := by unfold up; split <;> decide

open Classical in
private theorem step {X : Type} [TopologicalSpace X] [T0Space X] (p : X → Prop)
    (hp : ∀ x y, p x → p y → x ⤳ y → x = y)
    (x y : X) (hxy : y ⤳ x) (hne : x ≠ y) :
    up p x + (if p y then 1 else 0) ≤ up p y := by
  unfold up
  split
  next h =>
    obtain ⟨z, hz, hxz⟩ := h
    have hy : ¬ p y := by
      intro hy
      have e := hp y z hy hz (hxy.trans hxz)
      subst z
      exact hne ((inseparable_iff_specializes_and.mpr ⟨hxz, hxy⟩).eq)
    rw [ite_eq_right hy, ite_eq_left ⟨z, hz, hxy.trans hxz⟩]
  rw [zero_add]
  exact start p y

private theorem goes (u : Flag) (i j : Fin 3) (h : i < j) : line u j ⤳ line u i :=
  Topology.IsUpperSet.specializes_iff_le.mpr (rises u i j h)

private theorem diff (u : Flag) (i j : Fin 3) (h : i < j) : line u i ≠ line u j := by
  intro he
  have ht := congrArg level he
  rw [aligned, aligned] at ht
  omega

private theorem levels : Ranked level 1 2 3 8 6 12 := by
  classical
  refine ⟨fun x y h ↦ proper _ _ (Topology.IsUpperSet.specializes_iff_le.mp h),
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [Topology.IsUpperSet.specializes_iff_le]
    exact fun x ↦ (reaches x).1
  · simp only [Topology.IsUpperSet.specializes_iff_le]
    exact fun x ↦ (reaches x).2
  · exact sum_exact _ (m := 4) fun u ↦ by simp [weigh, aligned]
  · exact sum_exact _ (m := 3) fun u ↦ by simp [weigh, aligned]
  · exact sum_exact _ (m := 6) fun u ↦ by simp [weigh, aligned]
  intro p hp
  refine sum_bound _ (m := 6) fun u ↦ ?_
  have a := start p (line u 0)
  have b := step p hp _ _ (goes u 0 1 (by decide)) (diff u _ _ (by decide))
  have c := step p hp _ _ (goes u 1 2 (by decide)) (diff u _ _ (by decide))
  have d := finish p (line u 2)
  simp only [weigh]
  omega

private def depth (x : Total) := level x.1.1 + level x.1.2 + level x.2

private theorem triple_bound (f : Total → ℕ) {m : ℕ}
    (h : ∀ u v w, (weigh fun i ↦ weigh fun j ↦ weigh fun k ↦
      f ((line u k, line v j), line w i)) ≤ m) : ∑ x, f x ≤ 8 * m := by
  simp only [Fintype.sum_prod_type]
  rw [show 8 * m = 2 * (2 * (2 * m)) by omega]
  refine sum_bound _ fun u ↦ ?_
  rw [← exchange]
  refine sum_bound _ fun v ↦ ?_
  simp_rw [← exchange]
  refine sum_bound _ fun w ↦ ?_
  exact h u v w

private theorem triple_count (n : ℕ) (m : ℕ)
    (hn : (weigh fun i ↦ weigh fun j ↦ weigh fun k ↦
      if k.val + 1 + (j.val + 1) + (i.val + 1) = n then 1 else 0) = m) :
    tally (fun x ↦ depth x = n) = 8 * m := by
  simp only [tally, Fintype.sum_prod_type]
  rw [show 8 * m = 2 * (2 * (2 * m)) by omega]
  refine sum_exact _ fun u ↦ ?_
  rw [← exchange]
  refine sum_exact _ fun v ↦ ?_
  simp_rw [← exchange]
  refine sum_exact _ fun w ↦ ?_
  simpa only [depth, aligned] using hn

private theorem mono (x y : Sheet) (h : x ⤳ y) :
    level y ≤ level x ∧ (level y = level x → x = y) := by
  by_cases he : x = y
  · simp [he]
  have ht := levels.strict _ _ h he
  exact ⟨ht.le, fun e ↦ (ht.ne e).elim⟩

private theorem cube : Ranked depth 3 6 9 512 216 5184 := by
  classical
  refine ⟨?_, ?_, ?_, triple_count 9 64 (by decide), triple_count 3 27 (by decide),
    triple_count 6 648 (by decide), ?_⟩
  · intro x y h hne
    obtain ⟨ha, ea⟩ := mono _ _ h.fst.fst
    obtain ⟨hb, eb⟩ := mono _ _ h.fst.snd
    obtain ⟨hc, ec⟩ := mono _ _ h.snd
    unfold depth
    by_contra! h
    exact hne (Prod.ext (Prod.ext (ea (by omega)) (eb (by omega))) (ec (by omega)))
  · rintro ⟨⟨a, b⟩, c⟩
    obtain ⟨x, ex, hx⟩ := levels.above a
    obtain ⟨y, ey, hy⟩ := levels.above b
    obtain ⟨z, ez, hz⟩ := levels.above c
    exact ⟨((x, y), z), by simp [depth, ex, ey, ez], (hx.prod hy).prod hz⟩
  · rintro ⟨⟨a, b⟩, c⟩
    obtain ⟨x, ex, hx⟩ := levels.below a
    obtain ⟨y, ey, hy⟩ := levels.below b
    obtain ⟨z, ez, hz⟩ := levels.below c
    exact ⟨((x, y), z), by simp [depth, ex, ey, ez], (hx.prod hy).prod hz⟩
  intro p hp
  refine triple_bound _ (m := 648) fun u v w ↦ ?_
  let pt := fun i j k ↦ ((line u k, line v j), line w i)
  refine grid _ (fun i j k ↦ up p (pt i j k)) (fun _ _ _ ↦ start p _)
    (fun _ _ _ ↦ finish p _) ?_ ?_ ?_
  · intro i j k x h
    exact step p hp _ _ ((specializes_refl _).prod (goes w _ _ h))
      (fun he ↦ diff w _ _ h (congrArg Prod.snd he))
  · intro i j k y h
    exact step p hp _ _ (((specializes_refl _).prod (goes v _ _ h)).prod (specializes_refl _))
      (fun he ↦ diff v _ _ h (congrArg (fun t : Total ↦ t.1.2) he))
  · intro i j k z h
    exact step p hp _ _ (((goes u _ _ h).prod (specializes_refl _)).prod (specializes_refl _))
      (fun he ↦ diff u _ _ h (congrArg (fun t : Total ↦ t.1.1) he))

private theorem same (g : SignSymmetries.Bit) (x : Sheet) : level (g • x) = level x := by
  change level (if g.toAdd = 0 then x else SignTriples.opposite x) = _
  split
  · rfl
  have hf (s : Sign) : bit (SignTriples.flip s) = bit s := by cases s <;> rfl
  simp only [level, SignTriples.opposite, hf]

private theorem pair : Nat.card SignSymmetries.Bit = 2 := by
  rw [Nat.card_congr Multiplicative.toAdd, Nat.card_eq_fintype_card, ZMod.card]

/-- The axis, edge and corner counts give all the finite invariants. -/
theorem sheet : Profile Sheet 26 26 8 6 12 6 := levels.profile_t0 (by decide)

/-- The antipodal quotient halves all the level counts. -/
theorem antipodal : Profile SignTriples.Space 13 13 4 3 6 3 := by
  have := SignTriples.t0
  exact levels.quotient SignTriples.quotient_covering same pair
    (by decide) rfl rfl rfl

/-- The group of order eight divides the three extremal counts in the product. -/
theorem dihedral : Profile SignSymmetries.Space 2197 2197 64 27 648 27 := by
  have := SignSymmetries.t0
  have hk : Nat.card SignSymmetries.Symmetry = 8 := by
    rw [Nat.card_congr SemidirectProduct.equivProd, Nat.card_prod, Nat.card_prod, pair]
  have hn : Fintype.card Total = 8 * 2197 := by
    rw [Fintype.card_prod, Fintype.card_prod, show Fintype.card Sheet = 26 by decide]
  have : Finite SignSymmetries.Symmetry := Finite.of_equiv _ SemidirectProduct.equivProd.symm
  refine cube.quotient SignSymmetries.covering ?_ hk hn rfl rfl rfl
  intro g x
  change depth (SignSymmetries.act g x) = _
  unfold SignSymmetries.act
  split <;> simp only [depth, same]
  rw [add_comm (level x.1.2)]

open Cardinal

/-- Removing the all-zero triple leaves 26 points. -/
theorem sheet_size : #Sheet = 26 := by simpa using sheet.size

/-- The 26 points form 13 antipodal pairs. -/
theorem antipodal_size : #SignTriples.Space = 13 := by simpa using antipodal.size

/-- Each of the 2197 orbits consists of eight points. -/
theorem dihedral_size : #SignSymmetries.Space = 2197 := by simpa using dihedral.size

end TopologyByExample.Cardinals.Unfloored.SignRanks
