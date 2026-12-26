/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHom
public import TopologyByExample.Theorems.HomeomorphicOver

/-!
# Integral and arbitrary-coefficient homology of the blow-up

The blow-down induces a surjection in every positive degree and an
isomorphism in every odd degree and every degree above the exceptional
divisor. This completes the splitting into the original homology and
the positive homology of the divisor, including the two top degrees
over an arbitrary commutative ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.BlowUp

variable {M : Type} [TopologicalSpace M] [CompactSpace M] [T2Space M] {m : ℕ}
  (b : Ball M (m + 1)) (R : Type) [CommRing R]

/-- The blow-down is a homeomorphism off the centre. -/
theorem down_over : HomeomorphicOver (down b) ({centre b}ᶜ : Set M) :=
  exists_outsideHomeo b

omit [CompactSpace M] in
private theorem outside_surjective (j : ℕ) (hj : j ≠ 2 * m + 1) :
    Surjective (singularHomologyMap R (mvInclUToX ({centre b}ᶜ : Set M)) (j + 1)) := by
  have := inside_vanish b R (j + 1) (by omega)
  intro z
  apply (mayerVietorisBoundary_eq_zero_iff R b.isOpen_image (isOpen_centre b)
    (cover_original b) j z).mp
  apply in_injective b R j hj
  rw [map_zero]
  exact (mayerVietoris_exact_left R b.isOpen_image (isOpen_centre b)
    (cover_original b) j _).mpr ⟨z, rfl⟩

/-- The blow-down carries every original positive-degree homology class. -/
theorem down_homology_surjective (j : ℕ) (hj : 1 ≤ j) :
    Surjective (singularHomologyMap R (down b) j) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hj
  by_cases h : i = 2 * m + 1
  · have := inside_vanish b R (i + 1) (by omega)
    have := lines_vanish b R i (by omega) (Or.inr (by omega))
    exact (down_over b).surjective R (isOpen_centre b) b.isOpen_image
      ((union_comm _ _).trans (cover_original b)) i (surjective_to_subsingleton _)
      (injective_of_subsingleton _)
  let V := ({centre b}ᶜ : Set M)
  let g := HomeomorphicOver.restrict (down b) V
  have eq : (mvInclUToX V).comp g = (down b).comp (mvInclUToX (down b ⁻¹' V)) := rfl
  have hg : Surjective (singularHomologyMap R ((mvInclUToX V).comp g) (i + 1)) := by
    rw [singularHomologyMap_comp]
    exact (outside_surjective b R i h).comp ((down_over b).homology R _).surjective
  rw [eq, singularHomologyMap_comp] at hg
  exact Surjective.of_comp hg

/-- In every positive degree with zero exceptional homology the blow-down
map is an isomorphism. -/
theorem down_homology_bijective (j : ℕ) (hj : 1 ≤ j) (he : Odd j ∨ 2 * m < j) :
    Bijective (singularHomologyMap R (down b) j) := by
  refine ⟨?_, down_homology_surjective b R j hj⟩
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hj
  have := lines_vanish b R (i + 1) hj he
  exact (down_over b).injective R (isOpen_centre b) b.isOpen_image
    ((union_comm _ _).trans (cover_original b)) i (injective_of_subsingleton _)

/-- The full positive-degree splitting of the homology of a blow-up. -/
theorem positive_homology (j : ℕ) (hj : 1 ≤ j) :
    Nonempty ((SingularHomology R (CP m) j × SingularHomology R M j) ≃ₗ[R]
      SingularHomology R (Space b) j) := by
  by_cases h : 2 * m < j
  · have := (homology_projective R m).1 j hj (Or.inr h)
    let : Unique (SingularHomology R (CP m) j) := ⟨⟨0⟩, fun _ ↦ Subsingleton.elim _ _⟩
    exact ⟨LinearEquiv.uniqueProd.trans
      (LinearEquiv.ofBijective (singularHomologyMap R (down b) j).hom
        (down_homology_bijective b R j hj (Or.inr h))).symm⟩
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hj
  exact homology_sum b R i (by omega) (by omega)

end TopologyByExample.BlowUp
