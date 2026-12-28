/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchPasting

/-!
# Calculating cellularity from the Lindelöf degree

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem cell_lower {J : Type} (U : J → Set (Space B)) (ho : ∀ j, IsOpen (U j))
    (hn : ∀ j, (U j).Nonempty) (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j)) :
    #J ≤ cellularity (Space B) := by
  have hi : Function.Injective U := by
    intro i j he
    obtain ⟨x, hx⟩ := hn i
    by_contra h
    exact Set.disjoint_left.mp (hd i j h) hx (he ▸ hx)
  rw [← mk_range_eq U hi]
  refine mk_le_cellularity (forall_mem_range.mpr fun j ↦ ⟨ho j, hn j⟩) ?_
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
  exact hd _ _ (fun he ↦ h (congrArg _ he))

theorem degree_le : lindelofDegree (Space B) ≤ cellularity (Space B) := by
  apply (degree (aleph0_le_cellularity _)).mpr
  intro S hs
  let x (a : confined B S) := branch (B := B) ⟨a.val, a.property.1⟩
  apply cell_lower (fun a ↦ box (x a) (over S))
    (fun a ↦ (box_clopen _ (over_countable hs)).isOpen) (fun _ ↦ ⟨_, mem_box⟩)
  intro a b h
  apply Set.disjoint_left.mpr
  intro y ha hb
  apply h
  apply Subtype.ext
  exact path_sub fun t ht ↦ (hb t (path_over a.property.2 ht)).mp
    ((ha _ (path_over a.property.2 ht)).mpr ht)

variable [Uncountable I]

theorem first_hit : ℵ₁ ≤ cellularity (Space B) := by
  obtain ⟨f⟩ : Nonempty (OmegaOne ↪ Node I) := show #OmegaOne ≤ #(Node I) from
    omega_card.trans_le ((aleph_one_le_iff.mpr aleph0_lt_mk).trans_eq (node_size I).symm)
  let U (a : OmegaOne) := box (atom B (f a)) (f '' Iic a)
  have hd (a b : OmegaOne) (h : a < b) : Disjoint (U a) (U b) := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    have hp := (hx _ (mem_image_of_mem f self_mem_Iic)).mpr (mem_singleton _)
    exact h.ne (f.injective ((hy _ (mem_image_of_mem f h.le)).mp hp))
  rw [← omega_card]
  exact cell_lower U (fun a ↦ (box_clopen _ ((OmegaOne.countable_Iic a).image _)).isOpen)
    (fun _ ↦ ⟨_, mem_box⟩) fun a b h ↦
      h.lt_or_gt.elim (hd a b) (fun h' ↦ (hd b a h').symm)

theorem cellularity_eq (B : Set (ℕ → I)) :
    cellularity (Space B) = max ℵ₁ (lindelofDegree (Space B)) := by
  have h := (degree (B := B) (aleph0_lt_aleph_one.le.trans (le_max_left ℵ₁
    (lindelofDegree (Space B))))).mp (le_max_right _ _)
  exact le_antisymm (h.cellular (le_max_left _ _)) (max_le first_hit degree_le)

theorem not_ccc :
    ¬∀ S : Set (Set (Space B)), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ aleph0_lt_aleph_one.not_ge (first_hit.trans_eq (cellularity_eq_aleph0_iff.mpr h))

end TopologyByExample.ThinBranch
