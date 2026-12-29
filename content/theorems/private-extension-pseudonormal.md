---
name: Pseudonormality of a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: pseudonormal
status: lean
lean: TopologyByExample.PrivateExtension.pseudonormal_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[pseudonormal](../properties/pseudonormal.md) if and only if $X$ is.

## Proof

A closed set containing a leaf contains its parent. Thus projection
onto $X$ sends each closed set to its trace on $X$. Given two
disjoint closed sets, one countable, the traces are disjoint closed
sets and one is countable. Disjoint open neighbourhoods of the
traces pull back to disjoint open neighbourhoods of the original
sets.

Conversely, pseudonormality passes to the closed subspace $X$ by
restricting the separating open sets. $\blacksquare$
