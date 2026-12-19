---
name: Connected sets in a cut-point space contain the interior of their closure
kind: general
concerns:
  properties: [cut-point-space, connected, semiregular]
status: lean
lean: TopologyByExample.CutPointSpace.interior_closure_subset_of_preconnected
---
## Statement

In a [cut-point space](../properties/cut-point-space.md), every
connected subset $V$ satisfies $\operatorname{int}\overline V\subseteq V$.

## Proof

Suppose $x\in W\setminus V$ where $W=\operatorname{int}\overline V$.
Choose ambient open sets $A,B$ whose traces form a separation of
$X\setminus\{x\}$. Both meet $W$. Indeed, if $A$ missed $W$ it
would also miss $B$, since $A\cap B\subseteq\{x\}$. Then $A$ and
$B\cup W$ would separate $X$. The argument for $B$ is the same.

Now $A\cap W$ and $B\cap W$ are nonempty open subsets of $\overline V$,
so both meet $V$. Since $x\notin V$, the traces of $A,B$ on $V$
separate it, a contradiction. $\blacksquare$
