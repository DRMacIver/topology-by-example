---
name: Not homeomorphic to the one-point compactification of the sequential fan
status: lean
lean: TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan
order: 2
---
## Statement

The space $X$ is not homeomorphic to the
[one-point compactification $Y$ of the sequential fan](../../opc-sequential-fan/index.md).

## Proof

A homeomorphism takes points that are not isolated to points that are not isolated, so it is
enough to show that $X$ has infinitely many points that are not isolated and $Y$ only finitely
many.

*In $X$.* For each $k$, the point $(v, k)$ is not isolated. Otherwise $\{(v, k)\}$ would be open,
and its preimage $\{v\}$ under the continuous map from the sequential fan to $X$ sending $s$ to
$(s, k)$ would be open in the sequential fan; but the vertex of the sequential fan is not isolated.
These are infinitely many distinct points.

*In $Y$.* Every point of the sequential fan other than $v$ is isolated in the fan, and the fan is
open in $Y$, so it is isolated in $Y$. So only $v$ and the point at infinity can fail to be
isolated. $\blacksquare$
