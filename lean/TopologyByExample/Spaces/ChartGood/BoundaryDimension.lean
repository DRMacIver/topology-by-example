/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Dimension
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.FinCases

/-!
# The attached intervals have covering dimension one

Extend a finite family of functions by Tietze and compress at a
band where the extension has stabilized. The compressed edge fits
inside one plane stage. There the two zero-dimensional pieces give
the required bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

open ChartDimension PolishSpaces

/-- Points in the upper edge stay in that edge under the collapse. -/
theorem Band.preserves_boundary (B : Band) {p : D.Space} (hp : p ∈ boundary D) :
    B.collapse p ∈ boundary D := by
  rw [boundary_eq] at hp ⊢
  change alt p = 1 at hp
  change alt (B.collapse p) = 1
  unfold Band.collapse
  split
  · exact hp
  split
  · rw [Band.slide, dite_eq_right (by rw [hp]; simp)]
    rfl
  rw [hp, line, dite_eq_right (by simp)]
  rfl

include H

private theorem bounded_dimension (A : Set (boundary D)) (a : Index)
    (ha : ∀ p ∈ A, p.val ∈ stage a) : CoveringDimLe A 1 := by
  let u (x : A) : D.Stage a := ⟨x.val.val, ha x.val x.property⟩
  have hu : IsEmbedding u :=
    (D.unionData.isOpenEmbedding_inclusion a).isEmbedding.of_comp_iff.mp
      (show IsEmbedding ((Subtype.val : boundary D → D.Space) ∘
        (Subtype.val : A → boundary D)) from IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have he := (D.planeChart a).isEmbedding.comp hu
  have := he.secondCountableTopology
  have := he.metrizableSpace
  obtain ⟨S, hs, ht⟩ := H.boundary_pieces
  have hp : Pieces (boundary D) 2 := by
    refine ⟨![S, Sᶜ], fun i ↦ ?_, fun x ↦ ?_⟩
    · fin_cases i
      exacts [hs, ht]
    by_cases hx : x ∈ S
    · exact ⟨0, hx⟩
    exact ⟨1, hx⟩
  obtain ⟨V, hv, hc⟩ := hp.pull
    (show IsEmbedding (Subtype.val : A → boundary D) from IsEmbedding.subtypeVal)
  exact dimension_of_pieces V hv hc

/-- The attached intervals form a closed subspace of covering
dimension at most one. -/
theorem Model.boundary_one [NormalSpace D.Space] : CoveringDimLe (boundary D) 1 := by
  have hc := H.boundary_closed.1.isClosedEmbedding_subtypeVal
  have := hc.normalSpace
  refine dimension_of_factor.{0, 0} fun m f hf ↦ ?_
  let v : C(boundary D, Fin m → ℝ) := ⟨f, hf⟩
  obtain ⟨g, hg⟩ := v.exists_extension' hc
  obtain ⟨B, he⟩ := H.invariant g.continuous isClosed_diagonal.isGδ
  let A := {p : boundary D | p.val ∈ stage B.stop.val}
  let q (x : boundary D) : A :=
    ⟨⟨B.collapse x.val, B.preserves_boundary x.property⟩, B.bounded x.val⟩
  have hq : Continuous q :=
    (((B.continuous_collapse H).comp continuous_subtypeVal).subtype_mk _).subtype_mk _
  have he' (p : boundary D) : g p.val = f p := congrFun hg p
  refine ⟨A, inferInstance, bounded_dimension H A B.stop.val (fun _ h ↦ h),
    q, f ∘ Subtype.val, hq, hf.comp continuous_subtypeVal, ?_, range_comp_subset_range _ _⟩
  funext x
  exact ((he' (q x).val).symm.trans (congrFun he x.val)).trans (he' x)

/-- A single attached interval prevents covering dimension zero. -/
theorem Model.boundary_positive : ¬ CoveringDimLe (boundary D) 0 := by
  let a : PositiveIndex := ⟨next zero, lt_next zero⟩
  let g (t : Fibre) : boundary D := ⟨edge D a t, by rw [boundary_eq]; rfl⟩
  have hg : Continuous g := (H.fibre a).continuous.subtype_mk _
  let t : Fibre := ⟨1 / 2, by norm_num, by norm_num⟩
  have hne : g icoZero ≠ g t := by
    intro h
    have he := congrArg Subtype.val ((H.fibre a).injective (congrArg Subtype.val h))
    exact (by norm_num : (0 : ℝ) ≠ 1 / 2) he
  intro h
  have : PreconnectedSpace Fibre := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ico
  obtain ⟨A, ha, hs, ht⟩ := split_zero h (isClosed_singleton (x := g icoZero))
    (isClosed_singleton (x := g t)) (disjoint_singleton.mpr hne)
  have he := (ha.preimage hg).eq_univ ⟨icoZero, hs (mem_singleton _)⟩
  exact ht (mem_singleton _) (he.symm.subset (mem_univ t))

end TopologyByExample.ChartGood
