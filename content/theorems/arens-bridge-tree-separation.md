---
name: Separation axioms in Arens bridge trees
kind: transfer
operator: arens-bridge-tree
clauses:
  - [~arg1.t1, result.t1]
  - [~result.t1, arg1.t1]
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~result.regular]
  - [result.semiregular]
status: lean
lean: TopologyByExample.ArensTree.tree_separation
lean_proof: "TopologyByExample.ArensTree.tree_separation X"
---
## Statement

The [Arens bridge tree](../operators/arens-bridge-tree.md) over a space $X$ is a [$T_1$ space](../properties/t1.md), a [Hausdorff space](../properties/t2.md) or a [Urysohn space](../properties/urysohn.md) if and only if $X$ has the same property. It is never [regular](../properties/regular.md). It is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No finite set belongs to $\mathcal U$. The space $X$ is a closed subspace of $T$, because no point of a copy lies in $X$. Every $\rho_{w,i}$ is a closed embedding: a set $\rho_{w,i}(F)$ meets the other copies at most in $a_i$, points of $Z$ are closed, and $\rho_{v,j}(l)\in\rho_{w,i}(F)$ only for $(v,j)=(w,i)$.

*$T_1$ spaces.* A point of $X$ is closed in $T$ if it is closed in $X$, a point of a copy is closed since $\rho_{w,i}$ is a closed embedding, and every apex lies in a copy. Conversely, subspaces of $T_1$ spaces are $T_1$. Likewise the Hausdorff and the Urysohn property pass from $T$ to $X$.

*The fence.* Let $K=\{0,1,2,3,4\}$, with the topology in which $0$, $2$ and $4$ are isolated and the least neighbourhoods of $1$ and $3$ are $\{0,1,2\}$ and $\{2,3,4\}$. The maximum of two continuous maps to $K$ is continuous. Two points $x$ and $y$ of a space have disjoint closed neighbourhoods if and only if a continuous map $f$ to $K$ has $f(x)=0$ and $f(y)=4$. Indeed, $\{0,1\}$ and $\{3,4\}$ are disjoint closed neighbourhoods of $0$ and $4$. Conversely, if $U\ni x$ and $V\ni y$ are open with disjoint closures, let $f$ be $0$ on $U$, $1$ on the rest of $\overline U$, $4$ on $V$, $3$ on the rest of $\overline V$, and $2$ elsewhere.

*Maps on the bridge.* For all $a,b\in K$ there is a continuous $h_{a,b}:Z\to K$ with $h_{a,b}(l)=a$ and $h_{a,b}(r)=b$. Put $\lambda(0)=\lambda(1)=1$, $\lambda(2)=2$ and $\lambda(3)=\lambda(4)=3$. Then the least neighbourhood of $\lambda(a)$ contains $a$ and $2$. Let $h_{a,b}$ be $a$ at the points $d^0_{nkj}$, $b$ at the points $d^3_{nkj}$, $\lambda(a)$ at $s^0_{nk}$, $\lambda(b)$ at $s^1_{nk}$, and $2$ at all other points except the corners. For any two points $u\ne v$ of $Z$ there is a continuous map to $K$ with the values $0$ at $u$ and $4$ at $v$. For the two corners this has been shown. Otherwise a clopen set contains exactly one of $u$ and $v$. It can be chosen as a set $\{d^t_{nkj}\}$, or as the set of all points with a given first index $n$, or of all $s^c_{nk}$ and $d^t_{nkj}$ with given $n$ and $k$, or as a point $s^c_{nk}$ together with the isolated points $d^t_{nkj}$ that converge to it.

*Maps on the tree.* Let $\varphi:X\to K$ be continuous and let $\alpha_i\in K$ for $i\in I$. For every vertex $w$, every $i$ and every $k\in K$ let $g_{w,i,k}:Z\to K$ be continuous with $g_{w,i,k}(r)=\alpha_i$, and assume that for every open $O\ni k$ the set of all $i$ with $g_{w,i,k}(l)\in O$ belongs to $\mathcal U$. Define $f:T\to K$ by $f=\varphi$ on $X$, $f(a_i)=\alpha_i$ and, recursively, $f\circ\rho_{w,i}=g_{w,i,f(w)}$. Then $f$ is continuous, by the definition of the topology of $T$.

