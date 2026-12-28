---
name: Locally Lindelöf σ-closed-discrete spaces are locally countable
kind: implication
hypotheses: [sigma-closed-discrete, locally-lindelof]
conclusion: locally-countable
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.locallyCountable
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[σ-closed-discrete](../properties/sigma-closed-discrete.md) space is
[locally countable](../properties/locally-countable.md).

## Proof

Each point has a Lindelöf neighbourhood $U$. The intersections of the
closed discrete layers with $U$ form a countable cover by closed discrete
subspaces of $U$. Each intersection is countable since Lindelöf spaces
have [countable extent](lindelof-implies-countable-extent.md).
Thus $U$ is countable. $\blacksquare$
