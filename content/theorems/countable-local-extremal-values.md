---
name: Local extremal values on a second countable space
kind: general
concerns:
  properties: [second-countable]
status: lean
lean: TopologyByExample.countable_localExtremalValues
---
## Statement

For any function $f\colon T\to\mathbb R$ on a
[second countable](../properties/second-countable.md) space $T$, the set
of values at local maxima and local minima of $f$ is countable.

## Proof

Fix a countable base $\mathcal B$ of $T$. If $x$ is a local maximum,
some neighbourhood of $x$ has $f(y)\le f(x)$ throughout. Choose
$B\in\mathcal B$ containing $x$ inside this neighbourhood. Then $f(x)$
is the largest member of $f(B)$. A local minimum likewise gives the
least member of $f(B)$ for some $B\in\mathcal B$. Each basic open set
thus accounts for at most two values. $\blacksquare$
