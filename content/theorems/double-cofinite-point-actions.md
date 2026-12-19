---
name: Homeomorphism groups and orbits of a double cofinite-point extension
kind: transfer
operator: double-cofinite-point
clauses:
  - [~arg1.t1, ~arg1.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~result.finite-homeomorphism-group, arg1.finite-homeomorphism-group]
  - [~arg1.t1, ~arg1.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~result.countable-homeomorphism-group, arg1.countable-homeomorphism-group]
  - [~arg1.t1, ~arg1.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~result.torsion-homeomorphism-group, arg1.torsion-homeomorphism-group]
  - [~result.abelian-homeomorphism-group, arg1.abelian-homeomorphism-group]
  - [~arg1.t1, ~result.homeomorphism-fixed-point-property, arg1.homeomorphism-fixed-point-property]
  - [~arg1.finitely-many-orbits, result.finitely-many-orbits]
  - [~arg1.t1, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.t1, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.t1, ~result.open-orbits, arg1.compact]
status: lean
lean: TopologyByExample.CofinitePoint.Double.groups
---
## Statement

If the homeomorphism group of the
[double cofinite-point extension](../operators/double-cofinite-point.md)
$E_2(X)$ is [finite](../properties/finite-homeomorphism-group.md),
[countable](../properties/countable-homeomorphism-group.md),
[torsion](../properties/torsion-homeomorphism-group.md) or
[abelian](../properties/abelian-homeomorphism-group.md), the same holds
for $X$. If $X$ has [finitely many orbits](../properties/finitely-many-orbits.md)
then so does $E_2(X)$.

For [T₁](../properties/t1.md) spaces $X$, each of the first three group
properties and finiteness of the orbit count passes in both directions.
In this case the [homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md)
of $E_2(X)$ implies that of $X$, and if $E_2(X)$ has
[open orbits](../properties/open-orbits.md) then $X$ is
[compact](../properties/compact.md) and has open orbits.

## Proof

Extending by the identity embeds the homeomorphism group of $X$ into that
of the extension. The four group properties pass to subgroups. A finite
set meeting all the orbits on $X$ still meets all orbits on the extension
after adding the two new points.

For T₁ spaces apply the [small group theorem](cofinite-point-small-homeomorphism-groups.md)
and the [orbit restriction theorem](cofinite-point-reflects-orbits.md)
twice. Also, any fixed-point-free homeomorphism of $X$ extends to a
fixed-point-free homeomorphism of $E_2(X)$ by interchanging the added
points. This interchange preserves openness since the condition on an
open set is symmetric in those points.

Finally, if $X$ is noncompact then no point of $X$ has only cofinite
open neighbourhoods. For such a point a single member of any open cover
would leave just finitely many points to cover. Thus the two added
points form an orbit by themselves. This orbit cannot be open since
its complement $X$ is infinite. $\blacksquare$
