---
name: 'Positive singular homology of door spaces vanishes'
kind: general
concerns:
  properties: [door, trivial-first-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.DoorSpace.subsingleton_singularHomology
---
## Statement

For a [door space](../properties/door.md) $X$ and any commutative ring
$R$, the singular homology $H_n(X;R)$ vanishes for $n\ge 1$.

## Proof

Every path component is a connected door space and thus
[biconnected](connected-door-implies-biconnected.md) and
[contractible](nonempty-path-connected-biconnected-implies-contractible.md).
The singular chain complex is the direct sum of those of the path
components, since every simplex lies in a single component and so do
all its faces. Taking homology gives the desired vanishing. $\blacksquare$
