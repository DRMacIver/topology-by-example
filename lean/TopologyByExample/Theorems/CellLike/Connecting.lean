/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CrossingExistence
public import TopologyByExample.Theorems.CellLike.CellSphere

/-!
# Paths and the connecting cocycle

Extend the lower-degree cochains arbitrarily over the ambient
space. Their differentials classify a map to the original free
system which restricts to zero on the boundary.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P : Generators} {B X : SSet.{0}} {e : X ⟶ B} {p : ℕ}

/-- The zero cocycle map. -/
def nullMap (P : Generators) (B : SSet.{0}) : B ⟶ P.space :=
  Classifier.classify (Admissible.zero B P.deg True)

theorem pull_nullMap (P : Generators) (B : SSet.{0}) (i : P.I) :
    pull (P.nullMap B) (Classifier.cocycle P.deg i) = 0 :=
  Classifier.pull_classify _ i

theorem comp_nullMap (P : Generators) (e : X ⟶ B) :
    e ≫ P.nullMap B = P.nullMap X := by
  apply Classifier.ext_em
  intro i
  rw [pull_comp, pull_nullMap, pull_nullMap, map_zero]

theorem normal_pull_nullMap (P : Generators) {a : Co P.space} (ha : Normal p a)
    (hp : 0 < p) (X : SSet.{0}) : pull (P.nullMap X) a = 0 := by
  have h := ha.pull (P.nullMap (Simplex 0))
  rw [← comp_nullMap P (toPoint X), pull_comp, Simplex.high_zero h.pure h.nrm hp, map_zero]

/-- A normalized cochain lift and the map determined by its differential. -/
structure Connecting (e : X ⟶ B) (u : X ⟶ P.loop.space) where
  /-- Extended cochains. -/
  z : P.loop.I → Co B
  normal : ∀ i, Normal (P.loop.deg i) (z i)
  along : ∀ i, pull e (z i) = pull u (Classifier.cocycle P.loop.deg i)
  /-- Map classifying the differential. -/
  map : B ⟶ P.space
  diff : ∀ i, d (z i) = pull map (Classifier.cocycle P.deg i.val)

theorem connecting [Mono e] (hp : P.Starts 1) (u : X ⟶ P.loop.space) :
    Nonempty (Connecting e u) := by
  have h (i : P.loop.I) := ((Classifier.normal P.loop.deg True i).pull u).extend e
  choose z hn he using h
  let a (i : P.I) := d (z (retain i (hp i)))
  have ha : Admissible P.deg True a := by
    intro i
    have hi := (hn (retain i (hp i))).diff
    rw [loop_deg, retain_val] at hi
    exact ⟨hi, fun _ ↦ d_d _⟩
  exact ⟨⟨z, hn, he, Classifier.classify ha,
    fun i ↦ (Classifier.pull_classify ha i.val).symm⟩⟩

theorem Connecting.zero {u : X ⟶ P.loop.space} (V : Connecting e u) (hp : P.Starts 1) :
    e ≫ V.map = P.nullMap X := by
  apply Classifier.ext_em
  intro i
  rw [pull_comp, pull_nullMap]
  have h := V.diff (retain i (hp i))
  rw [retain_val] at h
  rw [← h, ← d_pull, V.along, d_pull, Classifier.cycle, map_zero]

end Generators

end TopologyByExample.CellLike
