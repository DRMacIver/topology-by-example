---
value: true
status: lean
lean: TopologyByExample.HewittTPDCondensation.locallyConnectedSpace
---
Let $O \subseteq X$ be open and let $x \in O$, and write $C$ for the connected component of $x$ in $O$. We show that $C$ is open in $X$ by verifying that $\iota^{-1}(C)$ is open in $B$ and $c_i^{-1}(C)$ is open in $T$ for every $i \in I$.

For any $b \in \iota^{-1}(C)$, we have $\iota(b) \in C \subseteq O$, so $\iota^{-1}(O)$ is an open neighbourhood of $b$ in $B$. Since $B$ is [locally connected](../balogh-bernstein-space/locally-connected.md), there is a connected neighbourhood $V \subseteq \iota^{-1}(O)$ of $b$ in $B$. Its continuous image $\iota(V)$ is a connected subset of $O$ containing $\iota(b) \in C$, so $\iota(V) \subseteq C$, giving $V \subseteq \iota^{-1}(C)$. Hence $\iota^{-1}(C)$ is open in $B$.

Similarly, for any $i \in I$ and $t \in c_i^{-1}(C)$, local connectedness of the corkscrew $T$ (shown in the proof that [Hewitt's condensed Bernstein TPD corkscrew is locally connected](../hewitt-bernstein-tpd/locally-connected.md)) yields a connected neighbourhood $V \subseteq c_i^{-1}(O)$ of $t$ in $T$. Its continuous image $c_i(V)$ is a connected subset of $O$ meeting $C$ at $c_i(t)$, so $V \subseteq c_i^{-1}(C)$. Hence $c_i^{-1}(C)$ is open in $T$. Thus every connected component of every open set is open, so $X$ is locally connected. $\blacksquare$
