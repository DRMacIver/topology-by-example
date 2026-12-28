---
value: false
status: lean
lean: TopologyByExample.CodedRightRay.not_countableDimensional
---
Let $A$ be a zero-dimensional subspace. Let $D$ consist of those
$x\in A\setminus\{p\}$ for which every real neighbourhood of $q(x)$
contains uncountably many points of $q(A)$. Then $A\setminus D$
is countable, since apart from $p$ its points are coded in members
of a countable real base that meet $q(A)$ in only countably many points.

For $x\in D$ choose a relatively clopen neighbourhood $C_x$ of $x$
in $A$ contained in $T_x$. Choose a member $B_x$ of the real base
containing $q(x)$ and an ordinal $\alpha$ such that
$$
A\cap T_\alpha\cap q^{-1}(B_x)\subseteq C_x.
$$
If $y\in D$ and $q(y)\in B_x$, every relative neighbourhood of $y$
meets the left side. Indeed, the real neighbourhood specifying a
basic neighbourhood of $y$ meets $B_x$ in a neighbourhood of $q(y)$,
and imposing both tail restrictions removes only countably many
points. Thus $y\in C_x$ by relative closedness, so $x\le y$.

Consequently $x$ is the least member of $D$ coded in $B_x$.
The map $x\mapsto B_x$ is injective, so $D$ and hence $A$ are
countable. No countable union of such sets can cover this
[uncountable space](cardinality-aleph-one.md). $\blacksquare$
