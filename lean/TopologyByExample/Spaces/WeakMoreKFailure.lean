/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreKCover
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Uncountably many factors prevent the compact-set covering property

An uncountable supply of distinct labels suffices. There is no bound
on the cardinality of the full index set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Cardinal CoverGames

variable {I G : Type} [One G] [TopologicalSpace G] {L : Set I}

theorem not_k_lindelof [Uncountable I] : ¬CountableSubcover .compact (Mixed G L) := by
  let D := ℕ → Bool
  have h (J : Type) [Infinite J] : #(J × ℕ) = #J := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  rcases le_total #I #D with h₁ | h₁
  · obtain ⟨f⟩ := h₁
    obtain ⟨e⟩ := (h I).le
    exact Row.not_thin e f
  have : Uncountable D := by
    apply aleph0_lt_mk_iff.mp
    dsimp [D]
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_bool]
    exact cantor _
  obtain ⟨e⟩ := (h D).le.trans h₁
  exact Row.not_thin e (Function.Embedding.refl D)

end TopologyByExample.WeakProduct.Switch
