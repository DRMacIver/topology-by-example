---
name: A nonsigma compact Hurewicz set in every finite power
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact
references:
- source: tsaban-2017-selection
  locator: Lemmas 2.9–2.10 and Theorem 2.15
- source: tsaban-zdomskyy-2010-scales
  locator: Theorem 2.20 and §4
---
## Statement

There is a set $A\subseteq\mathbb R$ of cardinality $\mathfrak b$ such that every finite power $A^n$ is [Hurewicz](selection-principles.md), $A$ is not sigma compact, and $A$ contains no nonempty perfect subset of $\mathbb R$.
Here a *perfect* subset is closed and has no isolated points.

## Proof

Choose a [$\mathfrak b$-scale](bounding-scales.md) $(f_\alpha)$ and form its [ranges together with all finite sets](bounding-scale-concentration.md) in $2^{\mathbb N}$.
Distinct increasing functions have distinct ranges, so this set has exactly $\mathfrak b$ points.
Adding the countable family of finite sets does not change its cardinality.

Every finite power is [Hurewicz](bounding-scale-hurewicz-powers.md).
The set is $\mathfrak b$-concentrated on the finite sets, and $\mathfrak b\leq\mathfrak c$, so all its compact subsets are [countable](compact-subsets-concentrated.md).
It cannot be sigma compact, since a countable union of these compact sets would be countable, whereas $\mathfrak b$ is uncountable.

Embed Cantor space into the real Cantor set and take the image $A$.
The embedding preserves cardinality, compactness and continuous maps, so the finite-power Hurewicz property follows also from the [image characterisation](selection-continuous-images.md).
All compact subsets of $A$ remain countable, and $A$ is not sigma compact.
Any perfect real subset of $A$ is closed in the compact real Cantor set and hence compact.
If nonempty, it contains a [Cantor copy](perfect-complete-metric-cantor-injection.md), contradicting countability. $\blacksquare$
