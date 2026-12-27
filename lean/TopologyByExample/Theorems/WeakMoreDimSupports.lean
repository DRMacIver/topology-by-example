/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakMoreDimFaces
public import TopologyByExample.Theorems.WeakProductSupports

/-!
# Zero-dimensional strata indexed by finite supports

Within a stratum of constant support size, the support is locally
constant. A zero-dimensional restriction on each resulting piece is
enough for the entire stratum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Dimension

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]
  {b : ∀ i, X i} {Y : Set (Space b)}

theorem constant_locally [∀ i, T1Space (X i)] {n : ℕ} (h : ∀ y ∈ Y, (supp y).ncard = n)
    (x : Y) : ∀ᶠ y in 𝓝 x, supp y.val = supp x.val := by
  filter_upwards [continuous_subtypeVal.continuousAt.tendsto.eventually
    (preserve_support x.val)] with y hy
  exact (eq_of_subset_of_ncard_le hy
    ((h y.val y.property).trans (h x.val x.property).symm).le (supp_finite _)).symm

theorem constant_clopen [∀ i, T1Space (X i)] {n : ℕ} (h : ∀ y ∈ Y, (supp y).ncard = n)
    (F : Set I) : IsClopen {y : Y | supp y.val = F} := by
  constructor
  · apply isOpen_compl_iff.mp
    exact isOpen_iff_mem_nhds.mpr fun x hx ↦
      (constant_locally h x).mono fun _ he hf ↦ hx (he.symm.trans hf)
  exact isOpen_iff_mem_nhds.mpr fun x hx ↦ (constant_locally h x).mono fun _ he ↦ he.trans hx

theorem zero_piece {F : Set I} (hf : F.Finite) {U : Set (Face X F)}
    (hu : ZeroDimensionalSpace U) (h : ∀ y ∈ Y, supp y = F → project F y ∈ U) :
    ZeroDimensionalSpace {y : Y | supp y.val = F} := by
  let Z := {y : Y | supp y.val = F}
  let f (z : Z) : U := ⟨project F z.val.val, h _ z.val.property z.property⟩
  let g (u : U) := fill b hf u.val
  have hf' : Continuous f :=
    ((continuous_project F).comp
      (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  have hg : Continuous g := (continuous_fill b hf).comp continuous_subtypeVal
  have he : g ∘ f = fun z ↦ z.val.val := by
    funext z
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ F
    · exact fill_in hf _ hi
    have ho : i ∉ supp z.val.val := fun h ↦ hi (z.property ▸ h)
    exact (fill_out hf _ hi).trans (not_ne_iff.mp ho).symm
  have hi : IsInducing (g ∘ f) := by
    rw [he]
    exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact (IsInducing.of_comp hf' hg hi).hasSmallInductiveDimensionLT hu

end Dimension

end TopologyByExample.WeakProduct
