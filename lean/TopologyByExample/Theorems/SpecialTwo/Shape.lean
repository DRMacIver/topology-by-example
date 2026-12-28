/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Analysis.Complex.Basic

/-!
# Three elementary actions of the special unitary group of degree two

The index records the multiplicity of the defining representation on
third homology. We admit direct sums, arbitrary changes of basis, and
the addition of a single fixed direction to the adjoint representation.
No inner products on the representation spaces are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix

namespace TopologyByExample.SpecialTwo

/-- The compact special unitary group of degree two. -/
abbrev SU := specialUnitaryGroup (Fin 2) ℂ

/-- The defining complex vector space. -/
abbrev Col := Fin 2 → ℂ

/-- The space carrying conjugation. -/
abbrev Mat₂ := Matrix (Fin 2) (Fin 2) ℂ

/-- A decomposition into trivial, defining and adjoint summands, with
one unit of multiplicity per defining copy and four per adjoint copy. -/
inductive Shape : {V : Type} → [AddCommGroup V] → [Module ℂ V] →
    (SU → V → V) → ℕ → Prop where
  | trivial {V : Type} [AddCommGroup V] [Module ℂ V] {F : SU → V → V}
      (h : ∀ g v, F g v = v) : Shape F 0
  | vector {V : Type} [AddCommGroup V] [Module ℂ V] {F : SU → V → V}
      (e : Col ≃ₗ[ℂ] V)
      (h : ∀ g w, F g (e w) = e (g.val *ᵥ w)) : Shape F 1
  | matrix {V : Type} [AddCommGroup V] [Module ℂ V] {F : SU → V → V}
      (e : Mat₂ ≃ₗ[ℂ] (V × ℂ))
      (h : ∀ g X, e (g.val * X * g.valᴴ) = (F g (e X).1, (e X).2)) : Shape F 4
  | sum {V W Z : Type} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
      [AddCommGroup Z] [Module ℂ Z] {F : SU → V → V} {f : SU → W → W} {k : SU → Z → Z}
      {m n : ℕ} (e : (W × Z) ≃ₗ[ℂ] V)
      (h : ∀ g x y, F g (e (x, y)) = e (f g x, k g y))
      (l : Shape f m) (r : Shape k n) : Shape F (m + n)

end TopologyByExample.SpecialTwo
