---
name: Compact engulfing in nested open cells
kind: general
status: lean
lean: TopologyByExample.BrownMonotone.exists_engulfing
references:
- source: daverman-venema-embeddings
  locator: Lemma 6.2.3, p. 285
  note: The two radial motions used for engulfing
---
## Statement

Let $X$ be a Hausdorff space and let $E$ be a real normed vector space whose closed balls are compact. Suppose $U \subseteq V$ are open subsets of $X$, both homeomorphic to $E$. Then for any compact sets $K \subseteq U$ and $L \subseteq V$, there is a homeomorphism $h : X \to X$ fixing every point of $K$ and of $X \setminus V$ such that $L \subseteq h(U)$.

## Proof

Let $\varphi_U : U \to E$ and $\varphi_V : V \to E$ be homeomorphisms, and set $p = \varphi_U^{-1}(0) \in U \subseteq V$. Replacing $\varphi_V$ by $x \mapsto \varphi_V(x) - \varphi_V(p)$, both charts map $p$ to $0 \in E$. Because $\varphi_V(U)$ is an open neighbourhood of $0$ in $E$, there exist $0 < r_0 < r_1$ such that the closed ball $\overline{B}_E(0, r_1)$ is contained in $\varphi_V(U)$. Set $B_0 = \varphi_V^{-1}(\overline{B}_E(0, r_0))$ and $B_1 = \varphi_V^{-1}(\overline{B}_E(0, r_1))$; then $B_0 \subseteq \operatorname{int}(B_1) \subseteq B_1 \subseteq U$.

*Compressing $K$ inside $U$.* In $\varphi_U$-coordinates, $\varphi_U(\operatorname{int}(B_0))$ is an open neighbourhood of $0$ in $E$ and $\varphi_U(K)$ is compact, so we can choose $0 < a < b < c$ with $\overline{B}_E(0, a) \subseteq \varphi_U(\operatorname{int}(B_0))$ and $\varphi_U(K) \subseteq \overline{B}_E(0, b)$. Using an increasing piecewise-linear bijection $[0, \infty) \to [0, \infty)$ that maps $[0, b]$ onto $[0, a]$ and is the identity on $[c, \infty)$, define a radial homeomorphism of $E$ that carries $\overline{B}_E(0, b)$ into $\overline{B}_E(0, a)$ and fixes all points of norm at least $c$. Transporting this map via $\varphi_U$ and extending by the identity on $X \setminus U$ yields a bijection $\rho : X \to X$ mapping $U$ onto $U$, fixing $X \setminus U$, and satisfying $\rho(K) \subseteq B_0$. Because closed balls in $E$ are compact and $X$ is Hausdorff, $\varphi_U^{-1}(\overline{B}_E(0, c))$ is closed in $X$; by the pasting lemma on this closed set and the closed set $X \setminus \varphi_U^{-1}(B_E(0, c))$, both $\rho$ and $\rho^{-1}$ are continuous, so $\rho$ is a homeomorphism of $X$.

*Expanding $B_1$ inside $V$.* Since $\rho(L) \subseteq \rho(V) = V$ is compact, $\varphi_V(\rho(L))$ is compact in $E$, so there exist $r_1 < R < R'$ with $\varphi_V(\rho(L)) \subseteq \overline{B}_E(0, R)$. Using an increasing piecewise-linear radial homeomorphism of $E$ that is the identity on $[0, r_0]$ and on $[R', \infty)$ and maps $[r_0, r_1]$ onto $[r_0, R]$, transport via $\varphi_V$ and extend by the identity on $X \setminus V$. By the same pasting argument, this defines a homeomorphism $\sigma : X \to X$ fixing $B_0$ and $X \setminus V$ with $\rho(L) \subseteq \sigma(B_1)$.

*Combining the two motions.* Set $h = \rho^{-1} \circ \sigma \circ \rho$. For $x \in K$, we have $\rho(x) \in B_0$, so $\sigma(\rho(x)) = \rho(x)$ and $h(x) = x$. For $x \in X \setminus V$, both $\rho$ and $\sigma$ fix $x$ (since $U \subseteq V$), so $h(x) = x$. Finally, since $\rho(U) = U$ and $B_1 \subseteq U$, we have $\rho(L) \subseteq \sigma(B_1) \subseteq \sigma(U) = \sigma(\rho(U))$, and applying $\rho^{-1}$ yields $L \subseteq h(U)$. $\blacksquare$
