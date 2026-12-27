/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceImages
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Perfect

/-!
# Translations and reflections

A translate meeting a nonempty interior of the encoded set
would give an infinite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Motion

/-- Translate by a given distance. -/
noncomputable def shift (c : ℝ) : Motion := by
  refine ⟨Homeomorph.addLeft c, ?_, ?_⟩
  · exact analyticOnNhd_const.add analyticOnNhd_id
  rw [Homeomorph.addLeft_symm]
  exact analyticOnNhd_const.add analyticOnNhd_id

/-- Reflect about the midpoint of zero and the parameter. -/
noncomputable def reflection (c : ℝ) : Motion :=
  ⟨{ toFun := fun x ↦ c - x
     invFun := fun x ↦ c - x
     left_inv := fun _ ↦ sub_sub_cancel _ _
     right_inv := fun _ ↦ sub_sub_cancel _ _
     continuous_toFun := continuous_const.sub continuous_id
     continuous_invFun := continuous_const.sub continuous_id },
    analyticOnNhd_const.sub analyticOnNhd_id, analyticOnNhd_const.sub analyticOnNhd_id⟩

theorem nowhere (g : Motion) : IsNowhereDense g.copy := by
  rw [g.compact.isClosed.isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨y, hy, hyx⟩ := (dense_compl_singleton x).inter_open_nonempty _
    isOpen_interior ⟨x, hx⟩
  let h := shift (y - x)
  have hy' : h.val x = y := sub_add_cancel _ _
  have hn : g ≠ g.thenMove h := by
    intro he
    have he' := congrArg (fun u : Motion ↦ u.val (g.val.symm x)) he
    change g.val (g.val.symm x) = h.val (g.val (g.val.symm x)) at he'
    rw [g.val.apply_symm_apply, hy'] at he'
    exact hyx he'.symm
  have hu := isOpen_interior.inter (h.val.isOpenMap (interior g.copy) isOpen_interior)
    (s := interior g.copy)
  have hf : (interior g.copy ∩ h.val '' interior g.copy).Finite := by
    refine (intersection hn).subset ?_
    rintro _ ⟨hs, z, hz, rfl⟩
    obtain ⟨a, rfl⟩ := interior_subset hz
    exact ⟨interior_subset hs, a, rfl⟩
  have hm : y ∈ interior g.copy ∩ h.val '' interior g.copy := ⟨hy, x, hx, hy'⟩
  have hsub := hu.sdiff (hf.sdiff (t := {y})).isClosed
  rw [Set.sdiff_sdiff_right_self,
    inter_eq_self_of_subset_right (singleton_subset_iff.mpr hm)] at hsub
  exact not_isOpen_singleton y hsub

end Motion

end TopologyByExample.RankedTrace
