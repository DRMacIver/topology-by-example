/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.CompactAvoidance
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Compactness obstructions for Hausdorff biconnected spaces

See the source notes in `notes/connectedness-separation-study/conjecture-5-formalization.md`.

This file was written by Gemini (Google's AI model) and reorganised by Codex (OpenAI's AI model)
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Ordinal Filter

namespace TopologyByExample

section CompactAndLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- In a compact Hausdorff connected space, any closed neighbourhood of `x` avoiding `y`
contains a nondegenerate connected subset containing `x`. -/
private theorem exists_nontrivial_preconnected_of_mem_nhds_closed [T2Space X] [CompactSpace X]
    [PreconnectedSpace X] {x y : X} {F : Set X} (hFc : IsClosed F) (hFx : F ∈ 𝓝 x)
    (hyF : y ∉ F) : ∃ A ⊆ F, IsPreconnected A ∧ ¬A.Subsingleton := by
  let U := Fᶜ
  have hU : IsOpen U := hFc.isOpen_compl
  have hyU : y ∈ U := hyF
  have hx : x ∈ (univ : Set X) \ U := by simpa [U] using mem_of_mem_nhds hFx
  obtain ⟨z, hzC, hzU⟩ := connectedComponentIn_diff_inter_closure_nonempty
    isPreconnected_univ isCompact_univ hU ⟨y, trivial, hyU⟩ hx
  let A := connectedComponentIn ((univ : Set X) \ U) x
  have hAF : A ⊆ F := by
    simpa [A, U] using connectedComponentIn_subset ((univ : Set X) \ U) x
  have hzint : z ∉ interior F := by
    have : closure U = (interior F)ᶜ := closure_compl
    rwa [this] at hzU
  refine ⟨A, hAF, isPreconnected_connectedComponentIn, ?_⟩
  intro hs
  have hzx : z = x := hs hzC (mem_connectedComponentIn hx)
  exact hzint (hzx ▸ mem_interior_iff_mem_nhds.mpr hFx)

/-- Every compact Hausdorff biconnected space has at most one point. -/
theorem subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace [CompactSpace X] [T2Space X]
    [BiconnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨F, hFx, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hxU)
  obtain ⟨G, hGy, hGc, hGV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hyV)
  have hyF : y ∉ F := fun hy ↦ Set.disjoint_left.mp hUV (hFU hy) hyV
  have hxG : x ∉ G := fun hx ↦ Set.disjoint_left.mp hUV hxU (hGV hx)
  obtain ⟨A, hAF, hAc, hAn⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed hFc hFx hyF
  obtain ⟨B, hBG, hBc, hBn⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed hGc hGy hxG
  have hdisj : Disjoint A B := hUV.mono (hAF.trans hFU) (hBG.trans hGV)
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim hAn hBn

