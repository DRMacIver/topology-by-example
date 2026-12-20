/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSeamBase
public import TopologyByExample.Slices.FiniteT0.BundlePart12

/-!
# Four sphere directions with a weighted relation

The bottom of the nine-point order consists of five incomparable points.
Each consecutive pair, with the four upper points, gives a copy of the
six-point sphere. A double cylinder identifies the last two of these
directions in homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset FinitePoset.Pi1Cert.Examples

/-- The six-point order on three pairs of incomparable points. -/
abbrev S := sphereCode.Space

/-- A common upper vertex. -/
def o : S := ⟨5, by decide⟩

/-- Five bottom points below two pairs of incomparable points. -/
def yCode : Code := ⟨[1, 2, 4, 8, 16, 63, 95, 255, 383], by decide +kernel⟩

/-- The nine-point order. -/
abbrev Y := yCode.Space

/-- Replace the two bottom vertices by the indicated pair. -/
def insertPair (a b : Fin 5) (x : S) : Y :=
  ⟨if x.val = 0 then a.val else if x.val = 1 then b.val else x.val + 3, by
    have hx : x.val < 6 := x.lt
    change _ < 9
    split_ifs <;> omega⟩

/-- Send the bottom pair to the indicated points and keep the upper layers. -/
def E (a b : Fin 5) : S →o Y where
  toFun := insertPair a b
  monotone' x y := (show ∀ a b : Fin 5, ∀ x y : S, x ≤ y →
    insertPair a b x ≤ insertPair a b y by decide +kernel) a b x y

/-- One of the five oriented edges in cyclic order. -/
def edge (i : Fin 5) : S →o Y := E i (i + 1)

/-- The map selecting the upper vertex. -/
def atO : Unit →o S := OrderHom.const Unit o

/-- Two copies of the order joined by an interval at the chosen vertices. -/
abbrev A := DoubleCylinder atO atO

/-- Extend a pair of maps agreeing at the upper vertex over the interval. -/
def pair {B : Type} [PartialOrder B] (f g : S →o B) (h : f o = g o) : A →o B where
  toFun
    | .left x => f x
    | .right x => g x
    | .mid _ => f o
  monotone' := by
    rintro (x | x | x) (y | y | y) hxy <;>
      first | exact False.elim hxy | exact f.monotone hxy | exact g.monotone hxy |
        exact le_rfl | exact (g.monotone hxy).trans_eq h.symm

/-- Attach the two copies along the last two oriented edges. -/
def intoY : A →o Y := pair (edge 3) (edge 4) rfl

/-- Fold both copies onto the same sphere. -/
def fold : A →o S := pair OrderHom.id OrderHom.id rfl

/-- The order identifying the last two sphere directions. -/
abbrev Z := DoubleCylinder intoY fold

/-- The four sphere directions in the quotient on homology. -/
def v (i : Fin 4) : S →o Z where
  toFun x := .left (edge i.castSucc x)
  monotone' _ _ h := (edge i.castSucc).monotone h

end TopologyByExample.CWFrame
