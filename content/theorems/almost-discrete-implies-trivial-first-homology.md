---
name: 'Almost discrete spaces have trivial first homology'
kind: implication
hypotheses: [almost-discrete]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.trivialFirst
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space has
[trivial first homology](../properties/trivial-first-homology.md).

## Proof

There is a [homotopy equivalence](almost-discrete-homotopy-equivalence.md)
from $X$ to a nonempty totally separated space $Y$. This gives an
isomorphism $H_1(X;\mathbb Z)\cong H_1(Y;\mathbb Z)$. The latter
[vanishes](totally-path-disconnected-implies-trivial-first-homology.md)
since $Y$ is totally path disconnected. $\blacksquare$
