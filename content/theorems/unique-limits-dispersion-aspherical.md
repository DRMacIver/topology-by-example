---
name: "Asphericity under unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.DispersionCompact.aspherical
---
## Statement

Every space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [aspherical](../properties/aspherical.md).

## Proof

Let $n\ge 2$ and represent a class in $\pi_n(X,x)$ by a map
$f:I^n\to X$ sending the boundary to $x$. By
[compact factorisation](unique-limits-dispersion-factor.md), write
$f=i\circ g$ with $g:I^n\to K$ and $i:K\to X$ a continuous injection.
Thus $g$ is constant on the boundary. The compact Hausdorff space $K$
has dimension at most one, so it is
[aspherical](weak-hausdorff-dimension-one-aspherical.md).
Consequently $g$ contracts relative to the boundary. Composing with $i$
gives the required contraction of $f$. $\blacksquare$
