/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# Aronszajn subtrees of a splitting tree

Follow-up to TBE-OP-1346. The subtree is closed under restriction. A witness
at level `α` first differs strictly after `α`, as in Gruenhage and Moore,
*Perfect compacta and basis problems in topology*, Question 9.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Opit2Ch01To17

/-- Is it consistent that for each nonmetrizable perfectly normal compactum in
the `ω₁`-cube, its splitting tree contains no downward closed Aronszajn subtree? -/
def GruenhageMoorePerfectCompactumNoAronszajnSubtree : Prop :=
  ∀ K : Set (OmegaOne → Icc (0 : ℝ) 1),
    IsCompact K → PerfectlyNormalSpace K → ¬ MetrizableSpace K →
    let Node := Σ α : OmegaOne, Iio α → Icc (0 : ℝ) 1
    let inTK (p : Node) : Prop :=
      ∃ f ∈ K, ∃ g ∈ K,
        (∀ β : Iio p.1, f β.val = p.2 β ∧ g β.val = p.2 β) ∧
        f p.1 = g p.1 ∧ ∃ γ : OmegaOne, p.1 < γ ∧ f γ ≠ g γ
    ¬ ∃ S : Set Node, (∀ p ∈ S, inTK p) ∧ ¬ S.Countable ∧
      (∀ p ∈ S, ∀ α : OmegaOne, ∀ h : α < p.1,
        (⟨α, fun β ↦ p.2 ⟨β.val, lt_trans β.prop h⟩⟩ : Node) ∈ S) ∧
      (∀ α : OmegaOne, {p ∈ S | p.1 = α}.Countable) ∧
      (∀ C ⊆ S, (∀ p ∈ C, ∀ q ∈ C, ∀ h : p.1 ≤ q.1,
        ∀ β : Iio p.1, p.2 β = q.2 ⟨β.val, lt_of_lt_of_le β.prop h⟩) → C.Countable)

end TopologyByExample.OpenProblems.Opit2Ch01To17
