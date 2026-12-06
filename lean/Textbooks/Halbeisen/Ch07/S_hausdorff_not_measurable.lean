/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_hausdorff_images
import Halbeisen.Ch07.S_hausdorff_fixed_countable

/-!
# Halbeisen 7.S.hausdorff_not_measurable: the cones over the Hausdorff parts are not measurable

This item states that the cones `Ā`, `B̄`, `C̄` over the three parts `A`, `B`, `C` of the sphere minus its
fixed points cannot be Lebesgue measurable. The parts are the glossary's `hausdorffA`, `hausdorffB` and
`hausdorffC`, formed from a labelling `L` of the Cayley graph of `H` and a set `M` of representatives of
the non-fixed orbits; the cones are the glossary's `coneBar`, the unions of the radial segments from the
origin to the points of a set (the book's "line joining the origin with `x`" read as that segment, as the
glossary records). The claim is a single conjunction of three non-measurability statements, as in the book's sentence.

The claim uses only the four rules of the labelling (the glossary's `HausdorffLabelling`), through the
relations `B = ψ[A]`, `C = ψ⁻¹[A]` and `B ⊔ C = φ[A]` that those rules give. It does not use the
lightface convention of the book's figure, so the statement holds for every labelling obeying the four
rules, which is more general than the book's labelling (flagged as a convention; see `ch07.dropped.json`).

The proof follows the book's comparison of measures. Rotations carry each cone onto another, so the three
cones are all measurable or all non-measurable, and when they are measurable they have one common measure
`m`. The cones over `B` and `C` are almost disjoint, and together they form the cone over `φ[A]`, which
also has measure `m`; so `m = 2m`, hence `m = 0`. The cones over the three parts together with the cones
over the countable fixed set cover the unit ball, which has positive measure, a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set MeasureTheory Metric

/-- The rotation `g` as a linear map of `ℝ³`, acting on coordinates by the matrix of `g`. new (a helper
exposing the rotation as a linear map, so that Mathlib's measure-transformation lemmas apply). -/
private def notMeasRotLin (g : SO3) : R3 →ₗ[ℝ] R3 :=
  (WithLp.linearEquiv 2 ℝ (Fin 3 → ℝ)).symm.toLinearMap ∘ₗ
    Matrix.mulVecLin (g : Matrix (Fin 3) (Fin 3) ℝ) ∘ₗ (WithLp.linearEquiv 2 ℝ (Fin 3 → ℝ)).toLinearMap

private lemma notMeasRotLin_apply (g : SO3) (x : R3) : notMeasRotLin g x = rotate g x := rfl

private lemma rotate_eq_notMeasRotLin (g : SO3) : rotate g = ⇑(notMeasRotLin g) :=
  funext fun x => (notMeasRotLin_apply g x).symm

/-- A rotation has determinant one as a linear map. -/
private lemma notMeasRotLin_det (g : SO3) : LinearMap.det (notMeasRotLin g) = 1 := by
  have hdet : Matrix.det (g : Matrix (Fin 3) (Fin 3) ℝ) = 1 :=
    (Matrix.mem_specialOrthogonalGroup_iff.mp g.2).2
  have h := LinearMap.det_conj (Matrix.mulVecLin (g : Matrix (Fin 3) (Fin 3) ℝ))
    (WithLp.linearEquiv 2 ℝ (Fin 3 → ℝ)).symm
  rw [Matrix.det_mulVecLin, hdet] at h
  exact h

/-- Rotations preserve Lebesgue measure of arbitrary sets. -/
private lemma volume_rotate_image (g : SO3) (X : Set R3) : volume (rotate g '' X) = volume X := by
  rw [rotate_eq_notMeasRotLin, Measure.addHaar_image_linearMap, notMeasRotLin_det]
  simp

/-- A rotation maps Lebesgue measure to itself. -/
private lemma map_volume_notMeasRotLin (g : SO3) :
    Measure.map (notMeasRotLin g) volume = volume := by
  rw [Measure.map_linearMap_addHaar_eq_smul_addHaar (μ := volume)
    (by rw [notMeasRotLin_det]; exact one_ne_zero), notMeasRotLin_det]
  simp

private lemma notMeasRotLin_measurePreserving (g : SO3) :
    MeasurePreserving (notMeasRotLin g) volume volume :=
  ⟨(notMeasRotLin g).continuous_of_finiteDimensional.measurable, map_volume_notMeasRotLin g⟩

/-- Rotations carry null-measurable sets to null-measurable sets. -/
private lemma nullMeasurableSet_rotate_image (g : SO3) {X : Set R3}
    (hX : NullMeasurableSet X volume) : NullMeasurableSet (rotate g '' X) volume := by
  have himg : rotate g '' X = rotate g⁻¹ ⁻¹' X :=
    congrFun (Set.image_eq_preimage_of_inverse
      (fun x => by rw [← rotate_mul, inv_mul_cancel, rotate_one])
      (fun x => by rw [← rotate_mul, mul_inv_cancel, rotate_one])) X
  rw [himg, rotate_eq_notMeasRotLin]
  exact hX.preimage (notMeasRotLin_measurePreserving g⁻¹).quasiMeasurePreserving

/-- Rotating `X` and then rotating back by the inverse gives `X`. -/
private lemma rotate_image_rotate_inv (g : SO3) (X : Set R3) :
    rotate g '' (rotate g⁻¹ '' X) = X := by
  rw [Set.image_image]
  have hid : (fun x => rotate g (rotate g⁻¹ x)) = id :=
    funext fun x => by rw [← rotate_mul, mul_inv_cancel, rotate_one]; rfl
  rw [hid, Set.image_id]

/-- A radial segment has measure zero. -/
private lemma volume_segment_zero (x : R3) : volume (segment ℝ (0 : R3) x) = 0 := by
  have hspan : Submodule.span ℝ ({x} : Set R3) ≠ ⊤ := by
    intro h
    have hle : Module.finrank ℝ (Submodule.span ℝ ({x} : Set R3)) ≤ 1 := by
      simpa using finrank_span_le_card ({x} : Set R3)
    rw [h, finrank_top, finrank_euclideanSpace_fin] at hle
    norm_num at hle
  refine measure_mono_null (fun p hp => ?_) (Measure.addHaar_submodule volume _ hspan)
  obtain ⟨a, b, -, -, -, rfl⟩ := hp
  exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.zero_mem _))
    (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self x))

