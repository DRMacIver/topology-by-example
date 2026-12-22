---
name: 'An almost discrete space cannot have vanishing Euler characteristic'
kind: implication
hypotheses: [almost-discrete]
conclusion: ~euler-characteristic-zero
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.not_eulerZero
---
## Statement

No [almost discrete](../properties/almost-discrete.md) space has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

There is a [homotopy equivalence](almost-discrete-homotopy-equivalence.md)
from $X$ to a nonempty totally separated space $Y$. The spaces have
isomorphic rational homology groups in all degrees. Since $Y$ is
nonempty and totally path disconnected, it
[cannot have vanishing Euler characteristic](nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero.md).
Thus neither can $X$. $\blacksquare$
