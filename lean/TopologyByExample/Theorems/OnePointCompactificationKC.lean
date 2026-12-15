/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.CompactTests

/-!
# The one-point compactification of a Hausdorff space is `k₂`-Hausdorff

If `X` is Hausdorff and `f g : K → X*` are continuous maps from a compact Hausdorff space, then the
coincidence set `{f = g}` is closed. Local compactness of `X` is not needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter
open scoped OnePoint

namespace TopologyByExample.SatL

universe u

variable {X : Type u} [TopologicalSpace X]

/-- If `f z = ∞`, `g z` is an original point, and `z` lies in the closure of the coincidence set,
we get a contradiction. -/
private theorem false_of_infty [T2Space X] {K : Type u} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] {f g : K → OnePoint X} (hf : Continuous f) (hg : Continuous g) {z : K} {b : X}
    (hz : z ∈ closure {x | f x = g x}) (hfz : f z = ∞) (hgz : g z = (b : OnePoint X)) : False := by
  have hU : g ⁻¹' range ((↑) : X → OnePoint X) ∈ 𝓝 z :=
    (OnePoint.isOpen_range_coe.preimage hg).mem_nhds ⟨b, hgz.symm⟩
  obtain ⟨N, ⟨hN, hNc⟩, hNU⟩ := (closed_nhds_basis z).mem_iff.mp hU
  have hNcomp : IsCompact (N ∩ closure {x | f x = g x}) :=
    hNc.isCompact.inter_right isClosed_closure
  set C : Set (OnePoint X) := g '' (N ∩ closure {x | f x = g x}) with hC
  have hCc : IsCompact C := hNcomp.image hg
  have hCsub : C ⊆ range ((↑) : X → OnePoint X) := by
    rintro _ ⟨w, hw, rfl⟩
    exact hNU hw.1
  set C' : Set X := ((↑) : X → OnePoint X) ⁻¹' C with hC'
  have hCeq : ((↑) : X → OnePoint X) '' C' = C := image_preimage_eq_of_subset hCsub
  have hC'c : IsCompact C' := OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff.mpr
    (hCeq ▸ hCc)
  have hopen : IsOpen (((↑) '' C' : Set (OnePoint X))ᶜ) :=
    OnePoint.isOpen_compl_image_coe.mpr ⟨hC'c.isClosed, hC'c⟩
  have hW : f ⁻¹' (((↑) '' C' : Set (OnePoint X))ᶜ) ∩ N ∈ 𝓝 z :=
    inter_mem ((hopen.preimage hf).mem_nhds (by
      rw [mem_preimage, hfz]; rintro ⟨x, _, hx⟩; exact OnePoint.coe_ne_infty x hx)) hN
  obtain ⟨w, ⟨hw1, hwN⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
  apply hw1
  rw [hCeq, hC]
  exact ⟨w, ⟨hwN, subset_closure hwZ⟩, hwZ.symm⟩

/-- The one-point compactification of a Hausdorff space is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_onePoint [T2Space X] : CompactTests.KTwoHausdorff (OnePoint X) where
  out K _ _ _ f g hf hg := by
    refine closure_subset_iff_isClosed.mp fun z hz ↦ ?_
    by_contra hne
    induction hfz : f z using OnePoint.rec with
    | infty =>
      induction hgz : g z using OnePoint.rec with
      | infty => exact hne (hfz.trans hgz.symm)
      | coe b => exact false_of_infty hf hg hz hfz hgz
    | coe a =>
      induction hgz : g z using OnePoint.rec with
      | infty =>
        refine false_of_infty hg hf (f := g) (g := f) ?_ hgz hfz
        simpa only [eq_comm] using hz
      | coe b =>
        have hab : a ≠ b := fun h ↦ hne (by simp [hfz, hgz, h])
        obtain ⟨U, V, hU, hV, ha, hb, hUV⟩ := t2_separation hab
        have hW : f ⁻¹' ((↑) '' U) ∩ g ⁻¹' ((↑) '' V) ∈ 𝓝 z :=
          inter_mem ((OnePoint.isOpenMap_coe U hU |>.preimage hf).mem_nhds ⟨a, ha, hfz.symm⟩)
            ((OnePoint.isOpenMap_coe V hV |>.preimage hg).mem_nhds ⟨b, hb, hgz.symm⟩)
        obtain ⟨w, ⟨⟨x, hx, hxw⟩, ⟨y, hy, hyw⟩⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
        have : x = y := OnePoint.coe_injective (by rw [hxw, hyw]; exact hwZ)
        exact (disjoint_left.mp hUV hx) (this ▸ hy)

end TopologyByExample.SatL
