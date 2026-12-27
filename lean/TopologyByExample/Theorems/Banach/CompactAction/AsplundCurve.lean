/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Basic
import Mathlib.Analysis.Normed.Module.WeakDual

/-!
# Weak-star continuous maps from second-countable spaces

A countable family of test vectors suffices to witness all norm distances
between values of a weak-star continuous map from a second-countable
space. For the dual of an Asplund space this implies that every such map
has norm-separable image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace X] [SecondCountableTopology X] {f : X → StrongDual ℝ E}

/-- Restriction to a separable subspace can preserve all distances between
values of a weak-star continuous map from a second-countable space. -/
theorem exists_isometry_restriction (hf : ∀ v, Continuous fun x ↦ f x v) :
    ∃ W : Submodule ℝ E, IsClosed (W : Set E) ∧ SeparableSpace W ∧
      Isometry (fun y : range f ↦ y.val.comp W.subtypeL) := by
  let U (v : E) := {p : (X × X) × ℝ | p.2 * ‖v‖ < ‖f p.1.1 v - f p.1.2 v‖}
  have hu (v : E) : IsOpen (U v) :=
    isOpen_lt (continuous_snd.mul continuous_const)
      (((hf v).comp continuous_fst.fst).sub ((hf v).comp continuous_fst.snd)).norm
  obtain ⟨s, hs, he⟩ := isOpen_iUnion_countable U hu
  let W := (Submodule.span ℝ s).topologicalClosure
  refine ⟨W, Submodule.isClosed_topologicalClosure _,
    (hs.isSeparable.span (R := ℝ)).closure.separableSpace, isometry_iff_dist_eq.mpr ?_⟩
  rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩
  rw [Subtype.dist_eq, dist_eq_norm, dist_eq_norm]
  let d := f x - f y
  change ‖d.comp W.subtypeL‖ = ‖d‖
  apply le_antisymm (ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
    (fun v ↦ d.le_opNorm v.val))
  apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
  intro v
  by_contra! h
  have hm : ((x, y), ‖d.comp W.subtypeL‖) ∈ ⋃ i, U i := mem_iUnion.mpr ⟨v, h⟩
  rw [← he] at hm
  obtain ⟨w, hw, hlt⟩ := mem_iUnion₂.mp hm
  let w' : W := ⟨w, (Submodule.span ℝ s).le_topologicalClosure (Submodule.subset_span hw)⟩
  exact (not_lt_of_ge ((d.comp W.subtypeL).le_opNorm w')) hlt

/-- Weak-star continuous images of second-countable spaces in the dual
of an Asplund space are norm separable. -/
theorem IsAsplund.isSeparable_weakStar_range (hE : IsAsplund E)
    (hf : ∀ v, Continuous fun x ↦ f x v) : IsSeparable (range f) := by
  obtain ⟨W, hc, hs, hi⟩ := exists_isometry_restriction hf
  have := hE W hc hs
  have := hi.isEmbedding.secondCountableTopology
  exact IsSeparable.of_subtype _

end TopologyByExample.Banach
