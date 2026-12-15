---
name: Proper closed subsets of Toronto spaces without isolated points
kind: general
concerns: {properties: [toronto, has-isolated-point]}
status: lean
lean: TopologyByExample.TorontoBeta.small_closed
---
## Statement

If $X$ is a [Toronto space](../properties/toronto.md) without
[isolated points](../properties/has-isolated-point.md), then
every proper closed subset of $X$ has smaller cardinality than $X$.

## Proof

If $A$ were a proper closed subset with $|A|=|X|$, choose
$x\in X\setminus A$. The subspace $A\cup\{x\}$ is homeomorphic
to $X$ but has $x$ as an isolated point, a contradiction. $\blacksquare$
