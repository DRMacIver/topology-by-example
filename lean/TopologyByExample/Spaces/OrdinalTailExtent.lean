/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCells
public import TopologyByExample.Spaces.OrdinalTailClassification

/-!
# The countable extent and local finiteness criteria

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

/-- Uncountable cofinality with a cofinal set of size at most ℵ₁. -/
def Middle (I : Type) [LinearOrder I] : Prop := ¬Short I ∧ ¬Long I

variable {I : Type} [LinearOrder I] [Nonempty I]

theorem no_extent (h : Middle I) :
    ¬∀ S : Set (Space I), ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨e⟩ := alternating h.1 h.2
  obtain ⟨D, hc, hd, he⟩ := e.closed_discrete
  exact fun hf ↦ aleph0_lt_aleph_one.not_ge
    (he.symm.trans_le (countableExtent_iff.mp hf D hc hd).le_aleph0)

variable [WellFoundedLT I]

theorem extent_iff :
    (∀ S : Set (Space I), ¬S.Countable → ∃ x, AccPt x (𝓟 S)) ↔ Short I ∨ Long I :=
  ⟨fun h ↦ Classical.byContradiction fun hn ↦ no_extent (not_or.mp hn) h, fun h ↦ (small h).extent⟩

theorem pseudo_iff : Pseudo (Space I) ↔ Short I ∨ Long I := by
  refine ⟨fun h ↦ ?_, fun h ↦ (small h).pseudo⟩
  by_contra hn
  obtain ⟨hs, hl⟩ := not_or.mp hn
  obtain ⟨e⟩ := alternating hs hl
  exact e.no_pseudo h

theorem factor_iff_pseudo :
    RFactorizableGroup (Space I) ↔ Pseudo (Space I) := factor_iff.trans pseudo_iff.symm

end TopologyByExample.OrdinalTail
