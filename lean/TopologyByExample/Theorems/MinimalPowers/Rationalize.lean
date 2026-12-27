/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.DivisibleHull
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Rational coordinates on an arbitrary abelian group

Localization at the positive integers has torsion kernel. Every vector has a nonzero
multiple in the image, even when the original group has torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

variable {A J : Type} [AddCommGroup A]

/-- The two denominator-clearing properties used below. -/
structure Rationalizes (ι : A →+ J →₀ ℚ) : Prop where
  /-- The kernel is torsion. -/
  torsion : ∀ a, ι a = 0 → ∃ n : ℕ, 0 < n ∧ n • a = 0
  /-- Every vector has a positive integral multiple in the image. -/
  multiple : ∀ v, ∃ a, ∃ n : ℕ, 0 < n ∧ ι a = n • v

open DivisibleHull

theorem rationalizes_hull (b : Module.Basis J ℚ (DivisibleHull A)) :
    Rationalizes (b.repr.toAddEquiv.toAddMonoidHom.comp (coeAddMonoidHom A)) := by
  constructor
  · intro a ha
    change b.repr (mk a 1) = 0 at ha
    rw [← b.repr.map_zero, ← mk_zero (1 : ℕ+)] at ha
    obtain ⟨n, hn⟩ := mk_eq_mk.mp (b.repr.injective ha)
    exact ⟨n.val, n.pos, by simpa using hn⟩
  intro v
  obtain ⟨w, rfl⟩ := b.repr.surjective v
  induction w using DivisibleHull.ind with
  | mk a m =>
    refine ⟨a, m.val, m.pos, ?_⟩
    change b.repr (mk a 1) = m.val • b.repr (mk a m)
    rw [← map_nsmul, nsmul_mk]
    exact congrArg b.repr (mk_eq_mk.mpr ⟨1, by simp⟩)

theorem exists_rationalization (A : Type) [AddCommGroup A] :
    ∃ (J : Type) (ι : A →+ J →₀ ℚ), Rationalizes ι :=
  ⟨_, _, rationalizes_hull (Module.Basis.ofVectorSpace ℚ (DivisibleHull A))⟩

end TopologyByExample.MinimalPowers
