/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailRecursion

/-!
# Interleaved cofinal sequences of length ω₁

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

/-- Two sequences of cuts with alternating order, reaching the end of the alphabet. -/
structure Alternating (I : Type) [LinearOrder I] where
  /-- The earlier cut in a pair. -/
  a : OmegaOne → I
  /-- The later cut in a pair. -/
  b : OmegaOne → I
  /-- The cuts are distinct. -/
  same : ∀ i, a i < b i
  /-- The pairs are disjoint and increasing. -/
  before : ∀ i j, i < j → b i < a j
  /-- The earlier cuts are cofinal. -/
  cofinal : ∀ c, ∃ i, c ≤ a i

theorem alternating [Nonempty I] (hs : ¬Short I) (hl : ¬Long I) :
    Nonempty (Alternating I) := by
  have hg : ¬∀ g : OmegaOne → I, ∃ b, ∀ i, g i < b := fun h ↦ hl (long_of_bound h)
  push Not at hg
  obtain ⟨g, hg⟩ := hg
  have step (x : I) : ∃ y, x < y := by
    obtain ⟨y, hy⟩ := above_countable hs (countable_singleton x)
    exact ⟨y, hy _ rfl⟩
  choose f hf using step
  obtain ⟨a, ha, hab⟩ := sequence hs f g
  refine ⟨a, f ∘ a, fun i ↦ hf (a i), hab, fun c ↦ ?_⟩
  obtain ⟨i, hi⟩ := hg c
  exact ⟨i, hi.trans (ha i).le⟩

namespace Alternating

variable (e : Alternating I)

/-- A positive earlier cut with no positive later cuts from preceding pairs. -/
def paint : Set (Space I) :=
  {x | ⊤ ∈ x.val ∧ ∃ i, (e.a i : WithTop I) ∈ x.val ∧
    ∀ j < i, (e.b j : WithTop I) ∉ x.val}

theorem earlier (i : OmegaOne) : point (e.a i) ∈ e.paint := by
  refine ⟨top_mem_tail _, i, mem_tail.mpr le_rfl, fun j hj h ↦ ?_⟩
  exact (e.before j i hj).not_ge (mem_tail.mp h)

theorem later (i : OmegaOne) : point (e.b i) ∉ e.paint := by
  rintro ⟨_, j, hj, hn⟩
  rcases lt_trichotomy j i with h | h | h
  · exact ((e.same j).trans ((e.before j i h).trans (e.same i))).not_ge (mem_tail.mp hj)
  · subst j
    exact (e.same i).not_ge (mem_tail.mp hj)
  exact hn i h (mem_tail.mpr le_rfl)

end Alternating

end TopologyByExample.OrdinalTail
