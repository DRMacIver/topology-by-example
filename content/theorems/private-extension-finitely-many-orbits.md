---
name: Homeomorphism orbits in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: finitely-many-orbits
status: lean
lean: TopologyByExample.PrivateExtension.finitelyManyOrbits_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
if and only if $X$ does.

## Proof

*From the base to the extension.* Every homeomorphism $h$ of $X$
extends by sending the two leaves of
$x$ to the corresponding leaves of $h(x)$. This respects the condition
on open sets, as does its inverse. Given a finite set meeting every
orbit in $X$, adjoin both leaves at each of its points to obtain such
a set in the extension.

*From the extension to the base.* The copy of $X$ consists exactly of the nonisolated points
of the extension. Every homeomorphism restricts to a homeomorphism of
that copy. Thus if a finite set meets every orbit in the extension,
its intersection with $X$ meets every orbit in $X$. $\blacksquare$
