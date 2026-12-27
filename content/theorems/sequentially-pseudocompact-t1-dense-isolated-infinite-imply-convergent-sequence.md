---
name: 'Convergent sequences when isolated points are dense'
kind: implication
hypotheses: [t1, ~finite, sequentially-pseudocompact, dense-isolated-points]
conclusion: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.of_denseIsolatedPoints
lean_proof: >-
  by let : Infinite X := not_finite_iff_infinite.mp h2; exact
  TopologyByExample.SequentiallyPseudocompactSpace.of_denseIsolatedPoints h3 h4
---
## Statement

Every infinite [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
[$T_1$ space](../properties/t1.md) with
[dense isolated points](../properties/dense-isolated-points.md)
[has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

A finite set in a $T_1$ space is closed, so the dense set of isolated
points must be infinite. Now [apply sequential pseudocompactness to singletons](sequentially-pseudocompact-isolated-points-convergent-sequence.md). $\blacksquare$
