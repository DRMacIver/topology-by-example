/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Strong 2-homogeneity of rational Erdős space

A rank-one perturbation of the identity takes one vector to another when
they share a nonzero coordinate. Composition and translation then give
transitivity on ordered pairs of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.ErdosSpace

private def update (i : ℕ) (x y z : ErdosSpace) : ErdosSpace :=
  ⟨inclusion z + (inclusion z i / inclusion x i) • (inclusion y - inclusion x), fun j ↦ by
    refine ⟨coordinate z j + coordinate z i / coordinate x i *
      (coordinate y j - coordinate x j), ?_⟩
    push_cast
    simp only [coordinate_cast]
    rfl⟩

private theorem continuous_update (i : ℕ) (x y : ErdosSpace) :
    Continuous (update i x y) := by
  apply isometry_inclusion.isEmbedding.isInducing.continuous_iff.mpr
  exact isometry_inclusion.continuous.add
    (((continuous_coordinate i).div_const (inclusion x i)).smul
      (continuous_const (y := inclusion y - inclusion x)))

private theorem update_inverse (i : ℕ) (x y : ErdosSpace)
    (hx : inclusion x i ≠ 0) (hy : inclusion y i ≠ 0) :
    Function.LeftInverse (update i y x) (update i x y) := by
  intro z
  have h : inclusion (update i x y z) i / inclusion y i = inclusion z i / inclusion x i := by
    change (inclusion z i + inclusion z i / inclusion x i * (inclusion y i - inclusion x i)) /
      inclusion y i = inclusion z i / inclusion x i
    field_simp
    ring
  apply isometry_inclusion.injective
  change inclusion z + (inclusion z i / inclusion x i) • (inclusion y - inclusion x) +
    (inclusion (update i x y z) i / inclusion y i) • (inclusion x - inclusion y) = inclusion z
  rw [h, add_assoc, ← smul_add, sub_add_sub_cancel, sub_self, smul_zero, add_zero]

private theorem move_of_coordinate (i : ℕ) (x y : ErdosSpace)
    (hx : inclusion x i ≠ 0) (hy : inclusion y i ≠ 0) :
    ∃ e : ErdosSpace ≃ₜ ErdosSpace, e 0 = 0 ∧ e x = y := by
  let e : ErdosSpace ≃ₜ ErdosSpace :=
    { toFun := update i x y
      invFun := update i y x
      left_inv := update_inverse i x y hx hy
      right_inv := update_inverse i y x hy hx
      continuous_toFun := continuous_update i x y
      continuous_invFun := continuous_update i y x }
  refine ⟨e, isometry_inclusion.injective ?_, isometry_inclusion.injective ?_⟩
  · change inclusion 0 + (inclusion 0 i / inclusion x i) • (inclusion y - inclusion x) =
      inclusion 0
    simp
  · change inclusion x + (inclusion x i / inclusion x i) • (inclusion y - inclusion x) =
      inclusion y
    rw [div_self hx, one_smul, add_comm, sub_add_cancel]

private theorem exists_coordinate {x : ErdosSpace} (hx : x ≠ 0) :
    ∃ i, inclusion x i ≠ 0 := by
  by_contra! h
  exact hx (isometry_inclusion.injective (lp.ext (funext h)))

private theorem move_nonzero (x y : ErdosSpace) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ e : ErdosSpace ≃ₜ ErdosSpace, e 0 = 0 ∧ e x = y := by
  obtain ⟨i, hi⟩ := exists_coordinate hx
  obtain ⟨j, hj⟩ := exists_coordinate hy
  by_cases h : inclusion y i = 0
  · by_cases k : inclusion x j = 0
    · have hi' : inclusion (x + y) i ≠ 0 := by simpa [h] using hi
      have hj' : inclusion (x + y) j ≠ 0 := by simpa [k] using hj
      obtain ⟨f, hf, hf'⟩ := move_of_coordinate i x (x + y) hi hi'
      obtain ⟨g, hg, hg'⟩ := move_of_coordinate j (x + y) y hj' hj
      exact ⟨f.trans g, by simp [hf, hg], by simp [hf', hg']⟩
    · exact move_of_coordinate j x y k hj
  · exact move_of_coordinate i x y hi h

/-- Rational Erdős space is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace ErdosSpace := by
  constructor
  intro a b c d hab hcd
  obtain ⟨e, h0, he⟩ := move_nonzero (b - a) (d - c) (sub_ne_zero.mpr hab.symm)
    (sub_ne_zero.mpr hcd.symm)
  refine ⟨((Homeomorph.addRight (-a)).trans e).trans (Homeomorph.addRight c), ?_, ?_⟩
  · simp [h0]
  · simp [← sub_eq_add_neg, he]

end TopologyByExample.ErdosSpace
