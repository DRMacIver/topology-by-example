/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Threshold

/-!
# Consecutive counts for the column construction

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PengWuPowers

open Set Cardinal Topology TopologicalSpace

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- Uniform consecutive oscillations on a cofinal family of earlier rows. -/
theorem consecutive_counts (X : Set Ω) (hX : ∀ γ, ∃ α ∈ X, γ < α) (m : ℕ) :
    ∃ A ⊆ X, (∀ γ, ∃ a ∈ A, γ < a) ∧ ∀ γ, ∃ b : Fin (m + 1) → Ω,
      (∀ j, b j ∈ X) ∧ (∀ j, γ < b j) ∧
      ∀ a ∈ A, (∀ j, a < b j) →
        ∀ j, PengWu.count a (b j) = PengWu.count a (b 0) + j.val :=
  consecutive _ _ PengWu.weight_coherent PengWu.traceBelowAxioms X hX m

end TopologyByExample.PengWuPowers
