/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularGame
import all TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.TinyBundle057

/-!
# Compact sets excluded by a strategy at infinity

A compact subset of the closure of any set of replies is already
excluded after some finite history from that set. Countably many
possible replies therefore have Lindelöf closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X]

/-- A family of closed compact sets indexed by finite histories. -/
structure CompactMoves (X : Type*) [TopologicalSpace X] where
  /-- The compact set excluded after the given replies. -/
  K : (n : ℕ) → (Fin n → X) → Set X
  /-- Each move is compact. -/
  compact : ∀ n t, IsCompact (K n t)
  /-- Each move is closed. -/
  closed : ∀ n t, IsClosed (K n t)
  /-- The moves with replies in a set are cofinal on its closure. -/
  cofinal : ∀ (A L : Set X), IsCompact L →
    ∃ (n : ℕ) (t : Fin n → A), closure A ∩ L ⊆ K n (Subtype.val ∘ t)

variable [LocallyRelativelyCompactSpace X] [h : WSpace (OnePoint X)]

/-- If no restriction of the strategy excludes all replies from a given
compact set, the second player can stay there forever. -/
theorem compact_moves : Nonempty (CompactMoves X) := by
  obtain ⟨U, hu, hw⟩ := h.out ∞
  choose K hk he using fun n t ↦ hasBasis_nhds_infty.mem_iff.mp
    (hu n ((↑) ∘ (t : Fin n → X)))
  refine ⟨K, fun n t ↦ (hk n t).2, fun n t ↦ (hk n t).1, fun A L hl ↦ ?_⟩
  obtain ⟨V, hv, hs, hc⟩ := SatJ.exists_open_compact_closure hl
  have hm : ∃ (n : ℕ) (t : Fin n → A), A ∩ V ⊆ K n (Subtype.val ∘ t) := by
    by_contra! hn
    have step (n : ℕ) (t : Fin n → A) :
        {z : A | z.val ∈ V ∧ z.val ∉ K n (Subtype.val ∘ t)}.Nonempty := by
      obtain ⟨z, ⟨hz, hz'⟩, hne⟩ := not_subset.mp (hn n t)
      exact ⟨⟨z, hz⟩, hz', hne⟩
    obtain ⟨s, hst⟩ := play _ step
    have ht := hw (fun n ↦ ↑(s n).val) fun n ↦
      he n (Subtype.val ∘ past s n) (Or.inl ⟨_, (hst n).2, rfl⟩)
    have hg := (isOpen_compl_image_coe.mpr ⟨isClosed_closure, hc⟩).mem_nhds
      (show (∞ : OnePoint X) ∈ ((↑) '' closure V : Set (OnePoint X))ᶜ from infty_notMem_image_coe)
    obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.mpr hg)).exists
    exact hn (mem_image_of_mem _ (subset_closure (hst n).1))
  obtain ⟨n, t, ht⟩ := hm
  refine ⟨n, t, fun x hx ↦ closure_minimal ht (hk n _).1 ?_⟩
  apply mem_closure_iff.mpr
  intro G hg hxg
  obtain ⟨z, ⟨hz, hz'⟩, hza⟩ := mem_closure_iff.mp hx.1 _ (hg.inter hv) ⟨hxg, hs hx.2⟩
  exact ⟨z, hz, hza, hz'⟩

/-- Countable sets have Lindelöf closure. -/
theorem lindelof_closure {A : Set X} (ha : A.Countable) : IsLindelof (closure A) := by
  obtain ⟨M⟩ := compact_moves (X := X)
  have := ha.to_subtype
  have hL := isLindelof_iUnion fun n ↦ isLindelof_iUnion fun t : Fin n → A ↦
    (M.compact n (Subtype.val ∘ t)).isLindelof
  refine hL.of_isClosed_subset isClosed_closure fun x hx ↦ ?_
  obtain ⟨n, t, hs⟩ := M.cofinal A {x} isCompact_singleton
  exact mem_iUnion₂.mpr ⟨n, t, hs ⟨hx, rfl⟩⟩

end TopologyByExample.WSpace
