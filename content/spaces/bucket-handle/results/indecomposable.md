---
name: Indecomposability
status: lean
lean: TopologyByExample.BucketHandle.indecomposable
---
## Statement

The bucket-handle continuum $B$ is indecomposable: it cannot be written as the union of two proper compact connected subsets.

## Proof

We apply the [inverse-limit criterion for indecomposability](../../../theorems/indecomposable-inverse-limit-criterion.md) to the tent map $T : I \to I$. It suffices to check that whenever two connected subsets $A, C \subseteq I$ cover $I$, either $T(A) = I$ or $T(C) = I$.

If a connected subset of $I$ contains both $0$ and $1/2$, then by connectedness it contains $[0, 1/2]$, whose image under $T$ is all of $I$; likewise, any connected subset containing both $1/2$ and $1$ contains $[1/2, 1]$ and maps onto $I$ under $T$.

Now let $A, C \subseteq I$ be connected sets with $A \cup C = I$. Without loss of generality, $1/2 \in A$. If $A$ contains either $0$ or $1$, then $T(A) = I$. Otherwise $C$ contains both $0$ and $1$, so connectedness forces $C = I$ and therefore $T(C) = I$. The criterion then yields indecomposability of $B$. $\blacksquare$
