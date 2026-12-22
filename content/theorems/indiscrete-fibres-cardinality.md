---
name: Cardinality bounds for spaces with indiscrete fibres
kind: general
concerns: {properties: [countable, cardinality-at-most-c, cardinality-at-most-2-to-c]}
status: lean
lean: TopologyByExample.IndiscreteFibres.cardinality_le
---
## Statement

Suppose $p:Y\to X$ exhibits $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$. For every infinite cardinal $\kappa$,
$|Y|\leq\kappa$ if and only if $|X|\leq\kappa$ and
$m_x\leq\kappa$ for all $x\in X$.

## Proof

The base is a surjective image and each fibre is a subset.
For the converse, $Y$ is a union of at most $\kappa$ sets each
of size at most $\kappa$. Use $\kappa\cdot\kappa=\kappa$. $\blacksquare$
