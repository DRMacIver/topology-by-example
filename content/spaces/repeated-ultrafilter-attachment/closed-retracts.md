---
value: false
status: lean
lean: TopologyByExample.WeakHausdorffCopies.not_closedRetracts
---
## Proof

Fix the isolated points and send $(i,x)$ to $(0,x)$. This gives a
continuous map to $X$. Indeed the preimage of an open $B\sqcup W$ is
$B\sqcup(\mathbb N\times W_0)$, where
$W_0=\{x:(0,x)\in W\}$ is open in $F$ and $\pi(W_0)\subseteq B^*$.
The map retracts $X$ onto $\mathbb N\sqcup(\{0\}\times F)$.
This proper subspace contains the [dense](separable.md) set of
isolated points, so it is not closed. $\blacksquare$
