/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.BinaryCodes

/-!
# Finite prescriptions of integer labels

Every node extends through any finite set of coordinates
with specified labels, provided the labels below the node
are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

open Order

variable {f : Ω → Row} {u v : Node}

/-- Read the label of a row at a binary tree coordinate. -/
def label (f : Ω → Row) (u : Node) (i : OmegaOne) := f u.1 u.2 (levels.symm i)

/-- The labels already decided at a node remain fixed on all extensions. -/
theorem label_eq (h : Le f u v) {i : OmegaOne} (hi : i < levels u.1) :
    label f v i = label f u i :=
  h.2 _ (levels.symm_apply_lt.mpr hi)

/-- Extend a row to the level immediately after a given coordinate,
setting that coordinate as requested. -/
theorem set_label (hf : Free f) (u : Node) (i : OmegaOne) (h : levels u.1 ≤ i) (k : ℤ) :
    ∃ v, Le f u v ∧ levels v.1 = succ i ∧ label f v i = k := by
  obtain ⟨x,⟨n,hn⟩,hu⟩ := hf.exists_inTree u (levels.symm i)
  have h₀ : Le f u (levels.symm i,n) := hu.le hn (levels.le_symm_apply.mpr h)
  obtain ⟨a,m,ha,hm,hk⟩ := hf.split (levels.symm i) n k
  have h₁ : Le f u (a,m) := h₀.trans ⟨ha.le,hm⟩
  have hb := levels.symm_apply_le.mpr (succ_le_of_lt (levels.symm_apply_lt.mp ha))
  obtain ⟨r,hr⟩ := hf.mono (inTree_row a m) hb
  have hi : levels.symm i < levels.symm (succ i) := levels.symm.strictMono (lt_succ _)
  refine ⟨(levels.symm (succ i),r),h₁.2.le hr (h₀.1.trans hi.le),levels.apply_symm_apply _,?_⟩
  exact (hr _ hi).symm.trans hk

/-- Realize all the finitely many requested labels lying above a row. -/
theorem force_labels (hf : Free f) (F : Finset OmegaOne) (b : OmegaOne → ℤ) (u : Node)
    (hb : ∀ a ∈ F, a < levels u.1 → label f u a = b a) :
    ∃ v, Le f u v ∧ ∀ a ∈ F, a < levels v.1 ∧ label f v a = b a := by
  induction F using Finset.induction_on_min generalizing u with
  | empty => exact ⟨u,Le.refl _,fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | insert i F hi ih =>
    have ex : ∃ v, Le f u v ∧ i < levels v.1 ∧ label f v i = b i ∧
        ∀ a ∈ F, a < levels v.1 → label f v a = b a := by
      rcases lt_or_ge i (levels u.1) with h | h
      · exact ⟨u,Le.refl _,h,hb i (Finset.mem_insert_self _ _) h,
          fun a ha ↦ hb a (Finset.mem_insert_of_mem ha)⟩
      obtain ⟨v,hv,he,hm⟩ := set_label hf u i h (b i)
      refine ⟨v,hv,he.symm ▸ lt_succ _,hm,fun a ha ht ↦ ?_⟩
      exact ((succ_le_of_lt (hi a ha)).not_gt (he ▸ ht)).elim
    obtain ⟨v,hv,hv',hm,h⟩ := ex
    obtain ⟨w,hw,hz⟩ := ih v h
    refine ⟨w,hv.trans hw,fun a ha ↦ ?_⟩
    rcases Finset.mem_insert.mp ha with rfl | h'
    · exact ⟨hv'.trans_le (levels.monotone hw.1),(label_eq hw hv').trans hm⟩
    exact hz a h'

end TopologyByExample.ProjectiveParity
