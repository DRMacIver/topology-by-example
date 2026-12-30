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

Every homeomorphism is
[translation by some period $t$](translated-line-bridge-periods.md)
on the line. Its $n$th iterate takes the real point $0$ to $nt$. For
$n>0$ this equals $0$ only when $t=0$, and the only homeomorphism
with period $0$ is the identity. $\blacksquare$
