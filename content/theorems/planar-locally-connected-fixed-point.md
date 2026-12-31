---
name: 'A locally connected nonseparating plane continuum has the fixed-point property'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.property_of_locallyConnected
references:
- {source: blokh-fokkink-mayer-oversteegen-tymchatyn-plane-continua, locator: "Section 1.0.2, pp. 1–2", note: "attributes the theorem to Borsuk"}
---
## Statement

Every nonempty [locally connected](../properties/locally-connected.md)
plane [continuum](../properties/continuum-space.md) whose complement
is [connected](../properties/connected.md) has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Each relative ball about a point of the continuum contains an open
connected neighbourhood of that point. Thus every forward orbit of
any continuous self-map already starts at a point with arbitrarily
small connected neighbourhoods. Apply the
[orbit criterion](planar-fixed-by-orbits.md). $\blacksquare$
