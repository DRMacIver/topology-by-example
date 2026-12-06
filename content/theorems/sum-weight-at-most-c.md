---
name: A disjoint sum has weight at most the continuum iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: weight-at-most-c
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.weightAtMostContinuum_sum_iff
---
## Statement

$X \sqcup Y$ has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) if and only if
$X$ and $Y$ both have weight at most $\mathfrak{c}$.

## Proof

If $\mathcal{B}_X$ and $\mathcal{B}_Y$ are bases of $X$ and $Y$ of size at most $\mathfrak{c}$,
their disjoint union $\mathcal{B}_X \cup \mathcal{B}_Y$ is a base of $X \sqcup Y$ of size at most
$\mathfrak{c} + \mathfrak{c} = \mathfrak{c}$. Conversely, restricting any base of $X \sqcup Y$
to the open subspaces $X$ and $Y$ yields bases of $X$ and $Y$ of no greater cardinality.
$\blacksquare$
