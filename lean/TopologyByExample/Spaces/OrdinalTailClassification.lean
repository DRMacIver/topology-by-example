/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailPaint
public import TopologyByExample.Spaces.OrdinalTailFactor

/-!
# The exact cofinality criterion for real factorisation

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

theorem Alternating.not_tested (e : Alternating I) : ¬Tested e.colour := by
  rintro ⟨K, hk, he⟩
  obtain ⟨i, hi⟩ := miss_interval e.before hk
  have ha : Agree (point (e.a i)).val (point (e.b i)).val K := by
    intro t ht
    change (e.a i : WithTop I) ≤ t ↔ (e.b i : WithTop I) ≤ t
    have hle : (e.a i : WithTop I) ≤ e.b i := WithTop.coe_le_coe.mpr (e.same i).le
    exact ⟨fun h ↦ le_of_not_gt fun hb ↦ hi t ht ⟨h, hb⟩, hle.trans⟩
  have hh := he _ _ ha
  simp [colour, e.earlier i, e.later i] at hh

variable [Nonempty I]

theorem no_factor (hs : ¬Short I) (hl : ¬Long I) : ¬RFactorizableGroup (Space I) := by
  obtain ⟨e⟩ := alternating hs hl
  exact fun h ↦ e.not_tested (tested_of_factor h e.continuous_colour)

variable [WellFoundedLT I]

theorem factor_iff : RFactorizableGroup (Space I) ↔ Short I ∨ Long I := by
  refine ⟨fun h ↦ ?_, factor⟩
  by_cases hs : Short I
  · exact Or.inl hs
  exact Or.inr (of_not_not fun hl ↦ no_factor hs hl h)

theorem classification (I : Type) [LinearOrder I] [Nonempty I] [WellFoundedLT I] :
    (LindelofSpace (Space I) ↔ Short I) ∧
    (WeaklyLindelofSpace (Space I) ↔ Short I) ∧
    NarrowP.IsNarrow (Space I) ∧
    (RFactorizableGroup (Space I) ↔ Short I ∨ Long I) :=
  ⟨(covers I).1, (covers I).2, narrow I, factor_iff⟩

end TopologyByExample.OrdinalTail
