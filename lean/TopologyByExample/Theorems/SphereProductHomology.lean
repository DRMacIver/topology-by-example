/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin033
public import TopologyByExample.Theorems.SparseTwin030
import all TopologyByExample.Theorems.SparseTwin030

/-!
# Homology of products with spheres

The splitting for a sphere factor adds a shifted copy of the homology of the other
factor. In particular finite generation of total homology passes to these products.
The Euler characteristic calculation needs only finiteness over the rationals
and applies even to a noncompact factor with infinitely generated integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SphereProductHomology

open CWComplexes

variable {B M : Type} [TopologicalSpace B] [TopologicalSpace M] {k : ℕ}

private theorem extra_finite {R : Type} [CommRing R]
    (h : ∀ n, Module.Finite R (SingularHomology R B n)) :
    ∀ k n : ℕ, Module.Finite R (SphereProd.Extra R B k n)
  | 0, n => h n
  | k + 1, 0 => by
    have : Subsingleton (SphereProd.Extra R B (k + 1) 0) := inferInstanceAs (Subsingleton PUnit.{1})
    exact module_finite_of_subsingleton
  | k + 1, n + 1 => extra_finite h k n

/-- A sphere factor preserves finite generation in each degree over any commutative ring. -/
theorem sphere_finite {R : Type} [CommRing R] [PathConnectedSpace B]
    (h : ∀ n, Module.Finite R (SingularHomology R B n)) (k n : ℕ) :
    Module.Finite R (SingularHomology R (EuclSphere k × B) n) := by
  obtain ⟨f, _⟩ := SphereProd.splitting R B k n
  have := h n
  have := extra_finite h k n
  exact module_finite_prod_surjective f.toLinearMap f.surjective

private theorem extra_bounded {R : Type} [CommRing R] {N : ℕ}
    (h : ∀ n, N ≤ n → Subsingleton (SingularHomology R B n)) :
    ∀ k n : ℕ, N + k ≤ n → Subsingleton (SphereProd.Extra R B k n)
  | 0, n, hn => h n hn
  | _ + 1, 0, _ => inferInstanceAs (Subsingleton PUnit.{1})
  | k + 1, n + 1, hn => extra_bounded h k n (Nat.le_of_succ_le_succ hn)

/-- A sphere factor shifts the degree bound on homology by at most its dimension. -/
theorem sphere_bounded {R : Type} [CommRing R] [PathConnectedSpace B] {N : ℕ}
    (h : ∀ n, N ≤ n → Subsingleton (SingularHomology R B n)) (k n : ℕ) (hn : N + k ≤ n) :
    Subsingleton (SingularHomology R (EuclSphere k × B) n) := by
  obtain ⟨f, _⟩ := SphereProd.splitting R B k n
  have := h n (by omega)
  have := extra_bounded h k n hn
  exact f.symm.toEquiv.subsingleton

/-- A product with a sphere preserves finite generation of total homology. -/
theorem fg [PathConnectedSpace B] [h : FinitelyGeneratedHomologySpace B]
    (e : M ≃ₜ EuclSphere k) : FinitelyGeneratedHomologySpace (B × M) := by
  apply (Homeomorph.finitelyGeneratedHomologySpace_iff
    ((Homeomorph.prodComm B M).trans (e.prodCongr (Homeomorph.refl B)))).mpr
  obtain ⟨N, hN⟩ := h.bounded
  exact ⟨⟨N + k, sphere_bounded hN k⟩, sphere_finite h.fg k⟩

/-- Multiplication by the Euler characteristic of a sphere needs no compactness of `B`. -/
theorem hasEuler {z : ℤ} (h : HasEuler B z) (e : M ≃ₜ EuclSphere k) :
    HasEuler (B × M) ((1 + (-1) ^ k) * z) := by
  obtain ⟨a, ha, hp⟩ := EulerProduct.sphere h k
  rw [(euler_sphere k).unique ha]
  exact HasEulerOver.of_homeomorph
    ((Homeomorph.prodComm B M).trans (e.prodCongr (Homeomorph.refl B))) hp

/-- Multiplying a rationally acyclic space by an odd sphere gives Euler characteristic zero. -/
theorem euler [RationallyAcyclicSpace B] (e : M ≃ₜ EuclSphere k) (hk : Odd k) :
    EulerCharacteristicZeroSpace (B × M) := by
  apply (hasEuler (B := B) HasEulerOver.of_acyclic e).zero_iff.mpr
  rw [hk.neg_one_pow, add_neg_cancel, zero_mul]

end TopologyByExample.SphereProductHomology
