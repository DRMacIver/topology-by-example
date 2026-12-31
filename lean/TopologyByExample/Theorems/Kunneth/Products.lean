/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Generation
public import Mathlib.LinearAlgebra.Basis.Basic

/-!
# Spanning by products of basis elements

Use an index consisting of an ordered pair of degrees adding to
the desired degree and one basis index for each factor.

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

/-- Indexing set for a product basis in a fixed degree. -/
abbrev Index (ι : ℕ → Type v) (κ : ℕ → Type w) (n : ℕ) :=
  Σ d : {ij : ℕ × ℕ // ij.1 + ij.2 = n}, ι d.val.1 × κ d.val.2

variable {M N : Type*} [AddCommGroup M] [AddCommGroup N] [Module 𝕜 M] [Module 𝕜 N]

private theorem into_span {I : Type*} (b : Module.Basis I 𝕜 M) (f : M →ₗ[𝕜] N)
    (S : Submodule 𝕜 N) (h : ∀ i, f (b i) ∈ S) (x : M) : f x ∈ S := by
  have he : Submodule.span 𝕜 (range b) ≤ S.comap f :=
    Submodule.span_le.mpr (by rintro _ ⟨i, rfl⟩; exact h i)
  rw [b.span_eq] at he
  exact he (Submodule.mem_top (x := x))

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {ι : ℕ → Type v} {κ : ℕ → Type w}
  (b : ∀ i, Module.Basis (ι i) 𝕜 (SingularHomology 𝕜 X i))
  (c : ∀ j, Module.Basis (κ j) 𝕜 (SingularHomology 𝕜 Y j))

/-- Products of basis elements of the two factors. -/
def products (n : ℕ) : Index ι κ n → SingularHomology 𝕜 (X × Y) n
  | ⟨⟨(i, j), h⟩, s, t⟩ => h ▸ gradedCross X Y i j (b i s) (c j t)

theorem products_apply (i j : ℕ) (s : ι i) (t : κ j) :
    products b c (i + j) ⟨⟨(i, j), rfl⟩, s, t⟩ = gradedCross X Y i j (b i s) (c j t) := rfl

theorem products_span (n : ℕ) :
    ⊤ ≤ Submodule.span 𝕜 (range (products b c n)) := by
  have : ∀ i, Module.Projective 𝕜 (SingularHomology 𝕜 X i) :=
    fun i ↦ Module.Projective.of_basis (b i)
  have : ∀ j, Module.Projective 𝕜 (SingularHomology 𝕜 Y j) :=
    fun j ↦ Module.Projective.of_basis (c j)
  let S (k) := Submodule.span 𝕜 (range (products b c k))
  refine generated_by_cross X Y S ?_ n
  intro i j x y
  refine into_span (b i) ((gradedCross X Y i j).flip y) (S (i + j)) (fun s ↦ ?_) x
  refine into_span (c j) (gradedCross X Y i j (b i s)) (S (i + j)) (fun t ↦ ?_) y
  exact Submodule.subset_span ⟨⟨⟨(i, j), rfl⟩, s, t⟩, products_apply b c i j s t⟩

end TopologyByExample.Kunneth
