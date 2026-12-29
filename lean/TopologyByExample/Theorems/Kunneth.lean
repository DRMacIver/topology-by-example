/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Basis
public import TopologyByExample.Theorems.Kunneth.Naturality
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Integral cross products and the Künneth theorem

The integral cross product is natural in both factors. For spaces
with free integral homology it gives a basis in each degree of the
product, indexed by pairs of basis elements of complementary degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.CWComplexes.Hopf

namespace TopologyByExample.Kunneth

universe u v w

/-- The integral instance of the graded chain constructions. -/
abbrev integral : ChainCoefficients := ⟨ℤ, inferInstance⟩

attribute [local instance] integral

/-- Integral cross product of singular homology classes. -/
def cross (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (i j : ℕ) :
    SingularHomology ℤ X i →ₗ[ℤ] SingularHomology ℤ Y j →ₗ[ℤ]
      SingularHomology ℤ (X × Y) (i + j) where
  toFun := gradedCross X Y i j
  map_add' := map_add (gradedCross X Y i j)
  map_smul' a x := by
    have h := map_zsmul (gradedCross X Y i j) a x
    rw [← Int.cast_smul_eq_zsmul ℤ, Int.cast_id] at h
    exact h

variable {X Y X' Y' : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace X'] [TopologicalSpace Y']

/-- Taking products of maps commutes with the integral cross product. -/
theorem cross_natural (f : C(X, X')) (g : C(Y, Y')) (i j : ℕ)
    (x : SingularHomology ℤ X i) (y : SingularHomology ℤ Y j) :
    singularHomologyMap ℤ (f.prodMap g) (i + j) (cross X Y i j x y) =
      cross X' Y' i j (singularHomologyMap ℤ f i x) (singularHomologyMap ℤ g j y) :=
  gradedCross_natural f g i j x y

variable {ι : ℕ → Type v} {κ : ℕ → Type w}
  (b : ∀ i, Module.Basis (ι i) ℤ (SingularHomology ℤ X i))
  (c : ∀ j, Module.Basis (κ j) ℤ (SingularHomology ℤ Y j))

/-- The integral Künneth basis when both factors have free homology. -/
def basis (n : ℕ) : Module.Basis (Index ι κ n) ℤ (SingularHomology ℤ (X × Y) n) :=
  productBasis b c n

/-- The basis element indexed by two basis vectors is their cross product. -/
theorem basis_apply (i j : ℕ) (s : ι i) (t : κ j) :
    basis b c (i + j) ⟨⟨(i, j), rfl⟩, s, t⟩ = cross X Y i j (b i s) (c j t) :=
  productBasis_apply b c i j s t

assert_standard_axioms cross_natural
assert_standard_axioms basis_apply

end TopologyByExample.Kunneth
