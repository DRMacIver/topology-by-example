/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProper
public import TopologyByExample.Spaces.FilterTree

/-!
# The ideal dual to a free filter on a countable set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

open FilterTree

variable {D : Type} [Countable D] {F : Filter D}

/-- The dual ideal of a filter admitting no sequence. -/
def dual (F : Filter D) (h : NoLimit F) : System D where
  Small A := Aᶜ ∈ F
  empty := by simp
  single d := h.ne d
  mono h he := mem_of_superset he (compl_subset_compl.mpr h)
  union h he := by rw [compl_union]; exact inter_mem h he
  countable _ := to_countable _

variable (h : NoLimit F)

theorem dual_proper [F.NeBot] : ¬(dual F h).Small univ := by
  change (univ : Set D)ᶜ ∉ F
  simp

theorem dual_tall : (dual F h).Tall := by
  apply (dual F h).tall_iff.mpr
  intro B hb
  by_contra hi
  let f := (show B.Infinite from hi).natEmbedding
  let x (n) := (f n).val
  have hx : Injective x := Subtype.val_injective.comp f.injective
  have ho : (dual F h).Orthogonal (range x) := fun A ha ↦ (hb A ha).subset
    (inter_subset_inter_left _ (range_subset_iff.mpr fun n ↦ (f n).property))
  have ht := (dual F h).converges.mp (((dual F h).tendsto_iff hx).mpr ho)
  apply h x
  refine tendsto_def.mpr fun U hu ↦ ?_
  have hm : (dual F h).Small Uᶜ := by
    change Uᶜᶜ ∈ F
    rwa [compl_compl]
  exact (ht _ hm).mono fun _ hz ↦ not_not.mp hz

end TopologyByExample.IdealPoint
