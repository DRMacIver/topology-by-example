/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CommutingPairs.Cochain
import all TopologyByExample.Theorems.AveragedCones

/-!
# A two-cycle attached to a commuting pair

Take a triangle for each order of the two loops, choosing the same
diagonal. Subtracting the triangles gives a cycle whose evaluation
is the alternating part of the group cochain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Path.Homotopic.Quotient

namespace TopologyByExample.PolygonCover

variable {X : Type*} [TopologicalSpace X] {x : X}

private theorem triangle (p q r : Path x x) (h : (p.trans q).Homotopic r) :
    ∃ s : Sim X 2, s.comp (stdFaceMap 0) = pathToSimplex q ∧
      s.comp (stdFaceMap 1) = pathToSimplex r ∧ s.comp (stdFaceMap 2) = pathToSimplex p :=
  AveragedCones.triangle p q r h.some

variable [PathConnectedSpace X]

private theorem on_triangle (p q : Path x x) (s : Sim X 2)
    (h₀ : s.comp (stdFaceMap 0) = pathToSimplex q)
    (h₂ : s.comp (stdFaceMap 2) = pathToSimplex p)
    (f : C(X, X)) (C : Loops x → Loops x → ℚ) :
    onChains C (concreteMapChain ℚ f 2 (Finsupp.single s 1)) =
      C (induced x f (travel (mk p))) (induced x f (travel (mk q))) := by
  rw [concreteMapChain_single, onChains_single, one_mul, ← side_map, ← side_map, ← h₂, ← h₀]
  change C _ _ = C (side x ((f.comp s).comp (stdFaceMap 2)) 0 1)
    (side x ((f.comp s).comp (stdFaceMap 0)) 0 1)
  rw [side_face, side_face]
  rfl

/-- The image under any self-map evaluates by the alternating formula
on the two induced group elements. -/
theorem square_cycle {g h : Loops x} (e : Commute g h) :
    ∃ z : ConcreteChain ℚ X 2, concreteBoundary ℚ X 1 z = 0 ∧
      ∀ (f : C(X, X)) (C : Loops x → Loops x → ℚ),
        onChains C (concreteMapChain ℚ f 2 z) =
          C (induced x f g) (induced x f h) - C (induced x f h) (induced x f g) := by
  obtain ⟨p, hp⟩ := mk_surjective (path g)
  obtain ⟨q, hq⟩ := mk_surjective (path h)
  have hom : (q.trans p).Homotopic (p.trans q) := by
    apply Path.Homotopic.Quotient.eq.mp
    rw [mk_trans, mk_trans, hp, hq]
    exact congrArg path e.eq.symm
  obtain ⟨s, s₀, s₁, s₂⟩ := triangle p q _ (Path.Homotopic.refl _)
  obtain ⟨t, t₀, t₁, t₂⟩ := triangle q p _ hom
  refine ⟨Finsupp.single s 1 - Finsupp.single t 1, ?_, ?_⟩
  · rw [map_sub, concreteBoundary_single, concreteBoundary_single, Fin.sum_univ_three,
      Fin.sum_univ_three, s₀, s₁, s₂, t₀, t₁, t₂]
    norm_num
    abel
  · intro f C
    rw [map_sub, map_sub, on_triangle p q s s₀ s₂, on_triangle q p t t₀ t₂, hp, hq]
    rfl

end TopologyByExample.PolygonCover
