/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.OpenProblems.Resolved.ScottCover.Cover
import TopologyByExample.OpenProblems.Resolved.ScottCover.Selection
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.ScottBridge

/-!
# A Lindelöf Scott space whose square is not Lindelöf

For TBE-OP-11426 take two families of countable compact subsets of the real
line, both ordered by reverse inclusion. In the first family all members of
an uncountable set `A` are relatively isolated whenever present. The second
family consists of subsets of `A`. The two copies of each singleton in `A`
give a pair in the square. Every point of the square has an open neighbourhood
containing only countably many such pairs. Thus the square is not Lindelöf.
Since k-Lindelöf spaces are ω-Lindelöf and have Lindelöf squares, the first
power fails to be k-Lindelöf.

The choice of `A` ensures Lindelöfness. The parameter spaces for both families
are spaces of continuous maps on finite powers of a convergent sequence. The
extra coordinates recording isolating radii let us control Scott convergence
on the first family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.ScottCover

/-- TBE-OP-11426. A Lindelöf space with the Scott topology need not be k-Lindelöf. -/
public theorem proved : RankedTriple0685 := by
  have : ∀ n, Countable (Shape n) := countable_shape
  have : ∀ n, PolishSpace (Code n) := polish_code
  obtain ⟨A, hA, hs⟩ := exists_sparse Code Shape (fun _ z x ↦ x.1 z)
    (fun _ z ↦ (continuous_eval_const z).comp continuous_fst)
  refine ⟨Point A, inferInstance, ?_, lindelof hs,
    Solutions.ScottBridge.scottTopologySpace Point.scott⟩
  intro hk
  exact Point.not_lindelof_square hA
    (MengerMore.lindelof_square (CoverGames.omegaLindelof_of_k hk))

end TopologyByExample.OpenProblems.Resolved.ScottCover
