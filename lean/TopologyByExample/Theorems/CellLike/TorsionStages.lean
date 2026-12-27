/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.HalfUnit

/-!
# Exhaustion by torsion of bounded exponent

Each stage surjects onto its predecessor by doubling. The
same two-element group supplies the kernel in every case.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace DyadicQuotient

/-- Kernel of the nth iterate of doubling. -/
def level (n : ℕ) : AddSubgroup Torsion where
  carrier := {x | (2 : ℕ) ^ n • x = 0}
  zero_mem' := smul_zero _
  add_mem' := by
    intro x y hx hy
    exact (smul_add _ x y).trans (by rw [show _ • x = 0 from hx, show _ • y = 0 from hy,
      add_zero])
  neg_mem' := by
    intro x hx
    exact (smul_neg _ x).trans (by rw [show _ • x = 0 from hx, neg_zero])

theorem level_succ (x : Torsion) (n : ℕ) : x ∈ level (n + 1) ↔ x + x ∈ level n := by
  change (2 : ℕ) ^ (n + 1) • x = 0 ↔ (2 : ℕ) ^ n • (x + x) = 0
  rw [pow_succ, mul_smul, two_smul]

theorem level_mono : Monotone level := by
  apply monotone_nat_of_le_succ
  intro n x hx
  rw [level_succ]
  exact (level n).add_mem hx hx

instance : Subsingleton (level 0) := by
  have h (x : level 0) : x.val = 0 := by
    have hx : (2 : ℕ) ^ 0 • x.val = 0 := x.property
    simpa using hx
  exact ⟨fun x y ↦ Subtype.ext ((h x).trans (h y).symm)⟩

/-- The order-two element at stage n+1. -/
def bit (n : ℕ) : F →+ level (n + 1) where
  toFun x := ⟨halfBit x, by
    rw [level_succ, (halfBit_kernel _).mpr ⟨x, rfl⟩]
    exact (level n).zero_mem⟩
  map_zero' := Subtype.ext (map_zero _)
  map_add' _ _ := Subtype.ext (map_add _ _ _)

/-- Doubling as a map into the previous stage. -/
def down (n : ℕ) : level (n + 1) →+ level n where
  toFun x := ⟨x.val + x.val, (level_succ _ _).mp x.property⟩
  map_zero' := Subtype.ext (zero_add (0 : Torsion))
  map_add' x y := Subtype.ext (add_add_add_comm x.val y.val x.val y.val)

theorem level_sequence (n : ℕ) : Coefficients (bit n) (down n) where
  inj _ _ h := halfBit_injective (congrArg Subtype.val h)
  onto x := by
    obtain ⟨y, hy⟩ := double_onto x.val
    change y + y = x.val at hy
    exact ⟨⟨y, (level_succ _ _).mpr (hy.symm ▸ x.property)⟩, Subtype.ext hy⟩
  kernel x := by
    constructor
    · intro h
      obtain ⟨t, ht⟩ := (halfBit_kernel x.val).mp (congrArg Subtype.val h)
      exact ⟨t, Subtype.ext ht⟩
    · rintro ⟨t, rfl⟩
      exact Subtype.ext ((halfBit_kernel _).mpr ⟨t, rfl⟩)

end DyadicQuotient

end TopologyByExample.CellLike
