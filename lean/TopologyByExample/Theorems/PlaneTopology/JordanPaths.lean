/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanDetection
public import TopologyByExample.Theorems.PlaneTopology.HolomorphicHulls
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Local simple connectivity from Jordan filling

The Jordan condition passes to intersections and path components. In
particular every path component of the intersection with a disc is
simply connected. Local path connectedness suffices for a basis of
open simply connected sets, without a compactness assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology TauCeti

namespace TopologyByExample

/-- Taking a path component commutes with the image under an inducing map. -/
theorem image_pathComponentIn_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f) {V : Set X} {x : X} (hx : x ∈ V) :
    f '' pathComponentIn V x = pathComponentIn (f '' V) (f x) := by
  apply Subset.antisymm
  · rintro _ ⟨y, hy, rfl⟩
    exact (hf.joinedIn_image hx (pathComponentIn_subset hy)).mpr hy
  intro z hz
  obtain ⟨y, hy, rfl⟩ := pathComponentIn_subset hz
  exact ⟨y, (hf.joinedIn_image hx hy).mp hz, rfl⟩

variable {S T : Set ℂ} {x : ℂ}

/-- Both constraints can be imposed at once. -/
theorem FillsJordanCurves.inter (hs : FillsJordanCurves S) (ht : FillsJordanCurves T) :
    FillsJordanCurves (S ∩ T) :=
  fun _ hJ h ↦ subset_inter (hs hJ (h.trans inter_subset_left))
    (ht hJ (h.trans inter_subset_right))

/-- A disc fills all of its Jordan curves. -/
theorem fillsJordanCurves_ball (a : ℂ) (r : ℝ) : FillsJordanCurves (ball a r) := by
  have he : ball a r = (fun z : ℂ ↦ z - a) ⁻¹' ball 0 r := by
    ext z
    simp only [mem_preimage, mem_ball, dist_eq_norm, sub_zero]
  rw [he]
  exact fillsJordanCurves_of_filledHull_subset
    (filledHull_preimage_ball (differentiable_id.sub_const a) r).le

/-- The enclosed Jordan disc stays in the same path component as its boundary. -/
theorem FillsJordanCurves.fills_pathComponentIn (hs : FillsJordanCurves S) (x : ℂ) :
    FillsJordanCurves (pathComponentIn S x) := by
  intro J hj h
  have := hj.locallyConnectedSpace
  obtain ⟨_, hr⟩ := exists_monotoneRetraction_filledHull hj.isCompact hj.isConnected
  have := hr.contractibleSpace
  have hp : IsPathConnected (filledHull J) :=
    isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  obtain ⟨y, hy⟩ := hj.nonempty
  rw [← pathComponentIn_congr (h hy)]
  exact hp.subset_pathComponentIn (subset_filledHull hy) (hs hj (h.trans pathComponentIn_subset))

/-- All path components are simply connected. -/
theorem FillsJordanCurves.isSimplyConnected_pathComponentIn (hs : FillsJordanCurves S)
    (hx : x ∈ S) : IsSimplyConnected (pathComponentIn S x) :=
  simplyConnectedSpace_iff_pathConnectedSpace_and_fillsJordanCurves.mpr
    ⟨isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hx),
      hs.fills_pathComponentIn x⟩

/-- Every relative ball has simply connected path components. -/
theorem FillsJordanCurves.isSimplyConnected_pathComponentIn_ball (hs : FillsJordanCurves S)
    (y : S) {r : ℝ} (hr : 0 < r) :
    IsSimplyConnected (pathComponentIn (ball y r) y) := by
  rw [← IsEmbedding.subtypeVal.isSimplyConnected_image,
    image_pathComponentIn_of_isInducing IsInducing.subtypeVal (mem_ball_self hr)]
  have he : (Subtype.val : S → ℂ) '' ball y r = S ∩ ball y.val r := by
    change (Subtype.val : S → ℂ) '' (Subtype.val ⁻¹' ball y.val r) = _
    exact Subtype.image_preimage_val _ _
  rw [he]
  exact (hs.inter (fillsJordanCurves_ball _ _)).isSimplyConnected_pathComponentIn
    ⟨y.property, mem_ball_self hr⟩

/-- In this class of plane sets local simple connectivity and local path
connectedness are equivalent. -/
theorem FillsJordanCurves.localSimple_iff (hs : FillsJordanCurves S) :
    LocalHomotopy.LocalSimple S ↔ LocallyPathConnectedSpace S := by
  refine ⟨fun h ↦ LocalHomotopy.local_of_one (LocalHomotopy.one_of_simple h), ?_⟩
  intro h y U hU
  obtain ⟨r, hr, hu⟩ := Metric.mem_nhds_iff.mp hU
  exact ⟨pathComponentIn (ball y r) y, pathComponentIn_mem_nhds (ball_mem_nhds y hr),
    isOpen_ball.pathComponentIn y, pathComponentIn_subset.trans hu,
    hs.isSimplyConnected_pathComponentIn_ball y hr⟩

/-- Semilocal simple connectivity holds without assuming local path connectedness. -/
theorem FillsJordanCurves.semiSimple (hs : FillsJordanCurves S) :
    LocalHomotopy.SemiSimple S := by
  refine fun x ↦ ⟨univ, Filter.univ_mem, fun p _ ↦ ?_⟩
  have h : FundamentalGroup.fromPath ⟦p⟧ = (1 : FundamentalGroup S x) :=
    (hs.subsingleton_fundamentalGroup x).elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath h)

end TopologyByExample
