---
name: 'A σ-locally finite $\pi$-base from sequences covering compact sets'
kind: general
concerns: {properties: [sigma-locally-finite-k-network, sigma-locally-finite-pi-base]}
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.piBase_of_compact_covers
---
## Statement

Suppose $X$ has a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).
Assume that for each nonempty open $U$ and each sequence of subsets
$D_n$ of $X$ such that every compact $K\subseteq U$ lies in all
sufficiently late $D_n$, some $D_n$ has nonempty interior.
Then $X$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Write the $k$-network as $\bigcup_i\mathcal N_i$ with each layer
locally finite. For each $n$ consider the finite subfamilies of
$\bigcup_{i\le n}\mathcal N_i$ that are minimal under inclusion
among those whose union has nonempty interior. Take the interiors of
these unions.

For fixed $n$ this family of interiors is locally finite. Each point
has an open neighbourhood meeting only finitely many network members
from these layers. If it meets one of the interiors, it must meet
every member of the corresponding minimal family. Otherwise the
remaining members still cover a nonempty open set. Thus only finitely
many minimal families can contribute.

Given a nonempty open set $U$, put
$$
D_n=\bigcup\{N\in\bigcup_{i\le n}\mathcal N_i:N\subseteq U\}.
$$
Each compact subset of $U$ has a finite cover by network members inside
$U$, so it lies in all sufficiently late $D_n$. Some $D_n$ therefore
has nonempty interior. Around a point of that interior take an open
neighbourhood inside $D_n$ meeting only finitely many network members
from the first $n+1$ layers. Those among them contained in $U$ cover
the neighbourhood. A minimal subfamily whose union has nonempty
interior gives one of the chosen open sets inside $U$. $\blacksquare$
