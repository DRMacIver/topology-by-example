---
name: A network from countable subsets of a dense set
kind: general
concerns:
  properties: [lindelof, countable-tightness, semi-hausdorff, density-at-most-c]
status: lean
lean: TopologyByExample.SmallNetworks.exterior_network
---
## Statement

Suppose $X$ is [Lindelöf](../properties/lindelof.md),
[semi-Hausdorff](../properties/semi-hausdorff.md) and of
[countable tightness](../properties/countable-tightness.md).
For any dense set $D\subseteq X$, the sets
$$
\bigcap_{n\in\mathbb N}\overline{A_n},\qquad
\varnothing\ne A_n\subseteq D,\quad |A_n|\le\aleph_0,
$$
form a network. That is, for every open set $V$ and every $x\in V$,
one of these sets contains $x$ and lies in $V$.

## Proof

Fix $x\in V$. Cover $X\setminus V$ by regular open sets missing
$x$. Since $X\setminus V$ is Lindelöf, we can take a countable
subcover $(U_n)$, padding it with empty sets if necessary.

Put $E_n=X\setminus\overline{U_n}$. Since $U_n$ is regular open,
$\overline{E_n}=X\setminus U_n$, so $x\in\overline{E_n}$.
The set $E_n$ is open and $D$ is dense, whence
$x\in\overline{D\cap E_n}$. By countable tightness take a countable
$A_n\subseteq D\cap E_n$ with $x\in\overline{A_n}$. Now
$\overline{A_n}$ misses $U_n$ for every $n$, so the intersection
of the closures contains $x$ and lies in $V$. $\blacksquare$
