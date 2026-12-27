/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Assigning one column to each frequency

A finite vector family in n-dimensional space is spanned by n entries chosen with
repetitions. Filling extra slots by the first column also handles a zero span.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.PengWuPowers

variable {n l : ℕ}

/-- A choice of n columns spanning all attainable values. -/
theorem spanning_assignment (v : Fin (l + 1) → Fin n → ℝ) :
    ∃ p : Fin n → Fin (l + 1), ∀ y ∈ Submodule.span ℝ (range v),
      ∃ t : Fin n → ℝ, ∑ r, t r • v (p r) = y := by
  classical
  obtain ⟨κ, a, ha, he, hi⟩ := exists_linearIndependent' ℝ v
  have : Finite κ := Finite.of_injective a ha
  let := Fintype.ofFinite κ
  have hle : Fintype.card κ ≤ Fintype.card (Fin n) := by
    simpa only [Module.finrank_pi] using hi.fintype_card_le_finrank
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hle
  let p := Function.extend e a (fun _ ↦ 0)
  have hs : range (v ∘ a) ⊆ range (v ∘ p) := by
    rintro _ ⟨i, rfl⟩
    exact ⟨e i, congrArg v (e.injective.extend_apply _ _ _)⟩
  refine ⟨p, fun y hy ↦ (Submodule.mem_span_range_iff_exists_fun ℝ (v := v ∘ p)).mp ?_⟩
  rw [← he] at hy
  exact Submodule.span_mono hs hy

end TopologyByExample.PengWuPowers
