/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan.Shore
import Mathlib.Tactic.Linarith

/-!
# Two disjoint closed shore sets with non-shore union

On an address folded at one marked height the other height is untouched.
Any subcontinuum meeting both the bottom and the top regions must cross
one of these untouched points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FoldedFan


/-- The unaffected marked level lies outside the entire interval folded
on the given spoke. -/
theorem other_mark (c : Address) : ∃ b, mark b < low c ∨ high c < mark b := by
  have hr := (bounds c).2
  rcases level_cases c with h | h
  · refine ⟨true, .inr ?_⟩
    norm_num [mark, high, h]
    linarith
  refine ⟨false, .inl ?_⟩
  norm_num [mark, low, h]
  linarith

/-- A continuum traversing a spoke crosses its unfolded marked level. -/
theorem crosses {K : Set Space} (hk : IsCompact K) (hc : IsPreconnected K)
    {c : Address} {t u : Height} (ht : point c t ∈ K) (hu : point c u ∈ K)
    (hl : t.val < 1 / 2) (hh : 7 / 2 < u.val) :
    ∃ b, point c (height b) ∈ K := by
  obtain ⟨b, hb⟩ := other_mark c
  let A := point c '' {s | s.val ≤ mark b}
  let B := point c '' {s | mark b ≤ s.val}
  have ha : IsClosed A :=
    ((isClosed_le continuous_subtypeVal continuous_const).isCompact.image
      (continuous_point c)).isClosed
  have hB : IsClosed B :=
    ((isClosed_le continuous_const continuous_subtypeVal).isCompact.image
      (continuous_point c)).isClosed
  have hf : K ∩ spoke c ⊆ A ∪ B := by
    rintro _ ⟨-, s, rfl⟩
    exact (le_total s.val (mark b)).elim (fun h => .inl ⟨s, h, rfl⟩)
      fun h => .inr ⟨s, h, rfl⟩
  have ht' : t.val ≤ mark b := by cases b <;> norm_num [mark] <;> linarith
  have hu' : mark b ≤ u.val := by cases b <;> norm_num [mark] <;> linarith
  obtain ⟨x, ⟨hx, -⟩, ⟨s, hs, rfl⟩, v, hv, he⟩ :=
    isPreconnected_closed_iff.mp (cut_spoke hk hc c) A B ha hB hf
      ⟨_, ⟨ht, mem_range_self t⟩, t, ht', rfl⟩ ⟨_, ⟨hu, mem_range_self u⟩, u, hu', rfl⟩
  change s.val ≤ mark b at hs
  change mark b ≤ v.val at hv
  rcases equal_height he with eq | eq
  · have h : s = height b := Subtype.ext (le_antisymm hs (eq ▸ hv))
    exact ⟨b, h ▸ hx⟩
  rcases hb with h | h
  · exact (h.not_ge (eq.symm.2.1.trans hs)).elim
  exact (h.not_ge (hv.trans eq.2.2)).elim

private def bottomRegion : Set Space :=
  ((fun p : Address × Height => point p.1 p.2) '' {p | 1 / 2 ≤ p.2.val})ᶜ

private def topRegion : Set Space :=
  ((fun p : Address × Height => point p.1 p.2) '' {p | p.2.val ≤ 7 / 2})ᶜ

private theorem bottom_open : IsOpen bottomRegion :=
  ((isClosed_le continuous_const continuous_snd.subtypeVal).isCompact.image
    continuous_quot).isClosed.isOpen_compl

private theorem top_open : IsOpen topRegion :=
  ((isClosed_le continuous_snd.subtypeVal continuous_const).isCompact.image
    continuous_quot).isClosed.isOpen_compl

private theorem bottom_mem : apex ∈ bottomRegion := by
  rintro ⟨⟨c, t⟩, ht, he⟩
  exact point_ne_apex c (lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1 / 2) ht) he

private theorem top_nonempty : topRegion.Nonempty := by
  let c : Address := fun _ => false
  let t : Height := ⟨4, by norm_num⟩
  refine ⟨point c t, ?_⟩
  rintro ⟨⟨d, u⟩, hu, he⟩
  change u.val ≤ 7 / 2 at hu
  change point d u = point c t at he
  have e := address_eq he.symm (point_ne_apex c (by norm_num [t]))
  subst d
  rcases equal_height he.symm with h | h
  · change (4 : ℝ) = u.val at h
    linarith
  have : (4 : ℝ) ≤ 7 / 2 := h.2.2.trans (limits c).2.2.2
  norm_num at this

/-- Although each layer is shore, their union is not. -/
theorem union_not_shore : ¬ ShoreSets.IsShore (layer false ∪ layer true) := by
  intro h
  have hh : ∀ U ∈ ({bottomRegion, topRegion} : Set (Set Space)), IsOpen U ∧ U.Nonempty := by
    simp only [forall_mem_insert, forall_mem_singleton]
    exact ⟨⟨bottom_open, apex, bottom_mem⟩, top_open, top_nonempty⟩
  obtain ⟨K, hk, hc, hd, hit⟩ := h _ (toFinite _) hh
  obtain ⟨y, hy, hyk⟩ := hit topRegion (by simp)
  obtain ⟨c, u, rfl⟩ := exists_rep y
  have hu : 7 / 2 < u.val := lt_of_not_ge fun ha => hy ⟨(c, u), ha, rfl⟩
  have hlow : ∃ t : Height, point c t ∈ K ∧ t.val < 1 / 2 := by
    by_cases ho : apex ∈ K
    · exact ⟨start, by rwa [point_start], by norm_num [start]⟩
    obtain ⟨x, hx, hxk⟩ := hit bottomRegion (by simp)
    obtain ⟨t, rfl⟩ := one_spoke hc.2 ho hyk hxk
    exact ⟨t, hxk, lt_of_not_ge fun ha => hx ⟨(c, t), ha, rfl⟩⟩
  obtain ⟨t, ht, hlo⟩ := hlow
  obtain ⟨b, hb⟩ := crosses hk hc.2 ht hyk hlo hu
  apply Set.disjoint_left.mp hd hb
  cases b
  · exact .inl ⟨c, rfl⟩
  exact .inr ⟨c, rfl⟩

end TopologyByExample.FoldedFan
