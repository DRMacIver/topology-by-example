---
name: 'Recognising continuity from countable traces and coordinates'
kind: general
concerns:
  properties: [separable, countable-tightness, countably-compact, k1-space, pseudoradial]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.continuous_of_countable_traces
---
## Statement

Assume $X$ is [separable](../properties/separable.md), has
[countable tightness](../properties/countable-tightness.md), is
[countably compact](../properties/countably-compact.md), is a
[$k_1$-space](../properties/k1-space.md), or is
[pseudoradial](../properties/pseudoradial.md).

Let $g:X\to\mathbb R$ agree on each countable subset of $X$ with
some continuous real function on $X$. Suppose also that there is a
continuous $e:X\to\mathbb R^{\mathbb N}$ such that $e(x)=e(y)$
implies $g(x)=g(y)$. Then $g$ is continuous.

## Proof

If $D$ is countable and dense, take a continuous $f$ agreeing with
$g$ on $D$. At each $x$, any continuous function agreeing with $g$
on $D\cup\{x\}$ equals $f$ everywhere by density. Thus $g=f$.

For the other cases fix a closed $F\subseteq\mathbb R$ and let
$A=g^{-1}(F)$. Whenever $D\subseteq A$ is countable, its closure
lies in $A$. Indeed, at $x\in\overline D$ use a continuous function
agreeing with $g$ on $D\cup\{x\}$. This proves closedness of $A$
under countable tightness.

If $K$ is countably compact and $x\in\overline{K\cap A}$, choose
$z_n\in K\cap A$ with $e(z_n)\to e(x)$ using metrizability of the
target. Take a cluster point $c\in K$ of $(z_n)$. Then $e(c)=e(x)$
by continuity and Hausdorffness. The countable set of terms has
$c$ in its closure, so $c\in A$ and hence $x\in A$. This proves the
countably compact case with $K=X$, and gives relative closedness
of $K\cap A$ for every compact $K$, as needed in a $k_1$-space.

Finally let a transfinite sequence in $A$ converge to $x$. For each
member of a countable local base at $e(x)$ choose an index from
which the images lie in that member. If the indices have a common
upper bound in the index set, the term there has image $e(x)$,
so $x\in A$. Otherwise the chosen terms give a countable subset
of $A$ whose closure contains $x$, again giving $x\in A$.
This suffices for a pseudoradial space.
$\blacksquare$
