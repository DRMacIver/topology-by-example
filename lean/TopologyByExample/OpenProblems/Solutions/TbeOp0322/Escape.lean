/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.Topology.Algebra.Group.Compact
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Analysis.Complex.Basic

/-!
# Escape and first-order estimates for locally compact groups

This file states the intermediate properties used in our version of the escape argument
of Yamabe and Gleason. See Tao, *Hilbert's Fifth Problem and Related Topics*, §1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

/-- Weighted variant of the finite trapping estimate. -/
def Weighted (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (U : Set G), IsCompact U → U ∈ 𝓝 (1 : G) → U⁻¹ = U →
    ∀ m : ℕ, 0 < m → ∃ (k : ℕ) (V : Set G), 0 < k ∧ V ∈ 𝓝 (1 : G) ∧
      ∀ c : G → ℝ, (∀ x, 0 < c x) → (∀ x, c x⁻¹ = c x) →
        (∀ l : List G, (l.map c).sum < 1 → l.prod ∈ U) →
        (∀ x (j : ℕ), j * c x ≤ k → x ^ j ∈ V) →
        ∀ l : List G, (l.map c).sum ≤ m → l.prod ∈ U ^ 5

/-- A continuous bounded length with the escape property. -/
structure EscapeLength (G : Type) [Group G] [TopologicalSpace G] where
  /-- Length function. -/
  val : G → ℝ
  /-- Length is nonnegative. -/
  nonneg : ∀ x, 0 ≤ val x
  /-- Length is bounded by one. -/
  le_one : ∀ x, val x ≤ 1
  /-- The identity has zero length. -/
  one : val 1 = 0
  /-- Nonidentity elements have positive length. -/
  pos : ∀ x, x ≠ 1 → 0 < val x
  /-- Symmetry. -/
  inv : ∀ x, val x⁻¹ = val x
  /-- Subadditivity. -/
  mul : ∀ x y, val (x * y) ≤ val x + val y
  /-- Continuity of the length. -/
  continuous : Continuous val
  /-- Length balls form a neighborhood basis. -/
  small : ∀ U ∈ 𝓝 (1 : G), ∃ δ : ℝ, 0 < δ ∧ ∀ x, val x < δ → x ∈ U
  /-- A lower bound on the escape time gives an upper bound on the length. -/
  escape : ∃ U ∈ 𝓝 (1 : G), ∀ x (n : ℕ), (∀ j ≤ n, x ^ j ∈ U) → n * val x ≤ 1
  /-- Conjugation is Lipschitz uniformly on compact sets. -/
  conj : ∀ K : Set G, IsCompact K → ∃ C : ℝ, 0 < C ∧
    ∀ g ∈ K, ∀ x, val (g * x * g⁻¹) ≤ C * val x

instance {G : Type} [Group G] [TopologicalSpace G] : CoeFun (EscapeLength G) (fun _ => G → ℝ) :=
  ⟨EscapeLength.val⟩

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Local quadratic control of commutators. -/
def CommBound (L : EscapeLength G) : Prop :=
  ∃ C r : ℝ, 0 < C ∧ 0 < r ∧ ∀ x y : G, L x < r → L y < r →
    L (x * y * x⁻¹ * y⁻¹) ≤ C * L x * L y

/-- Test functions detecting each displacement with uniform control on the additive defect. -/
def HasTests (L : EscapeLength G) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ x : G, ∃ f : G → ℂ,
    c * L x ≤ ‖f x‖ ∧ (∀ y, ‖f y‖ ≤ C * L y) ∧
      ∀ y z, ‖f (y * z) - f y - f z‖ ≤ C * L y * L z

/-- Conjugation by `z` agrees with the identity to first order. -/
def FlatAt (L : EscapeLength G) (z : G) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ x in 𝓝 (1 : G), L (z * x * z⁻¹ * x⁻¹) ≤ ε * L x

/-- An element undetected by homomorphisms into complex Banach algebras. -/
def Invisible (z : G) : Prop :=
  ∀ (D : Type) [NormedRing D] [NormedAlgebra ℂ D] [CompleteSpace D]
    (ρ : G →* D), Continuous ρ → ρ z = 1

variable [IsTopologicalGroup G]

/-- Pointwise set powers of compact sets in a topological group are compact. -/
theorem compact_set_pow {U : Set G} (h : IsCompact U) (n : ℕ) : IsCompact (U ^ n) := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ]; exact ih.mul h

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
