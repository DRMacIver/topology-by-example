/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import Mathlib.Tactic.TypeStar

/-!
# A rooted marker with noncommuting symmetries

Take the singletons of a six-element set, the whole set, one distinguished
triple and the edges of a six-cycle alternating between the two triples.
Reverse inclusion gives an order on fourteen points. Its automorphisms
include two noncommuting transpositions of indices. A symmetry fixing an
edge fixes its endpoints separately, then all the way around the cycle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set FastCap

namespace Markers

/-- The distinguished triple is 012. The edges in order of their labels
are 04, 05, 13, 15, 23 and 24. -/
def cycle : Code :=
  ⟨[1, 3, 5, 9, 17, 33, 65, 129, 271, 563, 1219, 2129, 4229, 8233], by decide +kernel⟩

/-- The full set, labelled zero, is least in the reverse inclusion order. -/
local instance : OrderBot cycle.Space where
  bot := ⟨0, by decide⟩
  bot_le := by decide +kernel

local instance : Nontrivial cycle.Space :=
  ⟨⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩⟩

local instance : SemiregularSpace cycle.Space :=
  Code.checkSemiregular_eq_true_iff.mp (by decide +kernel)

private abbrev label (i : Fin 14) : cycle.Space := Code.equivFin.symm i

private def s (x : cycle.Space) : cycle.Space :=
  label (![0, 1, 4, 5, 2, 3, 7, 6, 9, 8, 10, 12, 11, 13] (Code.equivFin x))

private def t (x : cycle.Space) : cycle.Space :=
  label (![0, 1, 3, 2, 6, 7, 4, 5, 8, 10, 9, 11, 13, 12] (Code.equivFin x))

private def left : Equiv.Perm cycle.Space := ⟨s, s, by decide +kernel, by decide +kernel⟩

private def right : Equiv.Perm cycle.Space := ⟨t, t, by decide +kernel, by decide +kernel⟩

/-- Two adjacent transpositions of the three indices do not commute. -/
theorem not_abelian_cycle : ¬ AbelianHomeomorphismGroup cycle.Space := by
  intro h
  exact (by decide +kernel : left (right (label 2)) ≠ right (left (label 2)))
    (abelianHomeomorphismGroup_iff.mp h left right (by decide +kernel)
      (by decide +kernel) (label 2))

private theorem step {e : cycle.Space ≃ₜ cycle.Space} {x y : Fin 14}
    (hx : e (label x) = label x) (hy : e (label y) = label y) (z : Fin 14)
    (hc : ∀ a : cycle.Space, sizes a = sizes (label z) →
      (a = label x ↔ label z = label x) → (a ≤ label y ↔ label z ≤ label y) →
      (label y ≤ a ↔ label y ≤ label z) → a = label z) :
    e (label z) = label z := by
  have h := preservesOrder_toEquiv e
  refine hc _ (sizes_apply h (label z)) ?_ ?_ ?_
  · rw [← hx, e.injective.eq_iff, hx]
  · rw [← hy, show e (label z) ≤ e (label y) ↔ _ from h (label z) (label y), hy]
  · rw [← hy, show e (label y) ≤ e (label z) ↔ _ from h (label y) (label z), hy]

/-- Fixing an edge fixes its endpoints and determines the whole cycle. -/
theorem not_stabilizers_cycle : ¬ Stabilizers cycle.Space := by
  intro h
  obtain ⟨e, he, hn⟩ := h (label 2)
  have h8 := step he he 8 (by decide +kernel)
  have h3 := step he h8 3 (by decide +kernel)
  have h13 := step h8 h3 13 (by decide +kernel)
  have h5 := step h3 h13 5 (by decide +kernel)
  have h9 := step h13 h5 9 (by decide +kernel)
  have h4 := step h5 h9 4 (by decide +kernel)
  have h11 := step h9 h4 11 (by decide +kernel)
  have h6 := step h4 h11 6 (by decide +kernel)
  have h10 := step h11 h6 10 (by decide +kernel)
  have h7 := step h6 h10 7 (by decide +kernel)
  have h12 := step h10 h7 12 (by decide +kernel)
  have h0 := step he he 0 (by decide +kernel)
  have h1 := step he he 1 (by decide +kernel)
  apply hn
  refine Homeomorph.ext fun x ↦ ?_
  obtain ⟨i, rfl⟩ := (Code.equivFin (c := cycle)).symm.surjective x
  change Fin 14 at i
  fin_cases i
  exacts [h0, h1, he, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13]

/-- Add noncommuting symmetries while preserving the stabilizer and
homeomorphism fixed point signs of a connected supported model. -/
theorem cycle_product {r : Slices.Row 32} {b : Bool} (hr : Supported r b)
    (hn : r 8 = false) (he : r 11 = false) (hc : r 13 = true) :
    Realises (decoratedRow r false false (r 10) (r 20)) false b := by
  have hg : ¬ RigidSpace cycle.Space := by
    intro h
    apply not_abelian_cycle
    constructor
    intro u v
    rw [h.out u, h.out v]
  simpa only [Bool.and_false, Bool.or_false] using
    hr.prod hn he hc (criterion (c := cycle) (by decide +kernel))
      (iff_of_false hg Bool.false_ne_true) (iff_of_false not_abelian_cycle Bool.false_ne_true)
      (iff_of_false not_stabilizers_cycle Bool.false_ne_true)

end Markers

end TopologyByExample.FinitePoset.Extended
