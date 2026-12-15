/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Spaces.SpecialWalkTree.Tree

/-!
# Fleissner: under `MA(ℵ₁)` some special Aronszajn tree is countably paracompact

Fleissner showed that under `MA(ℵ₁)` every Aronszajn tree is normal in the tree topology. The main
library proves this for special trees, which are moreover perfectly normal and hence countably
paracompact (`SpecialAronszajn.IsSpecialTree.countablyParacompactSpace_of_martinsAxiom`), and
applies it to the special walk tree `SpecialWalk.WalkTree`. This refutes the statement of
TBE-OP-2576 in a model of `MA(ℵ₁)`, certified by
`TopologyByExample.Forcing.martinAxiomAleph1IndependentOfZFC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.FleissnerSpecialAronszajnMa

open SpecialWalk

/-- TBE-OP-2576, negated under `MA(ℵ₁)`: the special walk tree is countably paracompact. -/
theorem not_op2576 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ Opit1SetTheoretic.WatsonSpecialAronszajnTreeNotCountablyParacompact := fun hQ ↦
  hQ WalkTree WalkTree.ht (fun _ _ h ↦ WalkTree.isSpecialTree.ht_lt h)
    WalkTree.isSpecialTree.exists_pred WalkTree.lin
    (fun α ↦ ⟨WalkTree.isSpecialTree.countable_level α, WalkTree.nonempty_level α⟩)
    WalkTree.exists_antichains WalkTree.isTreeTopology
    (WalkTree.countablyParacompactSpace_of_martinsAxiom hMA)

end TopologyByExample.OpenProblems.Solutions.FleissnerSpecialAronszajnMa
