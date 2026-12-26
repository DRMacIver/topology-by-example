/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCharts
public import TopologyByExample.Spaces.PrueferHalfPlaneCovers
import all TopologyByExample.Spaces.PrueferHalfPlaneCovers

/-!
# Covering arbitrary subspaces of the Prüfer half-plane

The boundary and closed positive-height layers are metrizable, and this
remains true after intersecting with any subspace. The upper half-plane
alone rules out pseudocompactness and countable dispersion for P_A.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace Cardinal
open OpenProblems.Solutions.Sweep30E1 PruferHalf

private theorem preimage_meta {X : Type} [TopologicalSpace X] {e : X → PruferHalf}
    (he : IsEmbedding e) {S : Set PruferHalf} (h : MetrizableSpace S) :
    CountablyMetacompactSpace (e ⁻¹' S) := by
  have hm : MapsTo e (e ⁻¹' S) S := fun _ hx ↦ hx
  have := (he.restrict hm).metrizableSpace
  infer_instance

/-- Every space embedding in the full Prüfer half-plane is countably metacompact. -/
theorem countablyMetacompact_of_embedding {X : Type} [TopologicalSpace X]
    {e : X → PruferHalf} (he : IsEmbedding e) : CountablyMetacompactSpace X := by
  let C (k : ℕ) : Set PruferHalf :=
    Nat.casesOn k (range boundary) fun n ↦ height ⁻¹' Ici (1 / ((n : ℝ) + 1))
  have hc (k : ℕ) : IsClosed (C k) := by
    cases k
    · exact isClosedEmbedding_boundary.isClosed_range
    exact isClosed_Ici.preimage continuous_height
  refine countablyMetacompactSpace_of_countable_closed_cover (fun k ↦ e ⁻¹' C k)
    (fun k ↦ (hc k).preimage he.continuous) ?_ fun k ↦ preimage_meta he ?_
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    suffices ∀ p, ∃ k, p ∈ C k from this (e x)
    rintro (⟨x, y, hy⟩ | ⟨a, u⟩)
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hy
      exact ⟨n + 1, hn.le⟩
    exact ⟨0, ⟨a, u⟩, rfl⟩
  cases k with
  | zero =>
    have : MetrizableSpace (Σ _ : ℝ, ℝ) := inferInstance
    exact isClosedEmbedding_boundary.isEmbedding.toHomeomorph.symm.isEmbedding.metrizableSpace
  | succ n => exact metrizableSpace_layer (Nat.one_div_pos_of_nat (α := ℝ) (n := n))

/-- In particular the partially Prüferised surfaces are countably metacompact. -/
theorem countablyMetacompact (A : Set ℝ) : CountablyMetacompactSpace (Space A) :=
  countablyMetacompact_of_embedding IsEmbedding.subtypeVal

/-- Height gives an unbounded continuous real function. -/
theorem not_pseudocompact (A : Set ℝ) : ¬PseudocompactSpace (Space A) := by
  intro h
  let f : C(Space A, ℝ) := ⟨height ∘ Subtype.val, continuous_height.comp continuous_subtypeVal⟩
  obtain ⟨m, hm⟩ := (h.bddAbove_and_bddBelow_range f).1
  have hp : 0 < |m| + 1 := by positivity
  have hle : |m| + 1 ≤ m := hm (mem_range_self (sky A (0, ⟨|m| + 1, hp⟩)))
  linarith [le_abs_self m]

/-- Horizontal lines prevent a countable set from dispersing the surface. -/
theorem not_dispersion (A : Set ℝ) : ¬HasCountableDispersionSet (Space A) := by
  have : Uncountable (Ioi (0 : ℝ)) :=
    aleph0_lt_mk_iff.mp (by rw [mk_Ioi_real]; exact aleph0_lt_continuum)
  let f (y : Ioi (0 : ℝ)) (x : ℝ) := sky A (x, y)
  have hf (y) : Continuous (f y) :=
    (isOpenEmbedding_sky A).continuous.comp (continuous_id.prodMk continuous_const)
  refine TailCleanupMainClosures.not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun y ↦ range (f y)) (fun y z hyz ↦ ?_) (fun y ↦ isPreconnected_range (hf y)) ?_
  · apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨u, hu⟩
    exact hyz (congrArg Prod.snd ((isOpenEmbedding_sky A).injective hu)).symm
  intro y h
  have he : f y 0 = f y 1 := h (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrArg Prod.fst ((isOpenEmbedding_sky A).injective he))

end TopologyByExample.Pruefer
