/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Blocks
public import TopologyByExample.Theorems.JacksonMauldin.Kernel
public import TopologyByExample.Theorems.MarkedSheetsSections

/-!
# Dimension bounds for the compact family and its rectangles

The whole compactum lies in a product of a square with a
zero-dimensional space. Conversely, one of the closed bands in
each section is homeomorphic to the square. We also record why a
zero-dimensional closed set is totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory
open PolishSpaces
open scoped unitInterval

theorem dim_zero_totally_disconnected {X : Type*} [TopologicalSpace X] [T1Space X]
    {D : Set X} (hd : CoveringDimLe D 0) : IsTotallyDisconnected D := by
  apply totallyDisconnectedSpace_subtype_iff.mp
  apply totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr
  intro x
  by_contra hn
  have : Nontrivial (connectedComponent x) :=
    nontrivial_coe_sort.mpr (not_subsingleton_iff.mp hn)
  have : PreconnectedSpace (connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  exact MarkedSheets.not_coveringDimLe_zero (X := connectedComponent x)
    (coveringDimLe_of_isClosedEmbedding isClosed_connectedComponent.isClosedEmbedding_subtypeVal hd)

/-- All sections taken together still have dimension at most two. -/
theorem carrier_upper : CoveringDimLe carrier 2 := by
  let _ : MetricSpace carrier := TopologicalSpace.metrizableSpaceMetric _
  have : CompactSpace carrier := isCompact_iff_compactSpace.mp carrier_compact
  let x (p : carrier) : I := ⟨p.val.2.1, p.property.1.1⟩
  let y (p : carrier) : I := ⟨p.val.2.2, p.property.1.2⟩
  let f (p : carrier) : (Fin 2 → I) × Cantor :=
    ((fun i : Fin 2 ↦ Fin.cases (x p) (fun _ ↦ y p) i), p.val.1)
  have hf : Continuous f := by
    refine Continuous.prodMk (continuous_pi fun i ↦ ?_) continuous_subtypeVal.fst
    fin_cases i
    · exact continuous_subtypeVal.snd.fst.subtype_mk _
    · exact continuous_subtypeVal.snd.snd.subtype_mk _
  have hi : Injective f := by
    intro p q he
    have hc := congrArg Prod.fst he
    exact Subtype.ext (Prod.ext (congrArg Prod.snd he) (Prod.ext
      (congrArg Subtype.val (congrFun hc 0)) (congrArg Subtype.val (congrFun hc 1))))
  exact MarkedSheets.coveringDimLe_cube (hf.isClosedEmbedding hi).isInducing

/-- The rectangle is homeomorphic to the unit square. -/
def rectHomeo (n : ℕ) (J : Band) : rect n J ≃ₜ (I × I) :=
  (_root_.Homeomorph.Set.prod _ _).trans
    ((iccHomeoI _ _ (edge_lt n)).prodCongr (iccHomeoI _ _ J.lt))

theorem rect_lower (n : ℕ) (J : Band) : ¬CoveringDimLe (rect n J) 1 :=
  fun h ↦ not_dimAtMostOneSpace_unitInterval_sq
    ⟨Homeomorph.coveringDimLe_of_homeomorph (rectHomeo n J) h⟩

theorem body_lower (z : Cantor) : ¬CoveringDimLe (body z) 1 := by
  intro h
  have hs : band [] 0 ⊆ body z := (band_in z [] 0).trans subset_closure
  have hc : IsCompact (band [] 0) := isCompact_Icc.prod isCompact_Icc
  have : CompactSpace (band [] 0) := isCompact_iff_compactSpace.mp hc
  exact rect_lower _ _ (coveringDimLe_of_isClosedEmbedding
    ((continuous_inclusion hs).isClosedEmbedding (inclusion_injective hs)) h)

end TopologyByExample.JacksonMauldin
