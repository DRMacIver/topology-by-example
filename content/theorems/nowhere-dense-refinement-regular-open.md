---
name: 'Regular open sets in the α-topology'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
  properties: [semiregular]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.regularOpen_iff
---
## Statement

A subset of $X$ is regular open in the
[nowhere dense refinement](../operators/nowhere-dense-refinement.md)
exactly when it is regular open in $X$.

## Proof

For each original open set $U$, the
[closure formula](nowhere-dense-refinement-closure.md) gives the same
closure in both topologies. Taking complements, each original closed
set has the same interior in both topologies.

Thus a regular open set of $X$ stays regular open. Conversely, any
regular open set in $X^\alpha$ equals the interior of its refined
closure. This closure is [originally closed](nowhere-dense-refinement-closure.md),
since the set is a [single difference](nowhere-dense-refinement-difference.md).
Its interior is therefore the original interior of a closed set,
which is regular open. $\blacksquare$
