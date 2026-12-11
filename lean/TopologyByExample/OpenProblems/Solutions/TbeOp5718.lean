/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Analysis.Normed.Module.Connected

/-!
# TBE-OP-5718: the real projective plane is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchRealProjectivePlaneHasStrongly2Homogeneous`: any ordered pair
of distinct points of `ℝP²` can be carried to any other by a homeomorphism.

The real projective plane is strongly locally homogeneous, connected and Hausdorff. Removing the
image of the north pole `n` leaves the image of the sphere minus the two antipodal points `±n`;
stereographic projection from `n` identifies that set with the plane minus one point, which is
connected. In a strongly locally homogeneous space the homeomorphisms supported in a connected
open set act transitively on it, so one moves the first point into place and then the second
point by a homeomorphism supported in the complement of the first
(`Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous`). A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5718

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.CWManifolds

/-- Removing the image of the north pole from `ℝP²` leaves a preconnected set. -/
theorem isPreconnected_compl_singleton :
    ∃ p₀ : RealProjectivePlane, IsPreconnected ({p₀}ᶜ : Set RealProjectivePlane) := by
  have : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 2 + 1) :=
    ⟨finrank_euclideanSpace_fin⟩
  let n : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := ⟨EuclideanSpace.single 2 1, by simp⟩
  let m : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := ⟨-(n : EuclideanSpace ℝ (Fin 3)), by simp⟩
  let φ := stereographic' 2 n
  have hmn : m ≠ n := by
    intro h
    have h2 := congrArg
      (fun v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ↦ (v : EuclideanSpace ℝ (Fin 3)) 2) h
    simp [m, n] at h2
    norm_num at h2
  have hm : m ∈ φ.source := by rw [stereographic'_source]; exact hmn
  have hrank : 1 < Module.rank ℝ (EuclideanSpace ℝ (Fin 2)) := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]; norm_num
  have hpc := (isConnected_compl_singleton_of_one_lt_rank hrank (φ m)).isPreconnected
  refine ⟨RealProjectivePlane.ofSphere n, ?_⟩
  have himg : (RealProjectivePlane.ofSphere ∘ φ.symm) '' {φ m}ᶜ =
      {RealProjectivePlane.ofSphere n}ᶜ := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩ hy
      have hzt : z ∈ φ.target := by rw [stereographic'_target]; trivial
      have hs : φ.symm z ∈ φ.source := φ.map_target hzt
      rw [stereographic'_source] at hs
      rcases (RealProjectivePlane.ofSphere_eq_iff _ _).1 hy with h | h
      · exact hs h
      · apply hz
        have : φ.symm z = m := Subtype.ext h
        rw [← this, φ.right_inv hzt]
        rfl
    · intro hy
      obtain ⟨x, rfl⟩ := RealProjectivePlane.surjective_ofSphere y
      have hxn : x ≠ n := fun h ↦ hy (by rw [h]; rfl)
      have hxm : x ≠ m := fun h ↦ hy ((RealProjectivePlane.ofSphere_eq_iff _ _).2
        (Or.inr (by rw [h])))
      have hxs : x ∈ φ.source := by rw [stereographic'_source]; exact hxn
      refine ⟨φ x, fun h ↦ hxm (φ.injOn hxs hm h), ?_⟩
      simp [φ.left_inv hxs]
  rw [← himg]
  exact hpc.image _ ((RealProjectivePlane.continuous_ofSphere.comp_continuousOn
    (φ.continuousOn_symm.mono (by rw [stereographic'_target]; exact subset_univ _))))

/-- TBE-OP-5718 holds: the real projective plane is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchRealProjectivePlaneHasStrongly2Homogeneous := by
  have : StronglyLocallyHomogeneousSpace RealProjectivePlane :=
    realProjectivePlane_stronglyLocallyHomogeneous
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : PathConnectedSpace RealProjectivePlane :=
    @PathConnectedSpace.mk _ _ RealProjectivePlane.nonempty
      RealProjectivePlane.pathPreconnectedSpace.joined
  obtain ⟨p₀, hp₀⟩ := isPreconnected_compl_singleton
  exact Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous hp₀

end TopologyByExample.OpenProblems.Solutions.TbeOp5718
