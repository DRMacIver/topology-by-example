---
name: A disjoint sum has dimension at most one iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: dim-at-most-one
status: lean
lean: TopologyByExample.PolishSpaces.sum_dimAtMostOne_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has [dimension at most one](../properties/dim-at-most-one.md) if and only if both $X$ and $Y$ have dimension at most one.

## Proof

Open covers of $X \sqcup Y$ restrict independently to the clopen summands $X$ and $Y$, and order-at-most-two open shrinkings on the summands recombine into an order-at-most-two shrinking on $X \sqcup Y$. $\blacksquare$
