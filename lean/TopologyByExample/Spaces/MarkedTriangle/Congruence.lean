/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.BoundaryValue
public import TopologyByExample.Spaces.MarkedTriangle.Degree
public import TopologyByExample.Theorems.TriangleGroups.Infinite
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Ring

/-!
# The degree detects the power of the rotation

Subtract the angular cochain multiplied by the power of the twist
from its pullback. The difference is invariant, so vanishes on the
boundary of a lift of the signed chamber cycle. This identifies the
power modulo fifty-five with the degree, hence with one of two signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

theorem rotation_congruence {b : P ≃* P} (F : SurfaceMap b)
    (hv : F.vertices lastSite = lastSite) {j : ℕ}
    (h : ∀ x, angle (b x) = (j : ZMod 55) * angle x) :
    (j : ZMod 55) = 1 ∨ (j : ZMod 55) = -1 := by
  have := first.infinite
  obtain ⟨z, hz⟩ := orientation P
  obtain ⟨δ, hd, he⟩ := F.degree z hz
  let L := (lin weight).comp F.edges - (j : ZMod 55) • lin weight
  have inv (g : P) (x) : L (shift g x) = L x := by
    simp only [L, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply,
      smul_eq_mul]
    rw [F.equiv₁, cochain_shift, cochain_shift, h, F.sides, indicator_preserved F hv]
    ring
  have eq := invariant_zero L inv (orientation_cycle P z hz)
  have hc : coeff P (F.chambers z) (first.s 0) = δ * coeff P z (first.s 0) := by
    rw [coeff, he, Finsupp.smul_apply, smul_eq_mul]; rfl
  have hs : sign (first.s 0) = -1 := by simp [sign]
  have hj : (j : ZMod 55) = δ := by
    change lin weight (F.edges (d₂ first z)) - (j : ZMod 55) * lin weight (d₂ first z) = 0 at eq
    rw [← F.faces, boundary_value, boundary_value, hc, hz, hs] at eq
    simpa using (sub_eq_zero.mp eq).symm
  rcases hd with hd | hd
  · exact .inl (hj.trans (by rw [hd, Int.cast_one]))
  · exact .inr (hj.trans (by rw [hd, Int.cast_neg, Int.cast_one]))

assert_standard_axioms rotation_congruence

end TopologyByExample.TriangleGroups.Marked
