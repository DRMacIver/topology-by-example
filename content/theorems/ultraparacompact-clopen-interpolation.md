---
name: Clopen neighbourhoods of closed sets in ultraparacompact spaces
kind: general
concerns: {properties: [ultraparacompact]}
status: lean
lean: TopologyByExample.UltraparacompactSpace.clopen_interpolation
---
## Statement

In an [ultraparacompact](../properties/ultraparacompact.md) space,
if $C$ is closed, $U$ is open and $C\subseteq U$, then there is
a clopen $W$ with $C\subseteq W\subseteq U$.

## Proof

Take a disjoint open refinement of $\{U,X\setminus C\}$ covering
the space. Let $W$ be the union of all members contained in $U$.
Every member meeting $C$ is included in this union, and the
remaining members have open union $X\setminus W$. $\blacksquare$
