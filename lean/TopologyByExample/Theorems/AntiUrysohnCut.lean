/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.SeparationMore

/-!
# Finite deletions in semi-Hausdorff anti-Urysohn spaces

For a point outside an open set, a regular open neighbourhood of that
point need not miss the entire open set. It suffices for its closure
to miss a nonempty open part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AntiUrysohnSpace

variable {X : Type*} [TopologicalSpace X] [SemiHausdorffSpace X]

private theorem avoid {F : Set X} (hf : F.Finite) {U : Set X}
    (ho : IsOpen U) (hne : U.Nonempty) (hs : U ⊆ Fᶜ) :
    ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ Fᶜ := by
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨U, Subset.rfl, ho, hne, by simp⟩
  | @insert p F _ _ ih =>
    obtain ⟨V, hv, hvop, ⟨x, hx⟩, hc⟩ :=
      ih (hs.trans (compl_subset_compl.mpr (subset_insert _ _)))
    have hpx : p ≠ x := fun h ↦ hs (hv hx) (h ▸ mem_insert _ _)
    obtain ⟨S, hso, hp, hxs⟩ := SemiHausdorffSpace.out hpx
    have hn : ¬ V ⊆ closure S := fun h ↦
      hxs ((isRegularOpen_iff.mp hso).subset (interior_maximal h hvop hx))
    obtain ⟨y, hy, hys⟩ := not_subset.mp hn
    refine ⟨V \ closure S, sdiff_subset.trans hv, hvop.sdiff isClosed_closure, ⟨y, hy, hys⟩, ?_⟩
    intro z hz h
    rcases h with rfl | hzf
    · exact closure_minimal (show V \ closure S ⊆ Sᶜ from fun _ ht hh ↦ ht.2 (subset_closure hh))
        hso.isOpen.isClosed_compl hz hp
    exact hc (closure_mono sdiff_subset hz) hzf

/-- Deleting finitely many points preserves preconnectedness. -/
theorem preconnected_compl_finite [h : AntiUrysohnSpace X] {F : Set X} (hf : F.Finite) :
    IsPreconnected Fᶜ := by
  have : T1Space X := SemiHausdorffSpace.t1
  intro U V hu hv hc hnu hnv
  obtain ⟨A, ha, hao, han, hac⟩ :=
    avoid hf (hf.isClosed.isOpen_compl.inter hu) hnu inter_subset_left
  obtain ⟨B, hb, hbo, hbn, -⟩ :=
    avoid hf (hf.isClosed.isOpen_compl.inter hv) hnv inter_subset_left
  obtain ⟨z, hza, hzb⟩ := h.meet A B hao han hbo hbn
  rcases hc (hac hza) with hzu | hzv
  · obtain ⟨x, hxu, hxb⟩ := mem_closure_iff.mp hzb U hu hzu
    exact ⟨x, (hb hxb).1, hxu, (hb hxb).2⟩
  obtain ⟨x, hxv, hxa⟩ := mem_closure_iff.mp hza V hv hzv
  exact ⟨x, (ha hxa).1, (ha hxa).2, hxv⟩

/-- A semi-Hausdorff anti-Urysohn space has no cut point. -/
theorem not_hasCutPoint [AntiUrysohnSpace X] : ¬ HasCutPoint X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (preconnected_compl_finite (finite_singleton p))

end TopologyByExample.AntiUrysohnSpace