/-- The cone over the countable set of fixed points has measure zero. -/
private lemma volume_coneBar_fixed : volume (coneBar hausdorffFixed) = 0 := by
  unfold coneBar
  exact (measure_biUnion_null_iff hausdorff_fixed_countable).mpr fun x _ => volume_segment_zero x

/-- The parts of the partition lie in the sphere. -/
private lemma piece_subset_sphere (L : HGroup → Fin 3) (M : Set R3) (k : Fin 3) :
    hausdorffPiece L M k ⊆ Metric.sphere (0 : R3) 1 := by
  intro x hx
  obtain ⟨⟨hs, -⟩, -⟩ := hx
  exact hs

/-- A rotation of a radial segment is the radial segment of the rotated endpoint. -/
private lemma segment_rotate_image (g : SO3) (x : R3) :
    rotate g '' segment ℝ (0 : R3) x = segment ℝ (0 : R3) (rotate g x) := by
  rw [rotate_eq_notMeasRotLin]
  ext y
  constructor
  · rintro ⟨z, ⟨a, b, ha, hb, hab, rfl⟩, rfl⟩
    exact ⟨a, b, ha, hb, hab, by simp⟩
  · rintro ⟨a, b, ha, hb, hab, rfl⟩
    exact ⟨a • 0 + b • x, ⟨a, b, ha, hb, hab, rfl⟩, by simp⟩

/-- The cone over a rotated set is the rotation of the cone. -/
private lemma coneBar_rotate_image (g : SO3) (X : Set R3) :
    coneBar (rotate g '' X) = rotate g '' coneBar X := by
  unfold coneBar
  rw [Set.biUnion_image, Set.image_iUnion₂]
  simp only [segment_rotate_image]

/-- The cone over a union is the union of the cones. -/
private lemma coneBar_union_eq (X Y : Set R3) : coneBar (X ∪ Y) = coneBar X ∪ coneBar Y := by
  unfold coneBar
  rw [Set.biUnion_union]

/-- The cone over a subset of the sphere lies in the closed unit ball. -/
private lemma coneBar_subset_closedBall {S : Set R3} (hS : S ⊆ Metric.sphere (0 : R3) 1) :
    coneBar S ⊆ closedBall (0 : R3) 1 := by
  unfold coneBar
  refine Set.iUnion₂_subset fun x hx => ?_
  exact (convex_closedBall (0 : R3) 1).segment_subset (Metric.mem_closedBall_self zero_le_one)
    (Metric.sphere_subset_closedBall (hS hx))

