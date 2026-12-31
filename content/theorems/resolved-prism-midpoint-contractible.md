---
name: 'The midpoint section is contractible'
kind: general
concerns:
  properties: [contractible, path-connected]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.contractible
---
## Statement

The [midpoint section](resolved-prism-midpoint-section.md) of
every resolved prism is [contractible](../properties/contractible.md).

## Proof

Run the [vertical homotopy](resolved-prism-midpoint-motion.md)
to time one. The resulting map takes values in the positive-height
part. Projection identifies this part homeomorphically with a
convex set in the prism, since there all denominators are positive.
Follow the homotopy by lifting the straight-line contraction of
that convex set to a point. $\blacksquare$
