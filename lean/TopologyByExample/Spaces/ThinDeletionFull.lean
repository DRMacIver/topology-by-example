/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionClosure

/-!
# Countable tightness after unrestricted nowhere dense deletions

A countable set dense in an original subspace still meets every
open part where the subspace is somewhere dense. Deleting all
nowhere dense sets therefore restores countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem full_mem (h : #X ≤ κ) {E : Set X} (hn : IsNowhereDense E) : E ∈ ideal X κ :=
  ⟨hn, ((mk_set_le _).trans h).trans (le_max_right _ _)⟩

theorem local_trace {V A D : Set X} (hv : IsOpen V) (hd : A ⊆ closure D)
    (hn : IsNowhereDense (V ∩ D)) : IsNowhereDense (V ∩ A) := by
  refine hn.closure.mono fun x hx ↦ mem_closure_iff.mpr fun U hu hxu ↦ ?_
  obtain ⟨y, ⟨hy, hyv⟩, hyd⟩ := mem_closure_iff.mp (hd hx.2) _
    (hu.inter hv) ⟨hxu, hx.1⟩
  exact ⟨y, hy, hyv, hyd⟩

theorem tight_of_all [SecondCountableTopology X]
    (h : ∀ E : Set X, IsNowhereDense E → E ∈ ideal X κ) :
    CountablyTightSpace (Space X κ) := by
  refine ⟨fun S x hx ↦ ?_⟩
  by_cases hxs : x ∈ S
  · exact ⟨{x}, singleton_subset_iff.mpr hxs, countable_singleton _, subset_closure rfl⟩
  let A := toBase '' S
  obtain ⟨D, hc, hs, hd⟩ := exists_countable_dense_subset A
  have he : toBase ⁻¹' A = S := preimage_image_eq _ toBase.injective
  rw [← he] at hx hxs
  have hm := (closure_iff.mp hx).resolve_left hxs
  refine ⟨_, (preimage_mono hs).trans he.subset, hc.preimage toBase.injective,
    closure_iff.mpr (.inr ?_)⟩
  intro V hv hxv he
  exact hm V hv hxv (h _ (local_trace hv hd (mem_ideal.mp he).1))

theorem tight_of_full [SecondCountableTopology X] (h : #X ≤ κ) :
    CountablyTightSpace (Space X κ) :=
  tight_of_all fun _ ↦ full_mem h

end TopologyByExample.ThinDeletion
