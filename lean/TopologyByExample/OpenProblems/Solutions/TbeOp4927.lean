/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid

/-!
# TBE-OP-4927: a compact T₀ homogeneous space need not be bihomogeneous

The catalogue statement `FrontierMined.ImplicationCompactT0HomogeneousBihomogeneous` is an
implication proposed by this project's homeomorphism-group implication miner: is every compact
T₀ homogeneous space bihomogeneous? It assumes neither the Hausdorff property nor connectedness
nor metrizability. (A compact homogeneous T₀ space is automatically T₁, since a minimal nonempty
closed set of a compact T₀ space is a point, so the statement is the same for compact T₁ spaces;
this remark is not formalized here.)

The answer is no. The counterexample here is the integers with a compact T₁ topology in which
every homeomorphism is a translation
(`TopologyByExample.OpenProblems.Solutions.TbeOp4927.Space`): translations make it homogeneous,
and no translation exchanges two points. (The space is not Hausdorff, since any two nonempty
open sets meet; this is not formalized here.) The construction and its proof are the agents' own;
they are elementary and are not claimed as new.

This space is **not** Kuperberg's continuum and says nothing about Knaster's problem for
continua (compact connected metric spaces), which the catalogue prose mentions as context.
That problem was answered negatively by K. Kuperberg, *On the bihomogeneity problem of Knaster*,
Trans. Amer. Math. Soc. 321 (1990), whose homogeneous, non-bihomogeneous continuum also refutes
the statement here; that paper was not read and is not used or formalized.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

/-- **TBE-OP-4927, negative answer.** Not every compact T₀ homogeneous space is bihomogeneous:
the integers with the compact T₁ topology of
`TopologyByExample.OpenProblems.Solutions.TbeOp4927.Space`, in which every homeomorphism is a
translation, are a counterexample. This is not Kuperberg's continuum. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.ImplicationCompactT0HomogeneousBihomogeneous :=
  fun H => not_bihomogeneous (H Space inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4927
