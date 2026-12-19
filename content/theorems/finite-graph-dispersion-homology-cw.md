---
name: "A CW structure from finite generation of homology in spaces with unique sequential limits and countable dispersion without cut points"
kind: implication
hypotheses: [nondegenerate, connected, locally-path-connected, unique-sequential-limits, has-countable-dispersion-set, finitely-generated-homology, ~has-cut-point]
conclusion: cw-complex
status: lean
lean: TopologyByExample.GraphRecognition.dispersion_homology_cw
---
## Statement

Let $X$ be [nondegenerate](../properties/nondegenerate.md),
[connected](../properties/connected.md) and
[locally path connected](../properties/locally-path-connected.md)
with no [cut point](../properties/has-cut-point.md).
Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ is a [CW-complex](../properties/cw-complex.md).

## Proof

By [finite graph recognition](finite-graph-recognition.md), $X$ is a finite
graph. Its vertices and open edges give the required cells. $\blacksquare$
