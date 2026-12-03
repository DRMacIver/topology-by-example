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

There is a set $A \subseteq \mathbb{R}$ of cardinality equal to the
[bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak{b}$
such that every finite power $A^n$ is [Hurewicz](selection-principles.md), $A$
is not [$\sigma$-compact](../properties/sigma-compact.md), and $A$ contains no
nonempty perfect subset of $\mathbb{R}$. Here a *perfect* subset is closed and
has no isolated points.

## Proof

Choose a [$\mathfrak{b}$-scale](bounding-scales.md) $(f_\alpha)$ and form the
subset $B \subseteq 2^{\mathbb{N}}$ consisting of the indicator functions of
their [ranges together with all finite subsets of $\mathbb{N}$](bounding-scale-concentration.md).
Distinct strictly increasing functions have distinct ranges, and adding the
countable family of finite subsets does not change the cardinality, so
$|B| = \mathfrak{b}$.

Every finite power $B^n$ is [Hurewicz](bounding-scale-hurewicz-powers.md).
The set $B$ is $\mathfrak{b}$-concentrated on the finite sets, and
$\mathfrak{b} \le \mathfrak{c}$, so every compact subset of $B$ is
[countable](compact-subsets-concentrated.md). Hence $B$ cannot be
$\sigma$-compact, since a countable union of countable sets is countable,
whereas $\mathfrak{b}$ is uncountable.

Embed Cantor space $2^{\mathbb{N}}$ topologically onto the ternary Cantor set
in $\mathbb{R}$, and let $A \subseteq \mathbb{R}$ be the image of $B$. This
embedding preserves cardinality, compactness, and continuous maps, so $|A| = \mathfrak{b}$,
every finite power $A^n$ is Hurewicz (also by the
[continuous-image theorem](selection-continuous-images.md)), all compact
subsets of $A$ are countable, and $A$ is not $\sigma$-compact. Finally, any
perfect subset $P \subseteq \mathbb{R}$ contained in $A$ is closed in the
compact ternary Cantor set and hence compact; if $P$ were nonempty, it would
contain a [copy of Cantor space](perfect-complete-metric-cantor-injection.md),
contradicting the countability of compact subsets of $A$. $\blacksquare$