/-- A preconnected subset of a biconnected space is biconnected as a subspace. -/
theorem biconnectedSpace_of_isPreconnected [BiconnectedSpace X] {s : Set X}
    (hs : IsPreconnected s) : BiconnectedSpace s where
  isPreconnected_univ := (isPreconnected_iff_preconnectedSpace.mp hs).isPreconnected_univ
  partition_subsingleton a b ha hb hdisj _ := by
    have hdisj' : Disjoint ((↑) '' a : Set X) ((↑) '' b : Set X) :=
      Set.disjoint_image_of_injective Subtype.val_injective hdisj
    rcases BiconnectedSpace.subsingleton_or_subsingleton
        (ha.image Subtype.val continuous_subtypeVal.continuousOn)
        (hb.image Subtype.val continuous_subtypeVal.continuousOn) hdisj' with ha' | hb'
    · left
      intro x hx y hy
      exact Subtype.ext (ha' (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    · right
      intro x hx y hy
      exact Subtype.ext (hb' (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- Every Hausdorff biconnected space is punctiform: every compact subset is totally
disconnected. -/
theorem isTotallyDisconnected_of_isCompact_of_biconnectedSpace [T2Space X] [BiconnectedSpace X]
    {K : Set X} (hK : IsCompact K) : IsTotallyDisconnected K := by
  intro s hsK hsc x hx y hy
  have hclK : closure s ⊆ K := closure_minimal hsK hK.isClosed
  have hclCompact : IsCompact (closure s) := hK.of_isClosed_subset isClosed_closure hclK
  let : CompactSpace (closure s) := isCompact_iff_compactSpace.mp hclCompact
  let : BiconnectedSpace (closure s) := biconnectedSpace_of_isPreconnected hsc.closure
  have hsub : Subsingleton (closure s) :=
    subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  exact congrArg Subtype.val
    (hsub.elim ⟨x, subset_closure hx⟩ ⟨y, subset_closure hy⟩)

/-- Every σ-compact normal Hausdorff biconnected space has at most one point. -/
theorem subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
    [SigmaCompactSpace X] [T2Space X] [NormalSpace X] [BiconnectedSpace X] : Subsingleton X := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  exact CompactAvoidance.subsingleton_of_preconnected_compact_cover K hK
    (fun n ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace (hK n)) hcover

/-- Every weakly locally compact Hausdorff biconnected space has at most one point. -/
theorem subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
    [WeaklyLocallyCompactSpace X] [T2Space X] [BiconnectedSpace X] : Subsingleton X := by
  by_cases hcomp : CompactSpace X
  · exact subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  have : NoncompactSpace X := ⟨fun h ↦ hcomp ⟨h⟩⟩
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : T2Space (OnePoint X) := inferInstance
  have : ConnectedSpace (OnePoint X) := inferInstance
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
  obtain ⟨L, hLc, hLy⟩ := exists_compact_mem_nhds y
  obtain ⟨F, hFx, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem (hU.mem_nhds hxU) hKx)
  obtain ⟨G, hGy, hGc, hGV⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem (hV.mem_nhds hyV) hLy)
  have hFcomp : IsCompact F := hKc.of_isClosed_subset hFc (hFU.trans inter_subset_right)
  have hGcomp : IsCompact G := hLc.of_isClosed_subset hGc (hGV.trans inter_subset_right)
  have hFimg_closed : IsClosed (((↑) : X → OnePoint X) '' F) :=
    (OnePoint.isClosed_image_coe).mpr ⟨hFc, hFcomp⟩
  have hGimg_closed : IsClosed (((↑) : X → OnePoint X) '' G) :=
    (OnePoint.isClosed_image_coe).mpr ⟨hGc, hGcomp⟩
  have hFimg_nhds : (((↑) : X → OnePoint X) '' F) ∈ 𝓝 (x : OnePoint X) := by
    rw [OnePoint.nhds_coe_eq]
    exact Filter.image_mem_map hFx
  have hGimg_nhds : (((↑) : X → OnePoint X) '' G) ∈ 𝓝 (y : OnePoint X) := by
    rw [OnePoint.nhds_coe_eq]
    exact Filter.image_mem_map hGy
  obtain ⟨A', hA'F, hA'c, hA'n⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed
    hFimg_closed hFimg_nhds OnePoint.infty_notMem_image_coe
  obtain ⟨B', hB'G, hB'c, hB'n⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed
    hGimg_closed hGimg_nhds OnePoint.infty_notMem_image_coe
  let A : Set X := ((↑) : X → OnePoint X) ⁻¹' A'
  let B : Set X := ((↑) : X → OnePoint X) ⁻¹' B'
  have hAimg : ((↑) : X → OnePoint X) '' A = A' := by
    apply image_preimage_eq_of_subset
    exact hA'F.trans (image_subset_range _ _)
  have hBimg : ((↑) : X → OnePoint X) '' B = B' := by
    apply image_preimage_eq_of_subset
    exact hB'G.trans (image_subset_range _ _)
  have hAc : IsPreconnected A := by
    rw [← OnePoint.isOpenEmbedding_coe.isInducing.isPreconnected_image, hAimg]
    exact hA'c
  have hBc : IsPreconnected B := by
    rw [← OnePoint.isOpenEmbedding_coe.isInducing.isPreconnected_image, hBimg]
    exact hB'c
  have hAn : ¬A.Subsingleton := fun hs ↦ hA'n (hAimg ▸ hs.image _)
  have hBn : ¬B.Subsingleton := fun hs ↦ hB'n (hBimg ▸ hs.image _)
  have hAF : A ⊆ F := fun z hz ↦ by
    obtain ⟨w, hwF, hwe⟩ := hA'F hz
    exact OnePoint.coe_injective hwe ▸ hwF
  have hBG : B ⊆ G := fun z hz ↦ by
    obtain ⟨w, hwG, hwe⟩ := hB'G hz
    exact OnePoint.coe_injective hwe ▸ hwG
  have hdisj : Disjoint A B :=
    hUV.mono (hAF.trans (hFU.trans inter_subset_left)) (hBG.trans (hGV.trans inter_subset_left))
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim hAn hBn

end CompactAndLocallyCompact

end TopologyByExample
