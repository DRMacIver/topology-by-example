/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Shells

/-!
# A Boolean group on Baire space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch)

/-- Coordinatewise bitwise exclusive or. -/
def plus (x y : Branch) : Branch := fun n ↦ x n ^^^ y n

/-- Coordinatewise bitwise exclusive or. -/
scoped infixl:65 " ⊕ₙ " => TopologyByExample.NodecOrbit.plus

theorem comm (x y : Branch) : x ⊕ₙ y = y ⊕ₙ x :=
  funext fun _ ↦ Nat.xor_comm _ _

theorem assoc (x y z : Branch) : (x ⊕ₙ y) ⊕ₙ z = x ⊕ₙ (y ⊕ₙ z) :=
  funext fun _ ↦ Nat.xor_assoc _ _ _

theorem swap (x y z : Branch) : x ⊕ₙ (y ⊕ₙ z) = y ⊕ₙ (x ⊕ₙ z) := by
  rw [← assoc, comm x y, assoc]

@[simp] theorem self (x : Branch) : x ⊕ₙ x = 0 :=
  funext fun _ ↦ Nat.xor_self _

@[simp] theorem zero_right (x : Branch) : x ⊕ₙ 0 = x :=
  funext fun _ ↦ Nat.xor_zero _

@[simp] theorem zero_left (x : Branch) : 0 ⊕ₙ x = x := by rw [comm, zero_right]

@[simp] theorem cancel (x y : Branch) : x ⊕ₙ (x ⊕ₙ y) = y := by
  rw [← assoc, self, zero_left]

/-- Translation is a homeomorphism of the original Polish space. -/
def shift (x : Branch) : Branch ≃ₜ Branch where
  toFun := plus x
  invFun := plus x
  left_inv := cancel x
  right_inv := cancel x
  continuous_toFun := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun k ↦ x i ^^^ k)).comp (continuous_apply i)
  continuous_invFun := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun k ↦ x i ^^^ k)).comp (continuous_apply i)

@[simp] theorem shift_apply (x y : Branch) : shift x y = x ⊕ₙ y := rfl

/-- Being closed under the Boolean group operations. -/
structure Subgroup (S : Set Branch) : Prop where
  /-- The neutral element. -/
  zero : 0 ∈ S
  /-- Addition, which is also subtraction. -/
  add : ∀ x ∈ S, ∀ y ∈ S, x ⊕ₙ y ∈ S

/-- Adjoin one generator. -/
def adjoin (S : Set Branch) (x : Branch) := S ∪ plus x '' S

theorem adjoin_countable {S : Set Branch} (hc : S.Countable) (x : Branch) :
    (adjoin S x).Countable := hc.union (hc.image _)

theorem Subgroup.adjoin {S : Set Branch} (hs : Subgroup S) (x : Branch) :
    Subgroup (NodecOrbit.adjoin S x) := by
  refine ⟨.inl hs.zero, ?_⟩
  rintro y (hy | ⟨y, hy, rfl⟩) z (hz | ⟨z, hz, rfl⟩)
  · exact .inl (hs.add _ hy _ hz)
  · rw [swap]
    exact .inr (mem_image_of_mem _ (hs.add _ hy _ hz))
  · rw [assoc]
    exact .inr (mem_image_of_mem _ (hs.add _ hy _ hz))
  rw [assoc, swap y, cancel]
  exact .inl (hs.add _ hy _ hz)

/-- The common countable dense subgroup. -/
def seed : Set Branch := {x | ∃ n, ∀ m ≥ n, x m = 0}

theorem seed_subgroup : Subgroup seed := by
  refine ⟨⟨0, fun _ _ ↦ rfl⟩, ?_⟩
  rintro x ⟨n, hn⟩ y ⟨m, hm⟩
  refine ⟨max n m, fun k hk ↦ ?_⟩
  simp [plus, hn k ((le_max_left _ _).trans hk), hm k ((le_max_right _ _).trans hk)]

/-- Extend a finite sequence by zeros. -/
def truncate (n : ℕ) (f : Fin n → ℕ) : Branch := fun i ↦ if hi : i < n then f ⟨i, hi⟩ else 0

theorem seed_countable : seed.Countable := by
  refine (countable_iUnion fun n ↦ countable_range (truncate n)).mono ?_
  rintro x ⟨n, hn⟩
  refine mem_iUnion.mpr ⟨n, (fun i ↦ x i), funext fun i ↦ ?_⟩
  unfold truncate
  split
  · rfl
  exact (hn i (le_of_not_gt ‹_›)).symm

theorem seed_dense : Dense seed := by
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨n, hn⟩ := RigidTraces.cyl_basis (ho.mem_nhds hx)
  refine ⟨truncate n (fun i ↦ x i), hn (PiNat.mem_cylinder_iff.mpr ?_), n, ?_⟩
  · intro i hi
    simp [truncate, hi]
  intro i hi
  simp [truncate, not_lt_of_ge hi]

end TopologyByExample.NodecOrbit
