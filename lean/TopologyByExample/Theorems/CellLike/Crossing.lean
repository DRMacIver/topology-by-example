/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Passage
public import TopologyByExample.Theorems.CellLike.DownGenerator
public import TopologyByExample.Theorems.CellLike.UniversalValues
public import TopologyByExample.Theorems.CellLike.Stable

/-!
# A principal extension with chosen coordinates over a subspace

For a graded system of classes, adjoin primitives of the
generator classes. A product map over the subspace records
their prescribed values. These conditions specify the primary
transgressions, hence a transgression for every operation on
each generator.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {S B E : SSet.{0}} {P : Generators} {k : S ⟶ B} {f : E ⟶ B}
  {n : ℕ} {A : P.Values B}

theorem Starts.loop (hp : P.Starts (n + 1)) : P.loop.Starts n := by
  intro i
  change n ≤ P.deg i.val - 1
  have := hp i.val
  omega

/-- Principal extension with given cohomology classes and product map. -/
structure Crossing (f : E ⟶ B) (A : P.Values B) (k : S ⟶ B) where
  /-- The principal extension adjoining primitives. -/
  ext : Principal f P.loop.deg
  base : ∀ i, cl (ext.a i) = A.gen.val i.val
  /-- The map from the product of the subspace with the fibre. -/
  rho : S ⊗ P.loop.space ⟶ E
  proj : rho ≫ f = fst S P.loop.space ≫ k
  restrict : ∀ i, pull rho (ext.b i) =
    pull (snd S P.loop.space) (Classifier.cocycle P.loop.deg i)

namespace Crossing

variable (C : Crossing f A k)

/-- A primary transgression. -/
def primary (h : P.loop.Starts 1) (i : P.loop.I) :
    Passage C.ext.charts C.rho (P.loop.deg i) (A.gen.val i.val)
      (P.loop.universal.gen.val i) where
  a := C.ext.a i
  b := C.ext.b i
  c := Classifier.cocycle P.loop.deg i
  base := C.ext.closed.normal i
  extension := C.ext.normal i
  fibre := Classifier.normal _ True i
  closed := C.ext.closed.cycle i
  cycle := Classifier.cycle _ i
  differential := C.ext.boundary i
  trace := C.ext.trace i (h i)
  along := C.restrict i
  source := C.base i
  target := (universal_gen _ i).symm

theorem on_generator (h : P.Starts 2) (i : P.I) (a : SqOp (P.deg i) (n + 1)) :
    Nonempty (Passage C.ext.charts C.rho n
      (A.val _ (P.apply a (P.gen i)))
      (P.loop.universal.val n (P.down n (P.apply a (P.gen i))))) := by
  have hi : 0 < P.deg i := Nat.lt_of_succ_lt (h i)
  have hv : P.loop.universal.val (P.deg i - 1) (P.loop.gen (retain i hi)) =
      P.loop.universal.gen.val (retain i hi) := rfl
  have hu : A.val (P.deg i) (P.gen i) = A.gen.val i := rfl
  rw [down_gen i hi, A.natural, Values.natural, hu, hv]
  have u : Passage C.ext.charts C.rho (P.deg i - 1) (A.gen.val i)
      (P.loop.universal.gen.val (retain i hi)) := C.primary h.loop (retain i hi)
  exact Passage.action_down hi u a

theorem on_operation (h : P.Starts 2) (x : P.V (n + 1)) :
    Nonempty (Passage C.ext.charts C.rho n
      (A.val _ x) (P.loop.universal.val n (P.down n x))) := by
  classical
  rw [← expansion x]
  induction P.active (n + 1) using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty, map_zero, map_zero, map_zero]
    exact ⟨Passage.zero _ _ _⟩
  | insert i s hi ih =>
    rw [Finset.sum_insert hi, map_add, map_add, map_add]
    exact ⟨(C.on_generator h i (x i)).some.add ih.some⟩

/-- Transgression corresponding to a vector in the free system. -/
def pass (h : P.Starts 2) (x : P.V (n + 1)) :
    Passage C.ext.charts C.rho n (A.val _ x) (P.loop.universal.val n (P.down n x)) :=
  (C.on_operation h x).some

end Crossing

end Generators

end TopologyByExample.CellLike
