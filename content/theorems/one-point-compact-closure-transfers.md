---
name: '$k_2$-Hausdorffness, coherence and well-filteredness at infinity when compact sets have compact closure'
kind: general
concerns:
  properties: [compact, k2-hausdorff, coherent, well-filtered]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.transfers
---
## Statement

Suppose the closure of every [compact](../properties/compact.md) subset of
$X$ is compact. Each of [$k_2$-Hausdorffness](../properties/k2-hausdorff.md),
[coherence](../properties/coherent.md) and
[well-filteredness](../properties/well-filtered.md) passes from $X$
to its [one-point compactification](../operators/one-point-compactification.md)
$X^*$.

## Proof

**Coincidence sets.** Suppose $X$ is $k_2$-Hausdorff. Let $f,g\colon L\to X^*$
be continuous on a compact Hausdorff space, with $f(z)\ne g(z)$.
We may assume $f(z)\in X$. Take a closed neighbourhood $N$ of $z$
with $f(N)\subseteq X$. The closure $K$ of $f(N)$ in $X$ is compact,
hence closed in $X^*$. All coincidences in $N$ lie in the compact
Hausdorff space $N\cap g^{-1}(K)$. There both maps take values in
$X$, so the coincidences form a closed subset of this closed subspace
of $L$. Its complement in $N$ gives a neighbourhood of $z$ avoiding
coincidences.

**Traces on closed compact sets.** For a closed compact $K\subseteq X$
and a compact saturated $A\subseteq X^*$, let $T_K(A)$ be the saturation
of $A\cap K$ in $X$. Since $K$ is closed in $X^*$ the trace is compact.
Saturation preserves compactness, since a finite open cover of a set
covers its saturation too. Also $A\cap X$ is saturated in $X$, so
$$A\cap K\subseteq T_K(A)\subseteq A\cap X.$$

**Coherence.** Suppose $X$ is coherent. For compact saturated $A,B$
in $X^*$ and every such $K$, the set
$$A\cap B\cap K=T_K(A)\cap T_K(B)\cap K$$
is compact by coherence and closedness of $K$ in $X$. If both $A$
and $B$ contain $\infty$, apply the
[compactness test at infinity](one-point-compact-subspace-test.md).
Otherwise take $K$ to be the compact closure in $X$ of a member of
the pair missing $\infty$. In either case $A\cap B$ is compact.

**Well-filteredness.** Suppose $X$ is well-filtered. Let $\mathcal A$
be a nonempty filtered family of compact saturated subsets of $X^*$
whose intersection lies in an open set $U$. If $\infty\in U$ take
$K=X^*\setminus U$. Otherwise some $B\in\mathcal A$ misses $\infty$,
and we take $K$ to be its closure in $X$. Either choice is closed
and compact in $X$.

The sets $T_K(A)$ form a filtered family of compact saturated sets in
$X$ with intersection contained in $U\cap X$. Thus $T_K(A)\subseteq U$
for some $A\in\mathcal A$, so $A\cap K\subseteq U$. In the first case
this gives $A\subseteq U$. In the second, choose a member of
$\mathcal A$ contained in $A\cap B\subseteq U$. $\blacksquare$
