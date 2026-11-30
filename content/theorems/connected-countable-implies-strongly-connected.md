---
name: Countable connected spaces are strongly connected
kind: implication
hypotheses: [connected, countable]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable
cross_ids:
  pi-base: [T000067, T000300, T000400]
---
## Statement

Every [countable](../properties/countable.md) [connected](../properties/connected.md) space is
[strongly connected](../properties/strongly-connected.md): every continuous function from it
to $\mathbb{R}$ is constant.

## Proof

Let $X$ be countable and connected, let $f : X \to \mathbb{R}$ be continuous, and
suppose that $f(x) < f(y)$ for some $x, y \in X$. The image $f(X)$ is countable and
the interval $(f(x), f(y))$ is not, so there is a real number $c$ with
$f(x) < c < f(y)$ and $c \notin f(X)$. The sets $f^{-1}((-\infty, c))$ and
$f^{-1}((c, \infty))$ are open and disjoint, the first contains $x$ and the second
$y$, and their union is $X$ since $f$ does not take the value $c$. This contradicts
connectedness. So $f(x) = f(y)$ for all $x, y \in X$. $\blacksquare$
