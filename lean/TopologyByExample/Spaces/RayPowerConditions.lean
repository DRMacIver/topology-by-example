/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerCoinitial
public import TopologyByExample.Spaces.RayPowerBaire
public import TopologyByExample.Spaces.RayPowerCountablyCompact

/-!
# Cofinality and endpoints for closed-ray powers

We collect the implications between the order conditions appearing
in the criteria for the product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology

variable {A : Type} [LinearOrder A]

theorem cofinal_of_countable [Countable A] : SmallCof A :=
  ⟨univ, countable_univ, fun a ↦ ⟨a, mem_univ _, le_rfl⟩⟩

theorem coinitial_of_countable [Countable A] : SmallCoinit A :=
  ⟨univ, countable_univ, fun a ↦ ⟨a, mem_univ _, le_rfl⟩⟩

theorem cofinal_of_top (h : ∃ a : A, IsTop a) : SmallCof A := by
  obtain ⟨a, ha⟩ := h
  exact ⟨{a}, countable_singleton _, fun b ↦ ⟨a, mem_singleton _, ha b⟩⟩

theorem coinitial_of_bot (h : ∃ a : A, IsBot a) : SmallCoinit A := by
  obtain ⟨a, ha⟩ := h
  exact ⟨{a}, countable_singleton _, fun b ↦ ⟨a, mem_singleton _, ha b⟩⟩

theorem upper_of_top (h : ∃ a : A, IsTop a) (s : Set A) (_ : s.Countable) : BddAbove s :=
  ⟨h.choose, fun b _ ↦ h.choose_spec b⟩

theorem lower_of_bot (h : ∃ a : A, IsBot a) (s : Set A) (_ : s.Countable) : BddBelow s :=
  ⟨h.choose, fun b _ ↦ h.choose_spec b⟩

theorem top_of_cofinal (h : SmallCof A) (hu : ∀ s : Set A, s.Countable → BddAbove s) :
    ∃ a : A, IsTop a := by
  obtain ⟨D, hd, hf⟩ := h
  obtain ⟨a, ha⟩ := hu D hd
  refine ⟨a, fun b ↦ ?_⟩
  obtain ⟨d, hD, he⟩ := hf b
  exact he.trans (ha hD)

theorem bot_of_coinitial (h : SmallCoinit A) (hl : ∀ s : Set A, s.Countable → BddBelow s) :
    ∃ a : A, IsBot a := by
  obtain ⟨D, hd, hf⟩ := h
  obtain ⟨a, ha⟩ := hl D hd
  refine ⟨a, fun b ↦ ?_⟩
  obtain ⟨d, hD, he⟩ := hf b
  exact (ha hD).trans he

theorem no_top [NoMaxOrder A] : ¬ ∃ a : A, IsTop a := by
  rintro ⟨a, ha⟩
  obtain ⟨b, hb⟩ := exists_gt a
  exact hb.not_ge (ha b)

theorem no_bot [NoMinOrder A] : ¬ ∃ a : A, IsBot a := by
  rintro ⟨a, ha⟩
  obtain ⟨b, hb⟩ := exists_lt a
  exact hb.not_ge (ha b)

theorem not_reverse [Nonempty A] (h : ¬ ∃ a : A, IsTop a) : ¬ WellFoundedGT A := by
  intro hw
  exact h ⟨wellFounded_gt.min univ univ_nonempty,
    fun b ↦ not_lt.mp (wellFounded_gt.not_lt_min _ (mem_univ b))⟩

theorem incomplete_of_no_bot (h : ¬ ∃ a : A, IsBot a) :
    ¬ ∀ s : Set A, ∃ a, IsLUB s a := by
  intro hc
  obtain ⟨a, -, ha⟩ := hc ∅
  exact h ⟨a, fun b ↦ ha (show b ∈ upperBounds (∅ : Set A) by simp)⟩

theorem incomplete_of_no_top (h : ¬ ∃ a : A, IsTop a) :
    ¬ ∀ s : Set A, ∃ a, IsLUB s a := by
  intro hc
  obtain ⟨a, ha, -⟩ := hc univ
  exact h ⟨a, fun b ↦ ha (mem_univ b)⟩

end TopologyByExample.RayPowers
