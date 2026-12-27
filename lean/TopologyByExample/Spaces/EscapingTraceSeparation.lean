/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceClosure
public import Mathlib.Topology.Separation.Regular

/-!
# Separation in extensions by escaping ultrafilters

Shrink basic neighbourhoods using their closure formula. At the remaining
points a clopen base is already available.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Filter Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

instance [T2Space X] : T2Space M.Space where
  t2 := by
    intro p q h
    cases p with
    | added n =>
      exact ⟨_, _, M.singleton_open n, (M.singleton_closed n).isOpen_compl,
        rfl, fun he ↦ h (mem_singleton_iff.mp he).symm, disjoint_compl_right⟩
    | limit a =>
      cases q with
      | added n =>
        exact ⟨_, _, (M.singleton_closed n).isOpen_compl, M.singleton_open n,
          fun he ↦ h (mem_singleton_iff.mp he), rfl, disjoint_compl_left⟩
      | old x =>
        exact ⟨_, _, M.tail_open a 0, (M.tail_closed a 0).isOpen_compl,
          limit_tail.mpr rfl, old_tail, disjoint_compl_right⟩
      | limit b =>
        exact ⟨_, _, M.tail_open a 0, (M.tail_closed a 0).isOpen_compl,
          limit_tail.mpr rfl, fun he ↦ h (congrArg limit (limit_tail.mp he).symm),
          disjoint_compl_right⟩
    | old x =>
      cases q with
      | added n =>
        exact ⟨_, _, (M.singleton_closed n).isOpen_compl, M.singleton_open n,
          fun he ↦ h (mem_singleton_iff.mp he), rfl, disjoint_compl_left⟩
      | limit a =>
        exact ⟨_, _, (M.tail_closed a 0).isOpen_compl, M.tail_open a 0,
          old_tail, limit_tail.mpr rfl, disjoint_compl_left⟩
      | old y =>
        obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
          t2_separation (show x ≠ y from fun he ↦ h (congrArg old he))
        obtain ⟨S, hs, hp, hsu⟩ := M.core.basis.exists_subset_of_mem_open hx hu
        obtain ⟨T, ht, hq, htv⟩ := M.core.basis.exists_subset_of_mem_open hy hv
        let i : M.core.base := ⟨S, hs⟩
        let j : M.core.base := ⟨T, ht⟩
        obtain ⟨k, hk⟩ := patch_apart (M := M) (i := i) (j := j) (hd.mono hsu htv)
        exact ⟨_, _, M.patch_open i k, M.patch_open j 0,
          old_patch.mpr hp, old_patch.mpr hq, hk⟩

instance [RegularSpace X] : RegularSpace M.Space := by
  apply ((regularSpace_tfae M.Space).out 1 4).mpr
  rintro (x | n | a) U hu
  · obtain ⟨U', hs, ho, hp⟩ := mem_nhds_iff.mp hu
    obtain ⟨i, k, hi, hsub⟩ := patch_of_open ho hp
    obtain ⟨V, hv, hx, hcl⟩ :=
      M.core.basis.exists_closure_subset ((M.core.basis.isOpen i.property).mem_nhds hi)
    let j : M.core.base := ⟨V, hv⟩
    obtain ⟨m, hm⟩ := patch_inside (M := M) (i := j) (j := i) (subset_closure.trans hcl) k
    refine ⟨closure (M.patch j m), mem_of_superset
      ((M.patch_open j m).mem_nhds (old_patch.mpr hx)) subset_closure,
      isClosed_closure, ?_⟩
    rw [M.patch_closure]
    refine (union_subset hm ?_).trans (hsub.trans hs)
    rintro _ ⟨y, hy, rfl⟩
    exact old_patch.mpr (hcl hy)
  · exact ⟨_, (M.singleton_open n).mem_nhds rfl, M.singleton_closed n,
      singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩
  obtain ⟨U', hs, ho, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := tail_of_open ho hp
  exact ⟨_, (M.tail_open a k).mem_nhds (limit_tail.mpr rfl), M.tail_closed a k, hk.trans hs⟩

end TopologyByExample.EscapingTraces.Data
