/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Additive

/-!
# Bellamy's problem: continuity of `T` implies `T`-additivity

Problem TBE-OP-1237 (Lewis's list, Problem 151, attributed to Bellamy) asks: if Jones's set
function `T` is continuous on a metric continuum `S`, must `S` be `T`-additive, that is,
`T(A ∪ B) = T(A) ∪ T(B)` for all closed `A, B ⊆ S`? The answer is yes. This is Corollary 3.8 of
J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer. Math. Soc.
145 (2017) 893–899 (arXiv:1511.07083), which was read in full.

The paper's proof goes through its Theorem 3.7 (the sets `T({x})` form a continuous decomposition
with locally connected quotient, the local connectedness taken from S. Macías, Colloq. Math. 109
(2007) 163–170, Theorem 3.4) and S. Macías, *Topics on Continua* (2005), Corollary 3.2.15; the
book is also cited there for Theorem 3.1.46. None of these sources was obtained. The additivity
argument formalized here is therefore our own: a localization lemma for `T`, the open sets of
non-additive pairs and their relative clopenness, connectedness im kleinen at the blocks
`T({a})` of a non-additive pair, induction over finite sets, and approximation of a closed set by
its finite subsets. It works for compact Hausdorff continua (metrizability is never used) and is
not claimed as new. The partition of the space into the sets `T({x})`, which it uses, follows the
paper's Theorem 3.4. The proofs are in the modules `Localization`, `Decomposition`, `Pairs` and
`Additive` of `TopologyByExample.OpenProblems.Solutions.JonesTContinuous`.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1237

/-- If Jones's set function `T` is continuous on a metric continuum, then the continuum is
`T`-additive. -/
theorem proved : PearlTopologyProceedings2.Lewis151BellamyTContinuousImpliesTAdditive := by
  intro S _ hS hT A B hA hB
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  exact JonesTCont.jonesT_union hT hA hB

end TopologyByExample.OpenProblems.Solutions.TbeOp1237
