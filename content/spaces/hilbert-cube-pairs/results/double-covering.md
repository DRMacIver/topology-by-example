---
name: The double covering by ordered pairs
status: lean
lean: TopologyByExample.HilbertPairs.quotient_covering
order: 1
---
## Statement

The map $p:E\to X$ is a double covering, with the two sheets exchanged
by swapping the entries.

## Proof

The projection is open since the saturation of an open set is its
union with its image under the swap. For $(x,y)\in E$ choose disjoint
open neighbourhoods $U,V$ in $Q$ of $x,y$ respectively. The open
set $p(U\times V)$ has preimage the disjoint union of $U\times V$
and $V\times U$, each mapped homeomorphically onto it. $\blacksquare$
