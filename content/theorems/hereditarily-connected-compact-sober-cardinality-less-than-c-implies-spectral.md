---
name: Small compact sober hereditarily connected spaces are spectral
kind: implication
hypotheses: [hereditarily-connected, compact, sober, cardinality-less-than-c]
conclusion: spectral
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.spectral_of_small
cross_ids:
  pi-base: [T000675]
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md),
[compact](../properties/compact.md), [sober](../properties/sober.md)
space with [fewer than continuum many points](../properties/cardinality-less-than-c.md)
is [spectral](../properties/spectral.md).

## Proof

The open sets are linearly ordered by inclusion. Hence the intersection
of two compact open sets is compact, being the smaller one. It remains
to find a compact open neighbourhood of any given point $x$ inside
any given open neighbourhood $U$ of $x$.

Suppose there is none. Consider the chain of open neighbourhoods of $x$
contained in $U$. No member $W$ is compact. Thus every $y\in W$ belongs
to some strictly smaller open subset of $W$, for otherwise a single
member of any open cover of $W$ would cover $W$. Taking $y=x$ shows
that the chain has at least two elements. Given $V\subsetneq W$ in
the chain, take $y\in W\setminus V$. The smaller open set around $y$
strictly contains $V$ by comparability. Thus the chain is densely ordered.

Choose a strictly increasing family $(V_q)_{q\in\mathbb Q}$ in the chain.
Indeed, start with two fixed distinct bounds in the chain, enumerate the
rationals, and insert each successive member between its nearest assigned
bounds. For each real $r$ form the open set
$$
W_r=\bigcup_{q<r}V_q.
$$
If $r<s$, take rationals $r<p<q<s$. Then
$W_r\subseteq V_p\subsetneq V_q\subseteq W_s$. Hence the $W_r$ are
distinct and all proper. Their complements are nonempty irreducible
closed sets, since the closed sets also form a chain. By sobriety
these complements have distinct generic points, contradicting the
cardinality bound. $\blacksquare$
