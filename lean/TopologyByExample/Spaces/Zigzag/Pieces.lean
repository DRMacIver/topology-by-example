/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base

/-!
# The circles and poles of the suspended zigzag

Each vertex and edge copy of the twofold suspension consists of a
circle, two inner poles and two outer poles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Zigzag

open TwoPoleExtension

/-- The circle at the vertex of index `i`. -/
def vc (i : ℤ) (z : Circle) : Space := v i (base (base z))

/-- The circle at the edge of index `i`. -/
def ec (i : ℤ) (z : Circle) : Space := e i (base (base z))

/-- The decomposition into circles and individual poles. -/
inductive Piece : Set Space → Prop where
  /-- A vertex circle. -/
  | vc (i : ℤ) : Piece (range (Zigzag.vc i))
  /-- An edge circle. -/
  | ec (i : ℤ) : Piece (range (Zigzag.ec i))
  /-- An inner pole at a vertex. -/
  | vi (i : ℤ) (b : Bool) : Piece {v i (base (pole b))}
  /-- An inner pole at an edge. -/
  | ei (i : ℤ) (b : Bool) : Piece {e i (base (pole b))}
  /-- An outer pole at a vertex. -/
  | vo (i : ℤ) (b : Bool) : Piece {v i (pole b)}
  /-- An outer pole at an edge. -/
  | eo (i : ℤ) (b : Bool) : Piece {e i (pole b)}

end TopologyByExample.Zigzag
