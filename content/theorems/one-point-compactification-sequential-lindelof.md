---
name: One-point compactifications of Lindelöf sequential spaces
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.lindelof, ~arg1.sequential, result.sequential]
status: lean
lean: TopologyByExample.sequential_onePoint_of_lindelof
lean_proof: 'fun h k ↦ @TopologyByExample.sequential_onePoint_of_lindelof X _ h k'
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of a [Lindelöf](../properties/lindelof.md) [sequential](../properties/sequential.md)
space is sequential.

## Proof

Let $A$ be sequentially closed in $X^*=X\cup\{\infty\}$. Its trace
$S=A\cap X$ is sequentially closed in $X$, hence closed there.
If $\infty\in A$, this already makes $A$ closed in $X^*$.

Suppose $\infty\notin A$. It suffices to prove that $S$ is compact.
Otherwise, since $S$ is closed in a Lindelöf space, it has a countable
open cover $U_0,U_1,\ldots$ with no finite subcover. Choose
$x_n\in S$ outside $U_0\cup\cdots\cup U_n$.

For every compact $K\subseteq X$, the intersection $K\cap S$ is
compact, so finitely many $U_i$ cover it. Hence $x_n$ eventually
lies outside $K$. This gives a sequence in $A$ converging to
$\infty$, contrary to sequential closedness. $\blacksquare$
