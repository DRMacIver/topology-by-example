/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionLocal
public import TopologyByExample.Spaces.LeftDeletionPunctiform
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# No multiplication with a homotopy unit

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

private theorem strict {f g : C(Line I, Line I)} (H : f.Homotopy g) (x : Line I) :
    f x = g x := by
  let p (t : unitInterval) := H (t, x)
  have hc : Continuous p := H.continuous.comp (continuous_id.prodMk continuous_const)
  have hs := (punctiform I).out (range p) (isCompact_range hc) (isPreconnected_range hc)
  exact (H.map_zero_left x).symm.trans
    ((hs (mem_range_self (f := p) 0) (mem_range_self (f := p) 1)).trans (H.map_one_left x))

theorem not_h_space (I : Rule) : ¬AdmitsHSpaceStructure (Line I) := by
  intro h
  obtain ⟨H⟩ := h.out
  let e := H.e
  have hl (x) : H.hmul (e, x) = x := strict H.eHmul.toHomotopy x
  have hr (x) : H.hmul (x, e) = x := strict H.hmulE.toHomotopy x
  obtain ⟨W, hw, he, hb⟩ := barrier e
  have hn : H.hmul ⁻¹' W ∈ 𝓝 (e, e) :=
    H.hmul.continuous.continuousAt.preimage_mem_nhds (hw.mem_nhds ((hl e).symm ▸ he))
  obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp hn
  obtain ⟨c, hc, ht⟩ := right hv
  obtain ⟨d, hd, hd'⟩ := exists_between hc
  let b : Line I := ⟨d⟩
  have hm : Continuous (fun t ↦ (H.hmul (t, b)).val) :=
    continuous_val.comp (H.hmul.continuous.comp (continuous_id.prodMk continuous_const))
  have ho := hm.continuousAt (x := e) |>.preimage_mem_nhds
    (lt_mem_nhds (show e.val < (H.hmul (e, b)).val by rw [hl]; exact hd))
  obtain ⟨a, ha⟩ := exists_lt e.val
  obtain ⟨x, ⟨hx, hx'⟩, _, he'⟩ := left (inter_mem hu ho) ha
  obtain ⟨z, hz, hz'⟩ := hb x he'
  have hμ : Continuous (fun t ↦ (H.hmul (x, t)).val) :=
    continuous_val.comp (H.hmul.continuous.comp (continuous_const.prodMk continuous_id))
  have hi : IsPreconnected (val ⁻¹' Icc e.val d : Set (Line I)) := interval ordConnected_Icc
  obtain ⟨y, hy, hy'⟩ := hi.intermediate_value (a := e) (b := b)
    (left_mem_Icc.mpr hd.le) (right_mem_Icc.mpr hd.le) hμ.continuousOn
    (show z.val ∈ Icc (H.hmul (x, e)).val (H.hmul (x, b)).val from
      ⟨by rw [hr]; exact hz'.1.le, hz'.2.le.trans (le_of_lt hx')⟩)
  have hp : H.hmul (x, y) ∈ W := hs ⟨hx, ht ⟨hy.1, hy.2.trans_lt hd'⟩⟩
  exact hz (Line.ext hy' ▸ hp)

end TopologyByExample.LeftDeletion.Line
