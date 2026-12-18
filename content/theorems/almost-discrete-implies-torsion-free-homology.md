---
name: 'Almost discrete spaces have torsion-free homology'
kind: implication
hypotheses: [almost-discrete]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.torsionFree
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

There is a [homotopy equivalence](almost-discrete-homotopy-equivalence.md)
from $X$ to a nonempty totally separated space $Y$. Every integral
singular homology group of $Y$ is
[torsion-free](totally-path-disconnected-implies-torsion-free-homology.md)
since $Y$ is totally path disconnected. Homotopy invariance gives the
same conclusion for $X$. $\blacksquare$
