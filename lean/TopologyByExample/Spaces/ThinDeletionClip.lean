/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionClosure
public import TopologyByExample.Cardinals.Basic

/-!
# A bound on tightness after restricted deletions

Select at most one successor cardinal of points from every
basic neighbourhood. The selection still witnesses each failure
of containment in a deleted set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

omit [TopologicalSpace X] in
theorem clip (A : Set X) (κ : Cardinal.{0}) :
    ∃ B ⊆ A, #B ≤ Order.succ κ ∧ ∀ E : Set X, #E ≤ κ → B ⊆ E → A ⊆ E := by
  rcases le_or_gt #A κ with h | h
  · exact ⟨A, Subset.rfl, h.trans (Order.le_succ _), fun _ _ h ↦ h⟩
  obtain ⟨B, hs, he⟩ := le_mk_iff_exists_subset.mp (Order.succ_le_iff.mpr h)
  refine ⟨B, hs, he.le, fun E hc hb ↦ ?_⟩
  exact ((Order.lt_succ κ).not_ge (he.ge.trans ((mk_le_mk_of_subset hb).trans hc))).elim

theorem upper [FirstCountableTopology X] :
    tightness (Space X κ) ≤ Order.succ (max ℵ₀ κ) := by
  have hκ : ℵ₀ ≤ Order.succ (max ℵ₀ κ) := (le_max_left _ _).trans (Order.le_succ _)
  refine (tightness_le_iff hκ).mpr fun A x hx ↦ ?_
  obtain ⟨U, hu⟩ := (𝓝 (toBase x)).exists_antitone_basis
  choose B hs hc ht using fun n ↦ clip (A ∩ toBase ⁻¹' U n) (max ℵ₀ κ)
  have hB : (⋃ n, B n) ⊆ A := iUnion_subset fun n ↦ (hs n).trans inter_subset_left
  refine ⟨_, hB, (mk_iUnion_le B).trans (Cardinal.mul_le_of_le hκ
    (mk_nat.trans_le hκ) (ciSup_le' hc)), ?_⟩
  refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
  obtain ⟨V, hv, hxv, E, he, hxe, h⟩ := IdealRefinement.mem_nhds_iff.mp hw
  obtain ⟨n, hn⟩ := hu.mem_iff.mp (hv.mem_nhds hxv)
  have hmem : toBase ⁻¹' (U n \ E) ∈ 𝓝 x := by
    exact inter_mem (continuous_toBase.continuousAt.preimage_mem_nhds (hu.mem n))
      ((isClosed_of_mem he).isOpen_compl.mem_nhds hxe)
  obtain ⟨z, ⟨hz, hz'⟩, hza⟩ := mem_closure_iff_nhds.mp hx _ hmem
  have hb := ht n (toBase ⁻¹' E)
    ((mk_preimage_of_injective _ _ toBase.injective).trans (mem_ideal.mp he).2)
  obtain ⟨y, hy, hny⟩ := not_subset.mp (fun hsub ↦ hz' (hb hsub ⟨hza, hz⟩))
  exact ⟨y, h ⟨hn (hs n hy).2, hny⟩, mem_iUnion.mpr ⟨n, hy⟩⟩

end TopologyByExample.ThinDeletion
