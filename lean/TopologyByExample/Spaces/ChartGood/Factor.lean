/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Collapse
public import TopologyByExample.Theorems.ChartGood.Stability

/-!
# Continuous maps from Good’s surface factor through a plane

For every map into a Hausdorff space with a Gδ diagonal choose a
band beyond the horizontal stabilization point. The map is unchanged
by collapsing at this band. Density gives this identity even on the
inserted intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] {f : D.Space → Y}

include H

/-- The original strip has a uniform horizontal stabilization point. -/
theorem Model.stable (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ s : OpenLongRay, ∀ x y, s ≤ x → s ≤ y → ∀ t,
      f (inside D (x, t)) = f (inside D (y, t)) :=
  stable_prod (fun _ ↦ OpenLongRay.bddAbove_of_countable) (hf.comp H.strip.continuous) hd

/-- The prescribed map is unchanged by collapsing beyond its
stabilization point. -/
theorem Model.invariant (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ B : Band, f ∘ B.collapse = f := by
  obtain ⟨s, hs⟩ := H.stable hf hd
  obtain ⟨B, hb⟩ := Band.beyond s
  refine ⟨B, H.dense.equalizer (hf.comp (B.continuous_collapse H)) hf ?_⟩
  funext p
  simp only [comp_apply]
  unfold Band.collapse
  split
  · rfl
  next h =>
    have hsp : s ≤ p.1 := (hb.trans (lt_of_not_ge h)).le
    split
    · rw [Band.slide, dite_eq_left (show alt (inside D p) ∈ Ioo (0 : ℝ) 1 from p.2.property)]
      exact hs _ p.1 (hb.trans_le (B.travel_mem _).1).le hsp p.2
    change f (line D B.stop p.2.val) = _
    rw [line_inside]
    exact hs _ p.1 ((hb.trans B.ordered).trans B.after).le hsp p.2

/-- Every continuous map to a Hausdorff space with a Gδ diagonal
factors through its restriction to one open plane stage. -/
theorem Model.factor (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ (p : ℝ × ℝ → D.Space) (q : D.Space → ℝ × ℝ),
      IsOpenEmbedding p ∧ Continuous q ∧ f ∘ p ∘ q = f := by
  obtain ⟨B, he⟩ := H.invariant hf hd
  let a := B.stop.val
  let r (x : D.Space) : D.Stage a := ⟨B.collapse x, B.bounded x⟩
  have hi := D.unionData.isOpenEmbedding_inclusion a
  have hr : Continuous r := hi.isInducing.continuous_iff.mpr (B.continuous_collapse H)
  let e := D.planeChart a
  refine ⟨D.unionData.inclusion a ∘ e.symm, e ∘ r, hi.comp e.symm.isOpenEmbedding,
    e.continuous.comp hr, ?_⟩
  funext x
  simp only [comp_apply, Homeomorph.symm_apply_apply]
  exact congrFun he x

/-- Every continuous image with a Hausdorff Gδ diagonal is σ-compact. -/
theorem Model.sigmaCompact (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    IsSigmaCompact (range f) := by
  obtain ⟨p, q, hp, -, he⟩ := H.factor hf hd
  have hr : range (f ∘ p) = range f := by
    refine Subset.antisymm (range_comp_subset_range _ _) ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨q x, congrFun he x⟩
  rw [← hr]
  exact isSigmaCompact_range (hf.comp hp.continuous)

end TopologyByExample.ChartGood
