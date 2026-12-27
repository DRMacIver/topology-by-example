/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Coordinates
public import TopologyByExample.Theorems.CellLike.BasedValues
public import TopologyByExample.Theorems.CellLike.CellSphere

/-!
# Discrepancy between two lifts

The difference of fibre coordinates of two lifts is closed.
It determines a realization on the boundary. If the ambient
space is acyclic, the restriction of each further obstruction
is exactly the operation on this realization specified by its
restriction to the fibre.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Coordinates

variable {P Q : Generators} {E Z B X : SSet.{0}} {f : E ⟶ Z}
  {e : X ⟶ B} {u : B ⟶ E} {a : X ⟶ E} (D : Coordinates f P)

/-- The discrepancy cochains. -/
def difference (e : X ⟶ B) (u : B ⟶ E) (a : X ⟶ E) (i : P.I) : Co X :=
  pull e (pull u (D.ext.b i)) + pull a (D.ext.b i)

theorem diff_normal (e : X ⟶ B) (u : B ⟶ E) (a : X ⟶ E) (i : P.I) :
    Normal (P.deg i) (D.difference e u a i) :=
  (((D.ext.normal i).pull _).pull _).add ((D.ext.normal i).pull _)

variable (h : a ≫ f = e ≫ u ≫ f)

include h in
theorem diff_cycle (i : P.I) : d (D.difference e u a i) = 0 := by
  rw [difference, map_add, d_pull, d_pull, d_pull, D.ext.boundary, ← pull_comp a,
    h, pull_comp, pull_comp, twice_zero]

/-- The fibre map which transforms one lift to the other. -/
def changeMap : X ⟶ P.space :=
  Classifier.classify (g := P.deg) (P := True) (a := D.difference e u a)
    (fun i ↦ ⟨D.diff_normal _ _ _ i, fun _ ↦ D.diff_cycle h i⟩)

theorem change_coord (i : P.I) :
    pull (D.changeMap h) (Classifier.cocycle P.deg i) = D.difference e u a i :=
  Classifier.pull_classify _ i

/-- The induced cohomology realization. -/
def obstruction : P.Values X := P.universal.pull (D.changeMap h)

theorem value (n : ℕ) (x : P.V n) :
    (D.obstruction h).val n x = act (D.changeMap h) (P.universal.val n x) := rfl

theorem generator (i : P.I) :
    (D.obstruction h).gen.val i = cl (D.difference e u a i) := by
  have he : (D.obstruction h).gen.val i = act (D.changeMap h) (P.universal.gen.val i) := rfl
  rw [he, universal_gen]
  simp only [Classifier.fundamental]
  rw [act_cl _ (Classifier.cycle _ _), D.change_coord]

theorem kills (hb : Acyclic B) {A : Q.Values E} {v : Q.Map P}
    (hv : ∀ n x, act D.inc (A.val n x) = P.universal.val n (v.atDegree n x))
    (ha : ∀ n x, act a (A.val n x) = 0) : (D.obstruction h).Kills v := by
  obtain ⟨V⟩ := D.translation u
  have he : lift e (D.changeMap h) ≫ V.map = a :=
    V.section e a _ h (D.change_coord h)
  intro n x
  have hz := ha n x
  rw [← he, act_comp, V.detect hb (A.pure n x), hv, ← act_comp, lift_snd] at hz
  rw [D.value, hz]

end Generators.Coordinates

end TopologyByExample.CellLike
