/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.OscillatingGrid.TailBoxes
import TopologyByExample.Theorems.SparseTwin012

/-!
# Strong zero-dimensionality of the oscillating grid

Take a countable clopen refinement, subtract finitely many earlier sets from each member,
and group the disjoint open pieces according to the original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillatingGrid

open TopologicalSpace

/-- A second-countable space with a clopen basis is strongly zero-dimensional. -/
theorem strong_of_basis {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (basis : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ U) :
    StronglyZeroDimensional X := by
  classical
  intro k f hc
  have key (x : X) : ∃ (i : Fin k) (V : Set X), IsClopen V ∧ x ∈ V ∧ V ⊆ {y | f i y ≠ 0} := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x)
    exact ⟨i, basis x _ ((isOpen_ne_fun (f i).continuous continuous_const).mem_nhds hi)⟩
  choose i V hv hx hs using key
  obtain ⟨J, hj, he⟩ := isOpen_iUnion_countable V fun x => (hv x).isOpen
  have := hj.to_subtype
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat J
  let W (j : J) := V j.val \ ⋃ a ∈ n ⁻¹' Iio (n j), V a.val
  have ho (j : J) : IsOpen (W j) :=
    (hv j).isOpen.sdiff (((finite_Iio _).preimage hn.injOn).isClosed_biUnion
      fun _ _ => (hv _).isClosed)
  have hd {j l : J} (h : n j < n l) : Disjoint (W j) (W l) :=
    disjoint_left.mpr fun _ h₁ h₂ => h₂.2 (mem_iUnion₂.mpr ⟨j, h, h₁.1⟩)
  have hu (x : X) : ∃ j, x ∈ W j := by
    have h : ∃ m : ℕ, ∃ j : J, n j = m ∧ x ∈ V j.val := by
      obtain ⟨a, ha, hx'⟩ := mem_iUnion₂.mp (he.symm ▸ mem_iUnion.mpr ⟨x, hx x⟩)
      exact ⟨_, ⟨a, ha⟩, rfl, hx'⟩
    obtain ⟨j, hj', hm⟩ := Nat.find_spec h
    refine ⟨j, hm, ?_⟩
    intro h'
    obtain ⟨l, hl, hxl⟩ := mem_iUnion₂.mp h'
    exact Nat.find_min h (show n l < Nat.find h from lt_of_lt_of_eq hl hj') ⟨l, rfl, hxl⟩
  let U (b : Fin k) := ⋃ j : J, ⋃ (_ : i j = b), W j
  refine ⟨k, U, ?_, ?_⟩
  · intro b
    refine ⟨⟨?_, isOpen_iUnion fun j => isOpen_iUnion fun _ => ho j⟩, b, ?_⟩
    · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x h => ?_)
      obtain ⟨j, hj'⟩ := hu x
      refine mem_of_superset ((ho _).mem_nhds hj') ?_
      intro y hy hy'
      obtain ⟨l, he', hl⟩ := mem_iUnion₂.mp hy'
      rcases lt_trichotomy (n j) (n l) with h' | h' | h'
      · exact disjoint_left.mp (hd h') hy hl
      · have heq := hn h'
        subst l
        exact h (mem_iUnion₂.mpr ⟨j, he', hj'⟩)
      · exact disjoint_left.mp (hd h') hl hy
    · intro x h
      obtain ⟨j, rfl, hj'⟩ := mem_iUnion₂.mp h
      exact hs _ hj'.1
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨j, hj'⟩ := hu x
    exact mem_iUnion.mpr ⟨_, mem_iUnion₂.mpr ⟨j, rfl, hj'⟩⟩

/-- The grid subspace with oscillating sequences is strongly zero-dimensional. -/
theorem strong : StronglyZeroDimensional Path := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  exact strong_of_basis clopen_basis

end TopologyByExample.OpenProblems.Resolved.OscillatingGrid
