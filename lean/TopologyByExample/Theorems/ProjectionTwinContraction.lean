/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTwinCone
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.UrysohnsLemma

/-!
# Contracting maps into the cone relative to the marked fibre

Take a closed neighbourhood of the marked fibre on which all directions
can be deformed to the pole. First lower the radius to zero outside that
neighbourhood, then perform the deformation, and finally slide the resulting
map along the common radius to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval
namespace TopologyByExample.IndependentProjection.Twin

open unitInterval PolishSpaces
variable {X : Type} [TopologicalSpace X] (f : C(X, Cone))

private def lower (l : C(X, I)) : C(X, Cone) :=
  ⟨fun x ↦ scale (l x) (f x), continuous_scale.comp (l.continuous.prodMk f.continuous)⟩

private def axis (l : C(X, I)) : C(X, Cone) :=
  ⟨fun x ↦ ray o (l x * radius (f x)), continuous_ray.comp
    (continuous_const.prodMk (l.continuous.mul (radius.continuous.comp f.continuous)))⟩

private theorem lower_rel (l : C(X, I)) (hl : ∀ x, f x = root → l x = 1) :
    f.HomotopicRel (lower f l) (f ⁻¹' {root}) := by
  refine ⟨{
    toFun := fun a ↦ scale (σ (a.1 * σ (l a.2))) (f a.2)
    continuous_toFun := continuous_scale.comp
      ((continuous_symm.comp (continuous_fst.mul
        (continuous_symm.comp (l.continuous.comp continuous_snd)))).prodMk
        (f.continuous.comp continuous_snd))
    map_zero_left := fun x ↦ ?_
    map_one_left := fun x ↦ ?_
    prop' := fun t x hx ↦ ?_ }⟩
  · simp [scale, ray_dir]
  · simp [lower]
  · change scale (σ (t * σ (l x))) (f x) = f x
    simp [hl x hx, scale, ray_dir]

private theorem axis_rel (l : C(X, I)) (hl : ∀ x, f x = root → l x = 1) :
    (axis f l).HomotopicRel (ContinuousMap.const _ root) (f ⁻¹' {root}) := by
  refine ⟨{
    toFun := fun a ↦ ray o (σ (σ a.1 * σ (l a.2 * radius (f a.2))))
    continuous_toFun := continuous_ray.comp (continuous_const.prodMk ?_)
    map_zero_left := fun x ↦ ?_
    map_one_left := fun x ↦ ?_
    prop' := fun t x hx ↦ ?_ }⟩
  · fun_prop
  · simp only [symm_zero, one_mul, symm_symm]
    rfl
  · simp [root]
  · change ray o (σ (σ t * σ (l x * radius (f x)))) = ray o (l x * radius (f x))
    change f x = root at hx
    rw [hl x hx, hx, radius_root]
    simp

private theorem middle_rel (l : C(X, I)) {U : Set X} (hu : IsClosed U)
    (hl : ∀ x ∉ interior U, l x = 0) (H : C(I × U, E))
    (h0 : ∀ x : U, H (0, x) = dir (f x.val)) (h1 : ∀ x, H (1, x) = o)
    (hb : ∀ t (x : U), dir (f x.val) = o → H (t, x) = o) :
    (lower f l).HomotopicRel (axis f l) (f ⁻¹' {root}) := by
  classical
  let G (a : I × X) := if h : a.2 ∈ U then
    ray (H (a.1, ⟨a.2, h⟩)) (l a.2 * radius (f a.2)) else tip
  have hout (a : I × X) (ha : a.2 ∉ interior U) : G a = tip := by
    unfold G
    split_ifs
    · rw [hl _ ha, zero_mul, ray_zero]
    · rfl
  have hG : Continuous G := by
    let D : Set (I × X) := Prod.snd ⁻¹' U
    let F : Set (I × X) := Prod.snd ⁻¹' (interior U)ᶜ
    have hD : ContinuousOn G D := by
      rw [continuousOn_iff_continuous_domRestrict]
      let p (a : D) : U := ⟨a.val.2, a.prop⟩
      have hp : Continuous p := continuous_subtypeVal.snd.subtype_mk _
      refine (continuous_ray.comp ((H.continuous.comp (continuous_subtypeVal.fst.prodMk hp)).prodMk
        ((l.continuous.comp continuous_subtypeVal.snd).mul
          (radius.continuous.comp (f.continuous.comp continuous_subtypeVal.snd))))).congr ?_
      intro a
      change _ = G a.val
      unfold G
      rw [dite_eq_left (show a.val.2 ∈ U from a.prop)]
      rfl
    have hF : ContinuousOn G F :=
      continuousOn_const.congr fun a ha ↦ hout a ha
    have hc : D ∪ F = univ := eq_univ_of_forall fun a ↦ by
      by_cases h : a.2 ∈ interior U
      · exact Or.inl (show a.2 ∈ U from interior_subset h)
      · exact Or.inr h
    rw [← continuousOn_univ, ← hc]
    exact hD.union_of_isClosed hF (hu.preimage continuous_snd)
      (isOpen_interior.isClosed_compl.preimage continuous_snd)
  refine ⟨{
    toFun := G
    continuous_toFun := hG
    map_zero_left := fun x ↦ ?_
    map_one_left := fun x ↦ ?_
    prop' := fun t x hx ↦ ?_ }⟩
  · change G (0, x) = ray (dir (f x)) (l x * radius (f x))
    by_cases h : x ∈ U
    · simp [G, h, h0]
    · have hh := mt (@interior_subset _ _ U x) h
      rw [hout _ hh, hl x hh, zero_mul, ray_zero]
  · change G (1, x) = ray o (l x * radius (f x))
    by_cases h : x ∈ U
    · simp [G, h, h1]
    · have hh := mt (@interior_subset _ _ U x) h
      rw [hout _ hh, hl x hh, zero_mul, ray_zero]
  · change G (t, x) = ray (dir (f x)) (l x * radius (f x))
    change f x = root at hx
    by_cases h : x ∈ U
    · have he : dir (f x) = o := by rw [hx, dir_root]
      simp [G, h, hb t ⟨x, h⟩ he, he]
    · have hh := mt (@interior_subset _ _ U x) h
      rw [hout _ hh, hl x hh, zero_mul, ray_zero]

/-- Maps from compact spaces with finite-dimensional cylinder can be contracted
while leaving the inverse image of the root fixed. -/
theorem relative [CompactSpace X] [T2Space X] [FiniteDimensionalSpace (I × X)] :
    f.HomotopicRel (ContinuousMap.const _ root) (f ⁻¹' {root}) := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := I × X)
  have h : {c | radius c ≠ 0 ∧ dir c ∈ interior (cap d)} ∈ 𝓝 root :=
    (open_direction isOpen_interior).mem_nhds
      ⟨by rw [radius_root]; exact one_ne_zero,
        by rw [dir_root]; exact mem_interior_iff_mem_nhds.mpr (cap_mem d)⟩
  obtain ⟨V, hv, hcv, hsv⟩ := exists_mem_nhds_isClosed_subset h
  let U := f ⁻¹' V
  have hu : IsClosed U := hcv.preimage f.continuous
  have : CompactSpace U := isCompact_iff_compactSpace.mp hu.isCompact
  have hsub : f ⁻¹' {root} ⊆ interior U := by
    intro x hx
    change f x = root at hx
    exact mem_interior_iff_mem_nhds.mpr
      (f.continuous.continuousAt.preimage_mem_nhds (by rwa [hx]))
  obtain ⟨l, hl, hl', hlI⟩ := exists_continuous_zero_one_of_isClosed
    isOpen_interior.isClosed_compl (isClosed_singleton.preimage f.continuous)
    (disjoint_compl_left.mono_right hsub)
  let L : C(X, I) := ⟨fun x ↦ ⟨l x, hlI x⟩, l.continuous.subtype_mk _⟩
  have hr (x : X) (hx : f x = root) : L x = 1 := Subtype.ext (hl' hx)
  let g : C(U, E) := ⟨fun x ↦ dir (f x.val),
    continuous_dir (f.continuous.comp continuous_subtypeVal) (fun x ↦ (hsv x.prop).1)⟩
  have hdu : CoveringDimLe (I × U) d :=
    coveringDimLe_of_isClosedEmbedding
      (IsClosedEmbedding.id.prodMap hu.isClosedEmbedding_subtypeVal) hd
  obtain ⟨H, h0, h1, hb⟩ := contract_cap hdu g fun x ↦ interior_subset (hsv x.prop).2
  exact (lower_rel f L hr).trans ((middle_rel f L hu
    (fun _ hx ↦ Subtype.ext (hl hx)) H h0 h1 hb).trans (axis_rel f L hr))

end TopologyByExample.IndependentProjection.Twin
