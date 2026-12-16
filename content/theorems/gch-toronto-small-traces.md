---
name: Under GCH, few closure labels occur over small subsets of a Toronto space
kind: general
concerns: {properties: [toronto, finite]}
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoBeta.few
---
## Statement

Assume [GCH](../axioms/gch.md). Let $X$ be an infinite
[Toronto space](../properties/toronto.md) of cardinality $\kappa$.
For any $D\subseteq X$ of cardinality less than $\kappa$, the labels
$$
L_D(x)=\{A\subseteq D:x\in\overline A\},\qquad x\in X,
$$
take fewer than $\kappa$ distinct values.

## Proof

Write $\lambda=|D|$. There are at most $2^{2^\lambda}$ possible
labels, so we may suppose $\kappa\le 2^{2^\lambda}$. In particular
$\lambda$ is infinite. By GCH, $\kappa$ is either $2^\lambda$
or $2^{2^\lambda}$, so $\kappa^\lambda=\kappa$.

For any $Y\supseteq D$ with $|Y|=\kappa$, choose a homeomorphism
$f:X\to Y$. Its inverse restricted to $D$ determines all labels
on $Y$, since for $A\subseteq D$ we have
$$
f(x)\in\overline A\quad\Longleftrightarrow\quad
x\in\overline{f^{-1}[A]}.
$$
Thus there are at most $\kappa^\lambda=\kappa$ choices for the
set of labels occurring on $Y$.

If $\kappa$ labels occur on $X$, discard the labels on $D$ and
partition those remaining into two sets of cardinality $\kappa$.
Take $Y$ to consist of $D$, all points with labels in the first
set, and all points with labels in an arbitrary subset of the
second set. This gives $2^\kappa$ different sets of labels, a
contradiction. $\blacksquare$
