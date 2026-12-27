---
name: Which finite-range function spaces are contractible
kind: general
concerns:
  properties: [contractible, countable]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.contractible_iff
---
## Statement

The [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ is contractible if and only if $A$ is countable.

## Proof

Apply the [nullhomotopy criterion](finite-range-null.md) to the
identity. Its principal values on principal inputs are exactly
the pairwise distinct $e_a$ for $a\in A$. $\blacksquare$
