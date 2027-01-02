---
name: 'The finite fan game and $\sigma$-compact neighbourhood filters'
kind: general
concerns:
  properties: [countable-fan-tightness, sigma-compact]
status: lean
lean: TopologyByExample.Alpha.Games.fanMarkov_fin_iff
---
## Statement

The *finite fan game* at a point $x$ of a space $X$ is the
game for [countable fan tightness](../properties/countable-fan-tightness.md).
At inning $n\in\mathbb N$ player I plays $A_n\subseteq X$ with
$x\in\overline{A_n}$ and player II replies with a finite
$F_n\subseteq A_n$. Player II wins if $x\in\overline{\bigcup_n F_n}$.
A *Markov strategy* for II prescribes the response using only $n$
and $A_n$.

Identify subsets of $X$ with their characteristic functions in
the product $2^X$ of discrete two-point spaces. The *neighbourhood
filter* $\mathcal N_x$ consists of all sets containing an open
neighbourhood of $x$.

Player II has a winning Markov strategy in the finite fan game at
$x$ if and only if $\mathcal N_x$ is
[$\sigma$-compact](../properties/sigma-compact.md) in $2^X$.

## Proof

By [Tychonoff's theorem](tychonoff.md) the cube $2^X$ is compact.
It is Hausdorff, so its compact subsets are precisely its closed
subsets. Thus the condition on $\mathcal N_x$ is equivalent to
being [$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md).

*A compact cover gives a winning strategy.* Write
$\mathcal N_x=\bigcup_n K_n$ with each $K_n$ compact. For a
legal move $A$ of I, every member of $K_n$ meets $A$. Hence the
open sets
$$
 \{U\subseteq X:y\in U\},\qquad y\in A,
$$
cover $K_n$. For each pair $(n,A)$ fix a finite set of indices
giving a subcover. Use it as the response, allowing the empty set
when $K_n$ is empty. In every play each neighbourhood of $x$
belongs to some $K_n$ and meets the response at inning $n$. Thus
II wins.

*A winning strategy gives a compact cover.* Let $\sigma(n,A)$
be the response of a winning Markov strategy. Put
$$
 K_n=\{U\subseteq X: U\cap\sigma(n,A)\ne\varnothing
                 \text{ for every legal }A\}.
$$
For fixed $n,A$ the intersection condition is closed, since it
depends on only finitely many coordinates. Hence $K_n$ is closed
and therefore compact. Each $U\in K_n$ is a neighbourhood of $x$.
Otherwise $X\setminus U$ would be a legal move whose response
misses $U$.

If some neighbourhood belonged to none of the $K_n$, then at
each inning I could choose a move whose response missed that same
neighbourhood. This would defeat the strategy. Hence
$\mathcal N_x=\bigcup_n K_n$. $\blacksquare$
