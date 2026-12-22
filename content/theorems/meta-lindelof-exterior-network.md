---
name: A network from exterior samples in a meta-Lindelöf space
kind: general
concerns:
  properties: [meta-lindelof, countable-tightness, semi-hausdorff, density-at-most-c]
status: lean
lean: TopologyByExample.SmallNetworks.exterior_network_meta
---
## Statement

Suppose $X$ is [meta-Lindelöf](../properties/meta-lindelof.md),
[semi-Hausdorff](../properties/semi-hausdorff.md) and of
[countable tightness](../properties/countable-tightness.md).
For any dense set $D\subseteq X$, the sets
$$
\bigcap_{n\in\mathbb N}\overline{A_n},
\qquad \varnothing\ne A_n\subseteq D,\quad |A_n|\le\aleph_0,
$$
form a network. Thus for every open $V$ and every $x\in V$ one of
these sets contains $x$ and lies in $V$.

## Proof

Fix $x\in V$ and choose a countable $C\subseteq D$ with
$x\in\overline C$. To see that $\overline C$ is Lindelöf, take a
cover by open sets in $X$, adjoin $X\setminus\overline C$ and take
a point-countable open refinement. The members meeting $C$ form a
countable family and cover $\overline C$. Their original cover
members therefore give the required countable subcover.

Now $\overline C\setminus V$ is Lindelöf. Cover it by countably
many regular open sets $U_n$ missing $x$, allowing empty sets.
For each $n$ the exterior $E_n=X\setminus\overline{U_n}$ satisfies
$\overline{E_n}=X\setminus U_n$. Hence $x\in\overline{E_n}$, and
by density $x\in\overline{D\cap E_n}$. Choose a countable subset
$B_n\subseteq D\cap E_n$ with $x\in\overline{B_n}$.

Each $\overline{B_n}$ misses $U_n$. Consequently
$\overline C\cap\bigcap_n\overline{B_n}$ contains $x$ and lies
in $V$, as required. $\blacksquare$
