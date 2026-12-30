---
name: Well-founded row topologies are scattered
kind: general
concerns: {properties: [scattered]}
status: lean
lean: TopologyByExample.UltrafilterRows.Earlier.scattered
---
## Statement

Let $p$ be the ultrafilter given by the theorem on
[ultrafilter limits of rows](ultrafilter-rows.md), and give a set $X$
the topology defined there by an array $a_x$ at each point $x$.
Write $y\prec x$ if $y\ne x$ and $y$ occurs in the array at $x$.
Suppose this relation is *well-founded*: every nonempty subset of $X$
has a member $x$ with no $y\prec x$ in the subset.
Then $X$ is [scattered](../properties/scattered.md).

## Proof

Take a nonempty set $A$ and a minimal point $x$ of $\overline A$
for $\prec$. The set $U=(X\setminus\overline A)\cup\{x\}$ is open.
At $x$ every entry of every row is in $U$ by minimality. At other
points this follows for almost all entries of each row from openness
of the complement of $\overline A$. Since $U$ meets $A$ and can meet
it only at $x$, the point $x$ is isolated in $A$. $\blacksquare$
