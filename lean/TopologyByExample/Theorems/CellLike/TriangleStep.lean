/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FlagFunctor
public import TopologyByExample.Theorems.CellLike.TriangleCarrier
public import TopologyByExample.Theorems.CellLike.TriangleTest

/-!
# One combinatorial step of the resolution

Given an essential map on a finite order complex, obtain a
second finite order complex with an essential composite.
Besides the vertex map, retain its integral triangle assignments
and a monotone carrier on the new vertices.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open ChainData

/-- A map from the order complex of Q to that of P with a lift to
the triangle resolution and a monotone carrier. -/
structure TriangleStep (P Q : Type) [PartialOrder P] [Fintype P] [PartialOrder Q] where
  /-- The vertex map. -/
  map : Q →o P
  /-- The map retaining the triangle assignments. -/
  lift : Flags Q ⟶ TriangleSpace P
  proj : lift ≫ TriangleSpace.proj P = Flags.map map
  /-- All simplices in the lower set of q use a common face. -/
  carrier : Q →o Finset P
  face : ∀ q, Flags.Face (carrier q)
  carries : ∀ {n} (x : Vtx n →o Q) (q : Q), x (Fin.last _) ≤ q →
    lift.app n x ∈ (TriangleSpace.piece (carrier q)).obj _

namespace TriangleStep

open TriangleSpace

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q]
  {n : SimplexCategoryᵒᵖ} (D : TriangleStep P Q)

/-- The integral assignment over a list of vertices. -/
abbrev assignment (x : Vtx n →o Q) : TriangleCycle (Triangles P) (Vtx n) :=
  data (D.lift.app n x)

theorem flag_eq (x : Vtx n →o Q) : flag (D.lift.app n x) = D.map.comp x :=
  congrArg (fun g ↦ g.app n x) D.proj

theorem fills (x : Vtx n →o Q) : Fills (D.map ∘ x) (D.assignment x) := by
  have h := TriangleSpace.fills (D.lift.app n x)
  rw [D.flag_eq] at h
  exact h

theorem inside (x : Vtx n →o Q) (q : Q) (h : x (Fin.last _) ≤ q) :
    Inside (D.carrier q) (D.map ∘ x) (D.assignment x) := by
  have e : Inside (D.carrier q) (flag (D.lift.app n x)) (D.assignment x) := D.carries x q h
  rw [D.flag_eq] at e
  exact e

theorem mem (q : Q) : D.map q ∈ D.carrier q :=
  (D.inside (n := Opposite.op ⦋0⦌) (OrderHom.const _ q) q le_rfl).vertices 0

theorem mem_of_le {q r : Q} (h : q ≤ r) : D.map q ∈ D.carrier r :=
  D.carrier.monotone h (D.mem q)

/-- The step on a finite set of decorated simplices of the resolution. -/
def ofFinite (s : Finset (Shade (TriangleSpace P))) : TriangleStep P s where
  map := Flags.asOrder (Flags.incl s ≫ Deck.last _ ≫ TriangleSpace.proj P)
  lift := Flags.incl s ≫ Deck.last _
  proj := (Flags.map_asOrder _).symm
  carrier := (carriers P).comp (Flags.includeOrder s)
  face q := carrier_face q.val.value
  carries x q h := last_carrier ((Flags.includeOrder s).comp x) q.val h

variable {m : ℕ} {T : Adams.Tower m}

theorem exists_step (hm : 2 ≤ m) {f : Flags P ⟶ Sphere m} (h : T.Essential f) :
    ∃ (s : Finset (Shade (TriangleSpace P))) (D : TriangleStep P s),
      T.Essential (Flags.map D.map ≫ f) := by
  obtain ⟨s, hs⟩ := TriangleSpace.next hm h
  refine ⟨s, ofFinite s, ?_⟩
  rw [← (ofFinite s).proj, Category.assoc]
  exact hs

end TriangleStep

end TopologyByExample.CellLike
