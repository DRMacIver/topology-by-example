/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart11
import Mathlib.LinearAlgebra.Isomorphisms

/-!
# Cyclic integral homology from a single free cell

When all paired coefficients at a level are units, evaluation on the
cochain of a unique unmatched cell identifies homology with the integers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR

private def quotientEquiv {R M : Type} [CommRing R] [AddCommGroup M] [Module R M]
    (p : Submodule R M) (f : M →ₗ[R] R)
    (he : p = LinearMap.ker f) (hs : Function.Surjective f) :
    (M ⧸ p) ≃ₗ[R] R :=
  (Submodule.quotEquivOfEq _ _ he).trans (f.quotKerEquivOfSurjective hs)

/-- If all pairs in degree m+1 have unit coefficient and there is exactly one free
cell in that degree, its dual cochain identifies integral homology with the integers. -/
def homologyEquivInt {c : Code} {C : Cert} {T m : ℕ} (h : C.Sound c T) {a : Cell}
    (ha : Block.free (m + 2) a ∈ C.blocks)
    (hu : ∀ b, Block.free (m + 2) b ∈ C.blocks → b = a)
    (hp : ∀ v b d, Block.pair (m + 2) v b d ∈ C.blocks → IsUnit v) :
    SingularHomology ℤ c.Space (m + 1) ≃ₗ[ℤ] ℤ := by
  let S := (orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m
  let f : LinearMap.ker S.g.hom →ₗ[ℤ] ℤ :=
    (cochain ℤ a.φ (m + 2)).comp (LinearMap.ker S.g.hom).subtype
  obtain ⟨hz, hφ, h₁⟩ := Block.sound_free (h.blocks _ ha)
  have he : LinearMap.range S.moduleCatToCycles = LinearMap.ker f := by
    ext w
    constructor
    · rintro ⟨b, rfl⟩
      change cochain ℤ a.φ (m + 2) (S.moduleCatToCycles b).val = 0
      exact (congrArg (cochain ℤ a.φ (m + 2)) (toCycles_val m b)).trans
        (cochain_boundary_zero hφ b)
    · intro hw
      have hw' : boundary ℤ c.Space (m + 1) w.val = 0 := by
        rw [← sc'_g_hom]
        exact w.property
      obtain ⟨b, hb⟩ := mem_range_succ h w.val hw' (fun d hd ↦ hu d hd ▸
        (show cochain ℤ a.φ (m + 2) w.val = 0 from hw)) hp
      exact ⟨b, Subtype.ext ((toCycles_val m b).trans hb)⟩
  have hs : Function.Surjective f := by
    let w : LinearMap.ker S.g.hom :=
      ⟨cycle ℤ (m + 2) a.z, mem_ker_sc' (not_exact_of_free (R := ℤ) h ha).1⟩
    have hw : f w = 1 := cochain_cycle_eq_one (validSum_of_chainSound hz) h₁
    intro n
    exact ⟨n • w, by rw [map_smul, hw, smul_eq_mul, mul_one]⟩
  let e : S.moduleCatLeftHomologyData.H ≃ₗ[ℤ] ℤ :=
    quotientEquiv _ f he hs
  exact (homologyEquiv m).trans e

end TopologyByExample.FinitePoset.HomologyCert
