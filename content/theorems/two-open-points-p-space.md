---
name: The P-space property after adjoining two isolated points
kind: transfer
operator: two-open-points
rule: iff-all
property: p-space
status: lean
lean: TopologyByExample.TwoOpenPoints.pSpace_iff
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
$E_2(X)$ is a [P-space](../properties/p-space.md) if and only if $X$ is.

## Proof

A countable intersection of open sets in the extension has open
trace on $X$ when $X$ is a P-space. If it meets $X$, each set in
the intersection contains both added points. Hence the intersection
is open. The converse follows by giving $X$ the subspace topology,
since the P-space property is hereditary. $\blacksquare$
