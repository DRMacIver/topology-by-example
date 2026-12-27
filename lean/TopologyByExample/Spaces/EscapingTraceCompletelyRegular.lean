/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceInterpolation
public import TopologyByExample.Spaces.MooreTraceCompletelyRegular
import Mathlib.Topology.Algebra.Indicator

/-!
# Complete regularity via nested members of the base

A dense chain of neighbourhoods with nested closures suffices. At
extra points the clopen tails give the required functions directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology unitInterval

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem completely_regular {J : Type} [LinearOrder J] [DenselyOrdered J] [Nontrivial J]
    (h : M.core.Nested J) : CompletelyRegularSpace M.Space := by
  rw [completelyRegularSpace_iff_isOpen]
  rintro (x | n | a) U ho hp
  · obtain ⟨i, k, hx, hs⟩ := patch_of_open ho hp
    obtain ⟨V, hv, hV⟩ := h x i hx
    obtain ⟨r, s, hrs⟩ := exists_pair_lt J
    obtain ⟨m, hm⟩ := patch_inside (M := M) (i := V s) (j := i) (hv s).2 k
    obtain ⟨l, hl⟩ := trim_closure (M := M) (i := V r) (j := V s) (hV _ _ hrs) m
    let c : Urysohns.CU (Interpolates (M := M) V) := {
      C := closure (M.patch (V r) l)
      U := U
      P_C_U := ⟨r, s, hrs, ⟨0, (closure_mono (patch_mono (Nat.zero_le l))).trans
        subset_union_left⟩, m, hm.trans hs⟩
      closed_C := isClosed_closure
      open_U := ho
      subset := hl.trans (hm.trans hs)
      hP := fun hc h' _ hu ↦ shrink V hV hc h' hu }
    refine ⟨fun y ↦ ⟨c.lim y, c.lim_mem_Icc y⟩, c.continuous_lim.subtype_mk _,
      Subtype.ext ?_, fun y hy ↦ Subtype.ext ?_⟩
    · exact c.lim_of_mem_C _ (subset_closure (old_patch.mpr (hv r).1))
    exact c.lim_of_notMem_U _ hy
  · have hc : IsClopen ({added n} : Set M.Space) := ⟨M.singleton_closed n, M.singleton_open n⟩
    refine ⟨_, hc.compl.continuous_indicator continuous_one, ?_, fun y hy ↦ ?_⟩
    · simp
    have hn : y ∉ ({added n} : Set M.Space) := fun h ↦ hy ((singleton_subset_iff.mpr hp) h)
    exact indicator_of_mem hn _
  obtain ⟨k, hk⟩ := tail_of_open ho hp
  refine ⟨_, (M.tail_clopen a k).compl.continuous_indicator continuous_one, ?_, fun y hy ↦ ?_⟩
  · simp
  have hn : y ∉ M.tail a k := fun h ↦ hy (hk h)
  exact indicator_of_mem hn _

end TopologyByExample.EscapingTraces.Data
