/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceEnvelope

/-!
# A regular subspace on a dense patch

An ordinary part of a refined patch lies in its relative closure whenever the subspace
is dense there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

variable {S : Set (Space r)} {p : S}

theorem subspace_patch {A : Set S} (ha : A ∈ 𝓝 p) :
    ∃ U : Set ℝ, IsOpen U ∧ out p.val ∈ U ∧ ∃ E, Deleted r E ∧
      ∀ y : S, out y.val ∈ U → out y.val ∉ E → y ∈ A := by
  obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp ha
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hvo
  obtain ⟨U, hu, h, E, he, -, hs⟩ := open_iff.mp hw _ hx
  exact ⟨U, hu, h, E, he, fun y hy hye ↦ hv (hs (a := y.val) ⟨hy, hye⟩)⟩

theorem regular_patch [RegularSpace S] {A : Set S} (ha : A ∈ 𝓝 p)
    {W : Set ℝ} (hw : IsOpen W) (hp : out p.val ∈ W) (hs : W ⊆ closure (out '' S)) :
    ∃ V, IsOpen V ∧ out p.val ∈ V ∧ V ⊆ W ∧ ∀ y : S, out y.val ∈ V → y ∈ A := by
  obtain ⟨C, hc, hcc, hca⟩ := exists_mem_nhds_isClosed_subset ha
  obtain ⟨U, hu, hx, E, he, h⟩ := subspace_patch hc
  refine ⟨W ∩ U, hw.inter hu, ⟨hp, hx⟩, inter_subset_left,
    fun y hy ↦ hca (by_contra fun hn ↦ ?_)⟩
  obtain ⟨V, hv, hvy, F, hf, h'⟩ := subspace_patch (hcc.isOpen_compl.mem_nhds hn)
  have hd := interior_eq_empty_iff_dense_compl.mp (he.union hf).nowhere
  obtain ⟨x, hm⟩ := hd.inter_open_nonempty _ ((hw.inter hu).inter hv)
    ⟨out y.val, hy, hvy⟩
  obtain ⟨_, ⟨⟨⟨-, hz⟩, hz'⟩, hne⟩, z, hzs, rfl⟩ := mem_closure_iff.mp (hs hm.1.1.1) _
    (((hw.inter hu).inter hv).sdiff isClosed_closure) hm
  exact h' ⟨z, hzs⟩ hz' (fun p ↦ hne (subset_closure (.inr p)))
    (h ⟨z, hzs⟩ hz (fun p ↦ hne (subset_closure (.inl p))))

end TopologyByExample.RankedTrace
