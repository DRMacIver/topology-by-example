---
value: true
status: lean
lean: TopologyByExample.Sides.locallyPathConnectedSpace
lean_proof: TopologyByExample.lineTwoSides.locallyPathConnectedSpace
---
The long ray is locally path connected, as its closed intervals are arcs. So the open subspace $E$, which is locally a product of an open subset of the long ray and $\mathbb R$, is locally path connected.

Now let $x$ be a point at infinity with a given neighbourhood. By the description of the [compact sets](../long-line-bundle-end/results/compact-sets.md) there are $\alpha<\omega_1$, $a\in L_\alpha$ and $n\in\mathbb N$ such that the neighbourhood that belongs to the compact set $B$ of all $(p,r)\in E$ with $p\le a$ and $w_\alpha(p)|r|\le n$ is contained in the given one. Let $(p,r)\in E$ with $r\ne0$. The points $(p,tr)$ with $t\ge1$ converge to $+\infty$ if $r>0$ and to $-\infty$ if $r<0$ for $t\to\infty$, since a [compact subset](../long-line-bundle-end/results/compact-sets.md) of $E$ contains the points $(p,tr)$ only for a bounded set of numbers $t$. So there is a path from $(p,r)$ to the point at infinity in $\{(p,tr):t\ge1\}$ and that point. If $(p,r)\notin B$, then the points $(p,tr)$ with $t\ge1$ are not in $B$ either. So the neighbourhood of $x$ that belongs to $B$ is path connected. $\blacksquare$
