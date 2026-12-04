---
value: true
status: lean
lean: TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
---
Let $x \in X$ and let $O \subseteq X$ be an open neighbourhood of $x$. Let $C \subseteq O$ be the set of points joined to $x$ by a path in $O$. Then $x \in C$, and $C$ is path connected because truncating any path $\gamma : I \to O$ from $x$ to $y$ produces a path from $x$ to $\gamma(t)$ inside $O$, showing $\gamma(t) \in C$ for all $t \in I$.

We show that $C$ is open in $X$ by checking that $\iota^{-1}(C)$ is open in $B$ and $c_i^{-1}(C)$ is open in $T$ for every $i \in \Lambda$.

*Openness of $\iota^{-1}(C)$.* Fix $b \in \iota^{-1}(C)$. Then $\iota(b) \in C \subseteq O$, so $\iota^{-1}(O)$ is an open neighbourhood of $b$ in $B$. Because $B$ is [locally path connected](../rudin-arc-space/locally-path-connected.md), there is a path-connected neighbourhood $V \subseteq \iota^{-1}(O)$ of $b$ in $B$. For every $b' \in V$, composing a path in $V$ from $b$ to $b'$ with the continuous map $\iota$ gives a path in $O$ from $\iota(b)$ to $\iota(b')$; concatenating with a path in $O$ from $x$ to $\iota(b)$ yields $\iota(b') \in C$. Thus $V \subseteq \iota^{-1}(C)$, so $\iota^{-1}(C)$ is open in $B$.

*Openness of $c_i^{-1}(C)$.* Fix $i \in \Lambda$ and $w \in c_i^{-1}(C)$. Then $c_i(w) \in C \subseteq O$, so $c_i^{-1}(O)$ is an open neighbourhood of $w$ in $T$. Because the Bernstein–Niemytzki corkscrew is [locally path connected](../bernstein-niemytzki-corkscrew/locally-path-connected.md), there is a path-connected neighbourhood $V \subseteq c_i^{-1}(O)$ of $w$ in $T$. For every $z \in V$, composing a path in $V$ from $w$ to $z$ with $c_i$ and concatenating with a path in $O$ from $x$ to $c_i(w)$ yields $c_i(z) \in C$. Thus $V \subseteq c_i^{-1}(C)$, so $c_i^{-1}(C)$ is open in $T$.

Hence $C$ is an open path-connected neighbourhood of $x$ contained in $O$. $\blacksquare$
