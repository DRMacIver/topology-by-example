/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools
public import TopologyByExample.OpenProblems.Solutions.TbeOp2421

/-!
# Functions with finite images on the fibers of a light map

A function on a compact space can separate two prescribed points and take at most
two values on each fiber. First separate on one fiber by a clopen set. Thicken the
set to an open set whose frontier misses that fiber. Multiply its indicator by a
continuous function pulled back from the target and vanishing on the frontier.

The real functions taking finitely many values on each fiber form a subalgebra.
By Stone–Weierstrass they are uniformly dense. Retraction to the interval preserves
finiteness of the images. This also gives the existence assertion of TBE-OP-3323.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolLight

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private def finiteOnFibers (f : X → Y) : Subalgebra ℝ C(X, ℝ) where
  carrier := {u | ∀ y, (u '' (f ⁻¹' {y})).Finite}
  zero_mem' y := (finite_singleton 0).subset <| by rintro _ ⟨x, _, rfl⟩; rfl
  one_mem' y := (finite_singleton 1).subset <| by rintro _ ⟨x, _, rfl⟩; rfl
  algebraMap_mem' r y := (finite_singleton r).subset <| by
    rintro _ ⟨x, _, rfl⟩
    simp
  add_mem' {u v} hu hv y := by
    refine ((hu y).image2 (· + ·) (hv y)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨u x, mem_image_of_mem u hx, v x, mem_image_of_mem v hx, rfl⟩
  mul_mem' {u v} hu hv y := by
    refine ((hu y).image2 (· * ·) (hv y)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨u x, mem_image_of_mem u hx, v x, mem_image_of_mem v hx, rfl⟩

variable [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]

omit [CompactSpace Y] in
private theorem frontier_misses_fiber (hf : Continuous f)
    (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) {a b : X} (hne : a ≠ b) :
    ∃ U : Set X, a ∈ U ∧ b ∉ U ∧ f a ∉ f '' frontier U := by
  let S := f ⁻¹' {f a}
  let x : S := ⟨a, rfl⟩
  have hs : IsClosed S := isClosed_singleton.preimage hf
  have hc := hs.isClosedEmbedding_subtypeVal.isClosedMap
  obtain ⟨F, hF, hx, hb⟩ := TbeOp2421.exists_isClopen_of_coveringDimLe_zero (hd (f a))
    (isClosed_singleton (X := S) (x := x)) (isClosed_singleton.preimage
      (continuous_subtypeVal : Continuous (Subtype.val : S → X)) (t := {b}))
    (disjoint_singleton_left.mpr fun h ↦ hne (mem_singleton_iff.mp h))
  have hdis : Disjoint (Subtype.val '' F) (Subtype.val '' Fᶜ) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U, hU, hFU, hcl⟩ := normal_exists_closure_subset (hc F hF.isClosed)
    (hc _ hF.compl.isClosed).isOpen_compl (disjoint_left.mp hdis)
  refine ⟨U ∩ {b}ᶜ, ⟨hFU (mem_image_of_mem _ (hx (mem_singleton x))), hne⟩,
    fun h ↦ h.2 rfl, ?_⟩
  rintro ⟨z, hz, he⟩
  let t : S := ⟨z, he⟩
  by_cases ht : t ∈ F
  · have hzU : z ∈ U ∩ {b}ᶜ :=
      ⟨hFU (mem_image_of_mem _ ht), fun h ↦ disjoint_left.mp hb ht h⟩
    exact hz.2 ((hU.inter isClosed_singleton.isOpen_compl).interior_eq.symm ▸ hzU)
  · exact hcl (closure_mono inter_subset_left hz.1) ⟨t, ht, rfl⟩

/-- Two specified distinct points can be given values one and zero while every
fiber has image contained in a two-point set including zero. -/
theorem exists_two_values (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y}))
    {a b : X} (hne : a ≠ b) :
    ∃ u : C(X, unitInterval), u a = 1 ∧ u b = 0 ∧
      ∀ y, ∃ t : unitInterval, u '' (f ⁻¹' {y}) ⊆ {0, t} := by
  classical
  obtain ⟨U, ha, hb, hmiss⟩ := frontier_misses_fiber hf hd hne
  obtain ⟨w, hw₀, hw₁, hw⟩ := exists_continuous_zero_one_of_isClosed
    (hf.isClosedMap _ isClosed_frontier) isClosed_singleton (disjoint_singleton_right.mpr hmiss)
  let v (y : Y) : unitInterval := ⟨w y, hw y⟩
  let u (z : X) := if z ∈ U then v (f z) else 0
  have hu : Continuous u := by
    refine Continuous.if ?_ ((w.continuous.subtype_mk _).comp hf) continuous_const
    intro z hz
    exact Subtype.ext (hw₀ (mem_image_of_mem _ hz))
  refine ⟨⟨u, hu⟩, ?_, ?_, fun y ↦ ⟨v y, ?_⟩⟩
  · change u a = 1
    rw [show u a = v (f a) from ite_eq_left ha]
    exact Subtype.ext (hw₁ (mem_singleton _))
  · exact ite_eq_right hb
  · rintro _ ⟨z, hz, rfl⟩
    change u z ∈ ({0, v y} : Set unitInterval)
    have he : f z = y := hz
    simp only [u, he]
    split <;> simp

/-- Continuous real functions with finite image on each fiber are uniformly dense. -/
theorem dense_real (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    Dense {u : C(X, ℝ) | ∀ y, (u '' (f ⁻¹' {y})).Finite} := by
  have hsep : (finiteOnFibers f).SeparatesPoints := by
    intro a b hne
    obtain ⟨u, ha, hb, hu⟩ := exists_two_values hf hd hne
    let g : C(X, ℝ) := ⟨fun x ↦ u x, u.continuous.subtypeVal⟩
    refine ⟨g, ⟨g, ?_, rfl⟩, ?_⟩
    · intro y
      obtain ⟨t, ht⟩ := hu y
      have hfin := ((finite_singleton t).insert (0 : unitInterval)).subset ht
      have hf' := hfin.image (Subtype.val : unitInterval → ℝ)
      rw [image_image] at hf'
      exact hf'
    · change (u a : ℝ) ≠ (u b : ℝ)
      simp [ha, hb]
  exact fun u ↦ ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints
    (finiteOnFibers f) hsep u

/-- The approximation theorem with values in the unit interval. -/
theorem dense_interval (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    Dense {u : C(X, unitInterval) | ∀ y, (u '' (f ⁻¹' {y})).Finite} := by
  let r : C(ℝ, unitInterval) := ⟨projIcc 0 1 zero_le_one, continuous_projIcc⟩
  have hs : Function.Surjective (r.comp : C(X, ℝ) → C(X, unitInterval)) := by
    intro u
    refine ⟨⟨fun x ↦ u x, u.continuous.subtypeVal⟩, ?_⟩
    ext x
    exact congrArg Subtype.val (projIcc_of_mem zero_le_one (u x).property)
  apply (hs.denseRange.dense_image r.continuous_postcomp (dense_real hf hd)).mono
  rintro _ ⟨u, hu, rfl⟩ y
  simpa only [image_image, Function.comp_def, ContinuousMap.coe_comp] using (hu y).image r

/-- The existence question TBE-OP-3323, with two points distinguished even when
they belong to the same fiber. -/
theorem proved : Opit1GeneralContinuaAlgCp.PolZeroDimFiberMapNontrivialZeroDimRealFunction := by
  intro X Y _ _ hn _ _ _ _ f hf _ hd
  obtain ⟨a, b, hne⟩ := exists_pair_ne X
  obtain ⟨u, ha, hb, hu⟩ := exists_two_values hf hd hne
  refine ⟨u, u.continuous, ⟨a, b, by simp [ha, hb]⟩, fun y ↦ ?_⟩
  obtain ⟨t, ht⟩ := hu y
  have : Finite ↥(u '' (f ⁻¹' {y})) :=
    (((finite_singleton t).insert (0 : unitInterval)).subset ht).to_subtype
  exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero

end TopologyByExample.OpenProblems.Solutions.PolLight
