/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart11

/-!
# Integral homology of two theta cylinders

The six squares have two spanning trees, one on vertices and one on faces.
The former uses edges 4, 13, 9. The latter visits the faces in numerical
order, crossing edges 14, 5, 10, 6, 12. Four edges remain, giving cycles
closed by paths in the vertex tree. The sum of the six oriented faces has
boundary zero or twice the cycle of edge 8, depending on the twist.

We give the chain homotopy explicitly in the barycentric subdivision. A
prefix of the face tree removes a crossing edge. Within one square, coning
a prefix of its boundary removes a radial edge. The homology reduction
criterion checks the chain identities on every simplex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CWSurface.Chains

open FinitePoset FinitePoset.HomologyCert

/-! ## The square cellulation -/

/-- The seam to which a face belongs. We visit seams 2, 0, 1 in this order. -/
def seam (s : ℕ) : ℕ := (s / 2) % 3

/-- Edge of the first theta graph under a face. -/
def left (s : ℕ) : ℕ := 4 + ((seam s + 1 + s % 2) % 3)

/-- The two vertical edges under a face are this edge and the next. -/
def vertical (s : ℕ) : ℕ := 10 + 2 * seam s

/-- Lower set of a face, recorded by its bit mask. -/
def square (s : ℕ) : ℕ :=
  2 ^ s + 15 + 2 ^ left s + 2 ^ (left s + 3) + 3 * 2 ^ vertical s

/-- Vertices 0 to 3, horizontal edges 4 to 9, vertical edges 10 to 15 and six faces. -/
def code (twisted : Bool) : Code :=
  ⟨[1, 2, 4, 8, 19, 35, 67, 140, 268, 524,
    if twisted then 1033 else 1029, if twisted then 2054 else 2058,
    4101, 8202, 16389, 32778, square 16, square 17, square 18, square 19, square 20, square 21],
    by cases twisted <;> decide +kernel⟩

private def source (e : ℕ) : ℕ :=
  bif Nat.blt e 7 then 0 else bif Nat.blt e 10 then 2 else e % 2

private def target (t : Bool) (e : ℕ) : ℕ :=
  bif Nat.blt e 7 then 1 else bif Nat.blt e 10 then 3 else
    bif t && Nat.blt e 12 then 3 - e % 2 else 2 + e % 2

private def corner (t : Bool) (s : ℕ) : ℕ → ℕ
  | 1 => left s
  | 2 => 1
  | 3 => vertical s + 1
  | 4 => target t (vertical s + 1)
  | 5 => left s + 3
  | 6 => target t (vertical s)
  | 7 => vertical s
  | _ => 0

private def position (t : Bool) (s p : ℕ) : ℕ :=
  bif Nat.beq p 0 then 0 else bif Nat.beq p (left s) then 1 else
  bif Nat.beq p 1 then 2 else bif Nat.beq p (vertical s + 1) then 3 else
  bif Nat.beq p (target t (vertical s + 1)) then 4 else
  bif Nat.beq p (left s + 3) then 5 else bif Nat.beq p (vertical s) then 7 else 6

/-! ## Paths in the vertex tree -/

private abbrev SumChain := List (List ℕ × ℤ)

private def negate (c : SumChain) : SumChain := lmap (fun p ↦ (p.1, -p.2)) c

private def edge (t : Bool) (e : ℕ) : SumChain :=
  [([e, source e], 1), ([e, target t e], -1)]

private def path (t : Bool) : ℕ → SumChain
  | 1 => edge t 4
  | 2 => lapp (edge t 4) (lapp (edge t 13) (negate (edge t 9)))
  | 3 => lapp (edge t 4) (edge t 13)
  | _ => []

private def vertexPath (t : Bool) (v : ℕ) : SumChain :=
  bif Nat.blt v 4 then path t v else
  bif Nat.blt v 16 then ([v, source v], 1) :: path t (source v) else [([v, 0], 1)]

private def loop (t : Bool) (e : ℕ) : SumChain :=
  lapp (edge t e) (lapp (path t (source e)) (negate (path t (target t e))))

/-! ## Removing edges by sums of triangles -/

/-- Cone the first k edges of the subdivided boundary to the centre. -/
private def fan (t : Bool) (s k : ℕ) : SumChain :=
  lmap (fun i ↦
    let x := corner t s i
    let y := corner t s (i + 1)
    bif Nat.beq (i % 2) 0 then ([s, y, x], (1 : ℤ)) else ([s, x, y], -1)) (List.range k)

