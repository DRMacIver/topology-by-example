---
name: 'The partial transversal dichotomy in an open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.OpenExtension.partialTransversalDichotomy_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ satisfies
the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
if and only if $X$ does.

## Proof

*From $X$ to its extension.* The added point has only the entire
space as a neighbourhood, so the union of the rows converges to it.
At $x\in X$, suppose every thinning of disjoint rows $S_n$ converging
to $x$ admits an infinite partial transversal converging to $x$.

The traces $S_n\cap X$ lose at most one point each and converge to $x$
in the [original subspace](open-extension-open-subspace.md). Each
thinning of the traces also thins the original rows. Its convergent
infinite partial transversal lies in $X$ and still converges there.
The partial dichotomy in $X$ therefore gives a set converging to $x$
and meeting infinitely many traces in infinite sets. In the extension
it still converges and has the required intersections with the $S_n$.

*From the extension to $X$.* The partial dichotomy
[passes to subspaces](subspace-partial-transversal.md). $\blacksquare$
