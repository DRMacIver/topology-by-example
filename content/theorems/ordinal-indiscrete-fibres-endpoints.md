---
name: First and last fibres of an ordinal
kind: general
concerns: {properties: [has-isolated-point, has-closed-point, has-generic-point, has-focal-point]}
status: lean
lean: TopologyByExample.OrdinalFibres.endpoints
---
## Statement

Let $X$ be an [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
$F_\xi$ for $\xi<\alpha$.

* $X$ has a [generic point](../properties/has-generic-point.md) exactly when
  there is a first fibre. It has an [isolated point](../properties/has-isolated-point.md)
  exactly when there is a first fibre and it is a singleton.
* $X$ has a [focal point](../properties/has-focal-point.md) exactly when
  there is a last fibre. It has a [closed point](../properties/has-closed-point.md)
  exactly when there is a last fibre and it is a singleton.

## Proof

For $x\in F_\xi$ the least neighbourhood of $x$ and the closure of
$\{x\}$ are respectively
$$
\bigcup_{\eta\leq\xi} F_\eta
\quad\text{and}\quad
\bigcup_{\xi\leq\eta<\alpha} F_\eta.
$$
The closure is $X$ precisely at the first fibre and the least neighbourhood
is $X$ precisely at the last. The least neighbourhood is $\{x\}$ precisely
at a singleton first fibre and the closure is $\{x\}$ precisely at a
singleton last fibre. $\blacksquare$
