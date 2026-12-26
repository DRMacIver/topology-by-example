---
name: 'Pseudocompactness and maximality'
order: 7
status: lean
lean: TopologyByExample.PsiPartitions.Data.pseudocompactSpace_iff
---
## Statement

The space $\Psi(\mathcal A)$ is [pseudocompact](../../../properties/pseudocompact.md)
if and only if $\mathcal A$ is maximal almost disjoint, meaning
that every infinite subset of $\mathbb N$ has infinite intersection
with some $A_i$.

## Proof

*Sufficiency.* Apply [pseudocompactness of a maximal almost disjoint family space](../../../theorems/mad-psi-pseudocompact.md).

*Necessity.* If maximality fails, take an infinite $Z\subseteq\mathbb N$
meeting each $A_i$ in a finite set. By the [closure criterion](closure.md)
this set is closed. Its points are isolated. The function taking
value $n$ at $n\in Z$ and zero elsewhere is continuous and unbounded. $\blacksquare$
