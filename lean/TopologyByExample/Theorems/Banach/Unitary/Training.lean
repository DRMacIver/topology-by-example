/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Free
public import TopologyByExample.Theorems.Banach.Unitary.RayTests
public import TopologyByExample.Theorems.Banach.Unitary.Compression
public import TopologyByExample.Theorems.Banach.Unitary.FreeLevel
public import Mathlib.Data.Set.FiniteExhaustion

/-!
# Testing a finite exhaustion of a free group

List words so that the first k tested words lie in the kth stage.
A test fixes the chosen orbit vectors up to a scalar. The accompanying
neighborhood bounds the cost of applying it to any orbit vector.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup

universe u v w z

open TopologyByExample.Banach.Unitary

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {G : Type*} [Group G] [MetricSpace G]
variable {n k : ℕ} {π : Γ →* E ≃ₗᵢ[ℂ] E} {v : E} {τ : Γ →* G}

/-- A fixed enumeration of all the words. -/
def listing : ℕ → Γ := (exists_surjective_nat Γ).choose

/-- Finite sets of words to be tested at successive stages. -/
def train (k : ℕ) : Finset Γ := by
  classical
  exact ((Finset.range k).image listing).filter (· ∈ level k)

theorem train_level (hk : k ≤ n) : (train k : Set Γ) ⊆ level n := by
  classical
  intro w hw
  exact level_mono hk (Finset.mem_filter.mp hw).2

theorem eventually_level (w : Γ) : ∀ᶠ n in atTop, w ∈ level n := by
  obtain ⟨n, hn⟩ := exists_level w
  exact (eventually_ge_atTop n).mono fun _ h ↦ level_mono h hn

theorem eventually_train (w : Γ) : ∀ᶠ k in atTop, w ∈ train k := by
  classical
  obtain ⟨i, hi⟩ := (show Surjective listing from (exists_surjective_nat Γ).choose_spec) w
  filter_upwards [eventually_gt_atTop i, eventually_level w] with k hk hw
  exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hk, hi⟩, hw⟩

/-- Data controlling a new generator at the given stage. -/
structure Test (n : ℕ) (π : Γ →* E ≃ₗᵢ[ℂ] E) (v : E) (τ : Γ →* G) (k : ℕ) where
  /-- The symmetric operator assigned to either sign. -/
  T : FiniteTest (level n) π v
  bound : ∀ x, ‖T.op x‖ ≤ factor k * ‖x‖
  fixed : ∀ w ∈ train k, T.op (π w v) = factor k • π w v
  /-- Allowed target values of the generator. -/
  U : Set G
  open_U : IsOpen U
  one : 1 ∈ U
  full : k = 0 → U = univ
  control : ∀ b : G, b ∈ U ∨ b⁻¹ ∈ U → ∀ w ∈ level n, ∃ z ∈ level n,
    Approximates (b * τ w) (T.op (π w v)) (τ z) (π z v)

theorem Test.contract (t : Test n π v τ k) (x : E) : ‖t.T.op x‖ ≤ ‖x‖ :=
  (t.bound x).trans (mul_le_of_le_one_left (norm_nonneg _) (factor_lt k).le)

end TopologyByExample.Banach.FreeStage
