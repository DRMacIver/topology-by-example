---
name: Radiality and cofinite-point extensions
kind: transfer
operator: cofinite-point
rule: iff-all
property: radial
status: lean
lean: TopologyByExample.CofinitePoint.radial_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [radial](../properties/radial.md) if and only if $X$ is radial.

## Proof

Radiality is hereditary. A well-ordered net with terms and limit in a subspace converges there whenever it converges in the ambient space.

For an old point $x$ in the closure of $A$, openness of $X$ gives $x\in\overline{A\cap X}$ in $X$. Use radiality in $X$ to obtain the required well-ordered net. At the new point $p$, any infinite $A$ contains a sequence of distinct terms, which converges to $p$ because its neighbourhoods are cofinite. If $A$ is finite and $p\in\overline A$, closure commutes with finite unions, so $p$ lies in the closure of some singleton in $A$ and a constant sequence suffices. $\blacksquare$
