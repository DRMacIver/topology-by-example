---
name: Countable π-weight of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: countable-pi-weight
status: lean
lean: TopologyByExample.CofinitePoint.countablePiWeight_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has
[countable $\pi$-weight](../properties/countable-pi-weight.md) if and
only if $X$ does.

## Proof

*From the space to the extension.* The members of a countable $\pi$-base
of $X$ remain open in $E(X)$. They refine every open set meeting $X$.
Add the singleton of the new point if it is open.

*From the extension to the space.* Take the nonempty traces on $X$ of
a countable $\pi$-base of $E(X)$. Every nonempty open set of $X$ is
open in the extension and thus contains such a trace. $\blacksquare$
