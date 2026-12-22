---
name: A rigid hyperconnected extension of a cylinder
kind: general
concerns:
  properties: [rigid, hyperconnected, t1]
status: lean
lean: TopologyByExample.RigidStarTree.block
---
## Statement

Let $X$ be a nonempty [$T_1$](../properties/t1.md) space and put
$Y=X\times\mathbb R$. Use the [uncountable hyperconnected block](uncountable-hyperconnected-block.md)
on $K=\{o\}\sqcup (Y\times\mathbb N)$, taking the alphabet
$A=Y\times\mathbb N$. On $B=K\sqcup Y$ declare a set $U$ open when
its traces on $K$ and $Y$ are open and
$$
y\in U\cap Y\quad\Longrightarrow\quad (y,n)\in U\cap K
\quad\text{for all sufficiently large }n.
$$
Then $B$ is [rigid](../properties/rigid.md),
[hyperconnected](../properties/hyperconnected.md) and $T_1$,
and $Y$ is embedded in $B$.

## Proof

The conditions are preserved by finite intersections and arbitrary
unions. Singletons are closed, since deleting any one point of $K$
deletes at most one term of each prescribed sequence. Each open
subset of $K$ is open in $B$, and adjoining $K$ to any open subset
of $Y$ makes an open subset of $B$. Thus both subspaces retain
their topologies. Every nonempty open set meets $K$, so $B$ inherits
hyperconnectedness from $K$.

A [continuous map from the real line meeting $K$](rigid-cylinder-constant.md)
is constant. Every point of $Y$ lies on a nonconstant vertical line.
Thus homeomorphisms preserve $K$, and by its rigidity fix it pointwise.

For each $y\in Y$ the sequence $(y,n)$ in $K$ converges to $y$.
The set consisting of those terms together with $y$ is closed,
since countable subsets of $K$ are closed and no other prescribed
sequence meets the set. Thus $y$ is its only possible limit in $Y$.
As each term is fixed, so is $y$. $\blacksquare$
