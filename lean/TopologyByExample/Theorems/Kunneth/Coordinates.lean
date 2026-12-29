/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Products
public import TopologyByExample.Theorems.Kunneth.Detection
import Mathlib.Algebra.Algebra.Bilinear

/-!
# Coordinates of cross products

On projected tensor chains take a product of two coordinate forms,
each supported in one degree. The resulting form on product homology
picks out the corresponding pair of basis elements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

universe v w

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 Y n)]
  {ι : ℕ → Type v} {κ : ℕ → Type w}
  (b : ∀ i, Module.Basis (ι i) 𝕜 (SingularHomology 𝕜 X i))
  (c : ∀ j, Module.Basis (κ j) 𝕜 (SingularHomology 𝕜 Y j))

/-- A coordinate form extended to all chains via the projection to homology. -/
def coord (i : ℕ) (s : ι i) : V (SX X) →ₗ[𝕜] 𝕜 :=
  ((b i).coord s).comp (((splitting X).p i).comp (proj X i))

theorem coord_same (i : ℕ) (s u : ι i) [Decidable (u = s)] :
    coord b i s (totalRepresentative X i (b i u)).val = if u = s then 1 else 0 := by
  change (b i).coord s ((splitting X).p i
    (proj X i (incl X i ((splitting X).i i (b i u))))) = _
  rw [proj_incl, Split.pi, Module.Basis.coord_apply, Module.Basis.repr_self_apply]

theorem coord_other {i k : ℕ} (s : ι i) (u : ι k) (h : i ≠ k) :
    coord b i s (totalRepresentative X k (b k u)).val = 0 := by
  change (b i).coord s ((splitting X).p i
    (proj X i (incl X k ((splitting X).i k (b k u))))) = _
  rw [proj_ne _ h, map_zero, map_zero]

/-- A product of coordinate forms acting on the homology of the product. -/
def measure (n i j : ℕ) (s : ι i) (t : κ j) :
    SingularHomology 𝕜 (X × Y) n →ₗ[𝕜] 𝕜 :=
  let F := ((LinearMap.mul 𝕜 𝕜).comp (coord b i s)).compl₂ (coord c j t)
  (lift F).comp ((Cycles _).subtype.comp (extract X Y n))

theorem measure_product (n i j : ℕ) (s : ι i) (t : κ j) (k l : ℕ) (h : k + l = n)
    (a : ι k) (d : κ l) :
    measure b c n i j s t (products b c n ⟨⟨(k, l), h⟩, a, d⟩) =
      coord b i s (totalRepresentative X k (b k a)).val *
      coord c j t (totalRepresentative Y l (c l d)).val := by
  subst n
  rw [products_apply]
  let F := ((LinearMap.mul 𝕜 𝕜).comp (coord b i s)).compl₂ (coord c j t)
  change lift F (extract X Y (k + l) _).val = _
  rw [extract_cross]
  exact lift_tens F _ _

/-- The coordinate form indexed by an entry of the proposed product basis. -/
def productCoord (n : ℕ) (z : Index ι κ n) :
    SingularHomology 𝕜 (X × Y) n →ₗ[𝕜] 𝕜 :=
  measure b c n _ _ z.2.1 z.2.2

theorem productCoord_self (n : ℕ) (z : Index ι κ n) :
    productCoord b c n z (products b c n z) = 1 := by
  classical
  rcases z with ⟨⟨⟨i, j⟩, h⟩, s, t⟩
  rw [productCoord, measure_product, coord_same, coord_same]
  simp

theorem productCoord_other (n : ℕ) :
    Pairwise fun i j ↦ productCoord b c n i (products b c n j) = 0 := by
  classical
  rintro ⟨⟨⟨i, j⟩, h⟩, s, t⟩ ⟨⟨⟨k, l⟩, h'⟩, a, d⟩ hne
  rw [productCoord, measure_product]
  by_cases hik : i = k
  · subst k
    by_cases hjl : j = l
    · subst l
      rw [coord_same, coord_same]
      by_cases ha : a = s
      · subst a
        have hd : d ≠ t := by rintro rfl; exact hne rfl
        simp [hd]
      simp [ha]
    rw [coord_other _ _ _ hjl, mul_zero]
  rw [coord_other _ _ _ hik, zero_mul]

end TopologyByExample.Kunneth
