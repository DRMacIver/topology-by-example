---
name: Refining locally countable families in submetacompact spaces
kind: general
concerns:
  properties: [submetacompact, sigma-locally-countable-base, sigma-locally-finite-network]
status: lean
lean: TopologyByExample.SubmetacompactSpace.locallyFinite_refinement
---
## Statement

Let $X$ be [submetacompact](../properties/submetacompact.md) and let
$\mathcal B$ be a family of subsets of $X$. Suppose each point has
a neighbourhood meeting only countably many members of $\mathcal B$.

There is a family $\mathcal L$ of subsets of $X$, a countable union
of locally finite families, such that whenever $x\in B\in\mathcal B$,
some $L\in\mathcal L$ satisfies $x\in L\subseteq B$.

## Proof

Cover $X$ by the interiors of the given neighbourhoods. Take a
sequence of refining open covers $\mathcal V_n$ such that each point
belongs to only finitely many members of some $\mathcal V_n$.

Every member of each $\mathcal V_n$ still meets only countably many
members of $\mathcal B$. Apply the
[finite order construction](locally-finite-layers-at-points-of-finite-order.md)
with this cover and $\mathcal B$. The resulting countably many
locally finite families refine each $B$ at all its points of finite
order in $\mathcal V_n$. Taking all these families over all $n$
reaches every point of every $B$. $\blacksquare$
