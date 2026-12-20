---
name: Closed discrete sets in countably paracompact ccc spaces of countable π-character
kind: implication
hypotheses: [countable-pi-character, countably-paracompact, countable-chain-condition]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.PiExtent.countablyParacompact
lean_proof: "@TopologyByExample.PiExtent.countablyParacompact X t h1 h2 h3"
---
## Statement

A [countably paracompact](../properties/countably-paracompact.md)
space of [countable $\pi$-character](../properties/countable-pi-character.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has [no closed discrete subset of cardinality $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Suppose $D$ is closed discrete of size $\mathfrak c$.
Let $\mathcal B$ be the union of countable local $\pi$-bases at the
points of $D$. Write $\mathcal T$ for the closures of unions of
countable subfamilies of $\mathcal B$. Then
$|\mathcal T|\leq\mathfrak c^{\aleph_0}=\mathfrak c$.

For every open $G$ some $T\in\mathcal T$ satisfies
$$
D\cap G\subseteq T\subseteq\overline G.
$$
Indeed, take the family of all members of $\mathcal B$ contained in $G$.
The closure of their union contains $D\cap G$ by the local $\pi$-base
property. Choose a maximal pairwise disjoint family of nonempty open
sets each contained in some member of this family. There are only
countably many. Choose one containing member for each. By maximality
their union is dense in the original union, so its closure works.

Assign to each sequence $a=(T_n)$ in $\mathcal T$ with empty intersection
a distinct $d_a\in D$. This is possible since there are at most
$\mathfrak c$ such sequences. Let $F_n$ consist of those assigned
points belonging to all the first $n$ terms of their sequences.
These sets are closed and decrease to the empty set.

By the [decreasing closed-set criterion](countably-paracompact-decreasing-closed-sets.md),
choose open $G_n\supseteq F_n$ with $\bigcap_n\overline{G_n}=\varnothing$.
Choose $T_n\in\mathcal T$ between $D\cap G_n$ and $\overline{G_n}$.
The sequence $a=(T_n)$ has empty intersection. Yet its assigned point
belongs to every $T_n$ by induction, since membership in all earlier
terms puts $d_a$ in $F_n\subseteq D\cap G_n\subseteq T_n$. $\blacksquare$
