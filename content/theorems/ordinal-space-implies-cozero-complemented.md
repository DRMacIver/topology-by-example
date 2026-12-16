---
name: 'Exteriors of cozero sets in ordinal spaces'
kind: implication
hypotheses: [ordinal-space]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.OrdinalTopologySpace.cozeroComplemented
cross_ids:
  pi-base: [T000399]
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) is [cozero-complemented](../properties/cozero-complemented.md).

## Proof

Let $U$ be a cozero set. Its exterior $V=X\setminus\overline U$
is disjoint from $U$ and their union is dense. We show that $V$ is a
cozero set. Recall that clopen sets are cozero sets by their indicator
functions, and countable unions of cozero sets are cozero sets by
summing nonnegative defining functions scaled to be bounded by $2^{-n}$.

By induction in the well order, $V\cap[0,a]$ is a cozero set for every
$a$. This holds at the minimum since its singleton is clopen. At any
other $a$ in $U$ or $V$, a clopen interval $(b,a]$ lies entirely in
that same open set, so we can use the result at $b$. Otherwise write
$X\setminus U=\bigcap_n W_n$ with each $W_n$ open, using the defining
function of $U$. Choose $(b_n,a]\subseteq W_n$. For every $y<a$ some
$b_n$ exceeds $y$, since otherwise $(y,a]$ would miss $U$, contrary to
$a\in\overline U$. Thus $V\cap[0,a]=\bigcup_n(V\cap[0,b_n])$.

A countable cofinal set now suffices. In the remaining case every
countable set is bounded. Two disjoint closed sets cannot both be
unbounded, since a strictly increasing sequence alternating between
them would have a supremum belonging to both. If $X\setminus U$ is
bounded, then so is $V$ and we are done. Otherwise each closed set
in a countable closed decomposition of $U$ is bounded, so $U$ itself
has a bound $b$. Now $V$ is the union of $V\cap[0,b]$ and the clopen
final segment above $b$. $\blacksquare$
