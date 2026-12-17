---
name: Injectively path connected locally countable spaces have at most one point
kind: implication
hypotheses: [injectively-path-connected, locally-countable]
conclusion: subsingleton
status: lean
lean: TopologyByExample.SatI.subsingleton_of_locallyCountable
---
## Statement

Every [injectively path connected](../properties/injectively-path-connected.md) [locally countable](../properties/locally-countable.md)
space has at most one point. In fact it suffices that one point has a countable neighbourhood.

## Proof

Suppose $x \neq y$ and let $\gamma : [0,1] \to X$ be an injective path with $\gamma(0) = x$. Let $N$ be a
countable neighbourhood of $x$. By continuity $\gamma^{-1}(N)$ is a neighbourhood of $0$ in $[0,1]$, so it
contains $[0,\varepsilon)$ for some $\varepsilon > 0$. Since $\gamma$ is injective, $\gamma^{-1}(N)$ is countable,
because it maps injectively into $N$. But $[0,\varepsilon)$ is uncountable. $\blacksquare$
