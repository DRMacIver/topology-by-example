---
name: Open sets and their traces on the isolated naturals
order: 1
status: lean
lean: TopologyByExample.RationalUltrafilterLevels.closure_eq
---
## Statement

For each open set $U$ of [the space](../index.md), put
$D(U)=\{n:d_n\in U\}$. Then
$$
\overline U=\pi^{-1}\bigl(\widehat{D(U)}\bigr).
$$

## Proof

For each $x\in U$, the ultrafilter $\pi(x)$ contains $D(U)$.
At an isolated point $d_n$ this just says $n\in D(U)$.
At a point of a rational interval level, any basic neighbourhood in
$U$ supplies a set $A\in\pi(x)$ with $A\subseteq D(U)$.
The right side of the formula is closed by
[continuity of the projection](../index.md), so it contains
$\overline U$.

Conversely, if $D(U)\in\pi(x)$ then for every open neighbourhood
$V$ of $x$ both $D(U)$ and $D(V)$ belong to $\pi(x)$.
They meet at some $n$, giving $d_n\in U\cap V$. $\blacksquare$
