---
name: Local finiteness of point-finite families on a dense open set
kind: general
concerns: {properties: [baire, sigma-point-finite-base, metacompact]}
status: lean
lean: TopologyByExample.LabelledCylinders.dense_local_finite
---
## Statement

Let $(U_i)_{i\in I}$ be a family of open sets in a
[Baire space](../properties/baire.md). Suppose each point belongs
to $U_i$ for only finitely many $i$. Then there is a dense open set
$G$ such that every $x\in G$ has a neighbourhood meeting $U_i$ for
only finitely many $i$.

## Proof

Let $G$ be the set of all points admitting such a neighbourhood.
It is open. For each $x$ put $I(x)=\{i:x\in U_i\}$ and let
$E_n=\{x:|I(x)|=n\}$. The closed sets $\overline{E_n}$ cover the space.
The union of their interiors is dense, since the complement is contained
in the countable union of their nowhere dense boundaries.

Hence any nonempty open set $W$ meets $H=\operatorname{int}\overline{E_n}$
for some $n$. Pick $x\in W\cap H\cap E_n$, and set
$$
V=H\cap\bigcap_{i\in I(x)}U_i.
$$
This is an open neighbourhood of $x$. If $V$ meets some $U_j$, then
the open intersection contains a point $y\in E_n$ by density there.
Now $I(x)\subseteq I(y)$ and both sets have size $n$, so $j\in I(x)$.
Thus $V$ meets only finitely many members of the family, proving
$x\in G$. $\blacksquare$
