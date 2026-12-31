---
name: 'Open boxes about closure points of sequentially closed sets'
kind: general
concerns:
  properties: [sequential, core-compact]
  operators: [countable-power]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.meets_box
---
## Statement

Let $A$ be sequentially closed in a countable product of
[core-compact](../properties/core-compact.md)
[sequential](../properties/sequential.md) spaces.
If $x\in\overline A$ and $U_i$ is an open neighbourhood of $x_i$
for each $i$, then $A$ meets $\prod_i U_i$.

## Proof

Take open neighbourhoods $V_i$ of $x_i$ with [$V_i\ll U_i$](../glossary/way-below-relation.md).
Exhaust the coordinates by increasing finite sets $F_n$ and choose
$a_n\in A$ with $a_n(i)\in V_i$ for all $i\in F_n$.

Each subsequence is eventually in $V_i$ on coordinate $i$.
As in the [binary product argument](product-sequential-core-compact.md),
it has a further subsequence whose $i$-coordinates converge in $U_i$.
Apply this successively to the countably many coordinates. A diagonal
subsequence, choosing each term from the current subsequence farther
out than the preceding choice, converges on every coordinate. Its
limit lies in $A\cap\prod_i U_i$. $\blacksquare$
