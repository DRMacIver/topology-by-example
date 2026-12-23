---
name: Uniform Arens bridge tree with bare points
arity: 1
lean: TopologyByExample.ArensTree.BareUniformTree {arg1}
notation: 'T_u^{\circ}({arg1})'
phrase: the uniform Arens bridge tree with bare points over {arg1}
---
## Definition

Let $Z$ be the bridge from the definition of the [Arens bridge tree](arens-bridge-tree.md), and let $I=\omega_1\times\mathbb N$ and $\mathcal U$ be as in the definition of the [uniform Arens bridge tree](uniform-arens-bridge-tree.md). The **uniform Arens bridge tree with bare points** over a space $X$ has the same underlying set as the uniform Arens bridge tree $T$, with the same maps $\rho_{w,i}:Z\to T$ for the vertices $w$ and the indices $i\in I$. A subset $U$ of $T$ is open if $U\cap X$ is open in $X$, every set $\rho_{w,i}^{-1}(U)$ is open in $Z$, and the set of all $i$ with $\rho_{w,i}(l)\in U$ belongs to $\mathcal U$ for every $w\in U$ that is not bare. Here a vertex is *bare* if it has the form $\rho_{v,j}(s^2_{nk})$. So a bare vertex need not be a limit of the copies attached to it.