/-- Orient the two faces in each seam oppositely and sum the first k. -/
private def sheet (t : Bool) (k : ℕ) : SumChain :=
  lbind (fun i ↦
    let z := fan t (16 + i) 8
    bif Nat.beq (i % 2) 0 then z else negate z) (List.range k)

/-- The dual edge coming after each proper nonempty prefix of the six faces. -/
private def crossing : ℕ → ℕ
  | 14 => 1
  | 5 => 2
  | 10 => 3
  | 6 => 4
  | 12 => 5
  | _ => 0

/-- The radial edge to the first vertex is in the tree. Move any other radial edge
to it by coning the boundary path, then fill the dual edges of that path. -/
private def radial (t : Bool) (s k : ℕ) : SumChain :=
  lapp (fan t s k) (lapp
    (bif Nat.blt k 2 then [] else sheet t (crossing (left s)))
    (bif Nat.beq k 7 then negate (sheet t (crossing (vertical s))) else []))

private def homotopy (t : Bool) (l m : ℕ) : SumChain :=
  let x := m.log2
  let y := (m - 2 ^ x).log2
  bif Nat.beq l 0 then [([0], 1)] else
  bif Nat.beq l 1 then vertexPath t x else
  bif Nat.beq l 2 then
    bif Nat.blt x 16 then
      bif Nat.beq y (target t x) then sheet t (crossing x) else []
    else radial t x (position t x y)
  else []

/-! ## The four surviving edges and the fundamental chain -/

/-- Coefficient of generator g on an oriented edge after eliminating dual edges.
For a dual edge this is the coefficient of g in the boundary of the prefix. -/
private def coefficient (t : Bool) (g e : ℕ) : ℤ :=
  let k := crossing e
  bif Nat.beq g e then 1 else bif Nat.beq k 0 then 0 else
  bif Nat.beq g 7 then -1 else
  bif Nat.beq g 8 then
    bif Nat.beq k 1 then 0 else bif Nat.beq k 2 then 1 else bif t then 2 else 0
  else bif Nat.beq g 11 && Nat.beq k 3 then 1 else
    bif Nat.beq g 15 && Nat.beq k 1 then 1 else 0

private def radialCoeff (t : Bool) (g s k : ℕ) : ℤ :=
  let c := coefficient t g
  let r := c (left s + 3)
  let w := vertical s
  (bif Nat.blt k 2 then 0 else -c (left s)) +
  (bif Nat.blt k 4 then 0 else -c (w + 1)) +
  (bif t && Nat.beq w 10 then (bif Nat.blt k 6 then 0 else -r)
    else (bif Nat.blt k 5 then 0 else r)) +
  (bif Nat.beq k 7 then c w else 0)

private def generator (t : Bool) (g : ℕ) : Cell where
  z := loop t g
  φ m :=
    let x := m.log2
    let y := (m - 2 ^ x).log2
    bif Nat.blt x 16 then
      bif Nat.beq y (target t x) then -coefficient t g x else 0
    else radialCoeff t g x (position t x y)

private def fundamental (t : Bool) : Cell where
  z := sheet t 6
  φ m := bif Nat.beq m (tmask [21, 12, 0]) then 1 else 0

private def reduction (t : Bool) : Cert where
  H := homotopy t
  blocks := [.free 2 (generator t 7), .free 2 (generator t 11), .free 2 (generator t 15)] ++
    (if t then [.pair 2 2 (generator t 8) (fundamental t)]
    else [.free 2 (generator t 8), .free 3 (fundamental t)])

/-- In the twisted case the fundamental chain has twice a generator as boundary. -/
theorem agrees (t : Bool) :
    (⟨false, false, !t, false⟩ : HomologyValues).Agrees (code t).Space := by
  have ok : (reduction t).ok (code t) 4 = true := by cases t <;> decide +kernel
  have low : lall Block.lowOK (reduction t).blocks = true := by cases t <;> rfl
  have hv : HomologyValues.ofCert (reduction t) = ⟨false, false, !t, false⟩ := by cases t <;> rfl
  rw [← hv]
  exact HomologyValues.agrees_ofCert (Cert.sound_of_ok ok) low

end TopologyByExample.CWSurface.Chains
