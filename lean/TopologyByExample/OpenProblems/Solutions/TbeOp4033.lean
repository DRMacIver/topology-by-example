/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition

/-!
# Bellamy's empty-interior problem for `T({p})` in decomposable continua

Problem TBE-OP-4033 (Lewis's list, Problem 150, attributed to Bellamy) asks: if Jones's set
function `T` is continuous on a decomposable metric continuum `S`, must `T({p})` have empty
interior for every `p ∈ S`? The answer is yes. This is the contrapositive of Theorem 3.12 (one
direction of Corollary 3.13) of J. Camargo and C. Uzcátegui, *Continuity of the Jones' set
function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in
full.

The proof is in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`. The
paper's partition theorem (its Theorem 3.4) and Theorem 3.12 are followed there, rewritten with
open sets instead of sequences and for compact Hausdorff continua; metrizability is never used.
The paper cites idempotence of `T` to S. Macías, *Topics on Continua* (2005), Theorem 3.2.8, the
existence of a minimal block to S. Macías, Colloq. Math. 109 (2007) 163–170, Theorem 3.7, and the
case `T({p}) = S` of Theorem 3.12 to the same book, Theorem 3.1.34; it also uses the
connectedness of `T({x})`. Those two sources were not obtained; these facts are proved here by
our own arguments. Not claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4033

/-- If Jones's set function `T` is continuous on a decomposable metric continuum, then every
`T({p})` has empty interior. -/
theorem proved :
    PearlTopologyProceedings2.Lewis150BellamyTContinuousDecomposableEmptyInteriorSingletons := by
  intro S _ hS hdec hT p
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hS
  exact JonesTCont.interior_jonesT_singleton_eq_empty hT hdec.2 p

end TopologyByExample.OpenProblems.Solutions.TbeOp4033
