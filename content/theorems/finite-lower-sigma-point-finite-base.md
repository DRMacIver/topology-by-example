---
name: "A σ-point-finite base on a finite lower Vietoris hyperspace"
kind: transfer
operator: finite-lower
rule: iff-all
property: sigma-point-finite-base
status: lean
lean: TopologyByExample.FiniteLower.sigmaPointFinite_iff
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ has a [σ-point-finite base](../properties/sigma-point-finite-base.md)
if and only if $X$ does.

## Proof

Restricting the base to the [singletons](finite-lower-frechet-urysohn.md)
proves necessity.

For sufficiency write a base of $X$ as a countable union of
point-finite families. At stage $n$ take all finite intersections of
hit sets $H(U)$ for $U$ in the first $n$ families.
These stages together give a base, since every open set in $X$
is a union of basic open sets.

Fix a stage and a finite set $A$. The hit sets through $A$
come from basic open sets containing some point of $A$. These form a
finite family, being a finite union of finite families.
Taking finite intersections leaves at most finitely many such sets. $\blacksquare$
