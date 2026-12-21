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

The Kolmogorov quotient $Q$ of $X$ is
[$T_1$](kolmogorov-quotient-r0.md),
[coherent](kolmogorov-quotient-coherent.md) and
[compactly generated](kolmogorov-quotient-k2-space.md).
It inherits [covering dimension at most one](kolmogorov-quotient-covering-dimension.md),
so it is [sober](finite-dimensional-t1-implies-sober.md) and therefore
[well-filtered](sober-implies-well-filtered.md). Thus $Q$ is
[KC](t1-coherent-well-filtered-k2-space-implies-kc.md) and hence
[weak Hausdorff](kc-space-implies-weak-hausdorff.md).

The quotient is [locally path connected](kolmogorov-quotient-locally-path-connected.md).
To check semilocal simple connectivity, choose a continuous
[section](kolmogorov-quotient-homotopy-equivalence.md) $s$ of the quotient map $q$.
For $y\in Q$, take a neighbourhood $U$ of $s(y)$ in which every loop contracts
in $X$. Each loop in $s^{-1}(U)$ lifts by $s$ to such a loop. Composing its
contraction with $q$ contracts the original loop in $Q$.

It follows that $Q$ is [locally simply connected](weak-hausdorff-dim-at-most-one-lpc-semi-simple-implies-locally-simply-connected.md).
The preimages of its simply connected open neighbourhoods form a basis for $X$.
On each such preimage, $s\circ q$ is homotopic to the identity, since each
point is topologically indistinguishable from its image throughout the
homotopy that switches from one map to the other. Each preimage is therefore
homotopy equivalent to the corresponding neighbourhood and is simply connected.
$\blacksquare$
