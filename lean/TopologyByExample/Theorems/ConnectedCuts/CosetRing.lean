/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5PolishCutSubgroup
public import Mathlib.Topology.Instances.ZMod

/-!
# Indicators in the punctured Boolean vector space

The coset ring consists of the finite sums, in characteristic two, of
linear subspace indicators. We keep a length bound for later compactness
and counting arguments. Adding a zero indicator allows arbitrary padding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- The ambient Boolean vector space. -/
abbrev V := Conj5PolishCutSubgroup.Vector

/-- Binary functions on the nonzero coordinates. -/
abbrev Bits := Coordinate → Scalar

/-- Linear subspaces of the ambient space. -/
abbrev Flat := Submodule Scalar V

/-- The characteristic function restricted to the nonzero coordinates. -/
def code (L : Flat) : Bits := restriction (Conj5PolishCutSubgroup.indicator L)

open Classical in
theorem code_apply (L : Flat) (x : Coordinate) : code L x = if x.val ∈ L then 1 else 0 :=
  rfl

theorem code_bot : code ⊥ = 0 := by
  funext x
  simp [code_apply, x.property]

theorem code_top : code ⊤ = 1 := by
  funext x
  simp [code_apply]

/-- The Boolean coset ring, regarded as a vector subspace. -/
def ring : Submodule Scalar Bits := Submodule.span Scalar (range code)

/-- Linear combinations of at most the given number of subspace indicators. -/
def pieces : ℕ → Set Bits
  | 0 => {0}
  | n + 1 => {f | ∃ L : Flat, ∃ g ∈ pieces n, f = code L + g}

variable {n m : ℕ} {f g : Bits}

theorem code_mem (L : Flat) : code L ∈ ring :=
  Submodule.subset_span (mem_range_self _)

theorem mem_of_piece (h : f ∈ pieces n) : f ∈ ring := by
  induction n generalizing f with
  | zero =>
    rw [show f = 0 from h]
    exact ring.zero_mem
  | succ n ih =>
    obtain ⟨L, g, hg, rfl⟩ := h
    exact ring.add_mem (code_mem L) (ih hg)

theorem zero_piece (n : ℕ) : (0 : Bits) ∈ pieces n := by
  induction n with
  | zero => exact rfl
  | succ n ih => exact ⟨⊥, 0, ih, by rw [code_bot, add_zero]⟩

theorem add_piece (hf : f ∈ pieces n) (hg : g ∈ pieces m) : f + g ∈ pieces (n + m) := by
  induction n generalizing f with
  | zero =>
    rw [show f = 0 from hf, zero_add, zero_add]
    exact hg
  | succ n ih =>
    obtain ⟨L, f, hf, rfl⟩ := hf
    rw [Nat.succ_add]
    exact ⟨L, f + g, ih hf, add_assoc _ _ _⟩

theorem bit_cases (a : Scalar) : a = 0 ∨ a = 1 := by
  fin_cases a
  · exact Or.inl rfl
  · exact Or.inr rfl

theorem mem_ring_iff : f ∈ ring ↔ ∃ n, f ∈ pieces n := by
  refine ⟨fun h ↦ ?_, fun ⟨_, hf⟩ ↦ mem_of_piece hf⟩
  unfold ring at h
  induction h using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨L, rfl⟩ := hx
    exact ⟨1, L, 0, zero_piece 0, (add_zero _).symm⟩
  | zero => exact ⟨0, zero_piece _⟩
  | add x y _ _ hx hy =>
    obtain ⟨n, hn⟩ := hx
    obtain ⟨m, hm⟩ := hy
    exact ⟨n + m, add_piece hn hm⟩
  | smul c x _ hx =>
    rcases bit_cases c with rfl | rfl
    · rw [zero_smul]
      exact ⟨0, zero_piece _⟩
    · rwa [one_smul]

theorem subgroup_le_ring : subgroup ≤ ring := by
  apply Submodule.map_le_iff_le_comap.mpr
  apply Submodule.span_le.mpr
  rintro _ ⟨L, rfl⟩
  exact code_mem L.val

end TopologyByExample.ConnectedCuts.Boolean
