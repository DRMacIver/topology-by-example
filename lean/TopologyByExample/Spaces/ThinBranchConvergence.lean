/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPHeights
public import TopologyByExample.Spaces.RankedPRows

/-!
# Closure by transfinite sequences of countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} {F : Set (Set I)}

/-- The earlier stages form a countable set at every countable ordinal. -/
theorem earlier (f : Set I → Set I)
    (hf : ∀ S : Set I, S.Countable → (f S).Countable) (r : OmegaOne) :
    (before f r).Countable := by
  induction r using WellFoundedLT.induction with
  | ind r ih =>
    have : Countable (Iio r) := (OmegaOne.countable_Iio r).to_subtype
    apply countable_iUnion
    intro s
    rw [stage_eq]
    exact (ih s.val s.property).union (hf _ (ih s.val s.property))

/-- No hypotheses on the family beyond countability of each support. -/
theorem convergence (hc : ∀ x : Row F, x.val.Countable) {D : Set (Row F)} {x : Row F}
    (h : x ∈ closure D) :
    ∃ u : OmegaOne → Row F, (∀ a, u a ∈ D) ∧ Tendsto u atTop (𝓝 x) := by
  obtain ⟨d, _, hd⟩ := mem_closure_iff.mp h _ isOpen_univ (mem_univ _)
  have : Nonempty D := ⟨⟨d, hd⟩⟩
  have hmatch (S : Set I) (hs : S.Countable) :
      ∃ d : D, Agree d.val.val x.val S := by
    obtain ⟨d, hd, hm⟩ := mem_closure_iff.mp h _ (box_clopen x hs).isOpen mem_box
    exact ⟨⟨d, hm⟩, hd⟩
  choose! g hg using hmatch
  let f (S : Set I) := (g S).val.val ∪ x.val
  let M := ⋃ a : OmegaOne, stage f a
  let u (a : OmegaOne) := (g (before f a)).val
  refine ⟨u, fun a ↦ (g _).property, tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨K, hk, hs⟩ := basic hu
  have : Countable ↥(K ∩ M) := (hk.mono inter_subset_left).to_subtype
  obtain ⟨r, hr⟩ := stage_capture (show K ∩ M ⊆ M from inter_subset_right) bound_countable
  refine mem_of_superset (eventually_gt_atTop r) fun a ha ↦ hs ?_
  have he := hg _ (earlier f (fun _ _ ↦ (hc _).union (hc _)) a)
  have hm : (u a).val ∪ x.val ⊆ M := by
    apply Subset.trans _ (subset_iUnion (stage f) a)
    rw [stage_eq]
    exact subset_union_right
  intro i hi
  have hit (him : i ∈ M) := he i (stage_prior ha (by
    rw [stage_eq]
    exact Or.inl (hr ⟨hi, him⟩)))
  exact ⟨fun h' ↦ (hit (hm (Or.inl h'))).mp h', fun h' ↦ (hit (hm (Or.inr h'))).mpr h'⟩

end TopologyByExample.ThinBranch
