/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Code
public import TopologyByExample.Spaces.PolygonCover.Crossed
public import TopologyByExample.Spaces.SmallCover.CubeQuotient
import TopologyByExample.Spaces.SmallCover.CliqueTest

/-!
# The sign action on the two polygons

The sign vectors with total colour zero form a group. No nonzero
element can be supported on a clique, so the action on the cubical
space is free.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- Signs, in the multiplicative model. -/
abbrev Signs := V → ℤˣ

/-- Read a sign change as a binary word. -/
def bits (g : Signs) : Bits := fun i ↦ if g i = 1 then 0 else 1

/-- Sign change attached to a binary word. -/
def flips (w : Bits) : Signs := fun i ↦ if w i = 0 then 1 else -1

theorem bits_one : bits 1 = 0 := rfl

theorem flips_zero : flips 0 = 1 := rfl

theorem bits_flips (w : Bits) : bits (flips w) = w := by
  funext i
  exact show (if (if w i = 0 then (1 : ℤˣ) else -1) = 1 then 0 else 1) = w i from
    (by generalize w i = x; revert x; decide)

theorem flips_bits (g : Signs) : flips (bits g) = g := by
  funext i
  rcases Int.units_eq_one_or (g i) with h | h <;> simp [flips, bits, h]

theorem bits_mul (g h : Signs) : bits (g * h) = bits g + bits h := by
  funext i
  rcases Int.units_eq_one_or (g i) with a | a <;>
    rcases Int.units_eq_one_or (h i) with b | b <;>
    simp [bits, a, b, show (1 : F) + 1 = 0 by decide]

theorem flips_add (u v : Bits) : flips (u + v) = flips u * flips v := by
  have h := bits_mul (flips u) (flips v)
  rw [bits_flips, bits_flips] at h
  rw [← h, flips_bits]

theorem sign_bits (g : Signs) (i : V) : sign (bits g i) = (g i : ℤ) := by
  rcases Int.units_eq_one_or (g i) with h | h <;>
    simp [bits, h, sign_zero, sign_neg]

/-- Sign changes of colour zero. -/
def group : Subgroup Signs where
  carrier := {g | colour (bits g) = 0}
  one_mem' := colour_zero
  mul_mem' := by
    intro g h hg hh
    change colour (bits g) = 0 at hg
    change colour (bits h) = 0 at hh
    change colour (bits (g * h)) = 0
    rw [bits_mul, colour_add, hg, hh, zero_add]
  inv_mem' := by
    intro g hg
    have h : g⁻¹ = g := by
      funext i
      rcases Int.units_eq_one_or (g i) with h | h <;> simp [h]
    exact h.symm ▸ hg

theorem flips_mem (w : Bits) (h : colour w = 0) : flips w ∈ group := by
  change colour (bits (flips w)) = 0
  rw [bits_flips, h]

/-- A support contained in a clique has independent colours. -/
theorem colour_clique (s : Finset V)
    (hs : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → graph i j) :
    colour (fun i ↦ if i ∈ s then 1 else 0) = 0 → s = ∅ :=
  CubeManifold.of_checkCliques graph
    (fun t ↦ colour (fun i ↦ if i ∈ t then 1 else 0) = 0 → t = ∅)
    (List.finRange 12) (by decide) (by decide +kernel) s hs

theorem free : CubeManifold.Free graph group := by
  intro g hg hc
  let s := Finset.univ.filter fun i ↦ g i ≠ 1
  have he : (fun i ↦ if i ∈ s then (1 : F) else 0) = bits g := by
    funext i
    simp [bits, s, ite_not]
  have hs : s = ∅ := colour_clique s (fun i hi j hj hij ↦
    hc i j hij (Finset.mem_filter.mp hi).2 (Finset.mem_filter.mp hj).2) (he.symm ▸ hg)
  funext i
  by_contra h
  have hi : i ∈ s := Finset.mem_filter.mpr ⟨Finset.mem_univ i, h⟩
  rw [hs] at hi
  exact Finset.notMem_empty i hi

/-- The full cubical space. -/
abbrev Full := CubeManifold.Full graph

/-- The small cover. -/
abbrev Space := CubeManifold.Base graph group

/-- Projection from the full cubical space. -/
def project : C(Full, Space) := CubeManifold.projMap group

theorem covering : IsQuotientCoveringMap project group := CubeManifold.covering free

theorem connected : PathConnectedSpace Space := by
  have : PathConnectedSpace Full := CubeManifold.pathConnected
  exact Function.Surjective.pathConnectedSpace (f := project) Quotient.mk_surjective
    project.continuous

end TopologyByExample.PolygonCover
