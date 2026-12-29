/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Example
import TopologyByExample.Theorems.SparseTwin007

/-!
# Countably many simultaneous coordinate choices

In a product of continuum many copies of a second countable space,
one countable family of assignments of basic opens suffices on
every finite set of coordinates. Use the separability of the product
of continuum many copies of the discrete natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

/-- The set of coordinates of the ambient product. -/
abbrev I := Coordinate
/-- A real plane at each coordinate. -/
abbrev Plane := ℝ × ℝ

theorem pi_separable (X : Type) [TopologicalSpace X] [Nonempty X] [SeparableSpace X] :
    SeparableSpace (I → X) := by
  have h : #I ≤ #(ℕ → Bool) := by
    rw [cardinal_coordinate,mk_arrow,lift_id,lift_id,mk_bool,mk_nat]
    exact le_rfl
  obtain ⟨e⟩ := h
  exact Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

theorem codes : ∃ c : ℕ → I → ℕ, DenseRange c := by
  have := pi_separable ℕ
  exact exists_dense_seq _

variable (X : Type) [TopologicalSpace X] [Nonempty X] [SecondCountableTopology X]

theorem labels : ∃ d : ℕ → Set X, range d = countableBasis X := by
  obtain ⟨U,hu,-,-⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (mem_univ (Classical.arbitrary X)) isOpen_univ
  obtain ⟨d,hd⟩ := (countable_countableBasis X).exists_eq_range ⟨U,hu⟩
  exact ⟨d,hd.symm⟩

/-- The basic open set at coordinate `i` given by the code `n`. -/
def entry (n : ℕ) (i : I) : Set X := (labels X).choose (codes.choose n i)

theorem entry_open (n : ℕ) (i : I) : IsOpen (entry X n i) :=
  isOpen_of_mem_countableBasis
    ((labels X).choose_spec ▸ mem_range_self (codes.choose n i))

theorem entry_ne (n : ℕ) (i : I) : (entry X n i).Nonempty :=
  nonempty_of_mem_countableBasis
    ((labels X).choose_spec ▸ mem_range_self (codes.choose n i))

theorem choose_entry (F : Finset I) (x : I → X) (W : I → Set X)
    (hw : ∀ i ∈ F, IsOpen (W i) ∧ x i ∈ W i) :
    ∃ n, ∀ i ∈ F, x i ∈ entry X n i ∧ entry X n i ⊆ W i := by
  classical
  have h (i) (hi : i ∈ F) : ∃ m, x i ∈ (labels X).choose m ∧ (labels X).choose m ⊆ W i := by
    obtain ⟨U,hu,hx,hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      (hw i hi).2 (hw i hi).1
    rw [← (labels X).choose_spec] at hu
    obtain ⟨m,rfl⟩ := hu
    exact ⟨m,hx,hs⟩
  choose! m hm using h
  have ho : IsOpen (⋂ i ∈ F, {t : I → ℕ | t i = m i}) := isOpen_biInter_finset fun i _ ↦ by
    change IsOpen ((fun t : I → ℕ ↦ t i) ⁻¹' {m i})
    exact (isOpen_discrete _).preimage (continuous_apply i)
  obtain ⟨n,hn⟩ := codes.choose_spec.exists_mem_open ho ⟨m,mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  refine ⟨n,fun i hi ↦ ?_⟩
  have he : codes.choose n i = m i := mem_iInter₂.mp hn i hi
  simpa only [entry,he] using hm i hi

/-- A finite support and a common code for its open sets. -/
abbrev Box := Finset I × ℕ

/-- The open cylinder prescribed by a box. -/
def cyl (b : Box) : Set (I → X) := {t | ∀ i ∈ b.1, t i ∈ entry X b.2 i}

theorem cyl_open (b : Box) : IsOpen (cyl X b) := by
  rw [show cyl X b = ⋂ i ∈ b.1, (fun t : I → X ↦ t i) ⁻¹' entry X b.2 i by
    ext t; simp [cyl]]
  exact isOpen_biInter_finset fun i _ ↦ (entry_open X _ _).preimage (continuous_apply i)

theorem cylinder {U : Set (I → X)} (ho : IsOpen U) {x} (hx : x ∈ U) :
    ∃ b, x ∈ cyl X b ∧ cyl X b ⊆ U := by
  obtain ⟨F,W,hw,hs⟩ := isOpen_pi_iff.mp ho _ hx
  obtain ⟨n,hn⟩ := choose_entry X F x W hw
  exact ⟨(F,n),fun i hi ↦ (hn i hi).1,fun _ h ↦ hs fun i hi ↦ (hn i hi).2 (h i hi)⟩

/-- A sequence of countable families of open boxes. -/
abbrev Task := ℕ → ℕ → Box

theorem task_card : #Task ≤ 𝔠 := by
  have : Infinite I := by
    rw [← aleph0_le_mk_iff,cardinal_coordinate]
    exact aleph0_lt_continuum.le
  rw [Task,mk_arrow,lift_id,lift_id,mk_nat,mk_arrow,lift_id,lift_id,mk_nat,Box,
    mk_prod,lift_id,lift_id,mk_nat,mk_finset_of_infinite,cardinal_coordinate,
    continuum_mul_aleph0,continuum_power_aleph0,continuum_power_aleph0]

/-- The point lies in at least one cylinder in each family. -/
def Meets (b : Task) (x : I → Plane) := ∀ n, ∃ m, x ∈ cyl Plane (b n m)

/-- One can meet this task with fresh coordinates over any earlier small subspace. -/
def Feasible (b : Task) := ∀ H : Space Plane, #H < 𝔠 →
  ∃ x : I → Plane, (∀ i, Fresh parabola H i (x i)) ∧ Meets b x

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers
