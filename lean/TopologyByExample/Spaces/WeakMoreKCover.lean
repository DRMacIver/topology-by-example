/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreRows
public import TopologyByExample.Spaces.WeakMorePrefixes
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A compact-set cover from repeated prefixes

At two rows whose labels agree for long enough, require a failure of
the simultaneous activity changes in both rows. The resulting open
sets form a compact-set cover with no countable compact-set subcover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open CoverGames

namespace Row

variable {D I G : Type} [One G] {L : Set I} (e : D × ℕ ↪ I) (f : D ↪ (ℕ → Bool))

variable (G L) in
/-- Open sets indexed by agreeing prefixes of distinct labels. -/
def cover : Set (Set (Mixed G L)) :=
  {U | ∃ i j n, i ≠ j ∧ agree f i j n ∧ U = (test G L e i n ∪ test G L e j n)ᶜ}

variable [TopologicalSpace G]

theorem covers [Uncountable D] : Covers .compact (cover G L e f) := by
  intro K hk
  choose N hn using fun i ↦ (compact_escapes e i (show IsCompact K from hk)).exists
  obtain ⟨i, j, hij, he, ha⟩ := repeated_prefix f N
  refine ⟨_, ⟨i, j, N i, hij, ha, rfl⟩, fun x hx hm ↦ ?_⟩
  rcases hm with hi | hj
  · exact hn i hx hi
  rw [he] at hj
  exact hn j hx hj

theorem legal [Uncountable D] : Legal .compact (cover G L e f) := by
  have hc := covers (G := G) (L := L) e f
  obtain ⟨U, hu, _⟩ := hc _ isCompact_empty
  refine ⟨⟨U, hu⟩, ?_, ?_, hc⟩
  · rintro _ ⟨i, j, n, _, _, rfl⟩
    exact ((test_clopen _ _ _).union (test_clopen _ _ _)).isClosed.isOpen_compl
  rintro _ ⟨i, j, n, _, _, he⟩
  have h := mem_univ (point G L e i n)
  rw [he] at h
  exact h (.inl (point_test e i n))

include e f in
theorem not_thin [Uncountable D] : ¬CountableSubcover .compact (Mixed G L) := by
  intro h
  obtain ⟨V, hv, hc, ht⟩ := h.out _ (legal e f)
  choose i j n hij ha he using fun U : V ↦ hv U.property
  have := hc.to_subtype
  obtain ⟨N, hn⟩ := prefix_bounds f ((countable_range i).union (countable_range j))
  obtain ⟨U, hu, hs⟩ := ht _ (compact_points e N)
  let v : V := ⟨U, hu⟩
  change _ ⊆ v.val at hs
  rw [he v] at hs
  rcases hn _ (.inl (mem_range_self v)) _ (.inr (mem_range_self v)) (hij v) _ (ha v) with h₁ | h₂
  · exact hs (.inr (mem_range_self (i v))) (.inl (test_anti e _ h₁ (point_test _ _ _)))
  exact hs (.inr (mem_range_self (j v))) (.inr (test_anti e _ h₂ (point_test _ _ _)))

end Row

end TopologyByExample.WeakProduct.Switch
