---
value: true
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.locallyCompactSpace
---
Let $x \in X$ and let $U$ be an open neighbourhood of $x$.

*Case 1: $x = p$.* The open neighbourhood $K = U \cap (\{p\} \cup \ell_0(C)) \subseteq U$ of $p$ is compact because any open set in a cover containing $p$ covers all but finitely many points of $K$.

*Case 2: $x = \ell_{2k, c}$.* Choose a clopen neighbourhood $W$ of $c$ in $C$ with $\ell_{2k}(W) \subseteq U$. Then $\ell_{2k}(W)$ is a compact open neighbourhood of $x$ contained in $U$.

*Case 3: $x = \ell_{2k+1, c}$.* Choose a clopen neighbourhood $W$ of $c$ in $C$ such that $\ell_{2k+1}(W) \subseteq U$ and $\ell_{2k}(W \setminus \{c\}) \cup \ell_{2k+2}(W \setminus \{c\}) \subseteq U$. The set $K = \ell_{2k+1}(W) \cup \ell_{2k}(W \setminus \{c\}) \cup \ell_{2k+2}(W \setminus \{c\})$ is an open neighbourhood of $x$ contained in $U$. Given any open cover of $K$, the member covering $x$ contains $\ell_{2k+1}(W_0) \cup \ell_{2k}(W_0 \setminus \{c\}) \cup \ell_{2k+2}(W_0 \setminus \{c\})$ for some clopen $W_0 \ni c$, and the remaining points of $K$ lie in the union of the three compact images of $W \setminus W_0$ in layers $2k$, $2k+1$, and $2k+2$. Hence $K$ is compact.

Therefore $X$ is locally compact. $\blacksquare$
