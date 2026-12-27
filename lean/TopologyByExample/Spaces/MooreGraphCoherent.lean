/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphOrdered
public import TopologyByExample.Spaces.MooreGraphIsolation
public import TopologyByExample.Spaces.OmegaOne

/-!
# The coherent graph on the first uncountable ordinal

Finite-to-one functions give high crossings. Coherence gives thresholds
isolating every countable set of labels, even from all remaining labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Coherent

open Set Cardinal OmegaOne

/-- Common endpoint levels from a coherent sequence of finite-to-one functions. -/
def graph : Data OmegaOne := ordered fun x y ↦ coherentSeq y x

theorem mk_labels : #OmegaOne = ℵ₁ := by
  simp only [OmegaOne, mk_toType, Ordinal.card_omega]

theorem crossings : graph.Crossings ℵ₀ := by
  apply ordered_crossings
  intro S T hs ht n
  have hi : S.Infinite := fun h ↦ hs.not_ge h.countable.le_aleph0
  obtain ⟨U, hu, hc, hi⟩ := hi.exists_subset_countable_infinite
  obtain ⟨b, hb⟩ := bddAbove_of_countable hc
  have he : ∃ y ∈ T, b < y := by
    by_contra! h
    exact ht.not_ge ((countable_Iic b).mono fun _ hy ↦ h _ hy).le_aleph0
  obtain ⟨y, hy, hby⟩ := he
  have hf : ∃ x ∈ U, n ≤ coherentSeq y x := by
    by_contra! h
    exact hi ((finite_coherentSeq_le y n).subset fun x hx ↦
      ⟨(hb hx).trans_lt hby, (h x hx).le⟩)
  obtain ⟨x, hx, he⟩ := hf
  exact ⟨x, hu hx, y, hy, (hb hx).trans_lt hby, he⟩

private theorem exceptions (y z : OmegaOne) :
    {x | x < y ∧ x < z ∧ coherentSeq y x ≠ coherentSeq z x}.Finite := by
  rcases lt_trichotomy y z with h | rfl | h
  · exact (finite_coherentSeq_ne h).subset fun _ hx ↦ ⟨hx.1, hx.2.2.symm⟩
  · simp
  exact (finite_coherentSeq_ne h).subset fun _ hx ↦ hx.2

theorem isolates (S : Set OmegaOne) (hs : #S ≤ ℵ₀) : ∃ f, graph.Isolates S f := by
  obtain ⟨b, hb⟩ := bddAbove_of_countable (le_aleph0_iff_set_countable.mp hs)
  obtain ⟨z, hz⟩ := exists_gt b
  choose m hm using fun y ↦ ((exceptions y z).image (coherentSeq y)).bddAbove
  let f (x : OmegaOne) := max (coherentSeq z x) (m x) + 1
  refine ⟨f, fun e he ↦ ?_⟩
  obtain ⟨hxy, hl, hr⟩ := ordered_edge (fun x y ↦ coherentSeq y x) e
  have hx : e.left < z := he.elim (fun h ↦ (hb h).trans_lt hz)
    (fun h ↦ hxy.trans ((hb h).trans_lt hz))
  rcases eq_or_ne (coherentSeq e.right e.left) (coherentSeq z e.left) with h | h
  · exact Or.inl ((hl.trans h).le.trans_lt
      (Nat.lt_succ_of_le (le_max_left _ _)))
  have hm' : coherentSeq e.right e.left ≤ m e.right :=
    hm e.right ⟨_, ⟨hxy, hx, h⟩, rfl⟩
  exact Or.inr (hr.trans_lt (Nat.lt_succ_of_le (hm'.trans (le_max_right _ _))))

end TopologyByExample.MooreGraphs.Coherent
