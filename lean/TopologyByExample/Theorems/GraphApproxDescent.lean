/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphApproxSubdivision
import TopologyByExample.Theorems.GraphApproxCovers

/-!
# Descending an open star cover to a finite stage

For each member take the open set of points whose entire fibre lies in
that member. Nested fibres shrink to singletons, so the new sets cover
at every sufficiently late stage. Surjectivity preserves the restriction
on which pairs can meet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.GraphApprox

open Set Topology

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)] [∀ n, T2Space (Y n)]
    {m : ℕ} {U : Vertex m → Set X}

/-- A cover indexed by a star is refined by a cover with the same index
set pulled back from a sufficiently late projection. -/
theorem StarCover.descend (hU : StarCover U) (p : ∀ n, C(X, Y n))
    (hn : ∀ {i j}, i ≤ j → ∀ {x y}, p j x = p j y → p i x = p i y)
    (hs : ∀ {x y}, (∀ n, p n x = p n y) → x = y)
    (hp : ∀ n, Function.Surjective (p n)) :
    ∃ N, ∀ k ≥ N, ∃ V : Vertex m → Set (Y k),
      StarCover V ∧ ∀ u, p k ⁻¹' V u ⊆ U u := by
  obtain ⟨N, hN⟩ := eventually_fibres p hn hs U hU.isOpen hU.covers
  refine ⟨N, fun k hk ↦ ?_⟩
  let V (u : Vertex m) : Set (Y k) := (p k '' (U u)ᶜ)ᶜ
  have sub (u : Vertex m) : p k ⁻¹' V u ⊆ U u := by
    intro x hx
    by_contra h
    exact hx ⟨x, h, rfl⟩
  refine ⟨V, ⟨fun u ↦ ((p k).continuous.isClosedMap _
    (hU.isOpen u).isClosed_compl).isOpen_compl, ?_, ?_⟩, sub⟩
  · intro y
    obtain ⟨x, rfl⟩ := hp k y
    obtain ⟨u, hu⟩ := hN k hk x
    refine ⟨u, ?_⟩
    rintro ⟨z, hz, he⟩
    exact hz (hu z he)
  · rintro u v ⟨y, hy, hy'⟩
    obtain ⟨x, rfl⟩ := hp k y
    exact hU.step u v ⟨x, sub u hy, sub v hy'⟩

end TopologyByExample.GraphApprox
