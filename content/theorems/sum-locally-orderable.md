---
name: Disjoint sums of two locally orderable spaces are locally orderable
kind: transfer
operator: sum
rule: all-implies
property: locally-orderable
axioms: []
status: lean
lean: TopologyByExample.LocallyOrderableSpace.sum
---
## Statement

If $X$ and $Y$ are locally orderable, so is $X \sqcup Y$.

## Proof

Each summand is open, so a neighbourhood in a summand is also a neighbourhood in the sum. $\blacksquare$
