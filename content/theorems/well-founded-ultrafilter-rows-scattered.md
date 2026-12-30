---
name: Well-founded row topologies are scattered
kind: general
concerns: {properties: [scattered, sequentially-discrete]}
status: lean
lean: TopologyByExample.UltrafilterRows.Earlier.scattered
---
## Statement

In a [topology defined by ultrafilter limits of rows](ultrafilter-rows.md),
write $y\prec x$ if $y\ne x$ occurs in the array at $x$. If $\prec$ is
well founded, then the space is [scattered](../properties/scattered.md).

## Proof

Take a nonempty set $A$ and a minimal point $x$ of $\overline A$
for $\prec$. The set $U=(X\setminus\overline A)\cup\{x\}$ is open.
At $x$ every entry of every row is in $U$ by minimality. At other
points this follows for almost all entries of each row from openness
of the complement of $\overline A$. Since $U$ meets $A$ and can meet
it only at $x$, the point $x$ is isolated in $A$. $\blacksquare$
