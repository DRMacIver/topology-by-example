/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.StrongD.Space

/-!
# A product of two strong `d`-spaces that is not a strong `d`-space

Problem TBE-OP-3865 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 8.10) asks whether an arbitrary product of strong `d`-spaces is a strong `d`-space. Jin,
Miao and Li (arXiv:2109.11299, preprint, Example 3.2) answered no: their space `L` is a strong
`d`-space while `L × L` is not. This file formalizes that example, with the square written as the
function space `Bool → L`, which is how the question's arbitrary products are stated.

The space `L` is `Pt true ℕ` from `StrongD.Space`, which also proves
that it is a strong `d`-space. Here the failure for the square follows Claim 4 of Example 3.2,
reindexed from `0`: with `Uₙ = {βₘ | m ≤ n} ∪ {aᵢ | i ≥ n}` and `Vₙ = {aₘ | m ≤ n}`, the open set
`W = ⋃ₙ (Uₙ × Uₙ) ∪ ⋃ₙ (Uₙ × Vₙ)` contains `⋂ₙ ↑(n, 0) ∩ ↑(a, a)`, but no `↑(n, 0) ∩ ↑(a, a)` is
contained in `W`, since it contains `(aₙ, βₙ₊₁)`.

The arXiv version of the paper of Jin, Miao and Li was read directly in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3865

open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.OpenProblems.Solutions.StrongD
open Pt

/-- The space `L` of Jin–Miao–Li's Example 3.2. -/
abbrev L : Type := Pt true ℕ

/-- The open set `Uₙ = {βₘ | m ≤ n} ∪ {aᵢ | i ≥ n}` of `L`. -/
def U (n : ℕ) : Set L := {z | (∃ m ≤ n, z = top m) ∨ ∃ i, n ≤ i ∧ z = an i}

/-- The open set `Vₙ = {aₘ | m ≤ n}` of `L`. -/
def V (n : ℕ) : Set L := {z | ∃ m ≤ n, z = an m}

/-- `Uₙ` is open. -/
theorem isOpen_U (n : ℕ) : IsOpen (U n) := by
  refine ⟨fun x y hxy hx ↦ ?_, fun h ↦ ?_, Or.inl ⟨n, fun k hk ↦ Or.inr ⟨k, hk, rfl⟩⟩⟩
  · rcases hx with ⟨m, hm, rfl⟩ | ⟨i, hi, rfl⟩
    · exact Or.inl ⟨m, hm, top_maximal hxy⟩
    · exact Or.inr ⟨i, hi, an_maximal hxy⟩
  · rcases h with ⟨m, -, h⟩ | ⟨i, -, h⟩ <;> cases h

/-- `Vₙ` is open. -/
theorem isOpen_V (n : ℕ) : IsOpen (V n) := by
  refine ⟨fun x y hxy hx ↦ ?_, fun h ↦ ?_, Or.inr ⟨fun z hz ↦ ?_, fun h ↦ by cases h⟩⟩
  · obtain ⟨m, hm, rfl⟩ := hx
    exact ⟨m, hm, an_maximal hxy⟩
  · obtain ⟨m, -, h⟩ := h
    cases h
  · obtain ⟨m, -, rfl⟩ := hz
    exact ⟨m, rfl⟩

/-- The open set `W` of `L × L`, written as a set of functions `Bool → L` whose `false`
coordinate is the first one. -/
def W : Set (Bool → L) :=
  (⋃ n, (fun f ↦ f false) ⁻¹' U n ∩ (fun f ↦ f true) ⁻¹' U n) ∪
    ⋃ n, (fun f ↦ f false) ⁻¹' U n ∩ (fun f ↦ f true) ⁻¹' V n

/-- `W` is open. -/
theorem isOpen_W : IsOpen W := by
  refine IsOpen.union (isOpen_iUnion fun n ↦ ?_) (isOpen_iUnion fun n ↦ ?_)
  · exact ((isOpen_U n).preimage (continuous_apply false)).inter
      ((isOpen_U n).preimage (continuous_apply true))
  · exact ((isOpen_U n).preimage (continuous_apply false)).inter
      ((isOpen_V n).preimage (continuous_apply true))

