/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Solutions.AffineRotations.Conjugates
public import TopologyByExample.OpenProblems.Solutions.AffineRotations.Rotation

/-!
# Nonminimality of the affine group of a separable infinite-dimensional Hilbert space

Dikranjan and Megrelishvili, *Minimality conditions in topological groups* (2014),
Question 6.6, ask which infinite-dimensional normed spaces have minimal affine group.
They single out the separable Hilbert space. With the stated uniform topology on the linear
group, every infinite-dimensional real Hilbert space has a nonminimal affine group.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
private abbrev L2 := lp (fun _ : ℕ => ℝ) 2
private theorem separable_l2 : SeparableSpace L2 := by
  let b : HilbertBasis ℕ ℝ L2 := ⟨LinearIsometryEquiv.refl ℝ _⟩
  apply isSeparable_univ_iff.mp
  have hs : IsSeparable (Submodule.span ℝ (range b) : Set L2) :=
    (countable_range b).isSeparable.span
  simpa only [← Submodule.topologicalClosure_coe, b.dense_span, Submodule.top_coe] using hs.closure
private theorem not_finite_l2 : ¬ FiniteDimensional ℝ L2 := by
  intro h
  let b : HilbertBasis ℕ ℝ L2 := ⟨LinearIsometryEquiv.refl ℝ _⟩
  exact Module.Finite.not_linearIndependent_of_infinite (⇑b) b.orthonormal.linearIndependent
private theorem not_locallyCompact_l2 : ¬ LocallyCompactSpace L2 := by
  intro h
  exact not_finite_l2 (FiniteDimensional.of_locallyCompactSpace ℝ)

open AffineMinimality
/-- The affine group of every infinite-dimensional real Hilbert space with its norm topology
admits a strictly coarser Hausdorff group topology. -/
theorem hilbert_not_minimal {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [Nontrivial H] (hi : ¬ FiniteDimensional ℝ H) :
    ¬ IsMinimalGroup (Motion H) :=
  not_minimal_of_rotations (fun F V _ hε ↦ rotation hi F V hε)

/-- In particular, the affine group of the separable Hilbert space ℓ² is not minimal. -/
theorem disproved : ¬ RecentProgress3Part1.AffineGroupSeparableHilbertSpaceIsMinimal := by
  intro h
  have : Nontrivial L2 := not_subsingleton_iff_nontrivial.mp (fun _ => not_finite_l2 inferInstance)
  exact hilbert_not_minimal not_finite_l2
    (h L2 inferInstance separable_l2 not_locallyCompact_l2 (Motion L2) Motion.coordinates
      inferInstance fun _ _ => ⟨rfl, fun _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.AffineRotations
