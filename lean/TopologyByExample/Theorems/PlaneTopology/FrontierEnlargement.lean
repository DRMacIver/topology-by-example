/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierBasic
import Mathlib.Topology.Instances.ENNReal.Lemmas

/-!
# Enlarging small sets on the boundary

When the complement of an open set is locally connected, every sufficiently
small compact subset of its closure can be enlarged a little to make its
intersection with the complement preconnected. This is useful for applying
plane separation to the closure of a cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set

namespace TopologyByExample

/-- Uniformly for compact sets of small diameter in the closure of an open
set, we can join their boundary points through the complement with a
prescribed bound on the diameter of the resulting set. -/
theorem exists_small_enlargement_preconnected_inter_compl
    {X : Type*} [MetricSpace X] [ProperSpace X] {U : Set X}
    [LocallyConnectedSpace ↥(Uᶜ)] (ho : IsOpen U) (hk : IsCompact (frontier U))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ S ⊆ closure U, IsCompact S → diam S < δ →
      ∃ H, IsCompact H ∧ S ⊆ H ∧ IsPreconnected (H ∩ Uᶜ) ∧ diam H ≤ ε := by
  have hf : frontier U ⊆ Uᶜ := by rw [ho.frontier_eq]; exact fun _ h ↦ h.2
  obtain ⟨η, hη, hen⟩ := exists_small_connected_enlargements hk hf (half_pos hε)
  refine ⟨min η (ε / 2), lt_min hη (half_pos hε), fun S hs hsc hsd ↦ ?_⟩
  have hsmall := (lt_min_iff.mp hsd).2
  rcases (S ∩ Uᶜ).eq_empty_or_nonempty with he | ⟨x, hxS, hxU⟩
  · exact ⟨S, hsc, Subset.rfl, by rw [he]; exact isPreconnected_empty,
      (hsmall.trans (half_lt_self hε)).le⟩
  obtain ⟨T, ht, htc, hbt, htb, htd⟩ :=
    hen x (by rw [ho.frontier_eq]; exact ⟨hs hxS, hxU⟩)
  have hsub : S ∩ Uᶜ ⊆ T := fun _ hy ↦ hbt ⟨mem_ball.mpr
    ((dist_le_diam_of_mem hsc.isBounded hy.1 hxS).trans_lt (lt_min_iff.mp hsd).1), hy.2⟩
  have heq : (S ∪ closure T) ∩ Uᶜ = closure T := by
    rw [union_inter_distrib_right, inter_eq_self_of_subset_left
      (closure_minimal ht ho.isClosed_compl)]
    exact union_eq_self_of_subset_left (hsub.trans subset_closure)
  refine ⟨S ∪ closure T, hsc.union htb.isCompact_closure, subset_union_left,
    by rw [heq]; exact htc.isPreconnected.closure, ?_⟩
  have hu := diam_union' (s := S) (t := closure T)
    ⟨x, hxS, subset_closure (hsub ⟨hxS, hxU⟩)⟩
  rw [diam_closure] at hu
  exact hu.trans ((add_le_add hsmall.le htd).trans_eq (add_halves ε))

end TopologyByExample
