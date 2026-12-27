/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.StepChange
public import TopologyByExample.Theorems.CellLike.AdamsTower

/-!
# Common coordinates for initial and successor stages

Treat the initial classifier as a principal extension over
a point. For a successor stage restrict the product map over
the sphere to its chosen vertex. In either case, restriction
to the fibre computes the indicated differential.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

theorem toPoint_unique {X : SSet.{0}} (f g : X ⟶ Simplex 0) : f = g :=
  SSet.stdSimplex.isTerminalObj₀.hom_ext _ _

namespace Generators

variable {P Q : Generators} {B E S : SSet.{0}} {f : E ⟶ B} {k : S ⟶ B}

/-- A classifier with chosen coordinates is a principal extension over a point. -/
def principalIso (t : E ≅ P.space) : Principal (toPoint E) P.deg where
  a _ := 0
  b i := pull t.hom (Classifier.cocycle P.deg i)
  closed := Admissible.zero _ _ _
  normal i := (Classifier.normal _ True i).pull _
  boundary i := by rw [d_pull, Classifier.cycle, map_zero, map_zero]
  property {Y} h z hn hd := by
    have ha : Admissible P.deg True z :=
      fun i ↦ ⟨hn i, fun _ ↦ (hd i).trans (map_zero _)⟩
    refine ⟨Classifier.classify ha ≫ t.inv, ⟨toPoint_unique _ _, ?_⟩, ?_⟩
    · intro i
      rw [← pull_comp, Category.assoc, t.inv_hom_id, Category.comp_id]
      exact Classifier.pull_classify _ i
    · rintro g ⟨_, hg⟩
      apply (cancel_mono t.hom).mp
      rw [Category.assoc, t.inv_hom_id, Category.comp_id]
      exact Classifier.ext_em fun i ↦ (hg i).trans (Classifier.pull_classify ha i).symm

/-- Coordinates on a copy of the fibre. -/
def initialCoord (t : E ≅ P.space) (hp : P.Starts 1) : Coordinates (toPoint E) P where
  ext := principalIso t
  positive := hp
  point := 𝟙 _
  unique _ := toPoint_unique _ _
  inc := t.inv
  over := toPoint_unique _ _
  coord i := by
    change pull t.inv (pull t.hom _) = _
    rw [← pull_comp, t.inv_hom_id, pull_id]

variable {A : P.Values B} (C : Crossing f A k)

/-- Coordinates over a chosen vertex of the sphere. -/
def Crossing.coordinates (hp : P.loop.Starts 1) (s : Simplex 0 ⟶ S)
    (h : ∀ x y : Simplex 0 ⟶ B, x = y) : Coordinates f P.loop where
  ext := C.ext
  positive := hp
  point := s ≫ k
  unique x := h x _
  inc := fibreAt s P.loop.space ≫ C.rho
  over := by rw [Category.assoc, C.proj, ← Category.assoc, fibreAt_fst, Category.assoc]
  coord i := by rw [pull_comp, C.restrict, ← pull_comp, fibreAt_snd, pull_id]

theorem Crossing.defines (hp : P.loop.Starts 1) (s : Simplex 0 ⟶ S)
    (h : ∀ x y : Simplex 0 ⟶ B, x = y) : (C.coordinates hp s h).Defines A :=
  ⟨C.base⟩

end Generators

namespace Adams

variable {P Q : Generators} {S B E : SSet.{0}} {k : S ⟶ B} {f : E ⟶ B}

theorem Generates.restricts {t : E ≅ P.space} {A : Q.Values E} {u : Q.Map P}
    (ht : Generates t.hom A u) (hp : P.Starts 1) :
    (initialCoord t hp).Restricts A u := by
  constructor
  intro n x
  rw [ht.along]
  simp only [initialCoord, ← act_comp, t.inv_hom_id, act_id]

theorem Agrees.restricts {A : P.Values B} {C : Crossing f A k}
    {D : Q.loop.Values E} {v : Q.Map P} (h : Agrees C D v) (hp : P.loop.Starts 1)
    (s : Simplex 0 ⟶ S) (hu : ∀ x y : Simplex 0 ⟶ B, x = y) :
    (C.coordinates hp s hu).Restricts D v.loop := by
  constructor
  intro n x
  simp only [Crossing.coordinates, act_comp, h.along]
  rw [← act_comp, fibreAt_snd, act_id]

end Adams

end TopologyByExample.CellLike
