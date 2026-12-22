---
name: Small bases and the metrizability of sequentially compact dyadic spaces
kind: general
status: lean
lean: TopologyByExample.smallWeight_seqCompact_iff_not_dyadic_metrizable
concerns:
  properties: [countably-compact, sequentially-compact, dyadic, metrizable]
---
## Statement

Every [countably compact](../properties/countably-compact.md) space with a base of size at most $\aleph_1$ is [sequentially compact](../properties/sequentially-compact.md) if and only if some sequentially compact [dyadic](../properties/dyadic.md) compactum is [nonmetrizable](../properties/metrizable.md).

## Proof

*From small bases to a nonmetrizable compactum.* The [Cantor cube $2^{\omega_1}$](../spaces/cantor-cube-omega-one/index.md) is compact, dyadic and [nonmetrizable](../spaces/cantor-cube-omega-one/metrizable.md). Its finite-coordinate cylinders form a base of size $\aleph_1$. The hypothesis makes this very cube sequentially compact.

*From a nonmetrizable compactum to small bases.* Let $X$ be a sequentially compact nonmetrizable dyadic compactum. We first show how to find a closed copy of $2^{\omega_1}$ in $X$.

Since the empty space is metrizable, $X$ is nonempty. Take a continuous surjection $f:2^I\to X$. Call a coordinate essential if changing just that coordinate can change the value of $f$. If two points agree on all essential coordinates, finite changes to the other coordinates take the first arbitrarily close to the second, inside a closed fibre. Thus $f$ factors through projection onto the essential coordinates. The factor is continuous since the projection has a continuous section. There must be uncountably many essential coordinates, since otherwise the images of a countable base for the smaller cube form a [countable network](../properties/countable-network.md) for $X$. A compact Hausdorff space with such a network is [second countable](compact-hausdorff-countable-network-second-countable.md) and hence [metrizable](regular-t2-second-countable-implies-metrizable.md).

For each of $\aleph_1$ essential coordinates $i$, take two points differing only at $i$ with distinct images. Choose cylinders around them with disjoint images, on the same finite support $F_i$ containing $i$. By the [$\Delta$-system lemma](finite-delta-system.md), thin to uncountably many supports with pairwise intersections equal to a fixed finite root. Discard indices in the root and thin once more so that the prescriptions there agree across all pairs. Now each pair gives a free binary choice on $F_i$ outside the root. Making these choices independently, with unused coordinates fixed, defines a continuous map from $2^{\omega_1}$ to $2^I$. Its composite with $f$ separates distinct inputs by the disjoint images of the corresponding cylinders. Compactness and Hausdorffness make this a closed embedding.

The cube is therefore sequentially compact, so the [splitting number exceeds $\aleph_1$](../spaces/cantor-cube-omega-one/sequentially-compact.md). Given a sequence $(x_n)$ in a countably compact space with a base $\mathcal B$ of size at most $\aleph_1$, consider the traces
$$
\{n:x_n\in U\}\qquad (U\in\mathcal B).
$$
By the definition of the [splitting number](../axioms/splitting-number-aleph-one.md), there is an infinite set of indices split by none of these traces. Take the corresponding subsequence. Countable compactness gives it a cluster point. Every basic neighbourhood of that point contains infinitely many terms, hence all but finitely many. The subsequence converges. $\blacksquare$
