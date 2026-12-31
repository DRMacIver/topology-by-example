---
name: σ-discrete, locally connected, locally pseudometrizable spaces have a partition topology
kind: implication
hypotheses: [sigma-discrete, locally-connected, locally-pseudometrizable]
conclusion: partition-topology
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.partitionTopology_of_locallyPseudoMetrizable
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md),
[locally connected](../properties/locally-connected.md),
[locally pseudometrizable](../properties/locally-pseudometrizable.md)
space has a [partition topology](../properties/partition-topology.md).

## Proof

Each point has a connected open neighbourhood $V$ inside a
pseudometrizable neighbourhood. Thus $V$ is pseudometrizable, and
intersecting the discrete cover with $V$ shows that $V$ is σ-discrete.

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $V$
is [metrizable](kolmogorov-quotient-pseudometrizable.md).
It is also [σ-discrete](kolmogorov-quotient-sigma-discrete.md). Indeed, choosing one representative from
each fibre embeds the quotient in $V$, since every open subset
of $V$ is a union of fibres.

A σ-discrete metrizable space is
[σ-closed-discrete](sigma-discrete-t1-gdelta-space-imply-sigma-closed-discrete.md)
and hence [weakly σ-discrete](sigma-closed-discrete-implies-weakly-sigma-discrete.md).
By normality it is [ultranormal](normal-weakly-sigma-discrete-imply-ultranormal.md).
Two distinct points would therefore be separated by a clopen set.
The quotient is connected, so it is a singleton and $V$ is indiscrete.

Now let $x$ lie in the closure of an open set $U$. Such a neighbourhood
$V$ of $x$ meets $U$, so $U\cap V=V$ and $x\in U$.
Thus every open set is closed. $\blacksquare$
