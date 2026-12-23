---
name: Connectedness and category of Arens bridge trees with bare points
kind: transfer
operator: bare-arens-bridge-tree
clauses:
  - [result.strongly-connected]
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [~result.second-category]
status: lean
lean: TopologyByExample.ArensTree.bareTree_dispersion
lean_proof: "⟨(TopologyByExample.ArensTree.bareTree_dispersion X).1, (TopologyByExample.ArensTree.bareTree_dispersion X).2.1, (TopologyByExample.ArensTree.bareTree_dispersion X).2.2.1, (TopologyByExample.ArensTree.bareTree_dispersion X).2.2.2.1, not_not_intro (TopologyByExample.ArensTree.bareTree_dispersion X).2.2.2.2⟩"
---
## Statement

The [Arens bridge tree with bare points](../operators/bare-arens-bridge-tree.md) over a space $X$ is [strongly connected](../properties/strongly-connected.md) and [meagre](../properties/second-category.md). It has no [dispersion point](../properties/has-dispersion-point.md). If $X$ is [totally disconnected](../properties/totally-disconnected.md), then the tree is [biconnected](../properties/biconnected.md) and has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No finite set belongs to $\mathcal U$. Call a vertex $w$ *regular* if it is a limit of the points $\rho_{w,i}(l)$ along $\mathcal U$. All vertices that are not bare are regular. A bare vertex $\rho_{v,j}(s^2_{nk})$ is a limit of the points $\rho_{v,j}(d^4_{nkj'})$, which are not bare. So the regular vertices are dense in $T$.

*The corners.* Every continuous $f:Z\to\mathbb R$ satisfies $f(l)=f(r)$. Let $\varepsilon>0$. By the definition of the topology of $Z$ there are $n$, then $k$ and then $j$ such that $f$ differs by less than $\varepsilon$ between $l$ and $d^0_{nkj}$, between $s^0_{nk}$ and each of $d^0_{nkj}$ and $d^1_{nkj}$, between $m_n$ and each of $d^1_{nkj}$ and $d^2_{nkj}$, between $s^1_{nk}$ and each of $d^2_{nkj}$ and $d^3_{nkj}$, and between $r$ and $d^3_{nkj}$. So $|f(l)-f(r)|<8\varepsilon$. In particular, a clopen subset of $Z$ contains both corners or none.

*The tree is strongly connected.* Let $f:T\to\mathbb R$ be continuous and let $w$ be a regular vertex. Then $f(w)$ is the limit of $f(\rho_{w,i}(l))=f(\rho_{w,i}(r))=f(a_i)$ along $\mathcal U$. This limit does not depend on $w$. So $f$ is constant on the set of regular vertices, which is dense.

*Totally disconnected parts.* Let $X$ be totally disconnected and let $D\in\mathcal U$. We show that every connected subset $C$ of $T_D=T\setminus\{a_i:i\in D\}$ has at most one point. Let $Y$ be a space, let $\varphi:X\to Y$ be continuous, let $\alpha_i\in Y$, and let $g_{w,i}:Z\to Y$ be continuous with $g_{w,i}(r)=\alpha_i$. Define $f:T\to Y$ recursively. Let $f=\varphi$ on $X$ and $f(a_i)=\alpha_i$ for all $i\in I$. For $i\notin D$ let $f\circ\rho_{w,i}=g_{w,i}$, and for $i\in D$ let $f(\rho_{w,i}(z))=f(w)$ for all $z\ne r$. The set $T_D$ is open in $T$, and $f$ is continuous on $T_D$, because $f(\rho_{w,i}(l))=f(w)$ for all $i$ in the set $D\in\mathcal U$. If $Y$ is totally disconnected, then $f$ is constant on $C$.

The space $Z$ is totally disconnected. Any two of its points that are not both corners are separated by a clopen set, as is shown in the proof about [separation axioms](arens-bridge-tree-separation.md). So a connected subset with more than one point is contained in $\{l,r\}$, which is discrete.

Assume that $C$ has two points $x\ne y$. The *depth* of the points of $X$ and of the apexes is $0$, and the depth of $\rho_{w,i}(z)$ with $z\ne r$ is one more than that of $w$. Let the depth of $y$ be at most that of $x$. If both have depth $0$, take for $f$ the map with $\varphi$ the identity of $X$ and constant $\alpha_i$ and $g_{w,i}$ if $x,y\in X$. If one of the points is an apex $a_j$, take $Y=Z$ with $\varphi=r$, $\alpha_j=l$, $\alpha_i=r$ for $i\ne j$, and constant maps $g_{w,i}$. In both cases $f(x)\ne f(y)$. Now let $x=\rho_{v,j}(u)$ with $u\ne r$. Replace $D$ by $D\setminus\{j\}\in\mathcal U$, which makes $T_D$ larger. Take $Y=Z$, let $\varphi$, all $\alpha_i$ and all $g_{w,i}$ with $(w,i)\ne(v,j)$ be constant with the value $r$, and let $g_{v,j}$ be the identity. Then $f(x)=u$. By induction $f=r$ at all vertices whose depth is at most that of $v$. So $f(y)=r$, or $y=\rho_{v,j}(z)$ and $f(y)=z\ne u$. In all cases $f$ is not constant on $C$, a contradiction.

*The tree over a totally disconnected space is biconnected.* The tree is connected. Let $C$ and $C'$ be disjoint connected subsets with more than one point. By the previous part the sets $\{i:a_i\in C\}$ and $\{i:a_i\in C'\}$ belong to $\mathcal U$. So they are not disjoint, a contradiction.

*Dispersion sets.* If $X$ is totally disconnected, then the apexes form a countable dispersion set, by the part on totally disconnected sets with $D=I$.

*Connected sets of descendants.* The *descendants* of an apex $a_i$ are $a_i$ itself and, with every descendant $w$, the points $\rho_{w,j}(z)$ with $j\in I$ and $z\ne r$. Every vertex is a descendant of at most one apex. For $J\in\mathcal U$ let $S_J$ be the set of all descendants of the apexes $a_i$ with $i\in J$. We show that $S_J$ is connected. Let $V$ be a nonempty clopen subset of $S_J$. It contains a vertex $w$ that is not bare: if $V$ contains a bare vertex $\rho_{v,j}(s^2_{nk})$, it also contains some $\rho_{v,j}(d^4_{nkj'})$, because $S_J$ contains all of $\rho_{v,j}(Z\setminus\{r\})$ or none of it. Then $\rho_{w,i}(l)\in V$ for a set of $i$ in $\mathcal U$. If also $i\in J$, then $\rho_{w,i}$ maps $Z$ into $S_J$, and $a_i\in V$ because $\rho_{w,i}^{-1}(V)$ is a clopen set that contains $l$. So the set $\{i\in J:a_i\in V\}$ belongs to $\mathcal U$. Two disjoint clopen sets cannot both be nonempty.

*The tree has no dispersion point.* Let $p\in T$, and let $J$ be the set of all $i$ such that $p$ is not a descendant of $a_i$. The complement of $J$ has at most one element, so $J\in\mathcal U$. The set $S_J$ is connected, does not contain $p$, and contains more than one apex. So $T\setminus\{p\}$ is not totally disconnected.

*The tree is meagre.* Let $L_n$ be the set of all vertices of depth at most $n$. The trace of $L_n$ on a copy is everything or the right corner, and if $w\notin L_n$, then $\rho_{w,i}(l)\notin L_n$ for all $i$. So $L_n$ is closed. A nonempty open set $O$ contains with a regular vertex $w$ also points $\rho_{w,i}(l)$, whose depth is larger. If $O$ contains a bare vertex $\rho_{v,j}(s^2_{nk})$, it also contains some $\rho_{v,j}(d^4_{nkj'})$, which is regular and has the same depth. So $O$ contains vertices of arbitrarily large depth, and $L_n$ is nowhere dense. $\blacksquare$
