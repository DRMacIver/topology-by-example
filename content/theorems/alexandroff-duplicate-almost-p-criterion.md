---
name: "Countable $G_\\delta$ sets and the almost P property of a duplicate"
kind: general
concerns: {properties: [almost-p-space, countable, finite]}
status: lean
lean: TopologyByExample.AlexandroffDuplicate.almostP_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
of $X$ is an [almost P-space](../properties/almost-p-space.md) if
and only if each nonempty countable $G_\delta$ set in $X$
contains a nonempty finite open set.

## Proof

For a countable $G_\delta$ set $A$, its inner copy $i[A]$
is $G_\delta$. Intersect $p^{-1}(A)$ with the complements of
the outer singletons above $A$. If $A$ is nonempty and the
duplicate is almost P, then $i[A]$ contains some $B(U,F)$
with $U$ nonempty. As $B(U,F)$ contains no outer point,
$U\subseteq F$ and $U$ is finite.

Conversely, let $G=\bigcap_n W_n$ be a nonempty intersection
of open sets in the duplicate, indexed by the natural numbers.
If $G$ contains an outer point then it has nonempty interior.
Otherwise take $i(x)\in G$ and for each $n$ find
$B(U_n,F_n)\subseteq W_n$ with $x\in U_n$.
Then $A=\bigcap_n U_n$ contains $x$ and is contained in
$\bigcup_n F_n$, since $y\in A\setminus\bigcup_n F_n$ would
give $o(y)\in G$. Thus $A$ is a nonempty countable $G_\delta$
set. Choose a nonempty finite open set $U\subseteq A$.
Its inner copy $B(U,U)=i[U]$ is open and contained in $G$. $\blacksquare$
