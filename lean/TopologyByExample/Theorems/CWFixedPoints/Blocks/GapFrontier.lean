/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Gaps

/-!
# Controlling new frontier points in an edge gap

Suppose that whenever a subinterval has endpoints outside a closed set
and meets it, it contains the whole trace in the gap. Three distinct
frontier points are impossible. Two missing parameters would enclose
the middle point while leaving another frontier point outside.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.FixedPointIndex

/-- A subinterval cut out by two missing parameters is empty of the
trace or contains all of it. -/
def Traps (J T : Set ℝ) : Prop :=
  ∀ a ∈ J, a ∉ T → ∀ b ∈ J, b ∉ T → (T ∩ Ioo a b).Nonempty → J ∩ T ⊆ Ioo a b

private theorem finite_no_three {S : Set ℝ}
    (h : ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x < y → y < z → False) : S.Finite := by
  have hl : {x | IsLeast S x}.Subsingleton := fun _ ha _ hb ↦ IsLeast.unique ha hb
  have hr : {x | IsGreatest S x}.Subsingleton := fun _ ha _ hb ↦ IsGreatest.unique ha hb
  refine (hl.finite.union hr.finite).subset ?_
  intro y hy
  by_cases he : ∀ x ∈ S, y ≤ x
  · exact Or.inl ⟨hy, he⟩
  push Not at he
  obtain ⟨x, hx, hxy⟩ := he
  exact Or.inr ⟨hy, fun z hz ↦ le_of_not_gt (h x hx y hy z hz hxy)⟩

private theorem miss_near {T : Set ℝ} {x l r : ℝ} (hx : x ∈ frontier T)
    (hl : l < x) (hr : x < r) : ∃ t ∈ Ioo l r, t ∉ T := by
  by_contra! h
  exact hx.2 (mem_interior_iff_mem_nhds.mpr (mem_of_superset (Ioo_mem_nhds hl hr) h))

theorem Traps.finite {T : Set ℝ} {l r : ℝ} (h : Traps (Ioo l r) T)
    (hc : IsClosed T) : (Ioo l r ∩ frontier T).Finite := by
  apply finite_no_three
  rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩ z ⟨hz, hz'⟩ hxy hyz
  have hf := frontier_subset_iff_isClosed.mpr hc
  obtain ⟨t, ht, ht'⟩ := miss_near hy' hxy hyz
  have hm : t ∈ Ioo l r := ⟨hx.1.trans ht.1, ht.2.trans hz.2⟩
  rcases lt_trichotomy t y with hty | rfl | hyt
  · obtain ⟨s, hs, hs'⟩ := miss_near hz' hyz hz.2
    have hs'' : s ∈ Ioo l r := ⟨hy.1.trans hs.1, hs.2⟩
    exact ht.1.asymm (h t hm ht' s hs'' hs' ⟨y, hf hy', hty, hs.1⟩ ⟨hx, hf hx'⟩).1
  · exact ht' (hf hy')
  obtain ⟨s, hs, hs'⟩ := miss_near hx' hx.1 hxy
  have hs'' : s ∈ Ioo l r := ⟨hs.1, hs.2.trans hy.2⟩
  exact ht.2.asymm (h s hs'' hs' t hm ht' ⟨y, hf hy', hs.2, hyt⟩ ⟨hz, hf hz'⟩).2

theorem finite_frontier_extension {A T : Set ℝ} (ha : IsClosed A) (ht : IsClosed T)
    (hs : A ⊆ T) (hf : (Ioo 0 1 ∩ frontier A).Finite)
    (h : ∀ l r, Ioo l r ⊆ Ioo (0 : ℝ) 1 → Disjoint (Ioo l r) A → Traps (Ioo l r) T) :
    (Ioo 0 1 ∩ frontier T).Finite := by
  let D : Grid := ⟨insert 0 (insert 1 (Ioo 0 1 ∩ frontier A)),
    (hf.insert 1).insert 0, mem_insert _ _, mem_insert_of_mem _ (mem_insert _ _)⟩
  apply D.finite_of_finite_gaps inter_subset_left
  intro J
  rcases J.dichotomy ha (fun _ hx ↦ mem_insert_of_mem _ (mem_insert_of_mem _ hx)) with hu | hd
  · refine (finite_empty.subset ?_)
    rintro x ⟨hx, -, hx'⟩
    exact hx'.2 (interior_maximal (hu.trans hs) isOpen_Ioo hx)
  exact ((h J.l J.r J.subset hd).finite ht).subset fun _ hx ↦ ⟨hx.1, hx.2.2⟩

end TopologyByExample.FixedPointIndex
