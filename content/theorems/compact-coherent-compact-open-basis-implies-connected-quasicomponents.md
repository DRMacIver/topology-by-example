---
name: 'Connected quasicomponents from compact open neighbourhoods'
kind: implication
hypotheses: [compact, coherent, compact-open-basis]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ConnectedQuasicomponents.of_coherent
---
## Statement

Every [compact](../properties/compact.md)
[coherent](../properties/coherent.md) space with a
[basis of compact open sets](../properties/compact-open-basis.md)
has [connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Let $Q$ be the intersection of the clopen neighbourhoods of $x$.
It is closed, hence compact. Suppose open sets $U,V$ cut it into
two nonempty disjoint pieces. Both pieces are closed in $Q$, hence
compact. Shrink $U,V$ to compact open sets still covering their
respective pieces, by taking finite unions of basic open sets.

Now
$$
D=\bigl(X\setminus(U\cup V)\bigr)\cup(U\cap V)
$$
is compact. The first term is closed and the second is compact by
coherence, since open sets are saturated. As $D$ misses $Q$, the
complements of clopen neighbourhoods of $x$ cover $D$. Finitely
many suffice. Intersect the corresponding neighbourhoods to obtain
a clopen set $K$ containing $Q$ and disjoint from $D$. Then $K\cap U$
and $K\cap V$ are disjoint open sets covering $K$, so each is clopen
in $X$. The one containing $x$ misses part of $Q$, a contradiction. $\blacksquare$
