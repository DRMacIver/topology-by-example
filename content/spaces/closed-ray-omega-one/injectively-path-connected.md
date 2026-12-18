---
value: false
status: lean
lean: TopologyByExample.OrdinalRayArcs.closedRay
lean_proof: TopologyByExample.OrdinalRayArcs.closedRay.1
---
## Proof

Let $f : [0, 1] \to \omega_1$ be a continuous map in the closed-ray topology, and let $D \subseteq [0, 1]$ be a countable dense subset (for instance $\mathbb{Q} \cap [0, 1]$). The countable set $f(D) \subseteq \omega_1$ has an upper bound $\beta < \omega_1$. Since $(\beta, \omega_1) = [\beta + 1, \omega_1)$ is open, its preimage $f^{-1}((\beta, \omega_1))$ is an open subset of $[0, 1]$ disjoint from $D$, hence empty. Therefore $f([0, 1]) \subseteq [0, \beta]$, which is countable.

The closed-ray topology on $\omega_1$ is nondiscrete, since the only open set containing $0$ is $\omega_1$. Because every continuous map $[0, 1] \to \omega_1$ has countable image, the [countable path-image obstruction](../../theorems/countable-path-images-obstruct-arcs.md) shows that the space is not injectively path connected. $\blacksquare$
