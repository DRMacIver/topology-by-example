---
name: 'Finiteness of the range of a locally constant map'
kind: general
concerns:
  properties: [countably-many-clopen-sets, discrete]
status: lean
lean: TopologyByExample.CountablyManyClopenSets.finite_range
---
## Statement

If $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md),
every locally constant map on $X$ takes only finitely many values.

## Proof

Give the range the discrete topology. The resulting surjection from
$X$ is continuous. An infinite range would give uncountably many
clopen sets by the [discrete quotient bound](discrete-quotient-clopen-bound.md)
and Cantor's theorem. $\blacksquare$
