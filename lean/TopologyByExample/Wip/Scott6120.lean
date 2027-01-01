/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottUniversalSequence
public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.OpenProblems.Resolved.FirstScottEquivalence

/-!
# A restricted counterexample problem equivalent to TBE-OP-6120

The reduction to a sequence is recorded here. The impossibility of
that sequence follows from first-countable Scott sobriety.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ScottLowerBounds
open TopologyByExample.ScottSequences

namespace TopologyByExample.OpenProblems.Scott6120

/-- The original profile exists exactly when this restricted configuration
occurs in a first-countable locally compact Scott dcpo. -/
theorem op6120_iff :
    DomainProfiles.DomainProfile00001000100101000000100 ↔
      ∃ (X : Type) (_ : TopologicalSpace X), DSpace X ∧ ScottTopologySpace X ∧
        FirstCountableTopology X ∧ LocallyCompactSpace X ∧ Configuration X := by
  constructor
  · rintro ⟨X, _, _, _, _, -, _, -, _, -, -, -, -, -, hs⟩
    obtain ⟨A, -, hi, _, hf, hl, hd, ht, htop, -⟩ := separable_counterexample hs
    have : IrreducibleSpace A := Subtype.irreducibleSpace hi
    exact ⟨A, _, hd, ht, hf, hl, configuration_of_piWeight separable_pi htop⟩
  rintro ⟨X, _, _, _, _, _, x, p, -, -, hlim, hfin, -, -⟩
  apply Resolved.FirstScottEquivalence.of_not_sober (X := X)
  intro hs
  have hi : IsIrreducible (univ : Set X) := by
    refine ⟨⟨x, mem_univ _⟩, ?_⟩
    rintro U V hu hv ⟨u, -, hU⟩ ⟨v, -, hV⟩
    obtain ⟨i, hi⟩ := (((hlim u).eventually (hu.mem_nhds hU)).and
      ((hlim v).eventually (hv.mem_nhds hV))).exists
    exact ⟨p i, mem_univ _, hi⟩
  obtain ⟨z, hz⟩ := QuasiSober.sober hi isClosed_univ
  exact infinite_univ ((hfin z (notMem_empty _)).subset fun i _ ↦
    specLE_iff_specializes.mpr (hz.specializes (mem_univ (p i))))

end TopologyByExample.OpenProblems.Scott6120
