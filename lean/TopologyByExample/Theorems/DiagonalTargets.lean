/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin081
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Markov Rothberger spaces with small diagonal

A winning Markov strategy gives countably many targets. All points outside
the target set participate in specialisations from distinct pairs into the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A small diagonal suffices in place of the usual T₁ assumption. -/
theorem countable_of_markov_smallDiagonal (h : Wins .point .one .current X)
    (hd : SmallDiagonal X) : Countable X := by
  cases isEmpty_or_nonempty X with
  | inl => infer_instance
  | inr =>
    obtain ⟨a, ha⟩ := pointTargets h
    apply countable_univ_iff.mp
    refine ((countable_range a).union (hd.countable_specializing.image Prod.fst)).mono ?_
    intro x hx
    by_cases he : x ∈ range a
    · exact Or.inl he
    rw [← ha] at hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    refine Or.inr ⟨(x, a n), ⟨?_, a n, (mem_nhdsKer_singleton.mp hn).prod ?_⟩, rfl⟩
    · exact fun h' ↦ he ⟨n, h'.symm⟩
    · exact specializes_refl _

end TopologyByExample.CoverGames
