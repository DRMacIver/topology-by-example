/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Cardinals.DiagonalDegree
import Mathlib.Tactic.TypeStar

/-!
# Diagonal degree on compact Hausdorff spaces

For every prescribed open neighbourhood of the diagonal choose a finite
open cover by sets whose closures have square inside that neighbourhood.
The members of these covers and the complements of their closures give
a separating family of pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Finite open covers subordinate to an open neighbourhood of the diagonal. -/
theorem finite_diagonal_cover {W : Set (X × X)} (ho : IsOpen W) (hd : diagonal X ⊆ W) :
    ∃ S : Set (Set X), S.Finite ∧ (∀ U ∈ S, IsOpen U ∧ closure U ×ˢ closure U ⊆ W) ∧
      ∀ x, ∃ U ∈ S, x ∈ U := by
  let A := {U : Set X | IsOpen U ∧ closure U ×ˢ closure U ⊆ W}
  have hc : univ ⊆ ⋃ U ∈ A, U := by
    intro x _
    obtain ⟨P, Q, hp, hq, hx, hy, hs⟩ := isOpen_prod_iff.mp ho x x (hd rfl)
    have hPQ : P ∩ Q ∈ 𝓝ˢ ({x} : Set X) := by
      rw [nhdsSet_singleton]
      exact (hp.inter hq).mem_nhds ⟨hx, hy⟩
    obtain ⟨U, hu, hm, hr⟩ := isCompact_singleton.exists_isOpen_closure_subset hPQ
    exact mem_iUnion₂.mpr ⟨U, ⟨hu, (Set.prod_mono (hr.trans inter_subset_left)
      (hr.trans inter_subset_right)).trans hs⟩, hm rfl⟩
  obtain ⟨S, hs, hf, he⟩ := isCompact_univ.elim_finite_subcover_image (b := A) (c := id)
    (fun _ hu ↦ hu.1) hc
  refine ⟨S, hf, fun _ hu ↦ hs hu, fun x ↦ ?_⟩
  obtain ⟨U, hu, hm⟩ := mem_iUnion₂.mp (he (mem_univ x))
  exact ⟨U, hu, hm⟩

/-- On a compact Hausdorff space, the diagonal degree bounds the weight. -/
theorem weight_le_diagonalDegree (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    weight X ≤ diagonalDegree X := by
  have hk := aleph0_le_diagonalDegree X
  obtain ⟨W, ho, he, hm⟩ := (diagonalDegree_le_iff hk).mp le_rfl
  choose S hf hs hc using fun w : W ↦
    finite_diagonal_cover (ho w.val w.property).1 (ho w.val w.property).2
  let B := ⋃ w, S w
  have hb : #B ≤ diagonalDegree X :=
    mk_iUnion_le_of_bounds hk hm fun w ↦
      (le_aleph0_iff_set_countable.mpr (hf w).countable).trans hk
  refine Standard.weight_le_of_separating_pairs hk hb Subtype.val
    (fun u ↦ (closure u.val)ᶜ) ?_ ?_
  · rintro ⟨U, hu⟩
    obtain ⟨w, hw⟩ := mem_iUnion.mp hu
    exact ⟨(hs w _ hw).1, isClosed_closure.isOpen_compl,
      disjoint_left.mpr fun _ h hn ↦ hn (subset_closure h)⟩
  intro x y hne
  have h : (x, y) ∉ ⋂ w ∈ W, id w := fun H ↦ hne (he.subset H)
  obtain ⟨w, hw, hp⟩ := not_forall₂.mp (mt mem_iInter₂.mpr h)
  obtain ⟨U, hu, hx⟩ := hc ⟨w, hw⟩ x
  exact ⟨⟨U, mem_iUnion.mpr ⟨⟨w, hw⟩, hu⟩⟩, hx, fun hy ↦
    hp ((hs ⟨w, hw⟩ U hu).2 ⟨subset_closure hx, hy⟩)⟩

end TopologyByExample.Cardinals
