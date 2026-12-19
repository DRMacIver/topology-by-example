---
name: Countability of locally finite families via closed points
kind: general
concerns:
  properties: [countable-extent, has-closed-point, t1, sigma-locally-finite-network]
status: lean
lean: TopologyByExample.countable_of_locallyFinite_of_countableExtent
---
## Statement

Let $X$ have [countable extent](../properties/countable-extent.md).
Suppose there is a countable set $D\subseteq X$ such that the closure of
each singleton contains a [closed point](../properties/has-closed-point.md)
or meets $D$. Then every locally finite family of nonempty subsets of $X$
is countable. In particular this holds in a [T₁](../properties/t1.md)
space of countable extent, with $D=\varnothing$.

## Proof

Let $(A_i)_{i\in I}$ be such a family. Choose $x_i\in A_i$ and then
$p_i\in\overline{\{x_i\}}$ with $\{p_i\}$ closed or $p_i\in D$.
The family $(\overline{A_i})_{i\in I}$ is locally finite, since every
open set meeting $\overline{A_i}$ meets $A_i$. As
$p_i\in\overline{A_i}$, the singletons $\{p_i\}$ also form a locally
finite family.

Let $P$ consist of the closed points among the $p_i$. Every subset of
$P$ is closed in $X$, being a locally finite union of closed singletons.
Thus $P$ is closed and discrete, hence countable by countable extent.
All the $p_i$ belong to the countable set $P\cup D$, and local finiteness
allows only finitely many indices for each value of $p_i$. Thus $I$ is
countable. $\blacksquare$
