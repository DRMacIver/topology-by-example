/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AdamsBottom

/-!
# An infinite simplicial cohomology test on the sphere

Iterate the principal extensions. The resulting sequence has
finitely many simplices in every fixed degree at every stage.
Its first term is a single cocycle classifier, and each further
stage has a product map over the sphere giving the specified
restriction of its next obstruction.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams

open Generators

variable {m : ℕ}

/-- Identification of the realization at a starting stage. -/
structure Generates {P Q : Generators} {X : SSet.{0}} (f : X ⟶ P.space)
    (A : Q.Values X) (u : Q.Map P) : Prop where
  along : ∀ n x, A.val n x = act f (P.universal.val n (u.atDegree n x))

theorem Generates.identity {P Q : Generators} (u : Q.Map P) :
    Generates (𝟙 P.space) (P.universal.pre u) u := by
  constructor
  intro n x
  rw [Values.pre_val, act_id]

/-- The initial term, identified with a cocycle classifier. -/
structure Initial (X : Floor m 0) where
  /-- Coordinates for the bottom stage. -/
  coord : X.space ≅ (diagonal m 0).space
  sphere : X.k ≫ coord.hom = startMap m
  source : Generates coord.hom X.A (incoming m 0 0)

/-- An unstable mod two Adams tower, of Massey–Peterson type, under the simplicial sphere.
Its convergence is not considered here. -/
structure Tower (m : ℕ) where
  positive : 0 < m
  /-- Individual stages. -/
  level : ∀ i, Floor m i
  /-- Identification of its first term. -/
  initial : Initial (level 0)
  /-- Principal extensions and restriction formulas. -/
  bond : ∀ i, Bond (level i) (level (i + 1))

theorem initial_nonempty (hm : 0 < m) : Nonempty (Initial (bottom hm)) :=
  ⟨⟨Iso.refl _, Category.comp_id _, Generates.identity (incoming m 0 0)⟩⟩

/-- Existence of the tower and its distinguished sphere map. -/
theorem tower_nonempty (hm : 0 < m) : Nonempty (Tower m) := by
  let levels : ∀ i, Floor m i :=
    Nat.rec (bottom hm) (fun _ X ↦ (X.exists_bond hm).choose)
  refine ⟨⟨hm, levels, (initial_nonempty hm).some, ?_⟩⟩
  intro i
  exact ((levels i).exists_bond hm).choose_spec.some

end Adams

end TopologyByExample.CellLike
