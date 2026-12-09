/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Quotient

/-!
# Bellamy's problem: the quotient by the sets `T({p})` is locally connected

Problem TBE-OP-3642 (Lewis's list, Problem 152, attributed to Bellamy) asks: if Jones's set
function `T` is continuous on a metric continuum `S`, is the finest quotient of `S` collapsing
each `T({p})` to a point locally connected? The answer is yes: this is part of Theorem 3.7 of
J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer. Math. Soc. 145
(2017) 893–899 (arXiv:1511.07083), which was read in full. Since the relation `y ∈ T({x})` is
already an equivalence relation (the paper's Theorem 3.4), the finest such quotient has the sets
`T({p})` as its fibres. The paper takes the local connectedness from S. Macías, Colloq. Math. 109
(2007) 163–170, Theorem 3.4, which was not obtained; the argument used here is our own
(`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Quotient`) and does not use
metrizability. Not claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3642

/-- If Jones's set function `T` is continuous on a metric continuum `S`, the finest quotient of
`S` collapsing each `T({p})` is locally connected. -/
theorem proved :
    PearlTopologyProceedings2.Lewis152BellamyTContinuousQuotientLocallyConnected := by
  intro S Q _ _ q hS hT hq hgen
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  have hfib : ∀ x y : S, q x = q y ↔ y ∈ jonesT ({x} : Set S) := by
    intro x y
    rw [hgen]
    exact ⟨fun H => H _ (jonesSetoid hT).iseqv.refl (fun _ _ => (jonesSetoid hT).iseqv.symm)
      (fun _ _ _ => (jonesSetoid hT).iseqv.trans) (fun _ _ hab => hab),
      fun hxy R _ _ _ hR => hR x y hxy⟩
  exact JonesTCont.locallyConnectedSpace_of_isQuotientMap hT hq hfib

end TopologyByExample.OpenProblems.Solutions.TbeOp3642
