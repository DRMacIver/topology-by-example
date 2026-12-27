---
name: 'A local Lindelöf criterion at a single point'
kind: general
concerns:
  properties: [locally-lindelof, almost-discrete]
status: lean
lean: TopologyByExample.locallyLindelof_iff_of_isolated_compl
---
## Statement

Suppose every point of $X$ other than $p$ is isolated, as in an
[almost discrete space](../properties/almost-discrete.md).
Then $X$ is [locally Lindelöf](../properties/locally-lindelof.md)
if and only if there is a neighbourhood $S$ of $p$ such that
$S\setminus U$ is countable for every open neighbourhood $U$ of $p$.

## Proof

Each isolated point has its singleton as a Lindelöf neighbourhood.
At $p$ apply the [discrete remainder criterion](lindelof-discrete-remainder.md)
to $S$ with $K=\{p\}$. $\blacksquare$
