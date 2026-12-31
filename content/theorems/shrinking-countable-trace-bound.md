---
name: A bound on parameter spaces in shrinking spaces
kind: general
concerns: {properties: [shrinking, second-countable, cardinality-aleph-one]}
status: lean
lean: TopologyByExample.RudinDiagonal.small_of_shrinking
---
## Statement

Let $X$ be [shrinking](../properties/shrinking.md). Let $Y$ be
[second countable](../properties/second-countable.md) with every
nonempty open set uncountable. Suppose $p:Y\to X$ is a function
satisfying the following two conditions.

* Every point of $X$ has an open neighbourhood with countable inverse image.
* For disjoint closed $S,T$ in $X$, the intersection
  $\overline{p^{-1}(S)}\cap\overline{p^{-1}(T)}$ in $Y$ is countable.

Then $|Y|\le\aleph_1$. Neither injectivity nor continuity of $p$ is required.

## Proof

Choose pairwise disjoint countable dense sets $D_\alpha$ in $Y$ for
$\alpha<\omega_1$. At each stage the complement of the preceding sets
is dense, since those sets have countable union. By second countability
that complement has a countable dense subset.

For each $z\in X$ fix an open neighbourhood $V_z$ with countable inverse
image. Let $U_\alpha$ be the union of those $V_z$ with $p^{-1}(V_z)$
disjoint from $D_\alpha$. These open sets cover $X$, since each
$p^{-1}(V_z)$ meets at most countably many of the $D_\alpha$.

Shrink the cover and denote the closures of the resulting sets by
$F_\alpha\subseteq U_\alpha$, using the same set for repeated members.
The inverse image of $X\setminus U_\alpha$ contains $D_\alpha$ and is
therefore dense. Applying the trace condition to $F_\alpha$ and
$X\setminus U_\alpha$ shows that $p^{-1}(F_\alpha)$ is countable.
These inverse images cover $Y$, giving the bound. $\blacksquare$
