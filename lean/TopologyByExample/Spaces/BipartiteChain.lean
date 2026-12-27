/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Tactic.DeriveCountable
import Mathlib.Tactic.TypeStar

/-!
# A chain of complete bipartite orders

Below each consecutive pair of maximal points at positions n and n+1
place n+2 minimal points. The principal upper and lower sets are finite,
so the topology of upper sets has a locally finite base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BipartiteChain

/-- The two levels of the chain. -/
inductive Space
  /-- A minimal point in the nth block. -/
  | low (n : ℕ) (i : Fin (n + 2))
  /-- A maximal point joining consecutive blocks. -/
  | high (n : ℕ)
  deriving Countable

open Space

instance : Nontrivial Space := ⟨high 0, high 1, by simp⟩

instance : Infinite Space := Infinite.of_injective high fun _ _ h ↦ high.inj h

/-- The strict comparisons from a minimal point to its two neighbours. -/
def adjacent : Space → Space → Prop
  | low n _, high m => n = m ∨ n + 1 = m
  | _, _ => False

instance : PartialOrder Space where
  le x y := x = y ∨ adjacent x y
  le_refl _ := Or.inl rfl
  le_trans x y z := by
    rintro (rfl | h) (rfl | k)
    · exact Or.inl rfl
    · exact Or.inr k
    · exact Or.inr h
    cases x <;> cases y <;> cases z <;> simp [adjacent] at h k
  le_antisymm x y := by
    rintro (h | h) (k | k)
    · exact h
    · exact h
    · exact k.symm
    cases x <;> cases y <;> simp [adjacent] at h k

instance : TopologicalSpace Space := Topology.upperSet Space

instance : Topology.IsUpperSet Space := ⟨rfl⟩

/-- Minimality makes the lower points closed. -/
theorem closed_low (n : ℕ) (i : Fin (n + 2)) : IsClosed ({low n i} : Set Space) := by
  refine Topology.IsUpperSet.isClosed_iff_isLower.mpr ?_
  rintro x y (rfl | h) rfl
  · exact rfl
  cases y <;> contradiction

/-- Maximality makes the upper points isolated. -/
theorem open_high (n : ℕ) : IsOpen ({high n} : Set Space) := by
  refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  rintro x y (rfl | h) rfl
  · exact rfl
  cases y <;> contradiction

/-- Every point has a finite least neighbourhood. -/
theorem finite_above (x : Space) : (Ici x).Finite := by
  cases x with
  | high n =>
    exact (finite_singleton (high n)).subset fun y h ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (open_high n) h rfl
  | low n i =>
    refine (((finite_singleton (high (n + 1))).insert (high n)).insert (low n i)).subset ?_
    rintro y (rfl | h)
    · exact Or.inl rfl
    cases y with
    | low => contradiction
    | high m =>
      rcases h with (rfl | rfl)
      · exact Or.inr (Or.inl rfl)
      exact Or.inr (Or.inr rfl)

/-- Each maximal point lies above finitely many minimal points. -/
theorem finite_below (x : Space) : (Iic x).Finite := by
  cases x with
  | low n i =>
    exact (finite_singleton (low n i)).subset fun y h ↦
      Topology.IsUpperSet.isClosed_iff_isLower.mp (closed_low n i) h rfl
  | high n =>
    refine ((((finite_Iic n).biUnion (t := fun m ↦ range (low m))
      fun m _ ↦ finite_range _).insert (high n))).subset ?_
    rintro y (rfl | h)
    · exact Or.inl rfl
    cases y with
    | high => contradiction
    | low m i =>
      change m = n ∨ m + 1 = n at h
      exact Or.inr (mem_iUnion₂.mpr ⟨m, show m ≤ n by omega, mem_range_self i⟩)

/-- The topology has a locally finite base of principal upper sets. -/
theorem locallyFiniteBase : HasLocallyFiniteBase Space := by
  have : LocallyFiniteSpace Space := ⟨fun x ↦ ⟨Ici x, by
    rw [Topology.IsUpperSet.nhds_eq_principal_Ici, mem_principal], finite_above x⟩⟩
  exact (HasPointFiniteBase.of_finite_closure fun x ↦ by
    rw [Topology.IsUpperSet.closure_singleton]
    exact finite_below x).locallyFiniteBase

/-- Every dense subset contains the upper level and is therefore open. -/
theorem submaximal : SubmaximalSpace Space := by
  intro A ha
  refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  rintro x y (rfl | h) hx
  · exact hx
  cases y with
  | low => cases x <;> contradiction
  | high n =>
    obtain ⟨z, hz, ha⟩ := ha.inter_open_nonempty _ (open_high n) (singleton_nonempty _)
    exact (mem_singleton_iff.mp hz) ▸ ha

end TopologyByExample.BipartiteChain
