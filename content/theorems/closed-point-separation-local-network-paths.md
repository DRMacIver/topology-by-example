---
name: 'Path connectedness via closed points and a σ-locally finite network'
kind: implication
hypotheses: [countable-closed-point-separation, locally-relatively-compact, connected, locally-connected, sigma-locally-finite-network]
conclusion: path-connected
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.path
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md), [locally relatively compact](../properties/locally-relatively-compact.md)
space with [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
If $X$ has a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
then $X$ is [path connected](../properties/path-connected.md).

## Proof

The Kolmogorov quotient $Q$ is
[connected](kolmogorov-quotient-connected.md),
[locally connected](kolmogorov-quotient-locally-connected.md) and
[locally relatively compact](kolmogorov-quotient-locally-relatively-compact.md).
The [closed specialisation map](closed-point-separation-local-retraction.md)
is a continuous retraction $r:Q\to Y$ onto the Hausdorff subspace
of closed points. Thus $Y$ is connected and, as a quotient, locally
connected. Each compact neighbourhood in $Q$ of a point $p\in Y$ maps
to a compact neighbourhood in $Y$ since its image contains its
intersection with $Y$.

The space $Y$ embeds in $X$ by choosing representatives, so it inherits
a σ-locally finite network. Being locally compact Hausdorff it is
core-compact, hence [locally pseudometrisable](core-compact-sigma-locally-finite-network-r1-implies-locally-pseudometrizable.md).
It follows that $Y$ is [locally path connected](core-compact-locally-pseudometrizable-locally-connected-implies-locally-path-connected.md),
therefore [path connected](connected-locally-path-connected-implies-path-connected.md).

Each $q\in Q$ joins $r(q)$ by a path staying at $q$ until the final
instant. Joining the two closed specialisations in $Y$ now gives a
path between any two points of $Q$. Finally
[path connectedness passes back to $X$](kolmogorov-quotient-path-connected.md). $\blacksquare$
