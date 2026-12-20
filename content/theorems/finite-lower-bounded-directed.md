---
name: Bounded directed families of nonempty finite sets
kind: general
concerns:
  operators: [finite-lower]
  properties: [t1, scott, d-space]
status: lean
lean: TopologyByExample.FiniteLower.exists_greatest
---
## Statement

For a $T_1$ space $X$, let $\mathcal D$ be a nonempty directed family
in the [specialisation order](../glossary/specialisation-preorder.md) of
the [finite lower Vietoris hyperspace](../operators/finite-lower.md).
Suppose all members of $\mathcal D$ are contained in a fixed finite set.
Then $\mathcal D$ has a greatest member.

## Proof

The order is [inclusion](finite-lower-t-d.md). Only finitely many subsets
of the bound are available. Take a maximal member $A$. For each $B$ in
the family there is a member containing both $A$ and $B$. By maximality it
is $A$, so $B\subseteq A$. $\blacksquare$
