---
name: Radial extremally disconnected spaces are locally connected
kind: implication
hypotheses: [extremally-disconnected, radial]
conclusion: locally-connected
status: lean
lean: TopologyByExample.RadialExtremal.locallyConnected
---
## Statement

Every [radial](../properties/radial.md) [extremally disconnected](../properties/extremally-disconnected.md)
space is [locally connected](../properties/locally-connected.md).

## Proof

Fix a point $x$. We seek an open neighbourhood $W$ of $x$ such that
every nonempty open subset of $W$ has $x$ in its closure.
Any two such subsets must intersect, since disjoint open sets in an
extremally disconnected space have disjoint closures. Thus every open
neighbourhood of $x$ contained in $W$ will be connected.

By Zorn's lemma take a maximal disjoint family $\mathcal M$ of nonempty
open sets whose closures miss $x$. We claim that even the closure of
their union misses $x$.

Otherwise radiality gives a net $(x_i)$ in the union, indexed by a
well-ordered set, converging to $x$. Let $f(i)$ be the unique member
of $\mathcal M$ containing $x_i$. Since $x$ lies outside the closure
of $f(i)$, choose $b(i)>i$ so that $f(j)\ne f(i)$ for all $j\ge b(i)$.

We can now split the visits to these open sets into two classes, each
visiting arbitrarily late indices. Take a maximal disjoint family of
intervals $[i,b(b(i))]$. Their right endpoints are cofinal, since
otherwise we could add an interval beyond all of them. Their left
endpoints are cofinal too, since every interval is followed by another.

For each selected interval mark $f(i)$ red and $f(b(i))$ blue.
These two labels are distinct, and neither occurs in any later selected
interval. Hence the unions of the red sets and of the blue sets are
disjoint open sets. Each has $x$ in its closure by convergence and
cofinality, a contradiction.

Take $W$ to be the complement of the closure of the union of $\mathcal M$.
It contains $x$ by the claim. Any nonempty open subset of $W$ whose
closure missed $x$ could be added to $\mathcal M$, contrary to
maximality. This proves the desired neighbourhood property. $\blacksquare$
