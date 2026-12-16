---
name: 'Clopen neighbourhoods of components in ultraparacompact spaces'
kind: general
concerns:
  properties: [ultraparacompact, connected-quasicomponents]
status: lean
lean: TopologyByExample.UltraparacompactSpace.clopen_component
---
## Statement

In an [ultraparacompact](../properties/ultraparacompact.md) space, every open set $U$
containing a connected component $C$ contains a clopen neighbourhood of $C$.

## Proof

Take a disjoint open refinement of $\{U,X\setminus C\}$, an open
cover since $C$ is closed. Each member is clopen because its complement
is the union of the others. A member meeting $C$ therefore contains
all of $C$ by connectedness. It must refine $U$. $\blacksquare$
