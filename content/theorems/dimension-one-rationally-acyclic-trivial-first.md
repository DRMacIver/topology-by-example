---
name: "From rational to integral first homology in dimension one"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, rationally-acyclic]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.DendriteCriteria.trivial_of_rational
---
## Statement

If a normal Hausdorff space $X$ of dimension at most one is
[rationally acyclic](../properties/rationally-acyclic.md), then
$H_1(X;\mathbb Z)=0$.

## Proof

Vanishing of $H_1(X;\mathbb Q)$
[excludes circles](dimension-one-homology-detects-circles.md).
Hence [positive integral homology vanishes](no-circle-positive-homology.md). $\blacksquare$
