/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Lists

/-!
# Reading a finite chain through its first mark

From the last mark backwards, each remaining list test is large in the current region.
Read that test forwards within the record at the first mark. The resulting labels can
be made arbitrarily close to the chosen point while reserving the whole first region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

namespace Mark

/-- A test satisfied by all lists containing a final chain is large at the first mark. -/
theorem large_of_chain (p : Position X) (b : Mark X) (hb : b ∈ p.marks)
    (R : Set (List (Label X))) (hr : R ∈ tests b.data)
    (h : ∀ l : List (Label X), (∀ a ∈ p.marks, b.y.index ≤ a.y.index → a.y ∈ l) → l ∈ R) :
    ∃ n, Large R (n + 1) b.y.base := by
  let S := {a ∈ p.marks | b.y.index < a.y.index}
  have hs : S.Finite := p.finite.sep _
  by_cases hn : S.Nonempty
  · obtain ⟨c, hc, hmin⟩ := Set.exists_min_image S (fun a ↦ a.y.index) hs hn
    have hbc := Position.before_of_index hb hc.1 hc.2
    have ht : after R b.y ∈ tests c.data :=
      c.tails R (b.sub_info.trans hbc.1 hr) _ (hbc.1 (mem_insert _ _))
    have h' : ∀ l : List (Label X), (∀ a ∈ p.marks, c.y.index ≤ a.y.index → a.y ∈ l) →
        l ∈ after R b.y := by
      intro l hl
      apply h (b.y :: l)
      intro a ha he
      rcases Position.before_or_eq hb ha he with he | rfl
      · exact List.mem_cons_of_mem _ (hl a ha (hmin a ⟨ha, he.lt⟩))
      exact List.mem_cons_self
    obtain ⟨n, hlarge⟩ := large_of_chain p c hc.1 (after R b.y) ht h'
    have hav : Available R (n + 1) b.y.base :=
      ⟨b.y, b.y.mem, c.y.base, hbc.2.trans b.y.sub, hbc.2, hlarge⟩
    exact ⟨_, (b.answers R hr _ hav).1⟩
  have h0 : [b.y] ∈ R := by
    apply h
    intro a ha he
    rcases Position.before_or_eq hb ha he with he | rfl
    · exact (hn ⟨a, ha, he.lt⟩).elim
    exact List.mem_singleton_self _
  have hav : Available R 0 b.y.base :=
    ⟨b.y, b.y.mem, b.y.future, b.y.sub, le_rfl, h0⟩
  exact ⟨0, (b.answers R hr 0 hav).1⟩
termination_by {a ∈ p.marks | b.y.index < a.y.index}.ncard
decreasing_by
  apply ncard_lt_ncard _ hs
  refine ⟨fun a ha ↦ ⟨ha.1, hc.2.trans ha.2⟩, ?_⟩
  exact fun he ↦ (lt_irrefl c.y.index) (he hc).2

/-- Replay a large test in any neighbourhood of a mark, using its record alone. -/
theorem read (b : Mark X) (W : Set X) (ho : IsOpen W) (hw : b.y.x ∈ W)
    {R : Set (List (Label X))} (hr : R ∈ tests b.data)
    {n : ℕ} (h : Large R n b.y.base) :
    ∃ l ∈ R, ∀ y ∈ l, y ∈ labels b.data ∧ y.x ∈ W ∧ b.y.base ≤ y.future := by
  induction n generalizing R with
  | zero => exact ⟨[], h, by simp⟩
  | succ n ih =>
    obtain ⟨y, hy, he, hf, ht⟩ := (b.answers R hr n (h _ le_rfl)).2 W ho ⟨_, b.y.mem, hw⟩
    obtain ⟨l, hl, hk⟩ := ih (b.tails R hr y hy) ht
    refine ⟨y :: l, hl, fun z hz ↦ ?_⟩
    rcases List.mem_cons.mp hz with rfl | hz
    · exact ⟨hy, he, hf⟩
    exact hk z hz

end Mark

end TopologyByExample.PfaCharacter
