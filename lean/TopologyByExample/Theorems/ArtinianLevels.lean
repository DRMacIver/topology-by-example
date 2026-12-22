/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import TopologyByExample.Theorems.ArtinianActions
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Order.Sigma
public import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Tactic.TypeStar

/-!
# A countable ordinal sum of finite orders

Put all points of a level below all points of subsequent levels.
Every bounded set of levels is finite and every pair has a common
specialization. Each homeomorphism preserves every level, so the
actions on individual levels can be specified independently.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- The ordinal sum of a sequence of partial orders with the lower set topology. -/
def Levels (A : ℕ → Type*) := Σₗ n, A n

namespace Levels

variable {A : ℕ → Type*}

instance [∀ n, PartialOrder (A n)] : PartialOrder (Levels A) :=
  inferInstanceAs (PartialOrder (Σₗ n, A n))

noncomputable instance [∀ n, PartialOrder (A n)] : TopologicalSpace (Levels A) :=
  Topology.lowerSet _

instance [∀ n, PartialOrder (A n)] : Topology.IsLowerSet (Levels A) := ⟨rfl⟩

/-- The index of the level. -/
def index (x : Levels A) : ℕ := (ofLex x).1

/-- Include one level in the sum. -/
def point (n : ℕ) (x : A n) : Levels A := toLex ⟨n, x⟩

theorem point_injective (n : ℕ) : Injective (point (A := A) n) :=
  fun _ _ h ↦ sigma_mk_injective (toLex.injective h)

@[simp] theorem index_point (n : ℕ) (x : A n) : index (point n x) = n := rfl

instance [∀ n, Finite (A n)] : Countable (Levels A) :=
  inferInstanceAs (Countable (Σ n, A n))

instance [∀ n, Nonempty (A n)] : Infinite (Levels A) :=
  Infinite.of_injective (fun n ↦ point n (Classical.choice (inferInstance : Nonempty (A n))))
    (fun _ _ h ↦ congrArg index h)

theorem finite_prefix [∀ n, Finite (A n)] (k : ℕ) :
    {x : Levels A | index x ≤ k}.Finite := by
  apply ((finite_Iic k).biUnion (fun i _ ↦ finite_range (point (A := A) i))).subset
  rintro ⟨i, x⟩ hi
  exact mem_biUnion hi (mem_range_self x)

variable [∀ n, PartialOrder (A n)]

instance : T0Space (Levels A) :=
  (t0Space_iff_inseparable _).mpr fun _ _ h ↦ le_antisymm
    (Topology.IsLowerSet.specializes_iff_le.mp h.specializes)
    (Topology.IsLowerSet.specializes_iff_le.mp h.symm.specializes)

/-- Each level has its prescribed specialization order. -/
theorem same {i} {x y : A i} : point i x ⤳ point i y ↔ x ≤ y := by
  rw [Topology.IsLowerSet.specializes_iff_le]
  change (toLex (⟨i, x⟩ : Σ n, A n)) ≤ toLex ⟨i, y⟩ ↔ _
  simp only [Sigma.Lex.le_def, exists_prop]
  change (i < i ∨ i = i ∧ x ≤ y) ↔ x ≤ y
  simp

theorem across {x y : Levels A} (h : index x < index y) : x ⤳ y :=
  Topology.IsLowerSet.specializes_iff_le.mpr (Sigma.Lex.left _ _ h)

theorem index_le {x y : Levels A} (h : x ⤳ y) : index x ≤ index y := by
  by_contra! he
  exact he.ne (congrArg index ((across he).antisymm h).eq)

instance [∀ n, Nonempty (A n)] : UltraconnectedSpace (Levels A) := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  let k := max (index x) (index y) + 1
  obtain ⟨a⟩ := (inferInstance : Nonempty (A k))
  exact ⟨point k a, across (Nat.lt_succ_of_le (le_max_left _ _)),
    across (Nat.lt_succ_of_le (le_max_right _ _))⟩

variable [∀ n, Finite (A n)]

instance : LocallyFiniteSpace (Levels A) := by
  constructor
  intro x
  refine ⟨Iic x, ?_, (finite_prefix (index x)).subset fun y hy ↦ ?_⟩
  · rw [Topology.IsLowerSet.nhds_eq_principal_Iic]
    exact Filter.mem_principal.mpr (Subset.rfl)
  · exact index_le (Topology.IsLowerSet.specializes_iff_le.mpr hy)

instance : ArtinianSpace (Levels A) := by
  refine ArtinianSpace.iff_wellQuasiOrdered.mpr fun f ↦ ?_
  by_contra! h
  have hi : Injective f := by
    intro i j he
    rcases lt_trichotomy i j with hl | rfl | hl
    · exact False.elim (h i j hl (by rw [he]))
    · rfl
    · exact False.elim (h j i hl (by rw [he]))
  have hf : (range f).Finite := by
    apply (finite_prefix (index (f 0))).subset
    rintro _ ⟨n, rfl⟩
    change index (f n) ≤ index (f 0)
    cases n with
    | zero => exact le_rfl
    | succ n => exact le_of_not_gt fun h' ↦ h 0 _ (Nat.succ_pos n) (across h')
  have := hf.to_subtype
  have : Finite ℕ := Finite.of_injective (rangeFactorization f) (hi.codRestrict _)
  exact not_finite ℕ

/-- Distinct levels lie in a strict order, so no automorphism moves a point
to another level. -/
theorem index_image (e : Levels A ≃ₜ Levels A) (x : Levels A) : index (e x) = index x := by
  have aux (g : Levels A ≃ₜ Levels A) (a : Levels A) : index a ≤ index (g a) :=
    le_of_not_gt fun h ↦ h.not_ge (index_le (ArtinianSpace.reverse_specializes g a (across h)))
  exact le_antisymm (by simpa using aux e.symm (e x)) (aux e x)

end Levels
end TopologyByExample
