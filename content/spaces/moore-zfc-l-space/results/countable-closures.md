---
name: Closures of countable sets
order: 1
status: lean
lean: TopologyByExample.CountableDeletion.Moore.countable_closure
---
## Statement

The closure of every countable subset of Moore's $L$-space is countable.

## Proof

A countable set of indices is bounded by some $\delta<\omega_1$.
For $\beta\le\delta$ we have $p_\beta(\delta)=0$. For $\beta>\delta$
this coordinate is a positive integer multiple of $z_\delta$, hence
nonzero by linear independence. Thus the initial segment through $\delta$
is closed, as the preimage of $\{0\}$ by a continuous coordinate.
It is countable and contains the closure of the given set. $\blacksquare$
