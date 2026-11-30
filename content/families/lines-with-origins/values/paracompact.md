---
property: paracompact
value: true
when: [finite]
status: lean
lean: TopologyByExample.LineWithOrigins.paracompactSpace
---
Let $\mathcal{U}$ be an open cover of the space. Each map $\varphi_i$ is continuous, so for each
$i \in I$ the sets $\varphi_i^{-1}(U)$, $U \in \mathcal{U}$, form an open cover of the real line.
The [real line](../../../spaces/real-line/index.md) is paracompact, since
[metrizable spaces are paracompact](../../../theorems/metrizable-implies-paracompact.md), so this cover has a locally finite open refinement
$\mathcal{V}_i$. Let $\mathcal{W}$ be the family of the sets $\varphi_i(V)$ with $i \in I$ and
$V \in \mathcal{V}_i$. We show that $\mathcal{W}$ is a locally finite open refinement of
$\mathcal{U}$.

*Its members are open and refine $\mathcal{U}$.* For an open $V \subseteq \mathbb{R}$,
$\varphi_k^{-1}(\varphi_i(V))$ is $V$ for $k = i$ and $V \setminus \{0\}$ otherwise, so
$\varphi_i(V)$ is open. If $V \subseteq \varphi_i^{-1}(U)$, then $\varphi_i(V) \subseteq U$.

*It covers the space.* A point $\varphi_i(x)$ lies in $\varphi_i(V)$ for any
$V \in \mathcal{V}_i$ containing $x$.

*It is locally finite.* Let $q = \varphi_i(x)$. For each $k \in I$ choose a neighbourhood $T_k$
of $x$ in the real line meeting only finitely many members of $\mathcal{V}_k$, and let
$T = \bigcap_{k \in I} T_k$, a neighbourhood of $x$ since $I$ is finite. Then $\varphi_i(T)$ is a
neighbourhood of $q$: it contains $\varphi_i(T')$ for an open interval $T' \subseteq T$
containing $x$, which is open as shown above. If $\varphi_i(T)$ meets $\varphi_k(V)$, say
$\varphi_i(t) = \varphi_k(v)$ with $t \in T$ and $v \in V$, then $t = v$, so $V$ meets $T_k$.
So $\varphi_i(T)$ meets at most finitely many members of $\mathcal{W}$ for each of the finitely
many $k$. $\blacksquare$
