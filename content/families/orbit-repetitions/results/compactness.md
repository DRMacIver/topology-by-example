---
name: 'Compactness of the repetition space'
status: lean
lean: TopologyByExample.OrbitRepetition.compact_iff
order: 9
when: [hausdorff]
---
## Statement

For Hausdorff $X$, the space $R(X)$ is compact if and only if $X$ is
compact and homogeneous.

## Proof

*From the factor.* There is only one orbit, so $R(X)$ is the whole
compact product.

*To the factor.* A compact $R(X)$ is closed in the Hausdorff product
and [dense in it](density.md). Thus it contains every constant
sequence. Such a sequence meets just one orbit, so there is only
one orbit. The factor is compact as a continuous image under $p_0$. $\blacksquare$
