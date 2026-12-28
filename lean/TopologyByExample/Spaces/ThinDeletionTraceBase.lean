/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPatches
public import TopologyByExample.Spaces.ThinDeletionFull

/-!
# Ordinary basis traces for the full deletion ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PerfectSpace X] [PolishSpace X]

theorem infinite_trace {S W : Set X} (ho : IsOpen W) (hn : W.Nonempty) (hs : W ⊆ closure S) :
    (W ∩ S).Infinite := by
  intro hf
  have hw : W ⊆ W ∩ S := by
    intro x hx
    apply hf.isClosed.closure_subset_iff.mpr Subset.rfl
    exact mem_closure_iff.mpr fun U hu hux ↦ by
      obtain ⟨y, ⟨hy, hyw⟩, hys⟩ := mem_closure_iff.mp (hs hx) _
        (hu.inter ho) ⟨hux, hx⟩
      exact ⟨y, hy, hyw, hys⟩
  exact aleph0_lt_continuum.not_ge ((big_open ho hn).ge.trans
    ((mk_le_mk_of_subset hw).trans (le_aleph0_iff_set_countable.mpr hf.countable)))

/-- At an external closure point for the full refinement, some ordinary basis
set inside each refined neighbourhood has infinite intersection with the target. -/
theorem trace_base {κ : Cardinal.{0}} (h : #X ≤ κ) {x : Space X κ} {A : Set X}
    (hx : x ∈ closure (toBase ⁻¹' A)) (he : toBase x ∉ A)
    {B : Set (Set X)} (hb : IsTopologicalBasis B)
    {W : Set (Space X κ)} (hw : IsOpen W) (hxw : x ∈ W) :
    ∃ T ∈ B, (T ∩ A).Infinite ∧ toBase ⁻¹' T ⊆ W := by
  obtain ⟨V, hv, hxv, E, hE, hs⟩ := isOpen_iff.mp hw x hxw
  have hd : ¬IsNowhereDense (V ∩ A) :=
    fun hn ↦ (closure_iff.mp hx).resolve_left he V hv hxv (full_mem h hn)
  have hn : (interior (closure (V ∩ A))).Nonempty := ne_empty_iff_nonempty.mp hd
  have hne : (interior (closure (V ∩ A)) ∩ V).Nonempty := by
    obtain ⟨p, hp⟩ := hn
    obtain ⟨y, hy, hyv, -⟩ := mem_closure_iff.mp (interior_subset hp) _ isOpen_interior hp
    exact ⟨y, hy, hyv⟩
  have hi : IsOpen (interior (closure (V ∩ A)) ∩ V) := isOpen_interior.inter hv
  obtain ⟨y, hy⟩ := open_piece hi hne (mem_ideal.mp hE).1
  obtain ⟨T, ht, hyt, hsub⟩ := hb.exists_subset_of_mem_open hy (hi.sdiff isClosed_closure)
  refine ⟨T, ht, infinite_trace (hb.isOpen ht) ⟨y, hyt⟩ ?_, ?_⟩
  · exact fun z hz ↦ closure_mono inter_subset_right (interior_subset (hsub hz).1.1)
  · intro z hz
    exact hs (a := toBase z) ⟨(hsub hz).1.2, fun hn ↦ (hsub hz).2 (subset_closure hn)⟩

end TopologyByExample.ThinDeletion
