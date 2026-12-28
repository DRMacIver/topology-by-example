/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.Hom.CompleteLattice

/-!
# Boolean names for reals in four relational systems

A name of an integer is a partition of unity, allowing zero pieces. A sequence of
such partitions names a Baire real. Coordinatewise decoding lets the same type
name slaloms, null codes and Cantor reals. Every operation on truth values in
the four relations is preserved by a complete homomorphism.

For null sets we use a limsup of clopens whose measures have summable bounds.
A plain intersection of finite clopens would give only closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation

/-- Boolean values of the possible outcomes of a natural number. -/
@[ext]
structure NatName (B : Type u) [CompleteBooleanAlgebra B] where
  /-- Truth value of equality to each ground integer. -/
  val : ℕ → B
  /-- Some value is attained. -/
  total : (⨆ n, val n) = ⊤
  /-- Distinct values are incompatible. -/
  disjoint : Pairwise fun i j => Disjoint (val i) (val j)

/-- Boolean names for Baire reals. -/
abbrev RealName (B : Type u) [CompleteBooleanAlgebra B] := ℕ → NatName B

variable {B : Type u} {C : Type v} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]

/-- The constant name of an integer. -/
def NatName.check (k : ℕ) : NatName B where
  val n := if k = n then ⊤ else ⊥
  total := top_unique (le_iSup_of_le k (by rw [ite_eq_left rfl]))
  disjoint := by
    intro i j hij
    by_cases hi : k = i
    · rw [ite_eq_right (hi ▸ hij : k ≠ j)]
      exact disjoint_bot_right
    · rw [ite_eq_right hi]
      exact disjoint_bot_left

instance : Inhabited (NatName B) := ⟨NatName.check 0⟩

/-- Transport an integer-valued name along a complete homomorphism. -/
def NatName.map (f : CompleteLatticeHom B C) (x : NatName B) : NatName C where
  val n := f (x.val n)
  total := by rw [← map_iSup, x.total, map_top]
  disjoint := fun _ _ hij => (x.disjoint hij).map f

/-- Push a name for a Baire real forward coordinate by coordinate. -/
def mapReal (f : CompleteLatticeHom B C) (x : RealName B) : RealName C :=
  fun n => (x n).map f

theorem mapReal_val (f : CompleteLatticeHom B C) (x : RealName B) (n k : ℕ) :
    (mapReal f x n).val k = f ((x n).val k) := rfl

/-- The truth value of equality in the extension. -/
def realEq (x y : RealName B) : B :=
  ⨅ n, ⨆ k, (x n).val k ⊓ (y n).val k

theorem map_realEq (f : CompleteLatticeHom B C) (x y : RealName B) :
    f (realEq x y) = realEq (mapReal f x) (mapReal f y) := by
  simp only [realEq, map_iInf, map_iSup, map_inf, mapReal_val]

/-- Test a ground relation on two integer-valued names. -/
def NatName.test (r : ℕ → ℕ → Prop) (x y : NatName B) : B :=
  ⨆ i : ℕ, ⨆ j : ℕ, ⨆ _ : r i j, x.val i ⊓ y.val j

/-- Truth of a sequence of assertions on a tail of the naturals. -/
def tailValue (v : ℕ → B) : B :=
  ⨆ N : ℕ, ⨅ n ≥ N, v n

/-- A slalom at coordinate n has width at most n + 1. -/
abbrev SlalomPiece (n : ℕ) := {s : Finset ℕ // s.card ≤ n + 1}

instance (n : ℕ) : Nonempty (SlalomPiece n) :=
  ⟨⟨∅, by simp only [Finset.card_empty, Nat.zero_le]⟩⟩

/-- A code for a clopen is a set of words of one common length. -/
abbrev ClopenPiece := Σ m : ℕ, Finset (Fin m → Bool)

/-- A clopen of measure at most (1/2)^n. -/
abbrev SmallPiece (n : ℕ) := {s : ClopenPiece // s.2.card * 2 ^ n ≤ 2 ^ s.1}

instance (n : ℕ) : Nonempty (SmallPiece n) :=
  ⟨⟨⟨0, ∅⟩, by simp only [Finset.card_empty, Nat.zero_mul, Nat.zero_le]⟩⟩

/-- A fixed enumeration of the slalom pieces. -/
def slalom (n : ℕ) : ℕ → SlalomPiece n :=
  Classical.choose (exists_surjective_nat (SlalomPiece n))

theorem slalom_onto (n : ℕ) : Function.Surjective (slalom n) :=
  Classical.choose_spec (exists_surjective_nat (SlalomPiece n))

/-- A fixed enumeration of the allowed clopens at each position of a null code. -/
def piece (n : ℕ) : ℕ → SmallPiece n :=
  Classical.choose (exists_surjective_nat (SmallPiece n))

theorem piece_onto (n : ℕ) : Function.Surjective (piece n) :=
  Classical.choose_spec (exists_surjective_nat (SmallPiece n))

/-- Bits read by testing whether the corresponding Baire coordinate is positive. -/
def bitValue (x : RealName B) (n : ℕ) (b : Bool) : B :=
  if b then ((x n).val 0)ᶜ else (x n).val 0

/-- Membership of the Cantor real coded by a name in a finite clopen. -/
def clopenValue (y : RealName B) (s : ClopenPiece) : B :=
  ⨆ w ∈ s.2, ⨅ j : Fin s.1, bitValue y j (w j)

/-- Membership in the n-th piece of the sequence of clopens coded by x. -/
def hit (x y : RealName B) (n : ℕ) : B :=
  ⨆ k, (x n).val k ⊓ clopenValue y (piece n k).val

/-- The relations for localization, null-set avoidance, domination and
eventual difference, respectively. The value is the truth of the relation. -/
def rel (i : Fin 4) (x y : RealName B) : B :=
  match i with
  | 0 => tailValue fun n => NatName.test (fun k j => k ∈ (slalom n j).val) (x n) (y n)
  | 1 => tailValue fun n => (hit x y n)ᶜ
  | 2 => tailValue fun n => NatName.test (· ≤ ·) (x n) (y n)
  | 3 => tailValue fun n => NatName.test (· ≠ ·) (x n) (y n)

/-- The second name is forced to bound the first one. -/
def bound (i : Fin 4) (x y : RealName B) : Prop := rel i x y = ⊤

/-- The first name is forced to escape the second one. -/
def escape (i : Fin 4) (x y : RealName B) : Prop := rel i x y = ⊥

theorem map_bitValue (f : CompleteLatticeHom B C) (x : RealName B) (n : ℕ) (b : Bool) :
    f (bitValue x n b) = bitValue (mapReal f x) n b := by
  cases b <;> simp only [bitValue, Bool.false_eq_true, ↓reduceIte, mapReal_val, map_compl']

theorem map_hit (f : CompleteLatticeHom B C) (x y : RealName B) (n : ℕ) :
    f (hit x y n) = hit (mapReal f x) (mapReal f y) n := by
  simp only [hit, clopenValue, map_iSup, map_iInf, map_inf, mapReal_val, map_bitValue]

theorem map_rel (f : CompleteLatticeHom B C) (i : Fin 4) (x y : RealName B) :
    f (rel i x y) = rel i (mapReal f x) (mapReal f y) := by
  match i with
  | 0 | 1 | 2 | 3 =>
    simp only [rel, tailValue, NatName.test, map_iSup, map_iInf, map_inf, map_compl', map_hit,
      mapReal, NatName.map]

end TopologyByExample.Forcing.Preparation
