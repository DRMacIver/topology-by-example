---
name: 'Homeomorphisms of uniquely homogeneous groups with continuous inversion are involutions'
kind: general
concerns:
  properties: [uniquely-homogeneous, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.order_two
---
## Statement

Suppose a group $G$ has a [uniquely homogeneous](../properties/uniquely-homogeneous.md)
topology with continuous translations and continuous inversion.
Then every homeomorphism $f$ of $G$ satisfies $f^2=\mathrm{id}$.

## Proof

Inversion fixes $1$ and is a homeomorphism, so unique homogeneity
makes it the identity. In particular every element squares to $1$.
A homeomorphism $f$ agrees at $1$ with left translation by $f(1)$,
hence equals this translation. Its square is therefore the identity.
$\blacksquare$
