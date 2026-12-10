/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.Selection
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff

/-!
# A Cantor parametrization of each metric fiber

The graph over the parameter space is closed. On its inverse image under a fixed
Cantor surjection, prescribe that surjection as the selection. Any extension of this
partial selection onto the product then runs through every point of every fiber.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- A continuous family of nonempty closed subspaces of a compact metric space
over a zero-dimensional compact base admits a continuous parametrization which is
surjective on each fiber. -/
theorem cantor_fiber_parameter {P M : Type} [TopologicalSpace P] [CompactSpace P] [T2Space P]
    [ZeroDimensionalSpace P] [Nonempty M] [MetricSpace M] [CompactSpace M]
    (F : P → Set M) (hne : ∀ p, (F p).Nonempty)
    (hc : IsClosed {v : P × M | v.2 ∈ F v.1})
    (ho : ∀ O, IsOpen O → IsOpen {p | (F p ∩ O).Nonempty}) :
    ∃ g : C(P × (ℕ → Bool), M), ∀ p, range (fun c => g (p, c)) = F p := by
  classical
  obtain ⟨r, hr, hrs⟩ := exists_nat_bool_continuous_surjective_of_compact M
  let D : Set (P × (ℕ → Bool)) := {v | r v.2 ∈ F v.1}
  have hD : IsClosed D := hc.preimage (continuous_fst.prodMk (hr.comp continuous_snd))
  let S (v : P × (ℕ → Bool)) := if v ∈ D then {r v.2} else F v.1
  have hs (O : Set M) (hO : IsOpen O) : IsOpen {v | (S v ∩ O).Nonempty} := by
    have hrO := hO.preimage (hr.comp (continuous_snd (X := P)))
    have hFO := (ho O hO).preimage (continuous_fst (Y := ℕ → Bool))
    convert hFO.inter (hrO.union hD.isOpen_compl) using 1
    ext v
    by_cases hv : v ∈ D
    · have hm : r v.2 ∈ F v.1 := hv
      suffices r v.2 ∈ O → ∃ y ∈ F v.1, y ∈ O by
        simpa [S, hv, inter_nonempty_iff_exists_left] using this
      exact fun h => ⟨_, hm, h⟩
    · simp [S, hv]
  have hsn (v) : (S v).Nonempty := by
    by_cases hv : v ∈ D <;> simp [S, hv, hne]
  have hsc (v) : IsClosed (S v) := by
    by_cases hv : v ∈ D
    · simp [S, hv]
    · simpa [S, hv] using hc.preimage
        ((continuous_const (y := v.1)).prodMk (continuous_id (X := M)))
  obtain ⟨g, hg⟩ := clopen_selection S hs hsn hsc
  refine ⟨g, fun p => le_antisymm ?_ ?_⟩
  · rintro _ ⟨c, rfl⟩
    have h := hg (p, c)
    by_cases hv : (p, c) ∈ D
    · rw [show S (p, c) = {r c} by simp [S, hv]] at h
      change g (p, c) ∈ F p
      rw [mem_singleton_iff.1 h]
      exact hv
    · simpa [S, hv] using h
  · intro m hm
    obtain ⟨c, rfl⟩ := hrs m
    have hv : (p, c) ∈ D := hm
    exact ⟨c, by simpa [S, hv] using hg (p, c)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