/-- The directed sequence `(n, 0)`. -/
def d (n : ℕ) : Bool → L := fun b ↦ if b then nat 0 else nat n

/-- The specialization order of the square of `L`. -/
theorem specLe_pi_iff {f g : Bool → L} : SpecLe f g ↔ f false ≤ g false ∧ f true ≤ g true := by
  rw [specLe_pi, Bool.forall_bool, Pt.specLe_iff, Pt.specLe_iff]

/-- The square of `L` is not a strong `d`-space. -/
theorem not_isStrongDSpace_sq : ¬ IsStrongDSpace (Bool → L) := by
  rintro ⟨-, h⟩
  have hdir : DirectedOn SpecLe (range d) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    refine ⟨d (max m n), ⟨_, rfl⟩, ?_, ?_⟩ <;> rw [specLe_pi_iff] <;>
      refine ⟨nat_le_nat ?_, le_rfl⟩ <;> simp
  have hsub : {z : Bool → L | (∀ e ∈ range d, SpecLe e z) ∧ SpecLe (fun _ ↦ a) z} ⊆ W := by
    rintro z ⟨hz, hza⟩
    simp only [forall_mem_range, specLe_pi_iff] at hz hza
    obtain ⟨n, hn⟩ : ∃ n, z false = top n := by
      generalize hz0 : z false = z0 at hz hza
      cases z0 with
      | top n => exact ⟨n, rfl⟩
      | nat j =>
        have := (hz (j + 1)).1
        simp [d, le_def, Le] at this
      | an j =>
        have := (hz (j + 1)).1
        simp [d, le_def, Le] at this
      | _ => simp_all [d, le_def, Le]
    generalize hz1 : z true = z1 at hz hza
    cases z1 with
    | top m =>
      left
      refine mem_iUnion.2 ⟨max n m, ?_, ?_⟩
      · exact Or.inl ⟨n, le_max_left n m, hn⟩
      · exact Or.inl ⟨m, le_max_right n m, hz1⟩
    | an m =>
      by_cases hnm : n ≤ m
      · exact Or.inl (mem_iUnion.2 ⟨n, Or.inl ⟨n, le_rfl, hn⟩, Or.inr ⟨m, hnm, hz1⟩⟩)
      · exact Or.inr (mem_iUnion.2 ⟨n, Or.inl ⟨n, le_rfl, hn⟩, ⟨m, by omega, hz1⟩⟩)
    | _ => simp_all [d, le_def, Le]
  obtain ⟨_, ⟨n₀, rfl⟩, hn₀⟩ := h (range d) (fun _ ↦ a) W ⟨d 0, 0, rfl⟩ hdir isOpen_W hsub
  have hmem : (fun b ↦ if b then top (n₀ + 1) else an n₀ : Bool → L) ∈ W := by
    refine hn₀ ⟨?_, ?_⟩ <;> rw [specLe_pi_iff] <;> simp [d, le_def, Le]
  rcases hmem with hmem | hmem <;> obtain ⟨n, h₁, h₂⟩ := mem_iUnion.1 hmem
  · rcases h₁ with ⟨m, -, h₁⟩ | ⟨i, hi, h₁⟩
    · cases h₁
    · rcases h₂ with ⟨m, hm, h₂⟩ | ⟨j, -, h₂⟩
      · simp only [ite_true, top.injEq] at h₂
        simp only [Bool.false_eq_true, ite_false, an.injEq] at h₁
        omega
      · cases h₂
  · obtain ⟨m, -, h₂⟩ := h₂
    cases h₂

/-- **TBE-OP-3865** fails: the strong `d`-space `L` of Jin–Miao–Li's Example 3.2 has a square
`Bool → L` that is not a strong `d`-space. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoArbitraryProductStrongDSpaces := fun h ↦
  not_isStrongDSpace_sq (h Bool (fun _ ↦ L) fun _ ↦ Pt.isStrongDSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp3865
