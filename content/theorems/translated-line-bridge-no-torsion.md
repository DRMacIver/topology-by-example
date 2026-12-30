---
name: 'Every nonidentity symmetry of the translated bridges has infinite order'
kind: general
concerns:
  properties: [torsion-homeomorphism-group, rigid]
status: lean
lean: TopologyByExample.LineBridges.Pattern.torsion_free
---
## Statement

In a [line with translated rows of bridges](translated-line-bridge-periods.md),
a homeomorphism with a positive iterate equal to the identity
is itself the identity.

## Proof

If the displacement is $t$, the $n$th iterate takes the real
point $0$ to $nt$. For $n>0$ this equals $0$ only when $t=0$,
and the [period description](translated-line-bridge-periods.md)
then gives the identity. $\blacksquare$
