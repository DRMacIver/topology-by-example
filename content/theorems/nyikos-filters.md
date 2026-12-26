---
name: Representing dense extensions by filters
kind: general
status: lean
lean: TopologyByExample.Nyikos.Point.isEmbedding_trace
concerns:
  properties: [first-countable, regular-hausdorff]
---
## Statement

Let $P(X)$ consist of the proper [filters](../glossary/filter-and-ultrafilter.md)
on $X$ with a countable base of open sets. Give it the basic open sets
$$
O(U)=\{p\in P(X):U\in p\},\qquad U\subseteq X.
$$
Suppose $e:X\to Y$ has dense image and the open sets of $X$ are
exactly the inverse images of open sets of $Y$. If $Y$ is
[first countable](../properties/first-countable.md) and
[regular Hausdorff](../properties/regular-hausdorff.md), then
$$
y\longmapsto p_y=\{U\subseteq X:e^{-1}(V)\subseteq U
                    \text{ for some neighbourhood }V\text{ of }y\}
$$
is an embedding of $Y$ into $P(X)$.

## Proof

*The topology on the filters.* We have $O(X)=P(X)$ and
$O(U)\cap O(V)=O(U\cap V)$. Each filter distinguishes itself from
any other by membership of some set, so $P(X)$ is
[Kolmogorov](../properties/t0.md). A countable base of a filter $p$
gives a countable neighbourhood base at $p$ by applying $O$.

*The trace map.* Density ensures that $p_y$ is proper. Inverse
images of a countable open neighbourhood base at $y$ form a base
of $p_y$. If $U\in p_y$, choose an open neighbourhood $V$ of $y$
with $e^{-1}(V)\subseteq U$. Then $U\in p_z$ for all $z\in V$.
This proves continuity.

Conversely, given an open neighbourhood $W$ of $y$, take an open
neighbourhood $V$ of $y$ with $\overline V\subseteq W$. Put
$U=e^{-1}(V)$. For $z\notin W$ the inverse image of $Y\setminus\overline V$
belongs to $p_z$ and misses $U$, so $U\notin p_z$. Thus $O(U)$ pulls
back to a neighbourhood of $y$ contained in $W$. This recovers the
topology of $Y$, and Hausdorffness gives injectivity. $\blacksquare$
