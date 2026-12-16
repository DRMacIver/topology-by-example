---
name: 'Almost discrete spaces are aspherical'
kind: implication
hypotheses: [almost-discrete]
conclusion: aspherical
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.aspherical
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is
[aspherical](../properties/aspherical.md).

## Proof

There is a [homotopy equivalence](almost-discrete-homotopy-equivalence.md)
from $X$ to a nonempty totally separated space $Y$. Since $Y$ is
totally path disconnected, its [higher homotopy groups vanish](totally-path-disconnected-implies-aspherical.md).
The equivalence induces isomorphisms on all homotopy groups. $\blacksquare$
