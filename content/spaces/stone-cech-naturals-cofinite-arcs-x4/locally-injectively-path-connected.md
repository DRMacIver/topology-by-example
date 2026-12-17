---
value: true
status: lean
lean: TopologyByExample.BetaNCofiniteArcs.locallyInjectivelyPathConnectedSpace
---
Let $U \subseteq X$ be open and $z \in U$.

*Case $z \in \beta\mathbb{N}$.* Choose a basic clopen set $V \subseteq \beta\mathbb{N}$ with $z \in V \subseteq U \cap \beta\mathbb{N}$. Then $B_V$ is an open neighbourhood of $z$ contained in $U$. The same constructions as in the proof of [injective path connectedness](injectively-path-connected.md), choosing all endpoints $x, u$ inside $V$, join any two distinct points of $B_V$ by an injective path whose image lies in $B_V$, so $B_V$ is injectively path connected.

*Case $z \in I_{\{x, y\}}$.* The open set $W = U \cap I_{\{x, y\}}$ contains $z$, lies in $U$, and has finite complement $F$ in $I_{\{x, y\}}$. For any distinct $p, q \in W$, the set $(0, 1) \setminus (F \cup \{p, q\})$ contains a nonempty open subinterval $(c, d)$, and mapping $0 \mapsto p$, $1 \mapsto q$, and $t \in (0, 1) \mapsto c + (d - c)t$ gives an injective path in $W$ (continuous because $W$ carries the cofinite topology). Thus $W$ is injectively path connected. $\blacksquare$
