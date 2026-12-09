/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.KContinuous

/-!
# Continuity of `T` implies continuity of `K`

Problem TBE-OP-3363 (W. Lewis, *Problems from Topology Proceedings* (2003), continuum theory,
Problem 149, posed by Bellamy) asks: if Jones's set function `T` is continuous for a continuum
`S`, is the set function `K` also continuous for `S`? Here `K(A)` is the intersection of all
subcontinua having `A` in their interior, and continuity is as a self-map of the hyperspace of
nonempty closed subsets with the Vietoris topology. The answer is yes, for compact Hausdorff
continua and so in particular for the metric continua of the catalogue statement.

The proof is in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.KContinuous`. It
rests on the symmetry of the relation `y ∈ T({x})` for continua on which `T` is continuous, a
consequence of the partition theorem of J. Camargo and C. Uzcátegui, *Continuity of the Jones'
set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083, read in full),
formalized in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`. The
deduction of the continuity of `K` is our own argument; no published source recording the answer
was found. S. Macías, *A note on the set functions T and K*, Topology Proc. 46 (2015) 55–65, and
his book *Set Function T* (Springer, 2021) were not obtained and may treat the question. Not
claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3363

/-- If Jones's set function `T` is continuous for a metric continuum, so is `K`. -/
theorem proved : PearlTopologyProceedings2.Lewis149BellamyTContinuousImpliesKContinuous := by
  intro S _ hS hT
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  exact ⟨vjonesK, JonesTCont.continuous_vjonesK hT, fun _ => rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3363
