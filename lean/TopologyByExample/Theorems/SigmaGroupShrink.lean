/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Pointwise
public import TopologyByExample.Cardinals.Basic

/-!
# Uniform shrinking in a topological group

For each identity neighbourhood fix successively smaller open
symmetric neighbourhoods. These choices will be used before selecting
the root of a Δ-system.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open scoped Pointwise

/-- A neighbourhood of the identity, without an openness condition. -/
abbrev Region (G : Type) [Group G] [TopologicalSpace G] := {P : Set G // P ∈ 𝓝 1}

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

theorem exists_shrink (P : Region G) :
    ∃ E : Region G, IsOpen E.val ∧ (∀ x ∈ E.val, x⁻¹ ∈ E.val) ∧ E.val * E.val ⊆ P.val := by
  obtain ⟨V, ho, h1, hs⟩ := exists_open_nhds_one_mul_subset P.property
  have h : IsOpen (V ∩ V⁻¹) := ho.inter ho.inv
  refine ⟨⟨_, h.mem_nhds (show (1 : G) ∈ V ∩ V⁻¹ by simp [h1])⟩, h, ?_,
    (mul_subset_mul inter_subset_left inter_subset_left).trans hs⟩
  rintro x ⟨hx, hi⟩
  exact ⟨hi, show (x⁻¹)⁻¹ ∈ V by simpa using hx⟩

/-- A single symmetric open square root. -/
def shrink (P : Region G) := (exists_shrink P).choose

/-- A fixed sequence of symmetric open sets starting with a square root of P. -/
def step (P : Region G) : ℕ → Region G
  | 0 => shrink P
  | n + 1 => shrink (step P n)

variable (P : Region G)

theorem step_open (n : ℕ) : IsOpen (step P n).val := by
  cases n with
  | zero => exact (exists_shrink P).choose_spec.1
  | succ n => exact (exists_shrink (step P n)).choose_spec.1

theorem step_one (n : ℕ) : (1 : G) ∈ (step P n).val :=
  mem_of_mem_nhds (step P n).property

theorem step_inv (n : ℕ) {x : G} (hx : x ∈ (step P n).val) : x⁻¹ ∈ (step P n).val := by
  cases n with
  | zero => exact (exists_shrink P).choose_spec.2.1 _ hx
  | succ n => exact (exists_shrink (step P n)).choose_spec.2.1 _ hx

theorem step_mul_zero {x y : G} (hx : x ∈ (step P 0).val) (hy : y ∈ (step P 0).val) :
    x * y ∈ P.val :=
  (exists_shrink P).choose_spec.2.2 (mul_mem_mul hx hy)

theorem step_mul (n : ℕ) {x y : G}
    (hx : x ∈ (step P (n + 1)).val) (hy : y ∈ (step P (n + 1)).val) :
    x * y ∈ (step P n).val :=
  (exists_shrink (step P n)).choose_spec.2.2 (mul_mem_mul hx hy)

theorem step_sub_zero : (step P 0).val ⊆ P.val := by
  intro x hx
  simpa only [mul_one] using step_mul_zero P hx (step_one _ _)

theorem step_sub (n : ℕ) : (step P (n + 1)).val ⊆ (step P n).val := by
  intro x hx
  simpa only [mul_one] using step_mul P n hx (step_one _ _)

end TopologyByExample.SigmaGroup
