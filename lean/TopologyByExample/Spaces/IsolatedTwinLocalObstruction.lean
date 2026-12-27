/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinFrontier
public import TopologyByExample.Spaces.TwinPatchLimits

/-!
# When the deletion is not locally compact

A large omitted part of the closure accumulates at a retained point
if ambient selections may always land on the lower sheet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Filter Topology TwinPatches

/-- A boundary obstruction is given by ambient lower selections and
uncountably many omitted points in the closure. -/
def Data.Boundary (D : Data) : Prop :=
  LowerSelection D.system univ ∧ ¬(closure D.region \ D.region).Countable

theorem Data.not_weakly_locally_compact (D : Data) (h : D.Boundary) :
    ¬WeaklyLocallyCompactSpace D.Space := by
  intro hl
  let B := closure D.region \ D.region
  have hu : ¬(closure (D.system.code '' B)).Countable :=
    fun hc ↦ System.large_image h.2 (hc.mono subset_closure)
  obtain ⟨u, a, hm, ht, -⟩ := h.1 (fun _ ↦ B) (fun _ ↦ subset_univ _)
    (by simpa only [iInter_const] using hu)
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (D.lower a)
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype D.region (D.lower a) K).mp hn
  obtain ⟨U, hu', ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨n, hnu⟩ := (ht.eventually (ho.mem_nhds hx)).exists
  have hnc : u n ∉ Subtype.val '' K := by
    rintro ⟨x, -, he⟩
    exact (hm n).2 (he ▸ x.property)
  have hc := (hk.image continuous_subtypeVal).isClosed
  obtain ⟨z, ⟨hz, hzn⟩, hz'⟩ := mem_closure_iff.mp (hm n).1 _
    (ho.inter hc.isOpen_compl) ⟨hnu, hnc⟩
  exact hzn ⟨⟨z, hz'⟩, hs (hu' hz), rfl⟩

theorem after_obstruction {A : Set Code} (ha : A ⊆ range reserve) : (after ha).Boundary :=
  ⟨original_selection _, after_boundary ha⟩

end TopologyByExample.IsolatedTwins
