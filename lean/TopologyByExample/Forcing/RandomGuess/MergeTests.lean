/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Ground
public import TopologyByExample.Forcing.RandomGuess.Merge

/-!
# Merging lists of strings

The tests which should be avoided are finite lists of strings, and a list is bad if it contains an
initial segment of a given point. The concatenation of finitely many lists is a bad list if one of
them is bad, and its weight is at most the sum of the weights. So these tests can be merged. The
section with index `m` consists of the pairs `(i, n)` with `i ≤ n` and `2 m + 4 ≤ n < 2 m + 6`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionTight CreatureQSet Encodable IsGround
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- An arithmetical relation between natural numbers is a set of the model. -/
private theorem exists_rel {R : ℕ → ℕ → Prop} (hR : Ar (reals V) fun p : ℕ × ℕ ↦ R p.1 p.2) :
    ∃ O ∈ V, ∀ x y, ZFSet.pair x y ∈ O ↔ ∃ a b : ℕ, x = zfNat a ∧ y = zfNat b ∧ R a b := by
  have hω := omega_mem (M := V)
  have hA := arithClosed_reals (V := V)
  have hS : natSet.{u} {n | R n.unpair.1 n.unpair.2} ∈ V := by
    have h := hR.comp hA (f := Nat.unpair) (by arith hA [Primrec.unpair])
    unfold Ar at h
    have : {n : ℕ | R n.unpair.1 n.unpair.2} ∈ reals V := by simpa using h
    exact this
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  refine ⟨ZFSet.pairSep (fun a b ↦ ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair a b) q ∈ φ ∧
    q ∈ natSet {n | R n.unpair.1 n.unpair.2}) ZFSet.omega ZFSet.omega,
    pairSep_mem (by zfdef) hω hω, fun x y ↦ pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨hx, hy, q, hq, h1, h2⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hy
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain rfl := (hp a b q).mp h1
    exact ⟨a, b, rfl, rfl, by simpa using h2⟩
  · rintro ⟨a, b, rfl, rfl, h⟩
    exact ⟨zfNat_mem_omega _, zfNat_mem_omega _, _, zfNat_mem_omega _, (hp a b _).mpr rfl,
      by simpa using h⟩

/-- The pairs in the section with index `m`. -/
private def InSection (m i n : ℕ) : Prop := i ≤ n ∧ 2 * m + 4 ≤ n ∧ n < 2 * m + 6

/-- The sections form a set of the model. -/
private theorem exists_index_sets : ∃ J ∈ V, ∀ m i n : ℕ,
    ZFSet.pair (zfNat.{u} m) (ZFSet.pair (zfNat i) (zfNat n)) ∈ J ↔ InSection m i n := by
  have hω := omega_mem (M := V)
  have hA := arithClosed_reals (V := V)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  obtain ⟨O, hO, h⟩ := exists_rel (V := V)
    (R := fun m c ↦ c.unpair.1 ≤ c.unpair.2 ∧ 2 * m + 4 ≤ c.unpair.2 ∧ c.unpair.2 < 2 * m + 6)
    (by arith hA [Primrec.unpair, Primrec.nat_mul.comp (Primrec.const 2) Primrec.fst])
  refine ⟨ZFSet.pairSep (fun m p ↦ ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair p q ∈ φ ∧ ZFSet.pair m q ∈ O)
    ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega),
    pairSep_mem (by zfdef) hω (prod_mem hω hω), fun m i n ↦ pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨-, -, q, hq, h1, h2⟩
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain rfl := (hp i n q).mp h1
    obtain ⟨a, b, ha, hb, h3⟩ := (h _ _).mp h2
    obtain rfl := zfNat_injective ha
    obtain rfl := zfNat_injective hb
    simpa [InSection] using h3
  · intro h3
    exact ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, _,
      zfNat_mem_omega _, (hp i n _).mpr rfl, (h _ _).mpr ⟨_, _, rfl, rfl,
        by simpa [InSection] using h3⟩⟩

/-- The members of a list with a code. -/
private theorem listSet_encode (l : List Str) : listSet (encode l) = {s | s ∈ l} :=
  Set.ext fun _ ↦ ⟨fun ⟨_, h, hs⟩ ↦ encode_injective h ▸ hs, fun h ↦ ⟨l, rfl, h⟩⟩

/-- The weight of a concatenation of lists. -/
private theorem weight_flatMap_le {α : Type*} (f : α → List Str) {c : ℝ≥0∞} (l : List α)
    (h : ∀ x ∈ l, weight {s | s ∈ f x} ≤ c) : weight {s | s ∈ l.flatMap f} ≤ l.length * c := by
  induction l with
  | nil => simp [weight]
  | cons x l ih =>
    have h1 : {s | s ∈ (x :: l).flatMap f} = {s | s ∈ f x} ∪ {s | s ∈ l.flatMap f} := by
      ext s
      simp
    rw [h1]
    refine (weight_union_le _ _).trans ((add_le_add (h x (.head _))
      (ih fun y hy ↦ h y (.tail _ hy))).trans_eq ?_)
    rw [List.length_cons, Nat.cast_add, Nat.cast_one, add_mul, one_mul, add_comm]

/-- The pairs in a section, as a list. -/
private def pairs (m : ℕ) : List (ℕ × ℕ) :=
  (List.range (2 * m + 5)).map (·, 2 * m + 4) ++ (List.range (2 * m + 6)).map (·, 2 * m + 5)

