/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CoherentGapWedge
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Fréchet–Urysohn and sequential variants of Question 20(b)

The construction and obstruction are in the main library.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Topology

namespace TopologyByExample.OpenProblems.Resolved.FrechetGap

open QagtPartQ3

/-- The coherent gap example, stated for Hausdorff target groups. -/
public theorem no_countably_tight_group :
    ∃ (X : Type) (_ : TopologicalSpace X),
      NormalSpace X ∧ T1Space X ∧ FrechetUrysohnSpace X ∧
      ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
        IsTopologicalGroup G ∧ T2Space G ∧ CountablyTightSpace G ∧ IsEmbedding e :=
  TopologyByExample.FrechetGap.no_countably_tight_group

/-- TBE-OP-11158. The wedge is Fréchet–Urysohn and cannot embed in any sequential group. -/
public theorem op11158 : HrusakShibakovNormalFrechetNotEmbedInSeqGroupZfc := by
  obtain ⟨X, t, hn, ht, hf, h⟩ := no_countably_tight_group
  refine ⟨X, t, hn, ht, hf, ?_⟩
  rintro ⟨G, g, s, e, hg, hh, _, he⟩
  exact h ⟨G, g, s, e, hg, hh, CompactHausdorff.sequential_countablyTight, he⟩

/-- TBE-OP-11159. The same space is sequential. -/
public theorem op11159 : HrusakShibakovNormalSequentialNotEmbedInSeqGroupZfc := by
  obtain ⟨X, _, hn, ht, _, he⟩ := op11158
  exact ⟨X, inferInstance, hn, ht, inferInstance, he⟩

assert_standard_axioms op11158
assert_standard_axioms op11159

end TopologyByExample.OpenProblems.Resolved.FrechetGap
