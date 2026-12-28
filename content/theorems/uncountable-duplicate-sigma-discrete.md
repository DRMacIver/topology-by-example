---
name: σ-discreteness of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.UncountableDuplicate.sigmaDiscrete_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [σ-discrete](../properties/sigma-discrete.md) if and only if
$X$ is.

## Proof

A countable cover by discrete subspaces restricts to such a cover of
$i(X)$. Conversely, to a cover of $i(X)$ add the discrete subspace
consisting of all leaves. $\blacksquare$
