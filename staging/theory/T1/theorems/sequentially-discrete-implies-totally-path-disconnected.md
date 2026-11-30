---
name: Sequentially discrete spaces are totally path disconnected
kind: implication
hypotheses: [sequentially-discrete]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
cross_ids:
  pi-base: [T000305]
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md) space is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Let $X$ be sequentially discrete and let $\gamma : [0, 1] \to X$ be a path. We show
that $\gamma$ is locally constant: every $t \in [0, 1]$ has a neighbourhood on
which $\gamma$ is constant. Suppose not, for some $t$. Then for every $n$ there is
$s_n \in [0, 1]$ with $|s_n - t| < 1/n$ and $\gamma(s_n) \ne \gamma(t)$. The
sequence $(s_n)$ converges to $t$, so $(\gamma(s_n))$ converges to $\gamma(t)$ by
continuity, and since $X$ is sequentially discrete, $\gamma(s_n) = \gamma(t)$ for
all large $n$, a contradiction.

For each point $c$ of $X$ the set $\gamma^{-1}(c)$ is therefore open in $[0, 1]$,
and so is its complement, the union of the sets $\gamma^{-1}(c')$ for $c' \ne c$.
Since $[0, 1]$ is connected, $\gamma^{-1}(\gamma(0)) = [0, 1]$, and
$\gamma(1) = \gamma(0)$. So only equal points are joined by a path.
$\blacksquare$
