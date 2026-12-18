---
value: false
status: lean
lean: TopologyByExample.OrdinalRayArcs.right
lean_proof: TopologyByExample.OrdinalRayArcs.right.1
---
For the ordinal example $\omega_1$, let $f : [0, 1] \to \omega_1$ be a
continuous map and let $D$ be a countable dense subset of $[0, 1]$ (such as
$\mathbb{Q} \cap [0, 1]$). The countable subset $f(D)$ of $\omega_1$ has an
upper bound $\beta < \omega_1$. Since the open ray $(\beta, \omega_1)$ is open
in the right order topology, its preimage $f^{-1}((\beta, \omega_1))$ is open
in $[0, 1]$ and disjoint from the dense set $D$, hence empty. Therefore
$f([0, 1])$ lies in the countable set $\{\alpha < \omega_1 : \alpha \le \beta\}$.
The space is nondiscrete because every open set containing $0$ is the whole
space. The
[countable path image criterion](../../theorems/countable-path-images-obstruct-arcs.md)
therefore shows that it is not injectively path connected. $\blacksquare$
