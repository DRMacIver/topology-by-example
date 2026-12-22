---
name: Strong Choquet property of a Bernstein extension
kind: transfer
operator: bernstein-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.strongly-choquet, arg2.strongly-choquet]
  - [~arg2.strongly-choquet, result.strongly-choquet]
status: lean
lean: TopologyByExample.BernsteinExtension.stronglyChoquetSpace_iff
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.stronglyChoquetSpace_iff.mp, TopologyByExample.BernsteinExtension.stronglyChoquetSpace_iff.mpr⟩
---
## Statement

If $N$ is nonempty, then the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [strongly Choquet](../properties/strongly-choquet.md) if and only if $N$ is.

## Proof

*If the extension is strongly Choquet.* Each copy of $N$ is an open subspace. The second player wins on a copy by following
a winning strategy of the extension, since all moves are open subsets of the copy.

*If $N$ is strongly Choquet.* The second player repeats the open set of the first player as long as the marked points lie in $X$. If
at some round $m$ a point of a copy $N_j$ is marked for the first time, the second player starts a winning strategy of the game on
$N_j$ with the trace on $N_j$ of the current open set. The replies are open subsets of $N_j$. So all later points and open sets
lie in $N_j$, and the strategy wins.

Suppose that all marked points lie in $X$. Then each open set played contains all but countably many shared copies of $N$. So some
shared copy lies in all of them. It is nonempty, and the second player wins. $\blacksquare$
