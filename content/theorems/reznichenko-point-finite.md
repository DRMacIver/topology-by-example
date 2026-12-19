---
name: Point-finite blocks suffice for the Reznichenko property
kind: general
concerns:
  properties: [reznichenko]
status: lean
lean: TopologyByExample.ReznichenkoSpace.of_pointFinite
---
## Statement

Suppose that whenever $x\in\overline A\setminus A$ in $X$, there are
finite sets $B_n\subseteq A$ such that each point belongs to only
finitely many $B_n$ and every neighbourhood of $x$ meets all but
finitely many $B_n$. Then $X$ has the
[Reznichenko property](../properties/reznichenko.md).

## Proof

Start with $B_0$. After selecting finitely many blocks their union
is finite. Only finitely many blocks meet this union, so a later block
can be chosen disjoint from it. Continuing gives a pairwise disjoint
subsequence. Every neighbourhood of $x$ still meets all but finitely
many of its terms. $\blacksquare$
