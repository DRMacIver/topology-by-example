/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Independence
public import TopologyByExample.Spaces.Trifold.Relative
public import TopologyByExample.Spaces.ReflectedPower.Group

/-!
# The subgroup of three triangle groups

Keep the reflected-base group in the first two coordinates.
The third coordinate has the same rigid label as the second.
The diagonal in the two repeated coordinates splits the projection
to the base group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters
open Reflected (Deck left right σ)

/-- The rigid label of the middle triangle coordinate. -/
def ρ := μ.comp right

theorem range_base : ρ.range = G := by
  rw [ρ, MonoidHom.range_comp, MonoidHom.range_eq_top_of_surjective _ Reflected.right_onto,
    Subgroup.map_top, range_label]

/-- The group of triples, with the last coordinate stored first. -/
abbrev Total := fibre μ ρ

theorem ranges : μ.range = ρ.range := range_label.trans range_base.symm

instance perfect : Group.IsPerfect Total := fibre.perfect ranges relative

/-- Projection onto the two base coordinates. -/
abbrev base := fibre.right μ ρ

/-- First triangle coordinate. -/
abbrev one := left.comp base

/-- Second triangle coordinate. -/
abbrev two := right.comp base

/-- Third triangle coordinate. -/
abbrev three := fibre.left μ ρ

theorem one_two (g : Total) : first_realizes.hom (one g) = σ (two g) :=
  Reflected.agreement (base g)

theorem two_three (g : Total) : μ (two g) = μ (three g) := (fibre.agree g).symm

theorem base_onto : Surjective base := fibre.right_surj ranges.ge

theorem one_onto : Surjective one := Reflected.left_onto.comp base_onto

theorem two_onto : Surjective two := Reflected.right_onto.comp base_onto

theorem three_onto : Surjective three := fibre.left_surj ranges.le

theorem ext {g h : Total} (hx : one g = one h) (hy : two g = two h)
    (hz : three g = three h) : g = h :=
  fibre.ext hz (fibre.ext hx hy)

/-- The diagonal section in the last two triangle coordinates. -/
def sectionMap : Deck →* Total where
  toFun g := ⟨(right g, g), rfl⟩
  map_one' := by apply fibre.ext (map_one right); rfl
  map_mul' g h := fibre.ext (map_mul right g h) rfl

theorem outside (x : first.D) (z : second.D) : ∃ g, one g = x ∧ three g = z := by
  have hx : first_realizes.hom x ∈ G := by rw [← range_first]; exact ⟨x, rfl⟩
  have hz : μ z ∈ G := by rw [← range_label]; exact ⟨z, rfl⟩
  obtain ⟨y, hy, he⟩ := independent hz hx
  exact ⟨⟨(z, ⟨(x, y), he.symm⟩), hy.symm⟩, rfl, rfl⟩

end TopologyByExample.TriangleGroups.Trifold
