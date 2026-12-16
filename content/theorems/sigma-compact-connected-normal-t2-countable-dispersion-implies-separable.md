---
name: Countable dispersion sets in connected σ-compact normal Hausdorff spaces
kind: implication
hypotheses: [normal, t2, sigma-compact, connected, has-countable-dispersion-set]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_sigmaCompact_connected_dispersion
---
## Statement

Every [connected](../properties/connected.md), [σ-compact](../properties/sigma-compact.md),
[normal](../properties/normal.md) [Hausdorff](../properties/t2.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md) is
[separable](../properties/separable.md).

## Proof

The empty space is separable. Otherwise enlarge the dispersion set $D$ by one
point if necessary so that it is nonempty. Suppose some nonempty open set
$U$ misses $D$. By regularity a point $x$ of $U$ has a closed neighbourhood
$K$ contained in $U$.

As a closed subspace, $K$ is normal and σ-compact. It is totally disconnected
because it misses $D$, hence
[zero-dimensional](normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional.md).
Choose a clopen neighbourhood of $x$ in $K$ contained in the interior of $K$.
It is closed in the whole space because $K$ is closed, and open because it
lies in the interior. This contradicts connectedness, since it contains $x$
and misses $D$. Thus $D$ is dense. $\blacksquare$
