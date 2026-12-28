---
name: Choosing disjoint open sets along nested closed sets
kind: general
concerns:
  properties: [cut-point-space]
status: lean
lean: TopologyByExample.NestedSides.bands
---
## Statement

Let $\mathcal C$ be a nonempty chain of closed sets with nonempty
interiors and empty intersection, such that
$G\subsetneq F$ in $\mathcal C$ implies $G\subseteq\operatorname{int}F$.
Such chains arise in [cut-point spaces](cut-point-space-disjoint-bands.md).

Suppose $P$ is a property of open sets and for each $F\in\mathcal C$ there
exists $G\in\mathcal C$ such that $\operatorname{int}F\setminus G$ has
property $P$. Then there is a pairwise disjoint family of open sets
with $P$, each missing some member of $\mathcal C$, such that each
member of $\mathcal C$ contains one of these open sets.

## Proof

Call $\operatorname{int}A\setminus B$ a band for $A,B\in\mathcal C$.
By Zorn's lemma choose a maximal disjoint family of bands with $P$.

Suppose no chosen band lies in some $F\in\mathcal C$. Every member
of $\mathcal C$ has a strictly smaller member since the intersection is
empty. Take $G\subsetneq F$ in the chain and $z\in F\setminus G$.
Some chosen band must meet $G$, by maximality. Every chosen band
$\operatorname{int}A\setminus B$ meeting $G$ has $B\subsetneq G$,
and $F\subsetneq A$ since the band lies outside $F$ at some point.
Thus each such band contains $z$, so there is only one.
Its lower end $B$ is disjoint from it and hence from all the chosen
bands. A band with $P$ inside $B$ contradicts maximality. $\blacksquare$
