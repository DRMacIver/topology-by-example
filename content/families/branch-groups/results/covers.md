---
name: 'Lindelöfness of the generators and of their span'
order: 3
status: lean
lean: TopologyByExample.ThinBranch.covers
---
## Statement

Each of the following is equivalent to thinness of $B$.

* $E$ is Lindelöf.
* $G$ is Lindelöf.
* $G$ is weakly Lindelöf.

## Proof

*From thinness to covering properties.* Given an open cover of $E$,
choose at each finite chain $P(t)$ a basic neighbourhood inside a
chosen member, using the test $T_{S(t)}$ for some countable alphabet
$S(t)$. Starting with no letters, at each step adjoin $S(t)$ for
all finite strings over the current alphabet. The union $S$ after
countably many steps is countable and $S(t)\subseteq S$ for every
$t\in T_S$.

Retain the chosen members for all $t\in T_S$. Each finite chain,
and each infinite chain leaving $S$, agrees on $T_S$ with the
chain of its longest prefix over $S$, so is covered. By thinness
only countably many chains remain.

The space $E$ inherits the [P-space property](../values/p-space.md).
Thus each finite power is Lindelöf. Indeed, in a product of a
Lindelöf P-space and a Lindelöf space, cover each vertical fibre by
countably many open rectangles refining the cover. Intersect their
first factors at the base point of the fibre to get an open
neighbourhood on whose whole strip those rectangles suffice.
Countably many strips finish the argument. Now $G$ is a countable
union of continuous images of finite powers of $E$ by
[addition](../values/group.md), including the empty sum.
Hence it is Lindelöf and therefore weakly Lindelöf.

*From covering properties to thinness.* For each countable $S$,
partition either space into clopen sets by agreement on $T_S$.
Even a dense union of cells must meet every cell. Thus each of
the three covering properties gives only countably many cells,
which bound the number of branches of $B$ over $S$. $\blacksquare$
