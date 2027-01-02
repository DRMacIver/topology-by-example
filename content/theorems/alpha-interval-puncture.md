---
name: 'Under countable traces, pseudonormality of a branch space bounds the number of labels'
kind: general
concerns:
  properties: [pseudonormal]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Branch.small_of_pseudonormal
---
## Statement

Assume the first clause of the
[Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Let $T\subseteq 2^{\mathbb N}$. If the
[Ψ-space](../families/psi-spaces/index.md) on the branches
$\{x\restriction n\mid n\in\mathbb N\}$ for $x\in T$ is
[pseudonormal](../properties/pseudonormal.md), then $|T|\le\aleph_1$.

## Proof

By the [pseudonormality criterion for branches](psi-branches-pseudonormal.md)
every countable subset $A$ of $T$ is a relative $G_\delta$.
It is an $F_\sigma$ as a countable union of closed singletons.
Hence for any disjoint countable $A,B\subseteq T$, the set $A$
itself separates them and is of both kinds.

Thus $T$ is a weak $\lambda$-space. It has a countable base
obtained by restricting the prefix cylinders of
[Cantor space](../spaces/cantor-set/index.md). The
[trace bound on weak $\lambda$-spaces](cohen-weak-lambda.md)
gives $|T|\le\aleph_1$. $\blacksquare$

The same bound follows from
[$\alpha_2$ on the one-point compactification](alpha-interval-compact.md).
