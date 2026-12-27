---
name: "A point-finite base on a finite lower Vietoris hyperspace"
kind: transfer
operator: finite-lower
rule: iff-all
property: point-finite-base
status: lean
lean: TopologyByExample.FiniteLower.pointFinite_iff
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ has a [point-finite base](../properties/point-finite-base.md)
if and only if $X$ does.

## Proof

Restricting the base to the [singletons](finite-lower-frechet-urysohn.md)
proves necessity.

Conversely, take all finite intersections of hit sets $H(U)$
for basic open $U$ in $X$. They form a base, since each open set
in $X$ is a union of basic open sets.

Fix a finite set $A$. The hit sets through $A$
come from basic open sets containing some point of $A$. These form a
finite family, being a finite union of finite families.
Taking finite intersections leaves at most finitely many such sets. $\blacksquare$
