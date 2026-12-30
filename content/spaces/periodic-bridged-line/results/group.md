---
name: The homeomorphism group is the additive group of the rationals
status: lean
lean: TopologyByExample.LineBridges.Example.group
---
## Statement

The homeomorphism group is isomorphic to $(\mathbb Q,+)$. The
homeomorphism indexed by $r$ translates all real points by
$r\sqrt2$ and carries $b_{sn}$ to $b_{s+r\sqrt2,n}$.

## Proof

The [period description](../../../theorems/translated-line-bridge-periods.md)
identifies the group with translations by those $t$ such that
$t+S=S$. Since $S$ is an additive subgroup, these are precisely
the elements of $S$. Writing $t=r\sqrt2$ identifies composition
with addition of the rational parameters. $\blacksquare$
