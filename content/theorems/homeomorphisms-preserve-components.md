---
name: Homeomorphisms preserve and reflect the component relation
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.HomogeneousCut.map_component_iff
---
## Statement

For any homeomorphism $e:X\to X$ and any $p,x\in X$, the points $e(x)$
and $e(p)$ lie in the same component exactly when $x$ and $p$ do.

## Proof

The image of the component of $p$ is connected and contains $e(p)$,
so lies in the component of $e(p)$. Apply this to $e^{-1}$ for the converse. $\blacksquare$
