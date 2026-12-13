/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Tactic.Linarith

/-!
# Complements of plane rectangles

The four half-planes outside the sides can be added in cyclic order so that
each meets the union of its predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

open Set

/-- The complement of a closed square is connected. -/
public theorem rectangle_compl (a b : ℝ) :
    IsConnected ((Icc (a - 2) (a + 2) ×ˢ Icc (b - 2) (b + 2) : Set (ℝ × ℝ))ᶜ) := by
  let L := Iio (a - 2) ×ˢ (univ : Set ℝ)
  let B := (univ : Set ℝ) ×ˢ Iio (b - 2)
  let R := Ioi (a + 2) ×ˢ (univ : Set ℝ)
  let T := (univ : Set ℝ) ×ˢ Ioi (b + 2)
  have hL : IsConnected L := isConnected_Iio.prod isConnected_univ
  have hB : IsConnected B := isConnected_univ.prod isConnected_Iio
  have hR : IsConnected R := isConnected_Ioi.prod isConnected_univ
  have hT : IsConnected T := isConnected_univ.prod isConnected_Ioi
  have h₁ : IsConnected (L ∪ B) := hL.union
    ⟨(a - 3, b - 3), ⟨show a - 3 < a - 2 by linarith, trivial⟩,
      ⟨trivial, show b - 3 < b - 2 by linarith⟩⟩ hB
  have h₂ : IsConnected (L ∪ B ∪ R) := h₁.union
    ⟨(a + 3, b - 3), .inr ⟨trivial, show b - 3 < b - 2 by linarith⟩,
      ⟨show a + 2 < a + 3 by linarith, trivial⟩⟩ hR
  have h₃ : IsConnected (L ∪ B ∪ R ∪ T) := h₂.union
    ⟨(a + 3, b + 3), .inr ⟨show a + 2 < a + 3 by linarith, trivial⟩,
      ⟨trivial, show b + 2 < b + 3 by linarith⟩⟩ hT
  convert h₃ using 1
  ext ⟨x, y⟩
  simp only [L, B, R, T, mem_union, mem_compl_iff, mem_prod, mem_Icc, mem_univ, mem_Iio,
    mem_Ioi, true_and, and_true]
  grind

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
