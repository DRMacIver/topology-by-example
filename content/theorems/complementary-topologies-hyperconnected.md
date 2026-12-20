---
name: Hyperconnected complementary topologies from countable supports
kind: general
concerns:
  properties: [t1, discrete, hyperconnected]
status: lean
lean: TopologyByExample.Watson.hyperconnected_family
---
## Statement

Let $\mathfrak c\le |X|\le 2^{\mathfrak c}$ and $|X|^{\aleph_0}=|X|$.
There are $2^{\mathfrak c}$ pairwise
[$T_1$-complementary topologies](complementary-topologies-power.md)
on $X$, each [hyperconnected](../properties/hyperconnected.md).

## Proof

Take [labels and sets](complementary-topologies-blocks.md) $d_x,S_i$.
Choose [distinct weak $P$-points](weak-p-point-assignment.md)
$u_{i,d}$ containing $d$ for each index and label. There are at most
$2^{\mathfrak c}$ pairs. Set $p_i(x)=u_{i,d_x}$.

In topology $i$ a nonempty $U$ is open if for some finite $F$ excluding $i$
it contains all but countably many points of
$C(i,F)=(X\setminus S_i)\cap\bigcap_{j\in F}S_j$, and $U\in p_i(x)$
for each $x\in U\cap S_i$. Include the empty set. Unions use the cell
from any nonempty member and the ultrafilter test from a member through
the given point. Intersections of two nonempty opens contain the cell
for the union of the finite tests apart from countably many points,
so are nonempty and pass both tests. Freeness gives all cofinite opens.

For $i\ne j$, a nonempty common open set cannot miss an infinite
subset, since such a subset contains a countably infinite label $d$.
Indeed, the cell $C(j,F)$ witnessing openness in topology $j$ contains uncountably many points of
label $d$ in $S_i$, by adding $i$ to $F$. At one such point in
the open set the ultrafilter would contain two disjoint sets.

To isolate $x$ use the [countable set through it](weak-p-point-carrier.md)
for $p_i,p_j$, with supports $d_y$. Denote this set by $L$ and the
disjoint subsets it supplies by $A,B$. The sets
$$
\{x\}\cup A\cup((S_j\setminus S_i)\setminus L),\qquad
\{x\}\cup B\cup((S_i\setminus S_j)\setminus L)
$$
are open in the respective topologies. Each contains its required
cell outside $L$, and all ultrafilter tests occur in $L$, where
$A,B$ satisfy them. Their intersection is $\{x\}$. $\blacksquare$
