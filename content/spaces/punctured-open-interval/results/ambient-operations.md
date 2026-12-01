---
name: Interior and closure in the real line
status: lean
lean: TopologyByExample.BookIntervals.punctured_operation_table
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

For $A=(0,1/2)\cup(1/2,1)\subseteq\mathbb R$, write $i$ for interior and
$c$ for closure, with operations applied from right to left. Then
$$iA=A,\qquad iciA=icA=(0,1),\qquad ciA=cicA=cA=[0,1].$$

## Proof

The set $A$ is open. Its closure fills the missing midpoint and the two
endpoints, giving $[0,1]$. The interior of $[0,1]$ is $(0,1)$, whose
closure is again $[0,1]$. These three computations give every displayed
equality. $\blacksquare$
