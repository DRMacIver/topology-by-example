/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AcyclicProduct
public import TopologyByExample.Theorems.CellLike.UniversalValues
public import TopologyByExample.Theorems.CellLike.Stable

/-!
# The product over a chosen lift

Adjoin all possible fibre cocycles to a choice of primitives.
This gives product coordinates after pullback along the
chosen lift. At the unique vertex the fibre inclusion is
independent of the choice, by normalization.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P : Generators} {E Z B X : SSet.{0}} {f : E ⟶ Z}

-- The generic constructor equality expands a dependent family of simplicial maps.
-- We only use the projections and their defining equations.
set_option genInjectivity false in
/-- A principal extension with a specified fibre inclusion. -/
structure Coordinates (f : E ⟶ Z) (P : Generators) where
  /-- The underlying extension. -/
  ext : Principal f P.deg
  positive : P.Starts 1
  /-- Base vertex. -/
  point : Simplex 0 ⟶ Z
  unique : ∀ x : Simplex 0 ⟶ Z, x = point
  /-- The inclusion of the fibre over the base vertex. -/
  inc : P.space ⟶ E
  over : inc ≫ f = toPoint P.space ≫ point
  coord : ∀ i, pull inc (ext.b i) = Classifier.cocycle P.deg i

namespace Coordinates

variable (D : Coordinates f P)

/-- Product map obtained from a choice of primitives. -/
structure Translation (u : B ⟶ E) where
  /-- Add all fibre variables to u. -/
  map : B ⊗ P.space ⟶ E
  over : map ≫ f = fst B P.space ≫ u ≫ f
  value : ∀ i, pull map (D.ext.b i) =
    pull (fst B P.space) (pull u (D.ext.b i)) +
      pull (snd B P.space) (Classifier.cocycle P.deg i)

theorem translation (u : B ⟶ E) : Nonempty (D.Translation u) := by
  let z (i : P.I) := pull (fst B P.space) (pull u (D.ext.b i)) +
    pull (snd B P.space) (Classifier.cocycle P.deg i)
  have hn (i) : Normal (P.deg i) (z i) :=
    (((D.ext.normal i).pull u).pull _).add ((Classifier.normal _ True i).pull _)
  have hd (i) : d (z i) = pull (fst B P.space ≫ u ≫ f) (D.ext.a i) := by
    unfold z
    rw [map_add, d_pull, d_pull, D.ext.boundary, d_pull, Classifier.cycle, map_zero,
      add_zero, pull_comp, pull_comp]
  obtain ⟨w, ⟨h, he⟩, _⟩ := D.ext.property _ z hn hd
  exact ⟨⟨w, h, he⟩⟩

variable {D} {u : B ⟶ E} (V : D.Translation u)

theorem Translation.restrict (b : Simplex 0 ⟶ B) : fibreAt b P.space ≫ V.map = D.inc := by
  apply D.ext.ext
  · rw [Category.assoc, V.over, ← Category.assoc, fibreAt_fst, Category.assoc,
      D.unique (b ≫ u ≫ f), D.over]
  · intro i
    have h := ((D.ext.normal i).pull u).pull b
    have hz := Simplex.high_zero h.pure h.nrm (D.positive i)
    rw [pull_comp, V.value, map_add, ← pull_comp, fibreAt_fst, pull_comp,
      hz, map_zero, zero_add, ← pull_comp, fibreAt_snd, pull_id, D.coord]

theorem Translation.detect (h : Acyclic B) {n : ℕ} {x : H E} (hx : Pure n x.val) :
    act V.map x = act (snd B P.space) (act D.inc x) := by
  obtain ⟨b⟩ := h.point
  let A := EM.frames (g := P.deg) D.positive
  rw [h.restrict (X := P.space) b (A.simple_basis P.finite) (A.simple_finite P.finite).simple
    (pure_act V.map hx), ← act_comp (fibreAt b _), V.restrict]

theorem Translation.section (e : X ⟶ B) (a : X ⟶ E) (z : X ⟶ P.space)
    (hp : a ≫ f = e ≫ u ≫ f)
    (h : ∀ i, pull z (Classifier.cocycle P.deg i) =
      pull e (pull u (D.ext.b i)) + pull a (D.ext.b i)) :
    lift e z ≫ V.map = a := by
  apply D.ext.ext
  · rw [Category.assoc, V.over, ← Category.assoc, lift_fst, hp]
  · intro i
    rw [pull_comp, V.value, map_add, ← pull_comp, lift_fst, ← pull_comp (lift e z), lift_snd,
      h, cancel_left]

end Coordinates

end Generators

end TopologyByExample.CellLike
