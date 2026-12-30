---
name: 'Normal subspaces of a measure refinement have inner measure zero'
kind: general
concerns:
  properties: [normal, closed-discrete-continuum, countably-many-regular-open-sets]
status: lean
lean: TopologyByExample.MeasureInterval.inner_null
references:
  - {source: tall-1976-density-topology, locator: "Corollary 3.8, p. 279", note: "normal subspaces of the density topology"}
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of a set of finite outer measure. If $Y\subseteq X$ is
[normal](../properties/normal.md), no positive-measure Borel
subset of the real line is contained in $Y$.

## Proof

Suppose $B\subseteq Y$ is Borel and has positive measure. Let $H$
be a measurable hull of $Y$. The
[closure formula](measure-traces-full-outer-measure.md) places the
open set $H^*$ inside $\overline Y$. Since almost every point of
$H$ accepts $H$, the set $B\setminus H^*$ is null. Remove a Borel
null superset of it from $B$. This leaves a positive-measure
Borel subset of $B\cap H^*$, necessarily uncountable.

By the [standard Borel null set theorem](standard-borel-null-continuum.md)
there is a null set $D$ of cardinality $\mathfrak c$ in this subset.
It is [closed and discrete](measure-traces-null.md) in $X$ and hence
in $Y$. Also $D\subseteq H^*\subseteq\operatorname{int}_X\overline Y$.
The [regular open bound](jones-bound-regular-open-sets.md) for the
normal subspace $Y$ now gives $2^{\mathfrak c}$ regular open sets
in $X$. This contradicts the
[continuum upper bound](measure-traces-clopen-algebra.md). $\blacksquare$
