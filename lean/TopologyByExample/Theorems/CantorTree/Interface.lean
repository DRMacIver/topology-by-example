/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart03

/-!
# Coding separating curves by countably many closed tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
open Set Topology Cardinal
namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

/-- Curves in a fixed thin part of the strip, recognisable by two membership patterns. -/
structure Scheme where
  /-- Dense transversal of composants. -/
  D : Core
  /-- Common closed obstacle for the auxiliary Cantor sets. -/
  root : Set carrier
  /-- The obstacle is closed. -/
  closed_root : IsClosed root
  /-- The obstacle is meagre. -/
  meagre_root : IsMeagre root
  /-- Membership tests distinguishing the branch graphs. -/
  test : ℕ → Set carrier
  /-- Each test is closed. -/
  closed_test : ∀ i, IsClosed (test i)
  /-- Curves built from two branches. -/
  good : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' D.points) → Prop
  /-- Only the two specified patterns occur on the curve off the core. -/
  codes : ∀ J, good J → ∃ a b : Set ℕ, ∀ p : carrier, p ∉ D.points →
    (p.val ∈ J.curve ↔ (p.val.1 ∈ Ioo J.left J.right ∧
      ({n | p ∈ test n} = a ∨ {n | p ∈ test n} = b)))
  /-- The trace in the continuum lies in the common obstacle. -/
  inside : ∀ J, good J → ∀ p : carrier, p.val ∈ J.curve → p ∈ root
  /-- A monochromatic separator can avoid fewer than continuum many noncore points. -/
  chooseCurve : ∀ (R F : Set carrier), #F < continuum →
    ∃ J, good J ∧ (∀ p ∈ F, p ∉ D.points → p.val ∉ J.curve) ∧
      ((∀ p ∈ D.points, p.val ∈ J.curve → p ∈ R) ∨
       (∀ p ∈ D.points, p.val ∈ J.curve → p ∉ R))

end TopologyByExample.MetricZFC
