/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.CStarAlgebra.GelfandDuality
public import Mathlib.Topology.Algebra.PontryaginDual

/-!
# Detecting one group element via a commutative C⋆-algebra

A unitary representation of an abelian group need only be strongly continuous. To get a
continuous character by Gelfand duality we use a multiplier `T` whose translates vary in
operator norm. In the application `T` is an average over a compact neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped IsMulCommutative

variable {G D : Type*} [CommGroup G] [TopologicalSpace G] [CStarAlgebra D]

private theorem character_of_multiplier [IsMulCommutative D]
    (π : G →* D) (hπ : ∀ x, star (π x) = π x⁻¹)
    (T : D) (hc : Continuous fun x => π x * T)
    (g : G) (hg : π g * T ≠ T) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  let F := gelfandStarTransform D
  have hn : ∃ z, F (π g * T) z ≠ F T z := by
    by_contra! h
    exact hg (F.injective (ContinuousMap.ext h))
  obtain ⟨z, hz⟩ := hn
  rw [map_mul, ContinuousMap.mul_apply] at hz
  have ht : F T z ≠ 0 := fun h => hz (by rw [h, mul_zero])
  have hu (x : G) : ‖F (π x) z‖ = 1 := by
    have h : star (F (π x) z) * F (π x) z = 1 := by
      change (star (F (π x)) * F (π x)) z = 1
      rw [← map_star, ← map_mul, hπ, ← map_mul, inv_mul_cancel, map_one, map_one]
      rfl
    have h' := congrArg norm h
    rw [norm_mul, norm_star, norm_one] at h'
    nlinarith [norm_nonneg (F (π x) z)]
  have hcont : Continuous fun x => F (π x) z := by
    have he : (fun x => F (π x) z) = fun x => F (π x * T) z / F T z := by
      ext x : 1
      rw [map_mul, ContinuousMap.mul_apply, mul_div_cancel_right₀ _ ht]
    rw [he]
    have hF : Continuous F := (gelfandTransform_isometry D).continuous
    exact ((hF.comp hc).eval continuous_const).div_const _
  let χ : ContinuousMonoidHom G Circle :=
    { toFun := fun x => ⟨F (π x) z, by
          change F (π x) z ∈ Metric.sphere (0 : ℂ) 1
          simpa [Metric.mem_sphere] using hu x⟩
      map_one' := Circle.ext (by change F (π 1) z = _; rw [map_one, map_one]; rfl)
      map_mul' := fun x y => Circle.ext (by
        change F (π (x * y)) z = _
        rw [map_mul, map_mul]
        rfl)
      continuous_toFun := continuous_induced_rng.mpr hcont }
  refine ⟨χ, fun he => hz ?_⟩
  have he' : F (π g) z = 1 := congrArg (fun t : Circle => (t : ℂ)) he
  rw [he', one_mul]

/-- A norm-continuous orbit in the double commutant of a unitary representation detects
a continuous circle-valued character. -/
theorem character_of_commutant (π : G →* D) (hπ : ∀ x, star (π x) = π x⁻¹)
    (T : D) (hT : ∀ u, (∀ x, π x * u = u * π x) → u * T = T * u)
    (hc : Continuous fun x => π x * T) (g : G) (hg : π g * T ≠ T) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  let C := StarSubalgebra.centralizer ℂ (range π)
  let B := StarSubalgebra.centralizer ℂ (C : Set D)
  have hC (x : G) : π x ∈ C := by
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    rintro _ ⟨y, rfl⟩
    rw [hπ]
    exact ⟨(Commute.all y x).map π, (Commute.all y⁻¹ x).map π⟩
  have hfirst (u : D) (hu : u ∈ C) (x : G) : π x * u = u * π x :=
    ((StarSubalgebra.mem_centralizer_iff ℂ).mp hu _ ⟨x, rfl⟩).1
  have hB (x : G) : π x ∈ B := by
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    exact fun u hu => ⟨(hfirst u hu x).symm, (hfirst _ (C.star_mem' hu) x).symm⟩
  have hs : B ≤ C := by
    intro x hx
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    rintro _ ⟨y, rfl⟩
    exact (StarSubalgebra.mem_centralizer_iff ℂ).mp hx _ (hC y)
  have : IsClosed (B : Set D) := isClosed_centralizer _
  have : IsMulCommutative B := ⟨⟨fun x y => Subtype.ext
    (((StarSubalgebra.mem_centralizer_iff ℂ).mp y.property x.val (hs x.property)).1)⟩⟩
  have hmem : T ∈ B := by
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    exact fun u hu => ⟨hT u (hfirst u hu), hT _ (hfirst _ (C.star_mem' hu))⟩
  exact character_of_multiplier (π.codRestrict B hB) (fun x => Subtype.ext (hπ x))
    ⟨T, hmem⟩ (continuous_induced_rng.mpr hc) g (fun h => hg (congrArg Subtype.val h))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
