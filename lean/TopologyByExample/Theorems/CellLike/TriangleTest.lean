/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleRetract
public import TopologyByExample.Theorems.CellLike.FinitePass
public import TopologyByExample.Theorems.CellLike.DeckTower

/-!
# The triangle resolution passes the sphere test

The projection passes on each pair of corresponding faces,
including the empty face. Since intersections give the pieces
of the common face, passage holds on the full projection. Take
a finite order complex retaining the nonvanishing obstruction.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace TriangleSpace

variable {m : ℕ} (T : Adams.Tower m) (hm : 2 ≤ m) {P : Type} [PartialOrder P] [Fintype P]

include hm

theorem local_pass {s : Finset P} (hs : Flags.Face s) :
    PassesOn T.target (proj P) (piece s) (Flags.small s) := by
  apply PassesOn.of_square (forget s) (forget_ι s)
  rcases s.eq_empty_or_nonempty with rfl | ⟨o, ho⟩
  · exact Passes.of_empty Flags.small_empty
  obtain ⟨p⟩ := point hs ho
  let := point_mono p
  exact Passes.of_point (T.moves hm) (good T hm hs ho p) (hs.good ⟨o, ho⟩ T hm _)

theorem passes (P : Type) [PartialOrder P] [Fintype P] : Passes T.target (proj P) := by
  classical
  apply PassesOn.cover (T.moves hm) piece Flags.small piece_inf Flags.small_inf
    (Flags.faces P) _ (piece_cover P) (Flags.small_cover P)
  intro i hi j hj
  exact local_pass T hm ((Flags.mem_faces.mp hi).mono hj)

variable {T}

theorem next {f : Flags P ⟶ Sphere m} (h : T.Essential f) :
    ∃ s : Finset (Shade (TriangleSpace P)),
      T.Essential (Flags.incl s ≫ Deck.last (TriangleSpace P) ≫ proj P ≫ f) :=
  (h.pre _ (passes T hm P)).reduce hm

end TriangleSpace

end TopologyByExample.CellLike