private theorem mem_pairs {m i n : ℕ} : (i, n) ∈ pairs m ↔ InSection m i n := by
  simp only [pairs, InSection, List.mem_append, List.mem_map, List.mem_range, Prod.mk.injEq]
  constructor
  · rintro (⟨a, ha, rfl, rfl⟩ | ⟨a, ha, rfl, rfl⟩) <;> omega
  · rintro ⟨h1, h2, h3⟩
    obtain rfl | rfl : n = 2 * m + 4 ∨ n = 2 * m + 5 := by omega
    · exact .inl ⟨i, by omega, rfl, rfl⟩
    · exact .inr ⟨i, by omega, rfl, rfl⟩

private theorem length_le (m : ℕ) : 4 * m + 11 ≤ 2 ^ (m + 4) := by
  induction m with
  | zero => norm_num
  | succ m ih =>
    rw [show m + 1 + 4 = m + 4 + 1 by ring, pow_succ]
    omega

/-- **The tests given by lists of strings can be merged.** The sets do not depend on the system. -/
theorem exists_merges (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ O ∈ V, ∃ J ∈ V,
    ∀ (y : ℕ → Bool) (S : Set Str) (d : ZFSet.{u}), (tests V y S d).Merges O J := by
  classical
  have hA := arithClosed_reals (V := V)
  obtain ⟨O, hO, h⟩ := exists_rel (V := V) (R := fun a b ↦ listSet a ⊆ listSet b) (by
    have : Ar (reals V) fun p : ℕ × ℕ ↦ ∀ s : Str, (∃ l : List Str, encode l = p.1 ∧ s ∈ l) →
      ∃ l : List Str, encode l = p.2 ∧ s ∈ l := by arith hA
    exact this)
  obtain ⟨J, hJ, h'⟩ := exists_index_sets (V := V)
  refine ⟨O, hO, J, hJ, fun y S d ↦ ⟨fun a b hab hb ha ↦ ?_, fun m ↦ ⟨2 * m + 6, fun i n h ↦ ?_⟩,
    fun j ↦ ⟨2 * j + 4, fun n hn i hi ↦ ⟨(n - 4) / 2, by omega, (h' _ _ _).mpr ⟨hi, by omega,
      by omega⟩⟩⟩, ?_⟩⟩
  · obtain ⟨a, b, rfl, rfl, hs⟩ := (h _ _).mp hab
    obtain ⟨s, hs', he⟩ := mem_testsBad.mp ha
    exact hb (mem_testsBad.mpr ⟨s, hs hs', he⟩)
  · obtain ⟨h1, h2, h3⟩ := (h' _ _ _).mp h
    omega
  rintro ρ hρ
  obtain rfl := ZFSet.mem_singleton.mp hρ
  refine ⟨_, hρ, fun m g hg ↦ ?_⟩
  have key (p : ℕ × ℕ) : ∃ l : List Str, p ∈ pairs m → g p.1 p.2 = zfNat (encode l) ∧
      weight {s | s ∈ l} ≤ 2⁻¹ ^ (2 * m + 4) := by
    by_cases hp : p ∈ pairs m
    · have hs := mem_pairs.mp hp
      obtain ⟨h1, h2⟩ := hg p.1 p.2 ((h' _ _ _).mpr hs)
      obtain ⟨a, ha⟩ := mem_omega_iff.mp (natSet_subset _ h1)
      rw [ha] at h2
      obtain ⟨⟨l, rfl⟩, h3⟩ := mem_testsW.mp h2
      rw [listSet_encode] at h3
      exact ⟨l, fun _ ↦ ⟨ha, h3.trans (pow_le_pow_of_le_one zero_le (by simp) hs.2.1)⟩⟩
    · exact ⟨[], fun h ↦ (hp h).elim⟩
  choose l hl using key
  refine ⟨zfNat (encode ((pairs m).flatMap l)), zfNat_mem_natSet.mpr ⟨_, rfl⟩,
    mem_testsW.mpr ⟨⟨_, rfl⟩, ?_⟩, fun i n hin ↦ ?_⟩
  · rw [listSet_encode]
    refine (weight_flatMap_le l (pairs m) fun p hp ↦ (hl p hp).2).trans ?_
    have h1 : ((pairs m).length : ℝ≥0∞) ≤ 2 ^ (m + 4) := by
      have : (pairs m).length ≤ 2 ^ (m + 4) := by
        refine le_trans (le_of_eq ?_) (length_le m)
        simp only [pairs, List.length_append, List.length_map, List.length_range]
        ring
      exact_mod_cast this
    refine (mul_le_mul_left h1 _).trans_eq ?_
    rw [show 2 * m + 4 = (m + 4) + m by ring, pow_add 2⁻¹ (m + 4) m, ← mul_assoc, ← mul_pow,
      ENNReal.mul_inv_cancel (by simp) (by simp), one_pow, one_mul]
  · have hp := mem_pairs.mpr ((h' _ _ _).mp hin)
    refine (h _ _).mpr ⟨_, _, (hl _ hp).1, rfl, ?_⟩
    rw [listSet_encode, listSet_encode]
    exact fun s hs ↦ List.mem_flatMap.mpr ⟨_, hp, hs⟩

/-- The tests of all systems of the ground model can be merged by the same sets. -/
theorem exists_merges_systems (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    ∃ O ∈ V, ∃ J ∈ V, ∀ T ∈ systems V U, T.Merges O J := by
  obtain ⟨O, hO, J, hJ, h⟩ := exists_merges V
  exact ⟨O, hO, J, hJ, fun _ ⟨_, _, hT⟩ ↦ hT ▸ h _ _ _⟩

end TopologyByExample.Forcing.RandomGuess
