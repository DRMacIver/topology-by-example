---
name: Closed discrete naturals in a non-countably-compact T₁ space
kind: general
status: lean
lean: TopologyByExample.exists_isClosedEmbedding_nat_of_not_countablyCompact
concerns:
  properties: [countably-compact, t1]
---
## Statement

Every T₁ space which is not countably compact contains a closed subspace
homeomorphic to the discrete natural numbers.

## Proof

The accumulation-point characterization of countable compactness provides
an infinite subset $S$ with no accumulation point. Every subset of $S$ also
has no accumulation point and is therefore closed. Choose an injection
$f:\mathbb N\to S$. Viewed as a map into the original space, $f$ is
continuous because its domain is discrete, and it sends every closed set
to a closed set. It is consequently a closed embedding. $\blacksquare$
