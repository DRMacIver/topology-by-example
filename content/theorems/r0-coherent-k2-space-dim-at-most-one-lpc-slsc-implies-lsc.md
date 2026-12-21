---
name: 'Locally simply connected coherent compactly generated $R_0$ spaces of dimension at most one'
kind: implication
hypotheses: [r0, coherent, k2-space, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalSimpleExtensions.of_r0_coherent_k2_dimOne
---
## Statement

Every [coherent](../properties/coherent.md) [$k_2$-space](../properties/k2-space.md) that is [$R_0$](../properties/r0.md), of [covering dimension at most one](../properties/dim-at-most-one.md), [locally path connected](../properties/locally-path-connected.md), and [semilocally simply connected](../properties/semilocally-simply-connected.md) is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

Pass to the Kolmogorov quotient $Q$ of $X$. Because $X$ is $R_0$, coherent, compactly generated, and finite-dimensional, $Q$ is KC and therefore weak Hausdorff, and $Q$ inherits covering dimension at most one.

Moreover, the quotient map $q \colon X \to Q$ is open, continuous, and admits a continuous right inverse, so $Q$ is also locally path connected and semilocally simply connected. By the [local simple connectivity theorem for weak Hausdorff spaces of dimension at most one](weak-hausdorff-dim-at-most-one-lpc-semi-simple-implies-locally-simply-connected.md), $Q$ has a basis of open simply connected neighbourhoods. Pulling back these neighbourhoods along $q$ gives a basis of open subsets of $X$, each homotopy equivalent to its image in $Q$ via a fibrewise specialisation homotopy and therefore simply connected. $\blacksquare$
