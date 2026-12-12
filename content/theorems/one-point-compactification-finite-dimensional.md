---
name: One-point compactifications preserve finite dimensionality
kind: transfer
operator: one-point-compactification
rule: all-implies
property: finite-dimensional
status: lean
lean: TopologyByExample.onePoint_finiteDimensional_of_finiteDimensional
---
## Statement

If $X$ is [finite-dimensional](../properties/finite-dimensional.md), so is
its [one-point compactification](../operators/one-point-compactification.md) $X^*$.

## Proof

Suppose $X$ has covering dimension at most $n$. Restrict a finite open cover
to the open subspace $X$ and shrink there to multiplicity at most $n+1$.
Restore one original cover member containing the added point, keeping the
other shrunk sets. The resulting open shrinking covers $X^*$ and has
multiplicity at most $n+2$. $\blacksquare$

For a [Hausdorff](../properties/t2.md),
[weakly locally compact](../properties/weakly-locally-compact.md) space
one can keep the original bound $n$. Indeed, $X^*$ is then compact
Hausdorff, so an open neighbourhood $W$ of infinity has closure inside
some chosen cover member $U$ containing infinity. Before shrinking on $X$,
remove $\overline W$ from all members except $U$. The shrinking must cover
$W\cap X$ by the member corresponding to $U$ alone. Adjoining $W$ to
that member therefore keeps the multiplicity at most $n+1$.
