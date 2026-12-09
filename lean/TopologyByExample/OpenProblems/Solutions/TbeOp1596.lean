/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Quotient

/-!
# Bellamy's Problem 162: the decomposition into the sets `T({p})`

Problem TBE-OP-1596 (Houston Problem 162, attributed to Bellamy) asks: if Jones's set function
`T` is continuous on a compact Hausdorff continuum `S`, must `{T({p}) | p ∈ S}` be a continuous
decomposition of `S` with locally connected quotient? The answer is yes. For metric continua this
is Theorem 3.7 of J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc.
Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in full; the paper presents
its Theorem 3.11, derived from Theorem 3.7, as the answer to Problem 162. The paper works with
metric continua throughout. The argument formalized here never uses metrizability and so applies
to compact Hausdorff continua as the problem asks; this extension is our own observation, not
stated in a source we read and not checked by a human.

That the sets `T({p})` partition `S` is the paper's Theorem 3.4, proved in
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition` (idempotence of `T`
and the existence of a minimal block, which the paper cites to S. Macías, are proved there by our
own arguments). Continuity of the decomposition, the Hausdorff property of the quotient and its
local connectedness are proved in
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Quotient`; the paper takes local
connectedness from S. Macías, Colloq. Math. 109 (2007) 163–170, Theorem 3.4, which was not
obtained, and the argument there is our own. Not claimed as new.

## Main results

* `proved`: the problem's statement, with the quotient of `S` by `y ∈ T({x})` as witness.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1596

/-- If Jones's set function `T` is continuous on a compact Hausdorff continuum `S`, the sets
`T({p})` form a continuous decomposition of `S` whose quotient is locally connected. -/
theorem proved :
    HoustonAndNadlerContinua.BellamyContinuousJonesTContinuousDecompositionLocallyConnected := by
  intro S _ hS hT
  obtain ⟨_, _, _, _⟩ := hS
  let s := jonesSetoid hT
  have hq : Topology.IsQuotientMap (Quotient.mk s) := isQuotientMap_quotient_mk'
  have hfib : ∀ x y : S, Quotient.mk s x = Quotient.mk s y ↔ y ∈ jonesT ({x} : Set S) :=
    fun _ _ => Quotient.eq
  refine ⟨Quotient s, inferInstance, Quotient.mk s,
    ⟨JonesTCont.t2Space_of_isQuotientMap hT hq hfib, hq.continuous,
      JonesTCont.isOpenMap_of_isQuotientMap hT hq hfib,
      JonesTCont.isClosedMap_of_isQuotientMap hT hq hfib, hq.surjective, fun y => ?_⟩,
    JonesTCont.locallyConnectedSpace_of_isQuotientMap hT hq hfib, fun p => ?_⟩
  · have := JonesTCont.t2Space_of_isQuotientMap hT hq hfib
    exact (isClosed_singleton.preimage hq.continuous).isCompact
  · ext y
    change Quotient.mk s y = Quotient.mk s p ↔ y ∈ jonesT ({p} : Set S)
    rw [hfib, JonesTCont.mem_jonesT_singleton_comm hT]

end TopologyByExample.OpenProblems.Solutions.TbeOp1596
