---
name: Locally path-connected topological groups without local injective paths are paracompact
kind: implication
hypotheses:
  - admits-topological-group-structure
  - locally-path-connected
  - ~locally-injectively-path-connected
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_admitsGroup_of_locallyPathConnected_of_not_lipc
lean_proof: "@TopologyByExample.paracompactSpace_of_admitsGroup_of_locallyPathConnected_of_not_lipc _ _ h1 h2 h3"
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md), is [locally path connected](../properties/locally-path-connected.md), and is not [locally injectively path connected](../properties/locally-injectively-path-connected.md) is [paracompact](../properties/paracompact.md).

## Proof

Let $X$ be such a space and let $K$ be its Kolmogorov quotient, with quotient map $\pi : X \to K$. Because $X$ admits a topological group structure, it is [completely regular](admits-group-implies-completely-regular.md), so $K$ is Hausdorff. Since $X$ is locally path connected and $\pi$ is continuous, open and surjective, $K$ is locally path connected as well; every [Hausdorff locally path-connected space is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md).

We claim that $K$ has an isolated point. Suppose not. Given any $x \in X$ and open neighbourhood $U$ of $x$, choose an open injectively path-connected neighbourhood $W \subseteq \pi(U)$ of $\pi(x)$ in $K$. Because $U$ is open, it is saturated under $\pi$, so $\pi^{-1}(\pi(U)) = U$, and hence $V = \pi^{-1}(W)$ is an open neighbourhood of $x$ contained in $U$. We show that $V$ is injectively path connected. Take distinct $a, b \in V$:

- If $\pi(a) \ne \pi(b)$, choose an injective path $\gamma : [0, 1] \to W$ from $\pi(a)$ to $\pi(b)$, and lift it via a section $s : K \to X$ of $\pi$, overriding $f(0) = a$ and $f(1) = b$. Because $\pi$ is initial (a map into $X$ is continuous if and only if its composition with $\pi$ is continuous), $f$ is continuous, and $\pi \circ f = \gamma$ makes $f$ injective.
- If $\pi(a) = \pi(b)$, then $a$ and $b$ are topologically inseparable, so $g = a^{-1} b \ne 1$ is inseparable from $1$, and right multiplication by $g$ preserves every $\pi$-fibre. Since $K$ has no isolated points, $W$ contains some point $c \ne \pi(a)$; choose an injective path $\gamma : [0, 1] \to W$ from $\pi(a)$ to $c$, and set $q = \gamma * \overline{\gamma}$. Choosing a section $\sigma : W \to X$ of $\pi$ with $\sigma(\pi(a)) = a$, define $f(t) = \sigma(q(t))$ for $t \le \tfrac{1}{2}$ and $f(t) = \sigma(q(t)) g$ for $t > \tfrac{1}{2}$. Then $\pi \circ f = q$ is continuous, so $f$ is continuous, with $f(0) = a$ and $f(1) = ag = b$. Moreover $f$ is injective: on each half-interval $q$ is injective, while $f(s) = f(t)$ with $s \le \tfrac{1}{2} < t$ implies $q(s) = q(t)$ and hence $\sigma(q(t)) = \sigma(q(t)) g$, forcing $g = 1$, a contradiction.

Thus $X$ would be locally injectively path connected, a contradiction. Hence $K$ has an isolated point. By homogeneity (left translations in the group act as homeomorphisms preserving inseparability), every singleton in $K$ is open, so $K$ is discrete.

Every discrete space is paracompact (refined by singletons), and paracompactness pulls back along the Kolmogorov quotient map $\pi : X \to K$, so $X$ is paracompact. $\blacksquare$