*Urysohn spaces.* Let $X$ be a Urysohn space and let $x\ne y$ in $T$. The *depth* of the points of $X$ and of the apexes is $0$, and the depth of $\rho_{w,i}(z)$ with $z\ne r$ is one more than that of $w$. If both points have depth $0$, there are a continuous $\varphi:X\to K$ and numbers $\alpha_i\in K$ that give $x$ and $y$ the values $0$ and $4$, in one order or the other. Extend them with $g_{w,i,k}=h_{k,\alpha_i}$. Otherwise we may assume that the depth of $y$ is at most that of $x=\rho_{v,j}(u)$, where $u\ne r$. By the maps on the bridge there is a continuous $s:Z\to K$ with $s(u)=0$, $s(r)=4$, and $s(z)=4$ if $y=\rho_{v,j}(z)$. For this take the maximum of two maps. Let $\varphi=4$ and $\alpha_i=4$ for all $i$. Put $g_{v,j,k}=s$ for all $k$. For $(w,i)\ne(v,j)$ let $g_{w,i,4}$ be the constant $4$, and let $g_{w,i,k}=h_{k,4}$ for $k\ne4$. The resulting map $f$ is $4$ at all vertices whose depth is at most that of $v$. So $f(x)=0$ and $f(y)=4$.

*Hausdorff spaces.* Let $X$ be Hausdorff. The proof is the same with $2$ in place of the value $4$. For two points of $X$ with disjoint open neighbourhoods $U$ and $V$ let $\varphi$ be $0$ on $U$, $1$ on the rest of $\overline U$ and $2$ elsewhere. In the last step replace $s$ by its composition with the continuous map of $K$ to itself that sends $0,1,2$ to $0$, $3$ to $1$ and $4$ to $2$. The sets $\{0\}$ and $\{2\}$ are open and disjoint, so their inverse images separate $x$ and $y$.

*The tree is not regular.* It suffices that its subspace $Z$ is not regular. The set $U$ of all $m_n$ and $d^t_{nkj}$ is open. Assume that a closed set $F\subseteq U$ is a neighbourhood of $m_0$. Then for almost all $k$ we have $d^1_{0kj}\in F$ for almost all $j$. For such a $k$ the point $s^0_{0k}$ lies in $F$, since $F$ is closed. This contradicts $F\subseteq U$.

*The tree is semiregular.* Let $W$ be an open neighbourhood of a point $x$ of $T$. We construct a continuous $f:T\to\{0,1,2\}\subseteq K$ with $f(x)=0$ and $f^{-1}(0)\subseteq W$ such that, for every $w$ with $f(w)\ne0$, the set of all $i$ with $f(\rho_{w,i}(l))=2$ belongs to $\mathcal U$. This suffices. Let $G$ be the interior of the closure of $f^{-1}(0)$. The open set $f^{-1}(2)$ is disjoint from $G$. If $w\in G$ and $f(w)\ne0$, then $\rho_{w,i}(l)\in G$ for a set of $i$ in $\mathcal U$, which is impossible. So $x\in G\subseteq f^{-1}(0)\subseteq W$.

For an open subset $H$ of a space let the *indicator* of $H$ be the map with the value $0$ on $H$, $1$ on the rest of $\overline H$ and $2$ elsewhere. It is continuous. On $X$ let $f$ be the indicator of $W\cap X$ if $x\in X$, and the constant $2$ otherwise. Let $f(a_i)=0$ if $x=a_i$, and $f(a_i)=2$ otherwise. Now let $f(w)$ be given. Let $R=\rho_{w,i}^{-1}(W)$ and let $f\circ\rho_{w,i}$ be the indicator of the following open set $H\subseteq R$. If $x=a_i$, let $H=R$. Otherwise let $H$ be a set whose closure does not contain $r$, which contains $l$ if $f(w)=0$ and $l\in R$, and which contains $u$ if $x=\rho_{w,i}(u)$. If neither of these conditions applies, let $H=\emptyset$. Such sets exist, since $Z$ is Hausdorff. The value at $r$ is $f(a_i)$, as required. For the continuity of $f$ let $w$ be a vertex. If $f(w)=0$, then $w\in W$, so $\rho_{w,i}(l)\in W$ and $f(\rho_{w,i}(l))=0$ for a set of $i$ in $\mathcal U$. If $f(w)\ne0$, then $H=\emptyset$ for all $i$ with at most one exception, so $f(\rho_{w,i}(l))=2$ for these $i$. Every neighbourhood of $1$ and of $2$ in $\{0,1,2\}$ contains $2$, so $f$ is continuous. $\blacksquare$