/-- The cones over two disjoint subsets of the sphere meet only in the origin. -/
private lemma cone_inter_subset_zero (X Y : Set R3) (hX : X ⊆ Metric.sphere (0 : R3) 1)
    (hY : Y ⊆ Metric.sphere (0 : R3) 1) (hXY : Disjoint X Y) :
    coneBar X ∩ coneBar Y ⊆ {0} := by
  rintro p ⟨hp1, hp2⟩
  unfold coneBar at hp1 hp2
  obtain ⟨x, hx, a, b, ha, hb, hab, e1⟩ := mem_iUnion₂.mp hp1
  obtain ⟨y, hy, c, d, hc, hd, hcd, e2⟩ := mem_iUnion₂.mp hp2
  have hx1 : ‖x‖ = 1 := mem_sphere_zero_iff_norm.mp (hX hx)
  have hy1 : ‖y‖ = 1 := mem_sphere_zero_iff_norm.mp (hY hy)
  have hbn : ‖p‖ = b := by
    rw [← e1]
    simp [norm_smul, hx1, Real.norm_of_nonneg hb]
  have hdn : ‖p‖ = d := by
    rw [← e2]
    simp [norm_smul, hy1, Real.norm_of_nonneg hd]
  have hbd : b = d := hbn.symm.trans hdn
  rw [Set.mem_singleton_iff]
  by_cases hb0 : b = 0
  · rw [← e1, hb0]
    simp
  · have h2 : b • x = d • y := by
      simpa using e1.trans e2.symm
    have h1 : b • x = b • y := by
      rw [h2, hbd]
    have hxy : x = y := smul_right_injective _ hb0 h1
    exact absurd (hxy ▸ hy : x ∈ Y) (Set.disjoint_left.mp hXY hx)

/-- The closed unit ball is covered by the cone over the sphere. -/
private lemma closedBall_subset_coneBar_sphere :
    closedBall (0 : R3) 1 ⊆ coneBar (Metric.sphere (0 : R3) 1) := by
  intro p hp
  have hp' : ‖p‖ ≤ 1 := by simpa using hp
  unfold coneBar
  by_cases hp0 : p = 0
  · obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty.mpr zero_le_one :
      (Metric.sphere (0 : R3) 1).Nonempty)
    refine mem_iUnion₂.mpr ⟨u, hu, ?_⟩
    rw [hp0]
    exact left_mem_segment ℝ 0 u
  · have hnorm : ‖p‖ ≠ 0 := norm_ne_zero_iff.mpr hp0
    have hu : ‖p‖⁻¹ • p ∈ Metric.sphere (0 : R3) 1 := by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hnorm]
    refine mem_iUnion₂.mpr ⟨_, hu, 1 - ‖p‖, ‖p‖, by linarith, norm_nonneg _, by ring, ?_⟩
    rw [smul_zero, zero_add, smul_smul, mul_inv_cancel₀ hnorm, one_smul]

