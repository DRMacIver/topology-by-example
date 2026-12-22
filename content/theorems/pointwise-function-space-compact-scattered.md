---
name: Fréchet–Urysohn pointwise convergence on compact scattered spaces
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.compact, ~arg1.scattered, ~arg2.metrizable, result.frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_scattered
---
## Statement

If $K$ is [compact](../properties/compact.md) and [scattered](../properties/scattered.md)
and $Y$ is [metrizable](../properties/metrizable.md), the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(K,Y)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Suppose $f\in\overline A$. Every finite power of $K$ is compact and
hence Lindelöf, so $K$ is [$\omega$-Lindelöf](omega-lindelof-finite-powers.md).
By [countable tightness](pointwise-function-space-countable-tightness.md),
there is a countable $B\subseteq A$ with $f\in\overline B$.

Put $C=B\cup\{f\}$ and consider the continuous map
$x\mapsto(g(x))_{g\in C}$ from $K$ to $Y^C$. Its image is compact,
metrizable and [scattered](compact-scattered-hausdorff-image.md).
It is therefore [countable](compact-t2-scattered-first-countable-implies-countable.md).

Choose one representative in $K$ for each point of this image.
On the representatives, $f$ is in the closure of the restrictions
of $B$ in a countable product of metrizable spaces. Hence a sequence
from $B$ converges to $f$ on the representatives. Every function in $C$,
including $f$, takes the same value at each point as at its representative,
so this sequence converges to $f$ on all of $K$. $\blacksquare$
