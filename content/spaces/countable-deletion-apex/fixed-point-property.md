---
value: true
status: lean
lean: TopologyByExample.CountableDeletionApex.fixedPointProperty
---
Let $f$ be a continuous self-map with $f(p) \ne p$. We show that $f$ is constant, with value $f(p)$, which is then a fixed point. Every neighbourhood of $p$ is dense, since it omits only countably many points while every nonempty open set at a real point is uncountable. Suppose $f(x) \ne f(p)$ for some $x$. The set $f^{-1}(X \setminus \{p\})$ is an open neighbourhood of $p$, hence dense, and $f^{-1}(X \setminus \{f(p)\})$ is a nonempty open set, so some $z$ lies in both: $f(z)$ and $f(p)$ are distinct real points. As $X \setminus \{p\}$ is [totally separated](has-dispersion-point.md), there are disjoint open sets $U \ni f(z)$ and $V \ni f(p)$. Then $f^{-1}(V)$ is a neighbourhood of $p$, hence dense, so it meets the nonempty open set $f^{-1}(U)$, contradicting $U \cap V = \emptyset$. $\blacksquare$
