---
name: Erdős fans over meagre label spaces
kind: transfer
operator: erdos-fan
conditions: [arg1.nonempty]
clauses: [[~arg1.metrizable, ~result.second-category, arg1.second-category]]
status: lean
lean: TopologyByExample.ErdosFan.secondCategory
---
## Statement

If $X$ is nonempty, [metrizable](../properties/metrizable.md) and
[meagre](../properties/second-category.md), then the
[Erdős fan](../operators/erdos-fan.md) $F_E(X)$ is meagre.

## Proof

After removal of the tip, the fan is [homeomorphic](erdos-fan-metrizable.md)
to $(E\setminus\{p\})\times X$. Projection onto $X$ is continuous and
open, so the preimage of a nowhere dense set is nowhere dense.
Pulling back a countable cover of $X$ by nowhere dense sets therefore
shows that the punctured fan is meagre. Those preimages remain nowhere
dense in the fan since they lie in an open subspace.
The tip itself is closed and cannot be isolated in a
[connected](erdos-fan-connected.md) space with more than one point.
It contributes just one more nowhere dense set. $\blacksquare$
