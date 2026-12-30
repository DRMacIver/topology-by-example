---
name: 'The midpoint section is strongly Choquet'
kind: general
concerns:
  properties: [strongly-choquet, submetrizable]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.choquet
---
## Statement

Every [midpoint section](resolved-prism-midpoint-section.md)
is [strongly Choquet](../properties/strongly-choquet.md),
with no condition on the sites.

## Proof

Its projection is one-to-one and has the compact prism as its
image. The projection of the full resolved prism is
[fully closed](resolved-prism-fully-closed.md).
Apply the [transversal theorem](fully-closed-choquet-transversals.md).
$\blacksquare$
