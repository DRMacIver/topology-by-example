/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceDefect

/-!
# Connected open sets are ordinary open intervals

Any neighbourhood has points on both sides, and connectedness fills the gap between them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem connected_patch {W : Set (Space r)} (hw : IsOpen W) (hc : IsPreconnected W) :
    IsOpen (out.symm ⁻¹' W) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, h, E, he, -, hs⟩ := open_iff.mp hw _ hx
  have hleft : x ∈ closure (Iio x) := by rw [closure_Iio]; exact le_rfl
  have hright : x ∈ closure (Ioi x) := by rw [closure_Ioi]; exact le_rfl
  have hd := interior_eq_empty_iff_dense_compl.mp he.nowhere
  obtain ⟨a, ⟨ha, ha'⟩, hna⟩ := hd.inter_open_nonempty _ (hu.inter isOpen_Iio)
    (mem_closure_iff.mp hleft U hu h)
  obtain ⟨b, ⟨hb, hb'⟩, hnb⟩ := hd.inter_open_nonempty _ (hu.inter isOpen_Ioi)
    (mem_closure_iff.mp hright U hu h)
  have haW : a ∈ out.symm ⁻¹' W :=
    hs (a := out.symm a) ⟨ha, fun hh ↦ hna (subset_closure hh)⟩
  have hbW : b ∈ out.symm ⁻¹' W :=
    hs (a := out.symm b) ⟨hb, fun hh ↦ hnb (subset_closure hh)⟩
  have hi : IsPreconnected (out.symm ⁻¹' W) := by
    rw [← Equiv.image_eq_preimage_symm]
    exact hc.image _ continuous_out.continuousOn
  exact ⟨Ioo a b, Ioo_subset_Icc_self.trans (hi.Icc_subset haW hbW), isOpen_Ioo, ha', hb'⟩

theorem no_local_connection (hr : Continuous r) (hn : ¬CompactSpace X) :
    ¬LocallyConnectedSpace (Space r) := by
  intro h
  have hv : Continuous (out.symm : ℝ → Space r) := by
    refine continuous_def.mpr fun W hw ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨U, ⟨hu, hc⟩, hx, hs⟩ :=
      IsTopologicalBasis.isOpen_isPreconnected.exists_subset_of_mem_open
        (a := out.symm x) hx hw
    exact ⟨_, preimage_mono hs, connected_patch hu hc, hx⟩
  apply hn
  rw [← trace_compact_iff hr Motion.unit, ← Equiv.image_symm_eq_preimage]
  exact Motion.unit.compact.image hv

end TopologyByExample.RankedTrace
