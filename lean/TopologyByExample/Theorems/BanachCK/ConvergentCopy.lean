/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Continuous copies of the convergent sequence

Discarding a prefix of an injective convergent sequence avoids its
limit and yields a continuous injection on the one-point compactification.
In a Hausdorff target this is a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Filter Topology OnePoint

namespace TopologyByExample.CompactHausdorff

variable {K : Type*} [TopologicalSpace K]

/-- A nontrivial convergent sequence can always avoid its own limit. -/
theorem hasNontrivialConvergentSequence_iff_onePoint :
    HasNontrivialConvergentSequence K ↔ ∃ i : C(OnePoint ℕ, K), Injective i := by
  constructor
  · rintro ⟨f, x, hf, ht⟩
    have hn : ∀ᶠ n in atTop, f n ≠ x :=
      (hf.tendsto_cofinite.mono_left atTop_le_cofinite).eventually (eventually_cofinite_ne x)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hn
    let g (n : ℕ) := f (n + N)
    have hg : Injective g := fun _ _ h ↦ Nat.add_right_cancel (hf h)
    have hne (n : ℕ) : g n ≠ x := hN _ (Nat.le_add_left _ _)
    refine ⟨continuousMapMkNat g x (ht.comp (tendsto_add_atTop_nat N)), ?_⟩
    intro u v h
    induction u using OnePoint.rec <;> induction v using OnePoint.rec
    · rfl
    · exact (hne _ h.symm).elim
    · exact (hne _ h).elim
    · exact congrArg ((↑) : ℕ → OnePoint ℕ) (hg h)
  · rintro ⟨i, hi⟩
    exact ⟨fun n : ℕ ↦ i n, i ∞, hi.comp OnePoint.coe_injective,
      (continuous_iff_from_nat i).mp i.continuous⟩

/-- Every infinite scattered compact Hausdorff space contains the convergent sequence. -/
theorem hasNontrivialConvergentSequence_of_infinite_scattered [Infinite K] [CompactSpace K]
    [T2Space K] [ScatteredSpace K] : HasNontrivialConvergentSequence K := by
  have : SeqCompactSpace K := compact_t2_scattered_seqCompact
  exact seqCompact_infinite_hasNontrivialConvergentSequence
    (not_finite_iff_infinite.mpr inferInstance)

end TopologyByExample.CompactHausdorff
