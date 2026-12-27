---
value: true
status: lean
lean: TopologyByExample.FilippovSphere.locallyPathConnectedSpace
lean_proof: 'TopologyByExample.FilippovSphere.locallyPathConnectedSpace required_pos_ch'
---
## Proof

Let $V\subseteq X$ be open and $C$ a path component of $V$. Every path component of $q^{-1}(V)$ meeting $q^{-1}(C)$ is contained in $q^{-1}(C)$, since paths project to paths. These components are open by [local path connectedness of the disk](../filippov-disk/locally-path-connected.md). Thus $q^{-1}(C)$ is open, and $C$ is open by the [quotient property](results/collapse.md). $\blacksquare$
