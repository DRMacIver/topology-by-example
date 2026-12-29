---
name: Sequences of compact open sets detecting noncompactness
kind: general
concerns:
  properties: [compact-open-basis, compact, t2, first-countable]
status: lean
lean: TopologyByExample.CompactEscape.exists_meeting
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) with a
[base of compact open sets](../properties/compact-open-basis.md).
Suppose there is a continuous map $f:X\to Y$ with compact fibres into a
[first countable](../properties/first-countable.md)
[compact](../properties/compact.md) Hausdorff space.

For every closed noncompact subset $F$ of $X$ there is a sequence
$(E_n)$ of compact open sets each meeting $F$ such that every compact
subset of $X$ misses all but finitely many $E_n$.

## Proof

For each $y\in Y$ cover $f^{-1}(\{y\})$ by finitely many compact open
sets and let $V_y$ be their union. Use the empty union if the fibre
is empty. For some $y$ we have
$$
y\in\overline{f[F\setminus V_y]}.
$$
Otherwise every $y$ has an open neighbourhood $W_y$ missing
$f[F\setminus V_y]$. Finitely many $W_y$ cover $Y$, so the corresponding
$V_y$ cover $F$. This would make $F$ a closed subset of a compact set.

Fix such a $y$ and a decreasing open neighbourhood base $(U_n)$ at $y$.
For each $n$ choose a point of $F$ in $f^{-1}(U_n)\setminus V_y$.
This last set is open since $V_y$ is compact and $X$ is Hausdorff.
Choose a compact open neighbourhood $E_n$ of the point inside it.

For a compact subset $K$ of $X$, the set $f[K\setminus V_y]$ is compact,
hence closed in $Y$, and misses $y$. Eventually $U_n$ misses this image,
so $E_n$ misses $K$. $\blacksquare$
