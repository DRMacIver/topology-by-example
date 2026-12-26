---
name: 'Nonclosed points are maximal in nodec spaces'
kind: general
concerns:
  properties: [nodec]
status: lean
lean: TopologyByExample.NodecSpace.maximal_of_not_closed
---
## Statement

In a [nodec](../properties/nodec.md) space every nonclosed point $x$
is maximal in the [specialisation preorder](../glossary/specialisation-preorder.md).
In other words, $x\leq_\tau y$ implies $y\leq_\tau x$.

## Proof

Since $\{x\}$ is not closed, it cannot be nowhere dense. Thus
$I_x=\operatorname{int}\overline{\{x\}}$ is nonempty. Every nonempty
open subset of $\overline{\{x\}}$ meets $\{x\}$, so $x\in I_x$.
If $x\leq_\tau y$ then $y\in I_x\subseteq\overline{\{x\}}$,
giving $y\leq_\tau x$. $\blacksquare$
