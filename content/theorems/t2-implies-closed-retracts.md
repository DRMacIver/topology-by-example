---
name: Hausdorff spaces have closed retracts
kind: implication
hypotheses: [t2]
conclusion: closed-retracts
status: lean
lean: TopologyByExample.closedRetracts_of_t2
---
## Statement

Every [Hausdorff](../properties/t2.md) space has [closed retracts](../properties/closed-retracts.md).

## Proof

For a retraction $r : X \to A$, the retract $A$ is the set of $x$ for which
$r(x) = x$. If $r(x) \ne x$, choose disjoint open neighbourhoods of $x$ and
$r(x)$. Intersecting the first with the inverse image of the second gives
an open neighbourhood of $x$ missing $A$. $\blacksquare$
