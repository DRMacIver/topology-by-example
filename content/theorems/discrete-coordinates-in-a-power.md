---
name: "Discrete subsets indexed by the coordinates"
kind: general
concerns: {properties: [no-infinite-discrete-subspace, indiscrete]}
status: lean
lean: TopologyByExample.exists_discrete_range_power
---
## Statement

If $X$ is not [indiscrete](../properties/indiscrete.md), then $X^I$
contains a discrete subspace of cardinality $|I|$ for every set $I$.

## Proof

Choose a nonempty proper open set $U$ and points $a\in U$ and
$b\notin U$. For each $i\in I$ let $x_i$ have value $a$ at $i$ and
value $b$ elsewhere. The cylinder defined by $x(i)\in U$ singles out
$x_i$ among these points. $\blacksquare$
