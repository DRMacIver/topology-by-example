/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Labels
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Compact representatives with a two-way comparison of sequences

At each point of the countable space we have an injection into the
compactum respecting all sequence limits there. At each point of the
compactum we have such an injection in the opposite direction after
adding an α₁ factor. The same compactum works at all points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.Companion

variable {X K : Type} [TopologicalSpace X] [TopologicalSpace K] {x : X}
  {A : Set (Set ℕ)}

/-- Comparison data for replacing one space by another in products. -/
structure Represents (X K : Type) [TopologicalSpace X] [TopologicalSpace K] : Prop where
  /-- Each point is modelled in K. -/
  into : ∀ x : X, ∃ f : X → K, Matches x f
  /-- The reverse comparison can add a factor with α₁. -/
  back : ∀ z : K, WithOne z X
  /-- The individual profiles agree, including α₁.₅. -/
  profile : ∀ k, Space k K ↔ Space k X

/-- Any injection works when both points are isolated. -/
theorem matches_of_isolated {f : X → K} (hi : Injective f)
    (hx : IsOpen {x}) (hy : IsOpen {f x}) : Matches x f := by
  refine ⟨hi, fun a ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · exact tendsto_const_nhds.congr' ((h.eventually (hy.mem_nhds rfl)).mono
      fun _ hh ↦ (hi hh).symm)
  exact tendsto_const_nhds.congr' ((h.eventually (hx.mem_nhds rfl)).mono
    fun _ hh ↦ congrArg f (Eq.symm hh))

/-- An almost disjoint code already contains all the product data. -/
theorem Code.represents [T1Space X] (c : Code x A) (ho : ∀ z ≠ x, IsOpen {z}) :
    Represents X (OnePoint (PsiSpace A)) := by
  have := PsiSpace.t2Space c.ad.finite_inter
  refine ⟨fun z ↦ ⟨c.write, ?_⟩, fun z ↦ ?_, fun k ↦ ?_⟩
  · by_cases h : z = x
    · subst z
      exact Matches.of_sets c.leftInverse.injective c.write_iff
    exact matches_of_isolated c.leftInverse.injective (ho _ h) (c.isolated h)
  · induction z using OnePoint.rec with
    | infty => exact WithOne.of_labels c.finite c.read_iff
    | coe z =>
      apply WithOne.of_first x
      rw [nhds_coe_eq]
      infer_instance
  rw [Psi.space_iff_selects c.ad (Alpha.Orthogonal.converges_iff A), space_iff_at ho]
  exact (@selects_iff X ℕ _ (Alpha.Orthogonal.topology A) k x 0 c.e c.e.injective
    fun S ↦ (c.sets S).trans (Alpha.Orthogonal.converges_iff A _).symm).symm

/-- Every countably infinite T₁ space with at most one nonisolated
point has a compact representative of this form. -/
theorem exists_compact [Countable X] [Infinite X] [T1Space X]
    (ho : ∀ z ≠ x, IsOpen {z}) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧ Represents X (OnePoint (PsiSpace A)) := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ X) := nonempty_equiv_of_countable
  obtain ⟨A, ha, he⟩ := Psi.encode x e
  exact ⟨A, ha, Code.represents ⟨e, ha, he⟩ ho⟩

/-- Nontrivial convergent sequences persist in the representative. -/
theorem Represents.sequence (h : Represents X K) (hs : HasNontrivialConvergentSequence X) :
    HasNontrivialConvergentSequence K := by
  obtain ⟨a, x, hi, ht⟩ := hs.out
  obtain ⟨f, hf⟩ := h.into x
  exact ⟨f ∘ a, f x, hf.inj.comp hi, (hf.tendsto _).mpr ht⟩

end TopologyByExample.Alpha.Companion
