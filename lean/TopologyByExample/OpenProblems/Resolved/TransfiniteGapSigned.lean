/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Order.Filter.SmallSets
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic

/-!
# Signed transgression of a two-cochain square

The two cross terms have the same sign. Their sum detects a nonzero
coefficient over the field of three elements.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Coefficients for the oriented cells. -/
abbrev F := ZMod 3

/-- Edges. -/
abbrev One (X : Type) := X → X → F

/-- Triangles. -/
abbrev Two (X : Type) := X → X → X → F

/-- Tetrahedra. -/
abbrev Three (X : Type) := X → X → X → X → F

variable {X : Type}

/-- Edge boundary evaluated on vertex values. -/
def d₀ (k : X → F) : One X := fun x y ↦ k y - k x

/-- Triangle boundary. -/
def d₁ (l : One X) : Two X := fun x y z ↦ l y z - l x z + l x y

/-- Tetrahedron boundary. -/
def d₂ (a : Two X) : Three X := fun x y z t ↦ a y z t - a x z t + a x y t - a x y z

/-- Four-simplex boundary. -/
def d₃ (c : Three X) (x y z t u : X) : F :=
  c y z t u - c x z t u + c x y t u - c x y z u + c x y z t

/-- A triangle cochain is closed on a patch. -/
def ClosedOn (a : Two X) (U : Set X) :=
  ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, ∀ t ∈ U, d₂ a x y z t = 0

/-- First transgression of the two cup factors. -/
def first (l : One X) (a b : Two X) : Three X :=
  fun x y z t ↦ l x y * a y z t + b x y z * l z t

/-- Second transgression. -/
def second (k : X → F) (b : Two X) : Two X :=
  fun x y z ↦ k x * b x y z + b x y z * k z

/-- The oriented four-cell evaluation is the difference of squares. -/
theorem first_boundary {l : One X} {a b : Two X} {U : Set X}
    (ha : ClosedOn a U) (hb : ClosedOn b U)
    (hl : ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, d₁ l x y z = a x y z - b x y z)
    (x y z t u : X) (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ U) (ht : t ∈ U) (hu : u ∈ U) :
    d₃ (first l a b) x y z t u = a x y z * a z t u - b x y z * b z t u := by
  have e := ha y hy z hz t ht u hu
  have g := hb x hx y hy z hz t ht
  have h := hl x hx y hy z hz
  have i := hl z hz t ht u hu
  unfold d₂ at e g
  unfold d₁ at h i
  unfold d₃ first
  grind only

/-- On the end face the two factors both restrict to b. -/
theorem second_boundary {k : X → F} {b : Two X} {x y z t : X}
    (h : d₂ b x y z t = 0) :
    d₂ (second k b) x y z t = first (d₀ k) b b x y z t := by
  unfold d₂ at h
  unfold d₂ second first d₀
  grind only

/-- The surviving two cross terms have an invertible total coefficient. -/
theorem cross_inverse : ∀ e : F, e ≠ 0 → ∀ c : F, e * (e * c + c * e) = -c := by decide

/-- The square of the binary error is exact on a mixed patch. -/
theorem binary_boundary (i : X → F) (c : One X) (a : Two X) {x y z t u : X}
    (h : d₂ a y z t u = 0) (he : a x y z = c x y * (i z - i y))
    (hc : c x z = c x y + c y z ∨ a z t u = 0) :
    d₃ (fun p q r s ↦ -(c p q * i q) * a q r s) x y z t u = a x y z * a z t u := by
  unfold d₂ at h
  unfold d₃
  grind only

end TopologyByExample.OpenProblems.Resolved.GapProduct
