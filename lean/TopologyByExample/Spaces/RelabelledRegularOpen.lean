/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RelabelledBlocks
import all TopologyByExample.Spaces.InjectiveMADCompact

/-!
# Regular open sets at infinity in a labelled family

When a regular open neighbourhood of infinity omits the label of a block,
its complement meets that block infinitely. One completed block already
contains infinitely many labels, so regular opens do not form a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RelabelledBlocks

open InjectiveMAD (Block)

/-- A regular open neighbourhood of infinity omits only finitely many labels. -/
theorem finite_missing_labels {f : Labels} {V : Set (OnePoint (Space f))}
    (hv : IsRegularOpen V) (hi : OnePoint.infty ∈ V) :
    {A : Block | (label f A : OnePoint (Space f)) ∉ V}.Finite := by
  let i : Space f → OnePoint (Space f) := (↑)
  let U := i ⁻¹' V
  have ho : IsOpen V := (isRegularOpen_iff.mp hv) ▸ isOpen_interior
  have hu : IsOpen U := ho.preimage OnePoint.continuous_coe
  have hk : IsCompact Uᶜ := ((OnePoint.isOpen_iff_of_mem hi).mp ho).2
  apply (finite_support hk).subset
  intro A ha
  by_contra hn
  have hf : (block f A \ U).Finite := not_infinite.mp hn
  have hcl : i (label f A) ∈ closure V := by
    apply mem_closure_iff.mpr
    intro W hw hm
    have hw' : IsOpen (i ⁻¹' W) := hw.preimage OnePoint.continuous_coe
    obtain ⟨y, hy, hy'⟩ := (show (block f A).Infinite from
      InjectiveMAD.infinite_block A).exists_notMem_finite (hf.union (hw' A hm))
    exact ⟨i y, by_contra fun h ↦ hy' (Or.inr ⟨hy, h⟩),
      by_contra fun h ↦ hy' (Or.inl ⟨hy, h⟩)⟩
  have h : IsOpen (insert (label f A) U) := by
    intro B hb
    have hB : (block f B \ U).Finite := by
      rcases hb with he | hm
      · rw [label_injective f he]
        exact hf
      exact hu B hm
    exact hB.subset (sdiff_subset_sdiff_right (subset_insert _ _))
  have hs : i '' insert (label f A) U ⊆ closure V := by
    rintro _ ⟨y, he | hm, rfl⟩
    · rw [he]
      exact hcl
    exact subset_closure hm
  have hsub := interior_maximal hs (OnePoint.isOpenMap_coe _ h)
  rw [isRegularOpen_iff.mp hv] at hsub
  exact ha (hsub (mem_image_of_mem _ (mem_insert _ _)))

/-- No injective labelling gives a semiregular compactification. -/
theorem not_semiregular (f : Labels) : ¬ SemiregularSpace (OnePoint (Space f)) := by
  intro h
  let i : Space f → OnePoint (Space f) := (↑)
  have hl := InjectiveMAD.infinite_blocks.image (label_injective f).injOn
  obtain ⟨B, hb⟩ := InjectiveMAD.meets_infinite hl
  let K := insert (label f B) (block f B)
  have hk : IsCompact K := by
    simpa only [Subtype.range_coe] using (tendsto_block f B).isCompact_insert_range_of_cofinite
  have ho : IsOpen (i '' K)ᶜ :=
    OnePoint.isOpen_compl_image_coe.mpr ⟨KCSpace.isClosed_of_isCompact _ hk, hk⟩
  obtain ⟨V, hv, hi, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show OnePoint.infty ∈ (i '' K)ᶜ from OnePoint.infty_notMem_image_coe) ho
  apply hb
  refine ((finite_missing_labels hv hi).image (label f)).subset ?_
  rintro _ ⟨hy, A, _, rfl⟩
  exact ⟨A, fun hx ↦ hs hx (mem_image_of_mem i (Or.inr hy)), rfl⟩

end TopologyByExample.RelabelledBlocks

/-- The original enumeration code is one such labelling. -/
theorem TopologyByExample.InjectiveMAD.not_semiregular :
    ¬ SemiregularSpace TopologyByExample.InjectiveMAD.Compactification :=
  TopologyByExample.RelabelledBlocks.not_semiregular
    ⟨TopologyByExample.InjectiveMAD.label, TopologyByExample.InjectiveMAD.label_injective⟩
