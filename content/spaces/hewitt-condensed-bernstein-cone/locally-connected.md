---
value: true
status: lean
lean: TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
---
Let $x \in X$ and let $O \subseteq X$ be an open neighbourhood of $x$. Let $C \subseteq O$ be the component of $x$ in $O$. Then $x \in C$ and $C$ is connected. We show that $C$ is open in $X$ by checking that $\iota^{-1}(C)$ is open in $B$ and $c_i^{-1}(C)$ is open in $T$ for every $i \in \Lambda$.

*Openness of $\iota^{-1}(C)$.* Because $A$ is [locally connected](../bernstein-connected-set/locally-connected.md), its uniform-height cone $B$ is locally connected (by [the uniform-height cone of a locally connected space is locally connected](../../theorems/uniform-cone-locally-connected.md)). Fix $b \in \iota^{-1}(C)$. Then $\iota(b) \in C \subseteq O$, so $\iota^{-1}(O)$ is an open neighbourhood of $b$ in $B$, and there is a connected neighbourhood $V \subseteq \iota^{-1}(O)$ of $b$ in $B$. Its image $\iota(V) \subseteq O$ is connected and contains $\iota(b) \in C$, so $\iota(V)$ is contained in the component of $\iota(b)$ in $O$, which equals $C$. Hence $V \subseteq \iota^{-1}(C)$, so $\iota^{-1}(C)$ is open in $B$.

*Openness of $c_i^{-1}(C)$.* Because the Bernstein–Niemytzki corkscrew $T$ is [locally path connected](../bernstein-niemytzki-corkscrew/locally-path-connected.md), it is locally connected (by [locally path connected spaces are locally connected](../../theorems/locally-path-connected-implies-locally-connected.md)). Fix $i \in \Lambda$ and $w \in c_i^{-1}(C)$. Then $c_i(w) \in C \subseteq O$, so $c_i^{-1}(O)$ is an open neighbourhood of $w$ in $T$, and there is a connected neighbourhood $V \subseteq c_i^{-1}(O)$ of $w$ in $T$. Its image $c_i(V) \subseteq O$ is connected and contains $c_i(w) \in C$, hence $c_i(V) \subseteq C$ and $V \subseteq c_i^{-1}(C)$. Thus $c_i^{-1}(C)$ is open in $T$.

Therefore $C$ is an open connected neighbourhood of $x$ contained in $O$. $\blacksquare$
