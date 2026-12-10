/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.CubeBoundary

/-!
# Extending maps on unit spheres

The cone on a unit sphere is its closed unit ball. A null-homotopy is
constant on the fibre over the centre and descends along the cone map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Metric Topology
open scoped OnePoint unitInterval

namespace TopologyByExample

namespace SphereExtension

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace X]

/-- Inclusion of the unit sphere into the closed unit ball. -/
@[expose] def inclusion : C(sphere (0 : E) 1, closedBall (0 : E) 1) :=
  ⟨Set.inclusion sphere_subset_closedBall, (continuous_inclusion sphere_subset_closedBall)⟩

omit [NormedSpace ℝ E] in
private theorem norm_ball (x : closedBall (0 : E) 1) : ‖(x : E)‖ ≤ 1 := by
  rw [← dist_zero_right]
  exact x.property

omit [NormedSpace ℝ E] in
private theorem norm_sphere (x : sphere (0 : E) 1) : ‖(x : E)‖ = 1 := by
  exact mem_sphere_zero_iff_norm.mp x.property

private def cone : C(I × sphere (0 : E) 1, closedBall (0 : E) 1) where
  toFun p := ⟨(1 - (p.1 : ℝ)) • (p.2 : E), by
    have ht : (0 : ℝ) ≤ p.1 := p.1.property.1
    rw [mem_closedBall, dist_zero_right, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (sub_nonneg.mpr p.1.property.2), norm_sphere, mul_one]
    linarith⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    fun_prop

private theorem cone_surjective (h : Nonempty (sphere (0 : E) 1)) :
    Function.Surjective (cone (E := E)) := by
  intro x
  by_cases hx : (x : E) = 0
  · obtain ⟨z⟩ := h
    refine ⟨(1, z), Subtype.ext ?_⟩
    simp [cone, hx]
  · let t : I := ⟨1 - ‖(x : E)‖, sub_nonneg.mpr (norm_ball x), sub_le_self _ (norm_nonneg _)⟩
    let z : sphere (0 : E) 1 := ⟨‖(x : E)‖⁻¹ • (x : E), by
      rw [mem_sphere, dist_zero_right, norm_smul, Real.norm_eq_abs,
        abs_of_nonneg (inv_nonneg.mpr (norm_nonneg _)), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]⟩
    refine ⟨(t, z), Subtype.ext ?_⟩
    change (1 - (1 - ‖(x : E)‖)) • (‖(x : E)‖⁻¹ • (x : E)) = _
    rw [sub_sub_cancel, smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hx), one_smul]

private theorem cone_eq_of_homotopy {f : C(sphere (0 : E) 1, X)} {x : X}
    (H : f.Homotopy (ContinuousMap.const _ x)) :
    Function.FactorsThrough H.toContinuousMap (cone (E := E)) := by
  rintro ⟨t, z⟩ ⟨s, w⟩ he
  have hval : (1 - (t : ℝ)) • (z : E) = (1 - (s : ℝ)) • (w : E) :=
    congrArg Subtype.val he
  have hn := congrArg norm hval
  simp only [norm_smul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr t.property.2),
    abs_of_nonneg (sub_nonneg.mpr s.property.2), norm_sphere, mul_one] at hn
  have hts : t = s := Subtype.ext (by linarith)
  subst s
  by_cases ht : t = 1
  · subst t
    exact (H.apply_one z).trans (H.apply_one w).symm
  · have hd : 1 - (t : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ ht (Subtype.ext h.symm))
    have hzw : z = w := Subtype.ext
      ((smul_right_injective E hd) hval)
    subst w
    rfl

/-- A null-homotopic map of a unit sphere extends to its closed ball. -/
theorem exists_extension_of_nullhomotopic [ProperSpace E]
    (hs : Nonempty (sphere (0 : E) 1)) (f : C(sphere (0 : E) 1, X))
    (x : X) (h : f.Homotopic (ContinuousMap.const _ x)) :
    ∃ F : C(closedBall (0 : E) 1, X), F.comp inclusion = f := by
  obtain ⟨H⟩ := h
  let : CompactSpace (sphere (0 : E) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  let hq := IsQuotientMap.of_surjective_continuous (cone_surjective hs) cone.continuous
  let F := hq.lift H.toContinuousMap (cone_eq_of_homotopy H)
  refine ⟨F, ?_⟩
  ext z
  have hz : cone (0, z) = inclusion z := Subtype.ext (by simp [cone, inclusion])
  change F (inclusion z) = f z
  rw [← hz]
  exact (DFunLike.congr_fun (hq.lift_comp H.toContinuousMap (cone_eq_of_homotopy H)) (0, z)).trans
    (H.apply_zero z)

/-- Vanishing of the matching homotopy group supplies extensions on Euclidean
unit spheres of positive dimension. -/
theorem exists_extension {n : ℕ}
    (f : C(sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1, X))
    (h : ∀ x : X, Subsingleton (HomotopyGroup.Pi (n + 1) X x)) :
    ∃ F : C(closedBall (0 : EuclideanSpace ℝ (Fin (n + 2))) 1, X), F.comp inclusion = f := by
  let e : OnePoint (Fin (n + 1) → ℝ) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1 :=
    onePointEquivSphereOfFinrankEq (by simp)
  let g := f.comp e.toContinuousMap
  have hg := CubeBoundary.nullhomotopic_of_subsingleton g (h (g ∞))
  have hf : f.Homotopic (ContinuousMap.const _ (g ∞)) := by
    obtain ⟨H⟩ := hg
    exact ⟨(H.compContinuousMap e.symm.toContinuousMap).cast
      (by ext z; simp [g]) (by ext z; rfl)⟩
  exact exists_extension_of_nullhomotopic ⟨e ∞⟩ f (g ∞) hf

end SphereExtension

end TopologyByExample
