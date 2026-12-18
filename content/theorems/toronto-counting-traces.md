---
name: Counting closure traces on the isolated points
kind: general
concerns: {properties: [toronto, has-isolated-point, finite]}
status: lean
lean: TopologyByExample.TorontoTraces.few
---
## Statement

Let $X$ be an infinite [Toronto space](../properties/toronto.md)
of cardinality $\kappa$ with dense set $I$ of isolated points.
At each $x\in X\setminus I$ put
$$
L(x)=\{A\subseteq I:x\in\overline A\}.
$$
If there are fewer than $2^\kappa$ functions from $I$ to itself,
there are fewer than $\kappa$ distinct labels $L(x)$.

## Proof

In every subspace $Y$ containing $I$, the isolated points are
exactly $I$ by density. For a homeomorphism $f:X\to Y$, its
restriction $p$ to $I$ is a permutation. For $A\subseteq I$,
$$
f(x)\in\overline A\quad\Longleftrightarrow\quad
x\in\overline{p^{-1}(A)}.
$$
Consequently $p$ determines the entire family of labels on
$Y\setminus I$, preserving equality of labels in both directions.

If there were $\kappa$ labels, split them into two sets of size
$\kappa$. Keep $I$ and all the points carrying labels in the
first set, then add all points carrying any chosen subset of the
second set. These subspaces all have cardinality $\kappa$, so
they are homeomorphic to $X$. They give $2^\kappa$ different
families of labels, more than the possible permutations. $\blacksquare$
