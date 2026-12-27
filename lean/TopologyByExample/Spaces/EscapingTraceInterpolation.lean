/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceTrim

/-!
# Nested neighbourhoods and Urysohn interpolation

Insert a patch with an intermediate index, adding finitely many
isolated integers of the inner closed set when needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X J : Type} [TopologicalSpace X] {M : Data X}
  [LinearOrder J] [DenselyOrdered J] (V : J → M.core.base)

/-- A closed and an open set separated by two basic lifts up to finitely many integers. -/
def Interpolates (C U : Set M.Space) : Prop :=
  ∃ r s : J, r < s ∧ (∃ n, C ⊆ closure (M.patch (V r) 0) ∪ M.initial n) ∧
    ∃ k, M.patch (V s) k ⊆ U

theorem shrink (hV : ∀ r s, r < s → closure (V r).val ⊆ (V s).val)
    {C U : Set M.Space} (hc : IsClosed C) (h : Interpolates V C U) (hs : C ⊆ U) :
    ∃ W, IsOpen W ∧ C ⊆ W ∧ closure W ⊆ U ∧
      Interpolates V C W ∧ Interpolates V (closure W) U := by
  obtain ⟨r, s, hrs, ⟨n, hn⟩, k, hk⟩ := h
  obtain ⟨t, hrt, hts⟩ := exists_between hrs
  obtain ⟨m, hm⟩ := trim_closure (M := M) (i := V t) (j := V s) (hV _ _ hts) k
  obtain ⟨l, hl⟩ := exceptions (M := M) (i := V r) (j := V t) (hV _ _ hrt) m n
  let W := M.patch (V t) m ∪ (C ∩ M.initial l)
  have he : closure W = closure (M.patch (V t) m) ∪ (C ∩ M.initial l) :=
    closure_union.trans (congrArg _ (hc.inter (M.initial_closed l)).closure_eq)
  refine ⟨W, (M.patch_open _ _).union (repair_open l), ?_, ?_,
    ⟨r, t, hrt, ⟨n, hn⟩, m, subset_union_left⟩, t, s, hts, ⟨l, ?_⟩, k, hk⟩
  · intro p hp
    exact (hl (hn hp)).imp_right fun hi ↦ ⟨hp, hi⟩
  · rw [he]
    exact union_subset (hm.trans hk) (inter_subset_left.trans hs)
  rw [he]
  exact union_subset_union (closure_mono (patch_mono (Nat.zero_le _))) inter_subset_right

end TopologyByExample.EscapingTraces.Data
