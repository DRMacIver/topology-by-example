---
name: Repeated dense attachment
arity: 2
lean: TopologyByExample.DenseAttachment {arg1} {arg2}
notation: '\mathcal{D}({arg1},{arg2})'
phrase: the repeated dense attachment of {arg2} to {arg1}
---
## Definition

Choose a sequence $(x_k)$ with dense range in $X$ and a point $t$ of $T$. Set $d_{2k}=d_{2k+1}=x_k$. In $X\times T^{\mathbb N}$ take the subspace of all $(x,z)$ such that whenever $z_n\ne t$ we have $x=d_n$ and $z_m=t$ for every $m\ne n$. This is the **repeated dense attachment** $\mathcal D(X,T)$. If the sequence or point cannot be chosen, put $\mathcal D(X,T)=X\times T$.

The **core** is the copy of $X$ with all coordinates equal to $t$. The $n$-th **leaf** is the copy of $T$ over $d_n$ in which only coordinate $n$ varies. Each leaf meets the core in its root.

## Description

For nondegenerate Polish spaces the construction is [Polish](../theorems/dense-attachment-topology.md). Swapping two leaves at the same point [rules out rigidity](../theorems/dense-attachment-separation.md). If $T$ has the fixed-point property, the attachment [has it precisely when the core does](../theorems/dense-attachment-fixed-points.md). Taking the [complete rationally branching tree](../spaces/complete-q-branching-tree/index.md) for $T$ gives [nowhere local compactness](../theorems/dense-attachment-topology.md) while preserving [contractibility](../theorems/dense-attachment-paths.md) of the core.
