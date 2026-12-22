---
name: Hyperconnected spaces are strongly connected
kind: implication
hypotheses: [hyperconnected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.PreirreducibleSpace.stronglyConnectedSpace
cross_ids:
  pi-base: [T000071]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space is
[strongly connected](../properties/strongly-connected.md): every continuous function from it
to $\mathbb{R}$ is constant.

## Proof

Let $X$ be hyperconnected, let $f : X \to \mathbb{R}$ be continuous, and suppose
that $f(x) \ne f(y)$ for some $x, y \in X$. Put
$\varepsilon = |f(x) - f(y)| / 2 > 0$. The open intervals
$(f(x) - \varepsilon, f(x) + \varepsilon)$ and
$(f(y) - \varepsilon, f(y) + \varepsilon)$ are disjoint, so their preimages under
$f$ are disjoint open sets of $X$, the first containing $x$ and the second
containing $y$. Two disjoint nonempty open sets contradict hyperconnectedness. So
$f(x) = f(y)$ for all $x, y \in X$. $\blacksquare$
