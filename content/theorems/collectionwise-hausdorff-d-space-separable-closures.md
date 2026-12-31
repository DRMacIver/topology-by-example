---
name: 'Lindelöf closures of countable sets in collectionwise Hausdorff D-spaces'
kind: general
concerns:
  properties: [collectionwise-hausdorff, van-douwen-d-space, lindelof]
status: lean
lean: TopologyByExample.OnePointTests.lindelof_closure_dSpace
---
## Statement

In a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
the closure of every countable subset is [Lindelöf](../properties/lindelof.md).

## Proof

Let $C$ be countable and put $F=\overline C$. Given a cover of $F$
by open subsets of the ambient space $X$, assign a member containing
$x$ to every $x\in F$. Assign $X\setminus F$ to every other point.
Take a closed discrete set $D$ whose assigned neighbourhoods cover $X$.

Expand $D$ to pairwise disjoint open neighbourhoods $V_d$. Each
$V_d$ for $d\in D\cap F$ meets $C$, so $D\cap F$ is countable.
The original sets assigned to these points cover $F$, since those
assigned to other points of $D$ miss $F$. $\blacksquare$
