---
name: Contractible path components in extremally disconnected quasi-sober spaces
kind: general
concerns:
  properties: [quasi-sober, extremally-disconnected, open-components, contractible]
status: lean
lean: TopologyByExample.contractible_pathComponent_of_quasiSober
---
## Statement

If a [quasi-sober](../properties/quasi-sober.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space has [open components](../properties/open-components.md), then
each of its path components is [contractible](../properties/contractible.md).

## Proof

Each connected component $C$ is clopen. The closure of a nonempty
relatively open subset of $C$ is clopen in the whole space and lies in
$C$, so it equals $C$. Thus $C$ is irreducible and has a generic point
by quasi-sobriety. It is therefore
[contractible](has-generic-point-implies-contractible.md). In particular
it is path connected, so the path components are exactly the connected
components. $\blacksquare$
