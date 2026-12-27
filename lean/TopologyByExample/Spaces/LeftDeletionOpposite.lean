/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionBarriers
public import TopologyByExample.Spaces.LeftDeletionCompact

/-!
# Opposite one-sided compact tests

Near each parameter a neighbourhood of the given compactum can
exclude every other test pair. Compactness of the parameter interval
makes finitely many such choices sufficient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Mesh

variable {I : Rule} {K : Set (Line I)} (M : Mesh)

theorem below (hk : IsCompact K) (p : ℝ) :
    ∃ a < p, ∀ y ∈ K, a < y.val → p ≤ y.val := by
  by_cases hm : (⟨p⟩ : Line I) ∈ K
  · exact Line.compact_gaps hk _ hm
  have hn : p ∉ Line.val '' K := by
    rintro ⟨x, hx, rfl⟩
    exact hm hx
  obtain ⟨a, b, hp, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((hk.image Line.continuous_val).isClosed.isOpen_compl.mem_nhds hn)
  refine ⟨a, hp.1, fun y hy h ↦ le_of_not_gt fun ht ↦ ?_⟩
  exact hs ⟨h, ht.trans hp.2⟩ (mem_image_of_mem _ hy)

theorem left_test (hk : IsCompact K) (p : ℝ) :
    ∃ U : Set (Line I), IsOpen U ∧ K ⊆ U ∧
      ∃ b < p, ∀ t ∈ segment, b < t → M.right I t ⊆ U → p ≤ t := by
  obtain ⟨a, ha, h⟩ := below hk p
  refine ⟨_, Line.basic isOpen_univ (M.block_hole I p a), ?_,
    max a (p - Dyadic.radius 0), max_lt ha (sub_lt_self _ (Dyadic.radius_pos 0)), ?_⟩
  · intro y hy
    exact ⟨mem_univ _, fun hn ↦ (h y hy hn.1).not_gt (M.block_below hn)⟩
  intro t ht hb hs
  by_contra! hn
  obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hb
  obtain ⟨n, he⟩ := M.hits ht h₁ h₂ hn
  have hm : (⟨M.step n t⟩ : Line I) ∈ M.right I t :=
    mem_insert_of_mem _ (mem_range_self n)
  exact (hs hm).2 he

theorem local_test (hk : IsCompact K) (p : ℝ) :
    ∃ U : Set (Line I), IsOpen U ∧ K ⊆ U ∧
      ∃ V : Set ℝ, IsOpen V ∧ p ∈ V ∧ ∀ t ∈ segment, t ∈ V → M.pair I t ⊆ U → t = p := by
  obtain ⟨U, ho, hs, a, ha, hl⟩ := M.left_test hk p
  obtain ⟨W, ho', hs', b, hb, hr⟩ := M.left_test hk (-p)
  refine ⟨U ∩ W, ho.inter ho', subset_inter hs hs', Ioo a (-b), isOpen_Ioo,
    ⟨ha, by linarith⟩, ?_⟩
  intro t ht hv he
  obtain ⟨h₁, h₂⟩ := hv
  have ht' : -t ∈ segment := ⟨by linarith [ht.2], by linarith [ht.1]⟩
  have e₁ := hl t ht h₁ ((subset_union_left.trans he).trans inter_subset_left)
  have e₂ := hr (-t) ht' (by linarith) ((subset_union_right.trans he).trans inter_subset_right)
  exact le_antisymm (neg_le_neg_iff.mp e₂) e₁

/-- The parameters tested successfully by a neighbourhood. -/
def passed (U : Set (Line I)) : Set ℝ := {t | t ∈ segment ∧ M.pair I t ⊆ U}

theorem finite_test (hk : IsCompact K) :
    ∃ U, IsOpen U ∧ (M.passed U).Finite ∧ K ⊆ U := by
  choose U ho hs V hv hm ht using M.local_test hk
  obtain ⟨D, hd⟩ := (show IsCompact segment from isCompact_Icc).elim_finite_subcover V hv
    (fun t _ ↦ mem_iUnion.mpr ⟨t, hm t⟩)
  refine ⟨⋂ p ∈ D, U p, isOpen_biInter_finset fun p _ ↦ ho p,
    D.finite_toSet.subset ?_, subset_iInter₂ fun p _ ↦ hs p⟩
  rintro t ⟨he, hp⟩
  obtain ⟨p, h, h'⟩ := mem_iUnion₂.mp (hd he)
  have e := ht p t he h' (hp.trans (fun _ hx ↦ mem_iInter₂.mp hx p h))
  exact e.symm ▸ h

end Mesh

end TopologyByExample.LeftDeletion
