---
name: 'Every Moore space is α-expanded'
kind: general
concerns:
  properties: [moore-space, gdelta-diagonal]
status: lean
lean: TopologyByExample.RayPowers.moore
references:
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Arhangel''skii survey, From §1.3, p. 123'
    note: 'The question about Moore spaces.'
---
## Statement

Every [Moore space](../properties/moore-space.md) admits an
[$\alpha$-left ordering](closed-ray-power-injection.md).

## Proof

A Moore space is [developable](moore-space-implies-developable.md)
and [Hausdorff](moore-space-implies-regular-hausdorff.md), hence has a
[$G_\delta$-diagonal](developable-t0-implies-gdelta-diagonal.md).
This [suffices](closed-ray-power-alpha-expanded.md) for an
$\alpha$-left ordering. $\blacksquare$
