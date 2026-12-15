/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.Prodanov
import TopologyByExample.OpenProblems.Solutions.CriticalPowers.CriticalBound
import TopologyByExample.OpenProblems.Solutions.CriticalContinuum

/-!
# The supremum of critical powers is attained

We answer Question 4.20(e) of Dikranjan, He and Peng, *Open questions on
products of minimal groups*, QAGT 42 (2024). The proposed non-attainment
is impossible in ZFC.

The Prodanov–Stoyanov theorem embeds every minimal abelian group densely
in a compact abelian group. A nonminimal power is then already detected
on at most continuum many coordinates. The example for TBE-OP-1556 attains
this bound even among strongly pseudocompact groups.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.CriticalSupremum
open CriticalPowers CriticalContinuum QagtPartQ3

/-- Every minimal abelian group has critical power at most continuum. -/
public theorem critical_le_continuum {G : Type} [CommGroup G] [TopologicalSpace G]
    (hm : IsMinimalGroup G) : critPowerMinimality G ≤ 𝔠 := by
  have := hm.1
  have := hm.2.1
  unfold critPowerMinimality
  by_cases h : ∀ I : Type, IsMinimalGroup (I → G)
  · exact (csInf_le (OrderBot.bddBelow _) (Or.inr ⟨rfl, h⟩)).trans
      (one_lt_aleph0.trans aleph0_lt_continuum).le
  push Not at h
  obtain ⟨I, hi⟩ := h
  obtain ⟨K, _, _, _, _, _, f, hf, hfd⟩ := Prodanov.exists_compact_completion G hm
  obtain ⟨J, hj, hj'⟩ := small_failure f hf hfd I hi
  exact (csInf_le (OrderBot.bddBelow _) (Or.inl ⟨J, rfl, hj'⟩)).trans hj

/-- The critical power of some minimal abelian group attains the supremum in ZFC. -/
public theorem op1990 : ¬ DikranjanHePengCritPowerMinimalitySupNotAttained := by
  intro h
  obtain ⟨G, g, t, hm, _, hg⟩ := exists_critical_continuum
  have hlt := h G hm
  apply hlt.not_ge
  rw [hg]
  refine csSup_le ⟨𝔠, ⟨G, g, t, hm, hg⟩⟩ ?_
  rintro _ ⟨D, _, _, hd, rfl⟩
  exact critical_le_continuum hd

end TopologyByExample.OpenProblems.Solutions.CriticalSupremum
