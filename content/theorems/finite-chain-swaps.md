---
name: Two rigid spaces whose sum has a countably infinite discrete homeomorphism group
kind: general
concerns: {properties: [rigid, compact, countable-homeomorphism-group, finite-homeomorphism-group, compact-open-homeo-group], operators: [cofinite-point, sum]}
status: lean
lean: TopologyByExample.ChainSwaps.classification
---
## Statement

For $n=0,1,\ldots$, put the upper-set topology on the chain
$C_n=\{0,\ldots,n\}$. Let $Y=\bigsqcup_{n\geq 0} C_n$ and let $X$ be
the [cofinite-point extension](../operators/cofinite-point.md) of $Y$.
Both spaces are [rigid](../properties/rigid.md). The space $X$ is
[compact](../properties/compact.md) and $Y$ is noncompact.

The homeomorphism group of $X\sqcup Y$ is countably infinite and discrete
in the compact-open topology. It is isomorphic to the group of finite
subsets of $\mathbb N$ under symmetric difference, with each finite set
recording the indices of the chains whose two copies are interchanged.

## Proof

Every nonempty open subset of $C_n$ contains its greatest element.
The chains are therefore connected and, being clopen, are exactly the
connected components of $Y$. Their distinct sizes force every
homeomorphism to preserve every chain. On each chain the order can be
recovered from the topology, since $s\leq t$ exactly when every open
set containing $s$ contains $t$. A finite linear order has only the
identity automorphism, proving rigidity. The chains give an open cover
of $Y$ with no finite subcover. The extension is compact since any open
set containing the added point omits only finitely many points.
It is [rigid as well](cofinite-point-compact-rigid.md).

The [group of swaps](cofinite-point-swap-group.md) is parametrised by
the finite clopen subsets of $Y$. These are exactly the unions of
finitely many chains, and symmetric difference corresponds to symmetric
difference of their index sets. There are countably many finite subsets
of $\mathbb N$ and infinitely many singletons. Finally,
[the compact summand makes the group discrete](sum-rigid-compact-discrete-group.md).
$\blacksquare$
