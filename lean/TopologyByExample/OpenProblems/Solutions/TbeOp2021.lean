/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition

/-!
# Continuity of `T` and a block with interior force indecomposability

Problem TBE-OP-2021 (Houston Problem 163, Bellamy) asks: if Jones's set function `T` is
continuous on a compact Hausdorff continuum `S` and `T({p})` has nonempty interior for some
`p ∈ S`, must `S` be indecomposable? The answer is yes: for metric continua this is Theorem 3.12
(see also Corollary 3.13) of J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function
T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in full. The
paper works with metric continua throughout. The argument formalized here never uses
metrizability and so applies to compact Hausdorff continua as the problem asks; this extension is
our own observation, not stated in a source we read and not checked by a human.

The proof is in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`. The
paper's partition theorem (its Theorem 3.4) and Theorem 3.12 are followed there, rewritten with
open sets instead of sequences. The paper cites idempotence of `T` to S. Macías, *Topics on
Continua* (2005), Theorem 3.2.8, the existence of a minimal block to S. Macías, Colloq. Math. 109
(2007) 163–170, Theorem 3.7, and the case `T({p}) = S` of Theorem 3.12 to the same book,
Theorem 3.1.34; it also uses the connectedness of `T({x})`. Those two sources were not
obtained; these facts are proved here by our own arguments. Not claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2021

/-- If Jones's set function `T` is continuous on a continuum and some `T({p})` has nonempty
interior, the continuum is indecomposable. -/
theorem proved :
    HoustonAndNadlerContinua.BellamyContinuousJonesTNonemptyInteriorIndecomposable := by
  intro S _ hS hT ⟨p, hp⟩
  refine ⟨hS, fun hdec => ?_⟩
  obtain ⟨_, _, _, _⟩ := hS
  exact hp.ne_empty (JonesTCont.interior_jonesT_singleton_eq_empty hT hdec.2 p)

end TopologyByExample.OpenProblems.Solutions.TbeOp2021
