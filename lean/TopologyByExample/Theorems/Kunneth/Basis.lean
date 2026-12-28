/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Coordinates
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-!
# The Künneth basis for free singular homology

The projected coordinates distinguish the products. Combined with
generation by cross products, this gives a basis in every degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

universe v w

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {ι : ℕ → Type v} {κ : ℕ → Type w}
  (b : ∀ i, Module.Basis (ι i) 𝕜 (SingularHomology 𝕜 X i))
  (c : ∀ j, Module.Basis (κ j) 𝕜 (SingularHomology 𝕜 Y j))

theorem products_independent (n : ℕ) :
    LinearIndependent 𝕜 (products b c n) := by
  have : ∀ i, Module.Projective 𝕜 (SingularHomology 𝕜 X i) :=
    fun i ↦ Module.Projective.of_basis (b i)
  have : ∀ j, Module.Projective 𝕜 (SingularHomology 𝕜 Y j) :=
    fun j ↦ Module.Projective.of_basis (c j)
  exact LinearIndependent.of_pairwise_dual_eq_zero_one (products b c n) (productCoord b c n)
    (productCoord_other b c n) (productCoord_self b c n)

/-- The Künneth basis of the product over a commutative ring when both
factors have free homology. -/
def productBasis (n : ℕ) :
    Module.Basis (Index ι κ n) 𝕜 (SingularHomology 𝕜 (X × Y) n) :=
  Module.Basis.mk (products_independent b c n) (products_span b c n)

theorem productBasis_apply (i j : ℕ) (s : ι i) (t : κ j) :
    productBasis b c (i + j) ⟨⟨(i, j), rfl⟩, s, t⟩ = gradedCross X Y i j (b i s) (c j t) :=
  (Module.Basis.mk_apply _ _ _).trans (products_apply b c i j s t)

end TopologyByExample.Kunneth
