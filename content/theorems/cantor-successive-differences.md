---
name: Successive differences give a Cantor homeomorphism with exactly one periodic point
kind: general
concerns: {properties: [torsion-homeomorphism-group, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.Independence.CantorDifference.periodic_iff
---
## Statement

On the [Cantor set](../spaces/cantor-set/index.md) $\{0,1\}^{\mathbb N}$,
take successive differences modulo two, leaving the initial bit unchanged.
This homeomorphism has exactly one periodic point, the zero sequence.

## Proof

The inverse takes partial sums modulo two. Both maps are continuous,
as each output bit uses only a finite prefix.

Let $D_k$ add a copy of the sequence shifted right by $k$ places, with
zero padding. The given map is $D_1$. In $D_k^2$ the two middle terms
cancel, leaving $D_{2k}$. Thus any positive power of $D_1$ is an odd
power of some $D_k$ with $k>0$.

Suppose the first nonzero bit of a sequence is at $m$. Every iteration
of $D_k$ preserves the bits through $m$ and flips the bit at $m+k$.
Hence no odd power of $D_k$ fixes the sequence. The zero sequence is
fixed already by $D_1$. $\blacksquare$
