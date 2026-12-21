---
name: Fixed points and finitely many orbits of periodic abelian actions
kind: implication
hypotheses: [compact, t2, connected, abelian-homeomorphism-group, torsion-homeomorphism-group, finitely-many-orbits, homeomorphism-fixed-point-property]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.AbelianOrbit.finite_of_connected_hfpp
---
## Statement

Let $X$ be a compact connected Hausdorff space whose homeomorphisms commute,
all have finite order and have [finitely many orbits](../properties/finitely-many-orbits.md)
under their joint action. If [every homeomorphism has a fixed point](../properties/homeomorphism-fixed-point-property.md),
then $X$ is finite.

## Proof

Suppose $X$ is infinite. The first part of the
[orbit closure argument](compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite.md)
uses compact Hausdorffness without requiring a metric. It gives an infinite clopen orbit closure and all
orbits in it are dense there. Connectedness makes that closure the whole space.

If $f$ fixes $y$, it also fixes $g(y)$ for every homeomorphism $g$, since
$f(g(y))=g(f(y))=g(y)$. Its fixed set is closed and contains a dense orbit,
so $f$ is the identity. Thus every orbit is a singleton, contrary to the
existence of an infinite orbit closure. $\blacksquare$
