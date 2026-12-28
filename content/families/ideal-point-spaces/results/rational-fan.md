---
name: 'The nowhere dense ideal and fan tightness'
order: 12
status: lean
lean: TopologyByExample.IdealPoint.nowhere_not_fan
---
## Statement

For a nonempty countable crowded first countable Hausdorff space
$X$ and its nowhere dense ideal $\mathcal I$, the extension
$Z(\mathcal I)$ fails countable fan tightness.

## Proof

Choose a decreasing open local base $U_n$ at $x\in X$.
The sets $U_n\setminus\{x\}$ are nonempty and open in $X$,
hence positive. If we take finitely many points from each set,
their union is locally finite at every point other than $x$, by
separation from $x$. The union omits $x$, so it is
[nowhere dense](locally-finite.md) in $X$ and fails to accumulate
at the extra point of $Z(\mathcal I)$. $\blacksquare$
