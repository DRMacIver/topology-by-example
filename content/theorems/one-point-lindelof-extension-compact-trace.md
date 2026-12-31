---
name: Compact traces in a one-point Lindelöf extension
kind: general
concerns:
  operators: [one-point-lindelof-extension]
  properties: [metrizable, compact]
status: lean
lean: TopologyByExample.LindelofExtension.compact_trace
---
## Statement

Let $X$ be [metrizable](../properties/metrizable.md). If $K$ is
[compact](../properties/compact.md) in the
[one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$, then $K\cap X$ is compact in $X$.

## Proof

For each countable closed subset $C$ of $X$, its complement in $L(X)$
is an open neighbourhood of the new point. Hence $K\cap C$ is compact
in $X$.

Take a sequence in $K\cap X$. If it had no convergent subsequence in
$X$, then its range would be closed in $X$. Indeed, a point outside
the range in its closure would be in the closure of every tail, giving
a subsequence converging to that point. The range would therefore be
compact by the preceding observation, a contradiction.

Take a subsequence converging in $X$ to $x$. Its range together with
$x$ is compact, hence closed in $X$, and countable. Its intersection
with $K$ is compact in $X$ and contains the subsequence, so contains
$x$. Thus $K\cap X$ is sequentially compact and therefore compact.
$\blacksquare$
