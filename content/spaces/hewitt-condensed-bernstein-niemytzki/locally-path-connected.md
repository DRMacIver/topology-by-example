---
value: true
status: lean
lean: TopologyByExample.HewittCondensedBernsteinNiemytzki.locallyPathConnectedSpace
---
Let $x \in X$ and let $O \subseteq X$ be an open neighbourhood of $x$. Let $C \subseteq O$ be the set of points joined to $x$ by a path in $O$. Then $x \in C$, and $C$ is path connected because truncating any path $\gamma : I \to O$ from $x$ to $y$ produces a path from $x$ to $\gamma(t)$ inside $O$, showing $\gamma(t) \in C$ for all $t \in I$.

We show that $C$ is open in $X$, that is, $c_i^{-1}(C)$ is open in $T$ for every $i \in \mathbb{R}$. Fix $i \in \mathbb{R}$ and $w \in c_i^{-1}(C)$. Then $c_i(w) \in C \subseteq O$, so $c_i^{-1}(O)$ is an open neighbourhood of $w$ in $T$. Because the Bernstein–Niemytzki corkscrew is [locally path connected](../bernstein-niemytzki-corkscrew/locally-path-connected.md), there is a path-connected neighbourhood $V \subseteq c_i^{-1}(O)$ of $w$ in $T$. For every $z \in V$, composing a path in $V$ from $w$ to $z$ with the continuous map $c_i$ gives a path in $O$ from $c_i(w)$ to $c_i(z)$; concatenating with a path in $O$ from $x$ to $c_i(w)$ yields $c_i(z) \in C$. Thus $V \subseteq c_i^{-1}(C)$, so $c_i^{-1}(C)$ is open in $T$. Hence $C$ is an open path-connected neighbourhood of $x$ contained in $O$. $\blacksquare$
