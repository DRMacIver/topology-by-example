---
name: Under GCH, Toronto spaces contain no closed copy of βℕ
kind: general
concerns: {properties: [toronto, contains-beta-nat, finite]}
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoBeta.no_closed
---
## Statement

Assume [GCH](../axioms/gch.md). No infinite
[Toronto space](../properties/toronto.md) contains a closed
copy of [$\beta\mathbb N$](../spaces/stone-cech-naturals/index.md).

## Proof

Take [pairs with equal closure labels](gch-toronto-pairs.md)
and let $Y$ be their union. It has the full cardinality of
the space, so it suffices to rule out a closed copy $K$ in $Y$.

From the first $\omega$ stages whose pairs meet $K$, take all
the points belonging to $K$, forming a countably infinite set $S$.
Its closure in $K$ is uncountable, since
[every infinite closed subset of $\beta\mathbb N$ contains a copy
of $\beta\mathbb N$](stone-cech-infinite-closed-copy.md), of
[cardinality $2^{\mathfrak c}$](../spaces/stone-cech-naturals/cardinality-2-to-c.md).
Choose a point $z$ of this closure outside $S$. Its stage is later
than the stages of all the points of $S$.

The other point $w$ of the pair containing $z$ has the same
closure label over all earlier points. Thus $w$ belongs to the
closure of $S$ in $Y$, hence to $K$ by closedness. Choose open
neighbourhoods $U,V$ of $z,w$ in $Y$ with disjoint traces on the
Hausdorff subspace $K$. Now $z$ belongs to the closure of $U\cap S$,
so by equality of labels $w$ does too. This contradicts
$V\cap U\cap S=\varnothing$. $\blacksquare$