/-- The core argument: if the cone over `B` is measurable, then the cone over `B` has measure zero,
and the ball would have measure zero. -/
private lemma not_meas_core (L : HGroup → Fin 3) (hL : HausdorffLabelling L) (M : Set R3)
    (hM : IsHausdorffRepresentatives M)
    (hB : NullMeasurableSet (coneBar (hausdorffB L M)) volume) : False := by
  obtain ⟨hAB, hAC, hBC, -, -, -, hsph⟩ := hausdorff_sphere_disjoint_union L hL M hM
  have hAS : hausdorffA L M ⊆ Metric.sphere (0 : R3) 1 := piece_subset_sphere L M 0
  have hBS : hausdorffB L M ⊆ Metric.sphere (0 : R3) 1 := piece_subset_sphere L M 1
  have hCS : hausdorffC L M ⊆ Metric.sphere (0 : R3) 1 := piece_subset_sphere L M 2
  have hBA : coneBar (hausdorffB L M) = rotate hausdorffPsi '' coneBar (hausdorffA L M) := by
    rw [hausdorff_B_eq_psi_image L hL M hM, coneBar_rotate_image]
  have hCA : coneBar (hausdorffC L M) = rotate hausdorffPsi⁻¹ '' coneBar (hausdorffA L M) := by
    rw [hausdorff_C_eq_psi_inv_image L hL M hM, coneBar_rotate_image]
  have hBCA : coneBar (hausdorffB L M) ∪ coneBar (hausdorffC L M) =
      rotate hausdorffPhi '' coneBar (hausdorffA L M) := by
    rw [← coneBar_union_eq, (hausdorff_B_union_C_eq_phi_image L hL M hM).2, coneBar_rotate_image]
  have hmB : volume (coneBar (hausdorffB L M)) = volume (coneBar (hausdorffA L M)) := by
    rw [hBA, volume_rotate_image]
  have hmC : volume (coneBar (hausdorffC L M)) = volume (coneBar (hausdorffA L M)) := by
    rw [hCA, volume_rotate_image]
  have hmBC : volume (coneBar (hausdorffB L M) ∪ coneBar (hausdorffC L M)) =
      volume (coneBar (hausdorffA L M)) := by
    rw [hBCA, volume_rotate_image]
  have hint : volume (coneBar (hausdorffB L M) ∩ coneBar (hausdorffC L M)) = 0 :=
    measure_mono_null (cone_inter_subset_zero _ _ hBS hCS hBC) (measure_singleton 0)
  have hadd := measure_union_add_inter₀ (coneBar (hausdorffC L M)) hB
  rw [Set.union_comm, Set.inter_comm, hmBC, hint, hmB, hmC, add_zero] at hadd
  have hfin : volume (coneBar (hausdorffA L M)) ≠ ⊤ :=
    ((measure_mono (coneBar_subset_closedBall hAS)).trans_lt measure_closedBall_lt_top).ne
  have hA0 : volume (coneBar (hausdorffA L M)) = 0 := by
    have h2 := congrArg ENNReal.toReal hadd
    rw [ENNReal.toReal_add hfin hfin] at h2
    have h3 : (volume (coneBar (hausdorffA L M))).toReal = 0 := by linarith
    exact ((ENNReal.toReal_eq_zero_iff _).mp h3).resolve_right hfin
  have hB0 : volume (coneBar (hausdorffB L M)) = 0 := hmB.trans hA0
  have hC0 : volume (coneBar (hausdorffC L M)) = 0 := hmC.trans hA0
  have hball : closedBall (0 : R3) 1 ⊆ coneBar (hausdorffA L M) ∪ coneBar (hausdorffB L M) ∪
      coneBar (hausdorffC L M) ∪ coneBar hausdorffFixed := by
    refine subset_trans closedBall_subset_coneBar_sphere ?_
    rw [hsph, coneBar_union_eq, coneBar_union_eq, coneBar_union_eq]
  have hnull : volume (closedBall (0 : R3) 1) = 0 :=
    measure_mono_null hball (measure_union_null
      (measure_union_null (measure_union_null hA0 hB0) hC0) volume_coneBar_fixed)
  exact (Metric.measure_closedBall_pos volume (0 : R3) one_pos).ne' hnull

/-- Halbeisen 7.S.hausdorff_not_measurable. Let `L` be a labelling of the Cayley graph of `H` obeying the
four rules, and `M` a set of representatives of the non-fixed orbits in the sphere. Then the cones over the
parts `A`, `B` and `C` of the partition of the sphere minus its fixed points are none of them Lebesgue
measurable. -/
theorem hausdorff_not_measurable (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    ¬ IsLebesgueMeasurable (coneBar (hausdorffA L M)) ∧
      ¬ IsLebesgueMeasurable (coneBar (hausdorffB L M)) ∧
      ¬ IsLebesgueMeasurable (coneBar (hausdorffC L M)) := by
  have hBA : coneBar (hausdorffB L M) = rotate hausdorffPsi '' coneBar (hausdorffA L M) := by
    rw [hausdorff_B_eq_psi_image L hL M hM, coneBar_rotate_image]
  have hCA : coneBar (hausdorffC L M) = rotate hausdorffPsi⁻¹ '' coneBar (hausdorffA L M) := by
    rw [hausdorff_C_eq_psi_inv_image L hL M hM, coneBar_rotate_image]
  have hAC : coneBar (hausdorffA L M) = rotate hausdorffPsi '' coneBar (hausdorffC L M) := by
    rw [hCA, rotate_image_rotate_inv]
  have hAB : NullMeasurableSet (coneBar (hausdorffA L M)) volume →
      NullMeasurableSet (coneBar (hausdorffB L M)) volume := fun h => by
    rw [hBA]
    exact nullMeasurableSet_rotate_image _ h
  have hCA' : NullMeasurableSet (coneBar (hausdorffC L M)) volume →
      NullMeasurableSet (coneBar (hausdorffA L M)) volume := fun h => by
    rw [hAC]
    exact nullMeasurableSet_rotate_image _ h
  have hcore := not_meas_core L hL M hM
  exact ⟨fun h => hcore (hAB h), fun h => hcore h, fun h => hcore (hAB (hCA' h))⟩

end Halbeisen
