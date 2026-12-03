---
value: false
status: lean
lean: TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
---
Suppose for contradiction that $A$ is locally connected. Because the retraction $r : A \to K$ has the continuous section $\iota$, it is a quotient map: if $V \subseteq K$ has $r^{-1}(V)$ open in $A$, then $V = \iota^{-1}(r^{-1}(V))$ is open in $K$.

Let $U \subseteq K$ be open and let $C$ be a connected component of $U$. Any connected subset $E \subseteq r^{-1}(U)$ that meets $r^{-1}(C)$ has connected image $r(E) \subseteq U$ meeting $C$, hence $r(E) \subseteq C$ and $E \subseteq r^{-1}(C)$. Thus $r^{-1}(C)$ is a union of connected components of the open set $r^{-1}(U)$. Since $A$ is locally connected, every connected component of $r^{-1}(U)$ is open in $A$, so $r^{-1}(C)$ is open in $A$ and therefore $C$ is open in $K$. This would make $K$ locally connected, contradicting that $K$ is [not locally connected](../knaster-kuratowski-fan/locally-connected.md). $\blacksquare$
