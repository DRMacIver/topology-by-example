---
value: true
status: lean
lean: TopologyByExample.OpcHewittTelophase.locallyInjectivelyPathConnectedSpace
---
## Proof

Because $Y$ is an open subspace of $X$ and [$Y$ is locally injectively path connected](../hewitt-telophase/locally-injectively-path-connected.md), every point of $Y$ has a neighbourhood basis of injectively path connected open sets in $X$.

Let $W$ be an open neighbourhood of $\infty$ in $X$. Because $X$ is T₁, removing the two telophase origins $\iota(0_0)$ and $\iota(0_1)$ leaves an open neighbourhood $V = W \setminus \{\iota(0_0), \iota(0_1)\} \subseteq W$ of $\infty$. We show that $V$ is injectively path connected.

Every point $x \in V \cap Y$ is distinct from both origins, so $x$ has a corkscrew copy $c_{i_x} : T \to Y$ attached to it (via $a^+$ if $x$ is not the anchor, and via $a^-$ for any corkscrew index if $x$ is the anchor). Applying the corkscrew-ray construction inside $V \cap Y$ joins any $x \in V \cap Y$ to $\infty$ by an injective path inside $V$ whose intermediate points lie strictly inside the ordinary points of corkscrew $i_x$.

Given two distinct points $x, y \in V \cap Y$, we may choose distinct corkscrew indices $i_x \ne i_y$ attached to $x$ and $y$ respectively (if one of $x, y$ is the anchor, pick an index distinct from the other's index). Applying the corkscrew-ray construction for $x$ inside $(V \cap Y) \setminus \{y\}$ and for $y$ inside $(V \cap Y) \setminus \{x\}$ produces injective paths $\gamma_x$ from $x$ to $\infty$ and $\gamma_y$ from $y$ to $\infty$ in $V$ whose intermediate points lie in the disjoint sets of ordinary points of corkscrews $i_x$ and $i_y$ and avoid $y$ and $x$ respectively. Hence $\gamma_x$ and $\gamma_y$ meet only at $\infty$, and concatenating $\gamma_x$ with the reverse of $\gamma_y$ gives an injective path from $x$ to $y$ in $V$. Thus $V$ is injectively path connected, and $X$ is locally injectively path connected. $\blacksquare$
