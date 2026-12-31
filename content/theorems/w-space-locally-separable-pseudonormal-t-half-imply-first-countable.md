---
name: 'Locally separable pseudonormal W-spaces with open or closed singletons'
kind: implication
hypotheses: [w-space, locally-separable, pseudonormal, t-half]
conclusion: first-countable
status: lean
lean: TopologyByExample.WSpace.first_pseudo
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[pseudonormal](../properties/pseudonormal.md)
[$T_{1/2}$](../properties/t-half.md) [$W$-space](../properties/w-space.md)
is [first countable](../properties/first-countable.md).

## Proof

An open singleton is its own neighbourhood base. If $\{x\}$ is
closed, pseudonormality separates it from the complement of
any open neighbourhood $U$ by disjoint open sets. The one
containing $x$ has closure in $U$, so the interior of this
closure is a regular open neighbourhood inside $U$. Hence the
[countable family of regular open neighbourhoods](w-space-locally-separable-regular-open.md)
is a base at $x$. $\blacksquare$
