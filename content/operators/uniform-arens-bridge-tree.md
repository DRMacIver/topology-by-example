---
name: Uniform Arens bridge tree
arity: 1
lean: TopologyByExample.ArensTree.UniformTree {arg1}
notation: 'T_u({arg1})'
phrase: the uniform Arens bridge tree over {arg1}
---
## Definition

Let $Z$ be the bridge, with its corners $l$ and $r$, from the definition of the [Arens bridge tree](arens-bridge-tree.md). Let $I=\omega_1\times\mathbb N$, and fix an ultrafilter $\mathcal U$ on $I$ that contains the complement of every countable set. The **uniform Arens bridge tree** over a space $X$ is the following space $T$. The vertices of $T$ are the points of $X$, an *apex* $a_i$ for each $i\in I$, and the vertices that arise in the following way. To every vertex $w$ and every $i\in I$ we attach a copy of $Z$, given by an injective map $\rho_{w,i}:Z\to T$ with $\rho_{w,i}(r)=a_i$. The points $\rho_{w,i}(z)$ with $z\ne r$ are new vertices, and copies are attached to them in turn. Vertices with different descriptions are different.

A subset $U$ of $T$ is open if $U\cap X$ is open in $X$, every set $\rho_{w,i}^{-1}(U)$ is open in $Z$, and for every $w\in U$ the set of all $i$ with $\rho_{w,i}(l)\in U$ belongs to $\mathcal U$.
