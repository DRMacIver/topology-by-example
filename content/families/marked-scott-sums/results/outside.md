---
name: Unmarked branches in every cylinder
when: [admissible]
status: lean
lean: TopologyByExample.MarkedScottSum.IsMarking.outside
order: 8
---
## Statement

If $A$ admits simultaneous local constancy, every cylinder $[x]_k$
contains an unmarked branch.

## Proof

Use the compact cylinder as the domain and repeat its inclusion into
$C$ at every coordinate. The inclusion is nowhere locally constant,
since an arbitrarily late bit can be changed inside any neighbourhood.
At the point supplied by simultaneous local constancy the value must
therefore lie outside $A$. $\blacksquare$
