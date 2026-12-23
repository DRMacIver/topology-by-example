---
name: Countable dispersion sets in connected locally compact Hausdorff spaces
kind: implication
hypotheses: [locally-compact, t2, connected, has-countable-dispersion-set]
conclusion: separable
status: lean
lean: TopologyByExample.separableSpace_of_locallyCompactSpace_of_hasCountableDispersionSet
---
## Statement

Every [connected](../properties/connected.md), [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md) is
[separable](../properties/separable.md).

## Proof

Let $X$ be such a space. The empty space is separable, so suppose that $X$ is nonempty. Let $D$ be a
countable subset of $X$ with totally disconnected complement. Adding a point to $D$ keeps the
complement totally disconnected, so we may assume that $D$ is nonempty. We show that $D$ is dense. Suppose that a nonempty open set $U$
misses $D$, and let $x \in U$.

By local compactness $x$ has a compact neighbourhood $K \subseteq U$. The space $K$ is compact and Hausdorff, and it is totally disconnected because it misses $D$. Since
[weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md),
the clopen subsets of $K$ form a base,
and $x$ has a neighbourhood $V$ that is clopen in $K$ and contained in the interior of $K$. The set
$V$ is compact, hence closed in $X$. It is open in the interior of $K$, hence open in $X$. As $X$ is
connected and $x \in V$, it follows that $V = X$. This contradicts $V \cap D = \emptyset$.
$\blacksquare$
