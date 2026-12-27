/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceInterpolation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Algebra.Indicator

/-!
# Complete regularity from nested basic neighbourhoods

A suitable choice of base permits Urysohn interpolation within each basic
neighbourhood. The integer traces need only satisfy the finite cover rules.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology unitInterval

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- Every basic neighbourhood of an original point contains a nested family of
basic neighbourhoods with each earlier closure in each later member. -/
def Nested (J : Type) [LinearOrder J] : Prop :=
  ∀ (x : X) (i : M.base), x ∈ i.val → ∃ V : J → M.base,
    (∀ r, x ∈ (V r).val ∧ (V r).val ⊆ i.val) ∧
    ∀ r s, r < s → closure (V r).val ⊆ (V s).val

theorem completely_regular {J : Type} [LinearOrder J] [DenselyOrdered J] [Nontrivial J]
    (h : M.Nested J) : CompletelyRegularSpace M.Space := by
  rw [completelyRegularSpace_iff_isOpen]
  rintro (x | n) U ho hp
  · obtain ⟨i, k, hx, hs⟩ := patch_of_open ho hp
    obtain ⟨V, hv, hV⟩ := h x i hx
    obtain ⟨r, s, hrs⟩ := exists_pair_lt J
    obtain ⟨m, hm⟩ := patch_inside (i := V s) (j := i) (hv s).2 k
    obtain ⟨l, hl⟩ := trim_closure (i := V r) (j := V s) (hV _ _ hrs) m
    let c : Urysohns.CU (Interpolates V) := {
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
  have hc : IsClopen ({added n} : Set M.Space) := ⟨M.singleton_closed n, M.singleton_open n⟩
  refine ⟨_, hc.compl.continuous_indicator continuous_one, ?_, fun y hy ↦ ?_⟩
  · simp
  have hn : y ∉ ({added n} : Set M.Space) := fun h ↦ hy ((singleton_subset_iff.mpr hp) h)
  exact indicator_of_mem hn _

end TopologyByExample.MooreTraces.Data
