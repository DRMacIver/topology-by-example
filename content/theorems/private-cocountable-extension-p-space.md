---
name: 'Private co-countable extensions of P-spaces'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
rule: iff-all
property: p-space
status: lean
lean: TopologyByExample.PrivateCocountableExtension.pSpace_iff
---
## Statement

Let $X$ be nonempty. Its [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is a [P-space](../properties/p-space.md) if and only if both $X$ and $N$ are P-spaces.

## Proof

Suppose $X$ and $N$ are P-spaces. For a sequence of open sets $U_n$ of the extension,
their intersection has open traces on $X$ and on each copy of $N$. At each point of $X$
in the intersection, take open neighbourhoods $W_n$ witnessing the openness of $U_n$
there. Their intersection is open in $X$. Over it, the intersection of the $U_n$ contains
every copy outside the countable union of the countable sets of exceptions.

Conversely, the P-space property passes to the subspace $X$ and to each copy of $N$. $\blacksquare$
