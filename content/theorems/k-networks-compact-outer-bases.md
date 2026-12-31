---
name: Countable outer bases at compact sets from a $k$-network
kind: general
concerns:
  properties: [first-countable, sigma-locally-finite-k-network, compact, countable-type]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.countable_character
---
## Statement

In a [first countable](../properties/first-countable.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md),
every [compact](../properties/compact.md) subset has a
[countable outer base](../properties/countable-type.md).

## Proof

Write the network as $\mathcal N=\bigcup_{n\in\mathbb N}\mathcal N_n$
with each $\mathcal N_n$ locally finite. Fix a compact set $K$ and put
$$
\mathcal L=\{N\in\mathcal N:\overline N\cap K\ne\varnothing\}.
$$
Each $\mathcal N_n$ contributes only finitely many sets to $\mathcal L$.
Indeed, cover $K$ by open sets each meeting only finitely many members
of $\mathcal N_n$ and take a finite subcover. Any open set meeting
$\overline N$ meets $N$. Thus $\mathcal L$ is countable.

Let $U$ be open and contain $K$. For each $x\in K$ some finite union
of network members inside $U$ is a neighbourhood of $x$. To see this,
choose a decreasing neighbourhood base $(V_n)$ at $x$ inside $U$.
By local finiteness we may arrange recursively that $V_n$ meets
only finitely many members of $\bigcup_{i\le n}\mathcal N_i$.
If no such finite union were a
neighbourhood of $x$, we could choose $x_n\in V_n$ outside every member
of $\bigcup_{i\le n}\mathcal N_i$ contained in $U$. But $x_n\to x$,
so the sequence together with its limit is a compact subset of $U$.
Finitely many network members inside $U$ cover it. They all belong to
$\bigcup_{i\le m}\mathcal N_i$ for some $m$, contradicting the choice
of $x_m$.

The interiors of these finite unions cover $K$. A finite subcover
gives a single finite union inside $U$ containing $K$ in its interior.
Discard the members outside $\mathcal L$. The union of their closures
is closed and misses $K$, so the remaining union still contains $K$ in
its interior. Taking the interiors of all finite unions from
$\mathcal L$ and keeping those interiors that contain $K$ gives a
countable outer base.
$\blacksquare$
