---
name: An almost P GO-space contains no Cantor set
kind: implication
hypotheses: [almost-p-space, go-space]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.AlmostPSpace.not_containsCantor_of_go
---
## Statement

An [almost P-space](../properties/almost-p-space.md) that is a
[GO-space](../properties/go-space.md) contains no
[Cantor set](../properties/contains-cantor-set.md).

## Proof

In fact, let $S$ be any second countable subspace of such a space $X$
and fix a compatible order on $X$. We show that every point $p\in S$
is the least or greatest point of some member of a fixed countable base
of $S$.

Write $\{p\}$ as a countable intersection of open sets of $S$.
For each of these sets take a convex neighbourhood $V_n$ of $p$ in
$X$ whose trace on $S$ lies in that set. Thus $\bigcap_n V_n$ meets
$S$ only at $p$. The set $G=\bigcap_n\operatorname{int}V_n$ is a
$G_\delta$ containing $p$, so it has an interior point $q$.

If $q=p$, then $p$ is isolated in $S$. Otherwise choose a convex
neighbourhood $U$ of $p$ missing $q$, using the T₁ axiom.
If $q<p$, every point of $U$ lies above $q$, and no point of $S$
lies strictly between $q$ and $p$ by convexity of the $V_n$.
Thus $p$ is the least point of $S\cap U$. Likewise, if $p<q$,
then $p$ is the greatest point of $S\cap U$. The same endpoint
property holds for a basic neighbourhood of $p$ inside $S\cap U$.

Each basic set has at most two such endpoints, so $S$ is countable.
The Cantor set is second countable and uncountable. $\blacksquare$
