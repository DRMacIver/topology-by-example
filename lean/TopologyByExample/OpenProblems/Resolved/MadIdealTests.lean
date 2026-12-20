/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart03
import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# The positive sets in two MAD questions

Strong MADness supplies a witness in the generated ideal meeting every member of a
sequence of positive sets infinitely often. At the opposite extreme, the formulation
of the extension question allows a family generating the entire power set as its ideal.
The one-member family containing the integers then disproves the extension conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.MadIdealTests

open Solutions.TbeOp0201 BetaNatAndUltrafilters RecentProgress3Part2

/-- TBE-OP-1293. A single member witnesses weak tightness for all terms. -/
theorem weakTightness (h : (𝔠 : Cardinal.{0}) = ℵ₁) : RaghavanStepransWeaklyTightMadFamilyZfc := by
  obtain ⟨𝒜, h𝒜, hs⟩ := Solutions.AgySetTheoryWave6B.stronglyMADFamilyExistsInZFC_of_ch h
  refine ⟨𝒜, h𝒜, fun I hi => ?_⟩
  obtain ⟨a, ha, hmeet⟩ := hs I (fun n F hf hfin => hi n ⟨F, hf, hfin⟩)
  exact ⟨a, inIdeal_of_mem ha, infinite_univ.mono fun n _ => hmeet n⟩

/-- TBE-OP-2998 reduces to the negation of TBE-OP-0191. The catalogue permits finite
almost disjoint families, whereas a maximal almost disjoint family must be infinite. -/
theorem extension_iff : RpcImpliesNowhereMadExtendsCompletelySeparable ↔
    ¬ EveryMadFamilyIplusAdRefinement := by
  classical
  refine ⟨fun h hr => ?_, fun h hr => (h hr).elim⟩
  have had : CardinalCharacteristics.IsAlmostDisjointFamily {Set.univ} := by
    refine ⟨?_, ?_⟩
    · rintro _ rfl
      exact infinite_univ
    · rintro _ rfl _ rfl hne
      exact (hne rfl).elim
  obtain ⟨𝒜, hsub, hm, _⟩ := h hr _ had (by
    intro X hx
    have := hx {Set.univ} (by simp)
    simp at this)
  have hu : Set.univ ∈ 𝒜 := hsub (mem_singleton _)
  exact mad_not_inIdeal_univ hm (inIdeal_of_mem hu)

end TopologyByExample.OpenProblems.Resolved.MadIdealTests
