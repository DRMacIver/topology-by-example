---
name: A convergent sequence of distinct isolated points prevents basic disconnectedness
kind: general
concerns:
  properties:
  - basically-disconnected
  - t1
  - has-isolated-point
status: lean
lean: TopologyByExample.not_basic_of_isolated
---
## Statement

A [T₁](../properties/t1.md) space containing a convergent sequence of
distinct isolated points is not [basically disconnected](../properties/basically-disconnected.md).

## Proof

Let $x_n\to x$ be such a sequence. The set $A=\{x_{2n}:n\in\mathbb N\}$
is a cozero set. Indeed, the singletons are clopen, so their indicator
functions are continuous and the uniformly convergent sum
$$
\sum_{n=0}^{\infty} 2^{-n-1}\mathbf 1_{\{x_{2n}\}}
$$
is continuous and nonzero exactly on $A$.

The closure of $A$ contains $x$ and misses every $x_{2n+1}$, since these
points are isolated. It cannot be open, as the odd subsequence also
converges to $x$. $\blacksquare$
