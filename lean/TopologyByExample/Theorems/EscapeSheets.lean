/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDimensionTorsion

/-!
# Bounded refinements on images of compact second countable spaces

The disjoint union of the domains of finitely many singular simplices
is compact and second countable. Applying a uniform refinement bound
to its projected image gives the sheet cover for the chain comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Convexity

namespace TopologyByExample.Escape

open CWComplexes CWComplexes.CyclicChains CoverSheetColour LocalOrderCover

universe u

variable {X : Type u} [TopologicalSpace X] {n : ℕ}

private theorem supportSheets {E Γ : Type u} [TopologicalSpace E] [Group Γ] [MulAction Γ E]
    {p : E → X} (hp : LocalLabels p Γ)
    (hb : ∀ (M : Type u) [TopologicalSpace M] [CompactSpace M] [SecondCountableTopology M]
      (f : M → X), Continuous f → BoundedRefinements (range f) n)
    (H : Subgroup Γ) (z : ∀ j, ConcreteChain ℤ E j) :
    ∃ C : SheetCover E H n, ∀ j ≤ n + 1, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ C.U i := by
  let M := Σ j : Fin (n + 2), Σ _ : (z j.val).support, StdSimplex ℝ (Fin (j.val + 1))
  have : ∀ j : ℕ, SecondCountableTopology (StdSimplex ℝ (Fin (j + 1))) :=
    fun j ↦ (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (j + 1))).secondCountableTopology
  let f (t : M) := p (t.2.1.val t.2.2)
  have hf : Continuous f :=
    continuous_sigma fun _ ↦ continuous_sigma fun s ↦ hp.continuous.comp s.val.continuous
  obtain ⟨m, U, a, ho, hcover, hord, hst, he, hconst⟩ :=
    sheets_of_refinements hp H (hb M f hf)
  refine ⟨⟨m, U, a, ho, hord, hst, he, hconst⟩, fun j hj s hs y ↦ hcover (s y) ?_⟩
  exact ⟨⟨⟨j, Nat.lt_succ_of_le hj⟩, ⟨s, hs⟩, y⟩, rfl⟩

/-- A uniform order bound on refinements over continuous images of compact
second countable spaces rules out torsion in each fundamental group. -/
theorem torsionFree [AsphericalSpace X] (hs : SemilocallySimple X)
    (hb : ∀ (M : Type u) [TopologicalSpace M] [CompactSpace M] [SecondCountableTopology M]
      (f : M → X), Continuous f → BoundedRefinements (range f) n) :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree_of_layers
  intro x
  have ht : SemilocallySimple (Layer x) := by
    intro y
    obtain ⟨U, ho, hy, hu⟩ := hs (down x y)
    refine ⟨_, ho.preimage (down x).continuous, hy, ?_⟩
    intro a b p q hp hq
    exact layer_homotopic (hu _ _ hp hq)
  apply torsionFree_of_acyclic_cover ht
  intro y hy
  exact no_finite_action_of_supports (n := n)
    (supportSheets (PathCover.labels hs y) hb) ⟨y, .refl y⟩

end TopologyByExample.Escape
