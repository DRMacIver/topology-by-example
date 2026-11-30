---
name: A space mapping injectively and continuously into a scattered space is scattered
kind: general
status: lean
lean: TopologyByExample.ScatteredSpace.of_injective
concerns:
  properties: [scattered]
---
## Statement

Let $f : X \to Y$ be a continuous injective map into a
[scattered](../properties/scattered.md) space $Y$. Then $X$ is scattered.

## Proof

Let $S \subseteq X$ be nonempty. Then $f(S)$ is nonempty, so, $Y$ being scattered,
some point $f(x)$ with $x \in S$ is isolated in $f(S)$: there is an open set
$V \subseteq Y$ with $V \cap f(S) = \{f(x)\}$. The set $f^{-1}(V)$ is open, since
$f$ is continuous, and contains $x$. If $z \in f^{-1}(V) \cap S$, then
$f(z) \in V \cap f(S)$, so $f(z) = f(x)$ and $z = x$, since $f$ is injective. So
$f^{-1}(V)$ meets $S$ in $\{x\}$ alone, and $x$ is isolated in $S$. $\blacksquare$

In particular, applied to the inclusion map, every subspace of a scattered space is
scattered.
