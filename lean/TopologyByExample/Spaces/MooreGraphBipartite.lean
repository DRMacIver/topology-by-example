/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphReflection
public import TopologyByExample.Spaces.MooreGraphDevelopment

/-!
# A finite matrix principle for bipartite graphs

Reflection of collectionwise Hausdorffness gives simultaneous thresholds
for a bipartite matrix whenever the restricted problems have solutions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Cardinal TopologicalSpace

/-- Reflection of collectionwise Hausdorffness among first countable Hausdorff spaces. -/
def Reflection (κ : Cardinal.{0}) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X],
    ExpandsUpTo κ X → CollectionwiseHausdorffSpace X

/-- A finite relation at every pair of left and right vertices. -/
structure Matrix (L R : Type) where
  /-- A forbidden pair of levels. -/
  rel : L → R → ℕ → ℕ → Prop
  /-- Finitely many entries in each block. -/
  finite (x : L) (y : R) : {p : ℕ × ℕ | rel x y p.1 p.2}.Finite

namespace Matrix

variable {L R : Type} (M : Matrix L R)

/-- From left to right only. -/
def graph : Data (L ⊕ R) where
  pairs
    | .inl x, .inr y => {p | M.rel x y p.1 p.2}
    | _, _ => ∅
  finite x y := by
    cases x <;> cases y
    · exact finite_empty
    · exact M.finite _ _
    · exact finite_empty
    exact finite_empty
  no_loops x := by cases x <;> rfl

/-- Cutoffs for the indicated rows and columns. -/
def Solvable (S : Set L) (T : Set R) : Prop :=
  ∃ f : L → ℕ, ∃ g : R → ℕ, ∀ x ∈ S, ∀ y ∈ T, ∀ i j, M.rel x y i j → i < f x ∨ j < g y

theorem separated_iff (D : Set (L ⊕ R)) :
    M.graph.Separated D ↔ M.Solvable (Sum.inl ⁻¹' D) (Sum.inr ⁻¹' D) := by
  constructor
  · rintro ⟨f, hf⟩
    exact ⟨f ∘ Sum.inl, f ∘ Sum.inr,
      fun x hx y hy i j h ↦ hf ⟨.inl x, .inr y, i, j, h⟩ hx hy⟩
  rintro ⟨f, g, hf⟩
  refine ⟨Sum.elim f g, ?_⟩
  rintro ⟨x | x, y | y, i, j, h⟩ hx hy
  · exact False.elim h
  · exact hf _ hx _ hy _ _ h
  · exact False.elim h
  exact False.elim h

/-- The local-to-global principle for finite bipartite constraints. -/
theorem solve {κ : Cardinal.{0}} (h : Reflection κ)
    (hs : ∀ (S : Set L) (T : Set R), #S ≤ κ → #T ≤ κ → M.Solvable S T) :
    ∃ f : L → ℕ, ∃ g : R → ℕ, ∀ x y i j, M.rel x y i j → i < f x ∨ j < g y := by
  have := M.graph.t2
  have := M.graph.firstCountable
  have hx : ExpandsUpTo κ M.graph.Space := by
    refine (M.graph.expandsUpTo_iff κ).mpr fun D hd ↦ (M.separated_iff D).mpr ?_
    exact hs _ _ ((mk_preimage_of_injective _ _ Sum.inl_injective).trans hd)
      ((mk_preimage_of_injective _ _ Sum.inr_injective).trans hd)
  obtain ⟨f, g, hf⟩ := (M.separated_iff Set.univ).mp
    (M.graph.collectionwiseHausdorff_iff.mp (h _ hx))
  exact ⟨f, g, fun x y ↦ hf x (mem_univ _) y (mem_univ _)⟩

end Matrix

end TopologyByExample.MooreGraphs
