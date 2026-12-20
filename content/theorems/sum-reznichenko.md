---
name: A disjoint sum has the Reznichenko property exactly when both summands do
kind: transfer
operator: sum
rule: iff-all
property: reznichenko
status: lean
lean: TopologyByExample.ReznichenkoSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has the
[Reznichenko property](../properties/reznichenko.md)
if and only if both summands do.

## Proof

Each summand is a subspace, so [heredity](reznichenko-hereditary.md)
gives one direction. Conversely, for $x\in\overline A\setminus A$
let $Z$ be the summand containing $x$. Since $Z$ is open, $x$ lies
in the closure of $A\cap Z$ in $Z$. Finite subsets supplied by the
property in $Z$ also work in the sum, by intersecting each neighbourhood
of $x$ with $Z$. $\blacksquare$
