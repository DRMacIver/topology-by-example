---
name: Detecting nullhomotopy on principal inputs
kind: general
concerns:
  properties: [contractible]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.nullhomotopic_iff
---
## Statement

A continuous map $f:X_A\to X_B$ of
[finite-range function spaces](../spaces/finite-range-evaluations/index.md)
is nullhomotopic if and only if $f(D_A)\cap D_B$ is countable.

## Proof

*For a nullhomotopic map*, compare it to a constant map by the
[homotopy criterion](finite-range-homotopy.md). Apart from the
constant value itself, all the principal values on principal
inputs belong to the countable exceptional set.

*Given countability*, the exceptional sets for $f$ and any
constant map are countable. Apply the same criterion.
$\blacksquare$
