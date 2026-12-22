---
name: 'Clopen separation of distinct points'
kind: implication
hypotheses: [functionally-hausdorff, strongly-zero-dimensional]
conclusion: totally-separated
status: lean
lean: TopologyByExample.totallySeparated_of_functional_strong
cross_ids:
  pi-base: [T000768]
---
## Statement

Every functionally Hausdorff strongly zero-dimensional space is totally separated.

## Proof

For distinct points $x,y$ choose a continuous real function $f$ with
$f(x)\ne f(y)$. The fibres through these points are the disjoint zero
sets of $f-f(x)$ and $f-f(y)$. A clopen separator of these sets
separates the two points.
$\blacksquare$
