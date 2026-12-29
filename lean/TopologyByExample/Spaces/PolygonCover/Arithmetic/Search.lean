/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Charge

/-!
# Completing compatible rows

Assign the three circuit rows first. The remaining coordinates are
determined by the four colour equations, one more row of the heptagon,
two of the pentagon, and one last choice in the heptagon. At each stage
filter by the nonadjacent pairs already assigned.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Rows

/-- Common partners of two rows. -/
def both (x y : ℕ) : List ℕ := collect 8 (allowed x &&& allowed y)

theorem mem_both {x y t : ℕ} (ht : t < 256) (hx : good x t = true) (hy : good y t = true) :
    t ∈ both x y := by
  apply mem_collect ht
  rw [Nat.testBit_and]
  exact Bool.and_eq_true_iff.mpr ⟨hx, hy⟩

/-- Choose heptagon row four, using row six instead if the direct
constraints are empty. -/
def fourth (p y u v : ℕ) : List ℕ :=
  if y = 0 ∧ u = 0 then (partners v).map (p ^^^ ·) else both y u

/-- Check the remaining compatibility equations after the rows have
been determined by the colour relations. -/
def last (x z v w d p q : ℕ) : Bool :=
  let a := w ^^^ (x ^^^ 242) ^^^ q
  let b := q ^^^ v ^^^ z ^^^ d
  good p a && good q a && good v b && good w b && good z b && good d b

/-- Test all possibilities for the three remaining independent choices. -/
def finish (x y z u v : ℕ) : Bool :=
  (partners x).all fun p ↦ (fourth p y u v).all fun w ↦
    let d := p ^^^ y ^^^ u ^^^ w
    !(good u d && good v d && good w d) ||
      (partners (x ^^^ 242)).all fun q ↦ !last x z v w d p q

/-- Check the pentagon row, only continuing if the trace is odd. -/
def pentagonRow (y z u v : ℕ) : Bool :=
  special.all fun x ↦ !trace 242 x (y ^^^ z) z || finish x y z u v

/-- Choose the second and third rows on the heptagon. -/
def splitRows (y z : ℕ) : Bool :=
  (both y z).all fun u ↦
    let v := 242 ^^^ y ^^^ z ^^^ u
    !(good y v && good z v) || pentagonRow y z u v

/-- Check this heptagon row against the sixteen possible fifth rows. -/
def search (y : ℕ) : Bool :=
  special.all fun z ↦
    !good y z || !special.any (fun x ↦ trace 242 x (y ^^^ z) z) || splitRows y z

theorem search_all : special.all search = true := by decide +kernel

end TopologyByExample.PolygonCover.Rows
