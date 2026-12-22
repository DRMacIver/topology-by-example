---
name: Finitely many orbits in a connector extension
kind: transfer
operator: connector-extension
rule: all-implies
property: finitely-many-orbits
status: lean
lean: TopologyByExample.ConnectorExtension.orbits
---
## Statement

If $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
then so does its [connector extension](../operators/connector-extension.md).

## Proof

Every homeomorphism of $X$ extends by transporting the connectors and
tips with their indices and fixing $g,w$. Take a finite set meeting
every orbit of $X$, add the corresponding connectors and tips and the
points $g,w$. The resulting finite set meets every orbit of the
extension. $\blacksquare$
