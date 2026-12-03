---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
---
## Proof

Let $D = \{x \in \mathbb{Z}^{\omega_1} : x(\gamma) = 0 \text{ for all } \gamma \ge \omega\}$, the set of functions vanishing at every infinite countable ordinal.

*Closedness.* If $y \notin D$, then $y(\gamma) \ne 0$ for some $\gamma \ge \omega$. Every function in the open cylinder $C_{\gamma + 1}(y)$ takes the same nonzero value at $\gamma$, so $C_{\gamma + 1}(y)$ is disjoint from $D$. Hence $D$ is closed.

*Discreteness.* For each $x \in D$, any $y \in C_\omega(x) \cap D$ agrees with $x$ at every finite ordinal and vanishes at every $\gamma \ge \omega$, so $C_\omega(x) \cap D = \{x\}$. Thus $D$ is discrete.

*Cardinality.* Restricting functions in $D$ to the finite ordinals gives a bijection $D \to \mathbb{Z}^{\mathbb{N}}$, so $|D| = \aleph_0^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
