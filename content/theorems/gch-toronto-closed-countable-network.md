---
name: Closed Hausdorff subspaces with a countable network in Toronto spaces under GCH
kind: general
concerns: {properties: [toronto, t2, countable-network, countable]}
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoBeta.countable_closed
---
## Statement

Assume [GCH](../axioms/gch.md). Let $Y$ be a closed
[Hausdorff](../properties/t2.md) subspace of an infinite
[Toronto space](../properties/toronto.md). If $Y$ has a
[countable network](../properties/countable-network.md), then $Y$ is
countable.

## Proof

Choose [disjoint pairs with equal closure labels](gch-toronto-pairs.md).
Their union has full cardinality, so we can transfer $Y$ by a homeomorphism
to a closed subspace of that union. Give each point its pair's index.

Every initial union of levels in $Y$ is closed. Indeed, let $A$ be such
a union and suppose $z\in Y\setminus A$ lies in its closure. All points
of $A$ have lower index than $z$. The partner $w$ of $z$ has the same
closure label over those earlier points. Hence $w$ lies in the closure of
$A$ and belongs to $Y$ by closedness. Choose disjoint open neighbourhoods
$U,V$ of $z,w$ in $Y$. Now $z$ lies in the closure of $A\cap U$, hence
so does $w$, contradicting $V\cap A\cap U=\varnothing$.

For each $y\in Y$ choose a network member containing $y$ and missing
all points with smaller index. Such a member exists since the lower levels
form a closed set. Points choosing the same member must have the same
index, so at most two points choose any one member. $\blacksquare$
