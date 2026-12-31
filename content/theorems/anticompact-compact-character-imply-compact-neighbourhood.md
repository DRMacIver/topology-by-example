---
name: Anticompact spaces having a nonempty compact set of countable character are not nowhere locally compact
kind: implication
hypotheses: [anticompact, has-compact-set-of-countable-character]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.SpreadClosure.compact_neighbourhood
---
## Statement

In an [anticompact](../properties/anticompact.md) space with a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md),
some point has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

Let $K$ be such a set. Take a decreasing sequence $(U_n)_{n\in\mathbb N}$ of
open neighbourhoods of $K$ such that every open neighbourhood of $K$
contains some $U_n$. It exists, since finite intersections of members
of a countable family of this kind can be used. If each $U_n$ is infinite,
choose $A_n\subseteq U_n$ with $|A_n|=n$. Then
$$L=K\cup\bigcup_{n\in\mathbb N} A_n$$
is compact. Indeed, finitely many members of any open cover of $L$
cover $K$. Their union contains some $U_n$, hence all $A_m$ for
$m\ge n$. Only finitely many points remain to be covered.

But $L$ is infinite, contradicting anticompactness. Thus some
$U_n$ is finite, hence compact, and it is a neighbourhood of
every point of $K$. $\blacksquare$
