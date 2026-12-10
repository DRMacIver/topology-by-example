/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.FpfArms

/-!
# A fixed-point-free self-map of the Sobolewski continuum

We assemble a continuous self-map without fixed points of the concrete model `SobX` of the
continuum of M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum without the
fixed point property*, Fund. Math. 228 (2015), 81–86; read in full).
The mechanism (shift of the pages along the accordion, exchange of the limit segments, the 5-od
sent through its centre) is that of the paper; the model in `ℝ⁴` with bridges in place of the
paper's identifications, and all formulas, are the agents' own.

The map `G : ℝ⁴ → ℝ⁴` is pasted from four pieces, each closed in `ℝ⁴`: the 5-od (`GP`), the even
and the odd bridges (`GBe`, `GBo`) and the pages with the limit segments (`G1`). The pieces agree
where they meet, so `G` is continuous on their union, which contains the continuum; on each piece
`G` maps into the continuum and has no fixed point.

## Main result

* `exists_fixedPointFree_SobX`: there is a continuous map `SobX → SobX` without fixed points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Fpf

/-- The self-map of `ℝ⁴` restricting to the fixed-point-free self-map of the continuum. -/
noncomputable def G (y : E4) : E4 := by
  classical
  exact if y ∈ fiveOd then GP y else if y ∈ pieceBe then GBe y else
    if y ∈ pieceBo then GBo y else G1 y

private theorem fiveOd_not_pieceBe {y : E4} (h1 : y ∈ fiveOd) (h2 : y ∈ pieceBe) : False := by
  have := fiveOd_snd h1; rw [pieceBe_snd h2] at this; norm_num at this

private theorem fiveOd_not_pieceBo {y : E4} (h1 : y ∈ fiveOd) (h2 : y ∈ pieceBo) : False := by
  have := fiveOd_snd h1; rw [pieceBo_snd h2] at this; norm_num at this

private theorem G_fiveOd {y : E4} (h : y ∈ fiveOd) : G y = GP y := by simp [G, h]

private theorem G_pieceBe {y : E4} (h : y ∈ pieceBe) : G y = GBe y := by
  have h0 : y ∉ fiveOd := fun h' ↦ fiveOd_not_pieceBe h' h
  simp [G, h0, h]

private theorem G_pieceBo {y : E4} (h : y ∈ pieceBo) : G y = GBo y := by
  have h0 : y ∉ fiveOd := fun h' ↦ fiveOd_not_pieceBo h' h
  have h1 : y ∉ pieceBe := fun h' ↦ pieceBe_pieceBo h' h
  simp [G, h0, h1, h]

private theorem G_pieceF {y : E4} (h : y ∈ pieceF) : G y = G1 y := by
  by_cases h0 : y ∈ fiveOd
  · rw [G_fiveOd h0, GP_eq_G1 h0 h]
  by_cases h1 : y ∈ pieceBe
  · rw [G_pieceBe h1, GBe_eq_G1 h1 h]
  by_cases h2 : y ∈ pieceBo
  · rw [G_pieceBo h2, GBo_eq_G1 h2 h]
  simp [G, h0, h1, h2]

/-- The union of the four pieces. -/
noncomputable def pieces : Set E4 := fiveOd ∪ pieceBe ∪ pieceBo ∪ pieceF

private theorem Xset_subset_pieces : Xset ⊆ pieces := by
  intro y hy
  rcases hy with (((hI | hI') | hL) | hB) | hP
  · exact Or.inr (by rw [pieceF, Fmap_image_Kset]; exact Or.inl (Or.inl hI))
  · exact Or.inr (by rw [pieceF, Fmap_image_Kset]; exact Or.inl (Or.inr hI'))
  · exact Or.inr (by rw [pieceF, Fmap_image_Kset]; exact Or.inr hL)
  · obtain ⟨k, hk⟩ := mem_iUnion.1 hB
    rcases bridge_subset k hk with h | h
    · exact Or.inl (Or.inl (Or.inr h))
    · exact Or.inl (Or.inr h)
  · exact Or.inl (Or.inl (Or.inl hP))

private theorem continuousOn_G : ContinuousOn G pieces := by
  have hP : ContinuousOn G fiveOd := continuousOn_GP.congr fun _ h ↦ G_fiveOd h
  have hBe : ContinuousOn G pieceBe := continuousOn_GBe.congr fun _ h ↦ G_pieceBe h
  have hBo : ContinuousOn G pieceBo := continuousOn_GBo.congr fun _ h ↦ G_pieceBo h
  have hF : ContinuousOn G pieceF := continuousOn_G1.congr fun _ h ↦ G_pieceF h
  exact ((hP.union_of_isClosed hBe isClosed_fiveOd isClosed_pieceBe).union_of_isClosed hBo
    (isClosed_fiveOd.union isClosed_pieceBe) isClosed_pieceBo).union_of_isClosed hF
    ((isClosed_fiveOd.union isClosed_pieceBe).union isClosed_pieceBo) isClosed_pieceF

private theorem G_mem_ne {y : E4} (hy : y ∈ pieces) : G y ∈ Xset ∧ G y ≠ y := by
  rcases hy with ((hP | hBe) | hBo) | hF
  · rw [G_fiveOd hP]; exact GP_mem_ne hP
  · rw [G_pieceBe hBe]; exact GBe_mem_ne hBe
  · rw [G_pieceBo hBo]; exact GBo_mem_ne hBo
  · rw [G_pieceF hF]; exact G1_mem_ne hF

end Fpf

open Fpf in
/-- The model `SobX` of Sobolewski's continuum admits a continuous self-map without fixed
points. -/
theorem exists_fixedPointFree_SobX : ∃ g : SobX → SobX, Continuous g ∧ ∀ x, g x ≠ x :=
  ⟨fun x ↦ ⟨G x, (G_mem_ne (Xset_subset_pieces x.property)).1⟩,
    (continuousOn_G.mono Xset_subset_pieces).domRestrict.subtype_mk _,
    fun x h ↦ (G_mem_ne (Xset_subset_pieces x.property)).2 (congrArg Subtype.val h)⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
