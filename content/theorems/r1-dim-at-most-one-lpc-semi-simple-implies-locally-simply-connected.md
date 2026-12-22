---
name: Local simple connectivity in preregular spaces of dimension at most one
kind: implication
hypotheses: [r1, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalSimpleNonNormal.of_r1_dimOne
---
## Statement

Every [$R_1$](../properties/r1.md),
[locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space of [covering dimension at most one](../properties/dim-at-most-one.md) is
[locally simply connected](../properties/locally-simply-connected.md).

## Proof

Pass to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $Q$ of
$X$. Because $X$ is $R_1$, $Q$ is Hausdorff and hence weak Hausdorff. Moreover,
$Q$ inherits covering dimension at most one, local path connectedness (since
the quotient map is open and continuous), and semilocal simple connectivity
(using any continuous section of the quotient map).

By the
[weak Hausdorff one-dimensional theorem](weak-hausdorff-dim-at-most-one-lpc-semi-simple-implies-locally-simply-connected.md),
$Q$ is locally simply connected. Every open set $U \subseteq X$ is saturated
under the quotient map $q \colon X \to Q$, so given an open neighbourhood $U$
of $x$ in $X$ we find a simply connected open neighbourhood $V \subseteq q(U)$
of $q(x)$ in $Q$. Its preimage $q^{-1}(V) \subseteq U$ is an open neighbourhood
of $x$ homotopy equivalent to $V$ via $q$ and a continuous section, hence
simply connected. $\blacksquare$
