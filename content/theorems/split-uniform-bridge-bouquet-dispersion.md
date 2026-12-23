---
name: Dispersion and category of split uniform bridge bouquets
kind: transfer
operator: split-uniform-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.has-countable-dispersion-set]
  - [~result.second-category]
status: lean
lean: TopologyByExample.SeqTreeBouquet.uniform_dispersion
lean_proof: "⟨(TopologyByExample.SeqTreeBouquet.uniform_dispersion X).1, (TopologyByExample.SeqTreeBouquet.uniform_dispersion X).2.1, not_not_intro (TopologyByExample.SeqTreeBouquet.uniform_dispersion X).2.2⟩"
---
## Statement

The [split uniform bridge bouquet](../operators/split-uniform-bridge-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space is [biconnected](../properties/biconnected.md). The bouquet over any nonempty space $X$ has no [countable dispersion set](../properties/has-countable-dispersion-set.md) and is [meagre](../properties/second-category.md).

## Proof

The model $Y$ of the bouquet is the [sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree/index.md). It is [Hausdorff](../spaces/seq-uniform-bridge-tree/t2.md), [paracompact](../spaces/seq-uniform-bridge-tree/paracompact.md) and [connected](../spaces/seq-uniform-bridge-tree/biconnected.md) with more than one point, and every subset of $P$ is closed. Let $\pi$ be the projection of the bouquet onto $Y$. We use the following fact about the global apexes $a_i$ of $Y$ and the free ultrafilter $\mathcal U$ on $I$ from its construction. *If $C\subseteq Y$ is connected and has more than one point, then the set of all $i$ with $a_i\in C$ belongs to $\mathcal U$.*

*Proof of the fact.* Otherwise the set $D$ of all $i$ with $a_i\notin C$ belongs to $\mathcal U$. Let $Z$ be the space from which the tree is built, with its points $p_Z\ne q_Z$ that belong to the same clopen sets. It is totally disconnected. Every vertex that is not a global apex is a child $(w,i,z)$ of its parent $w$: it is the point $z\in Z\setminus\{q_Z\}$ in the copy of $Z$ with index $i$ at $w$, and in this copy $q_Z$ is $a_i$. The *depth* of a vertex is the number of its proper ancestors. Continuous functions can be defined recursively. Let $D\in\mathcal U$, let $T$ be a space with points $t_i$ for $i\in I$, and let $g_{w,i}:Z\to T$ be continuous with $g_{w,i}(q_Z)=t_i$. Put $f(a_i)=t_i$ for all $i\in I$, and
$$
f(w,i,z)=\begin{cases}f(w)&\text{if }i\in D,\\ g_{w,i}(z)&\text{if }i\notin D.\end{cases}
$$
This defines $f$ on $Y$, and $f$ is continuous on the open set $Y\setminus\{a_i:i\in D\}$. Indeed, the restriction of $f$ to a copy of $Z$ with index $i\notin D$ is continuous, and so is the restriction to a copy with index $i\in D$ without the point $a_i$. A neighbourhood of a vertex $w$ need only meet the copies at $w$ whose index lies in $D$, and there $f$ has the constant value $f(w)$.

Let $x\ne y$ be points of $C$ such that the depth of $y$ is at most that of $x$. Suppose first that $x=a_j$. Then $j\notin D$, and $y=a_k$ for some $k\ne j$ with $k\notin D$. Take $T=Z$, $t_j=p_Z$, $t_i=q_Z$ for $i\ne j$, and let each $g_{w,i}$ be constant with the value $t_i$. The set $f(C)$ is connected and contains $p_Z$ and $q_Z$, which is impossible in the totally disconnected space $Z$. Suppose now that $x=(v,j,u)$. Replace $D$ by $D\setminus\{j\}$, which also belongs to $\mathcal U$. Take $T=Z$ and $t_i=q_Z$ for all $i$, let $g_{v,j}$ be the identity, and let the other functions $g_{w,i}$ be constant with the value $q_Z$. Then $f(x)=u$, and by induction $f=q_Z$ at all vertices whose depth is at most that of $v$. The connected set $f(C)$ is a single point, so $f(y)=u\ne q_Z$. Hence $y$ is a child $(w,i,z)$. The depth of $w$ is at most that of $v$, so $f(w)=q_Z$, and therefore $i\notin D\setminus\{j\}$ and $g_{w,i}(z)=u$. This forces $(w,i)=(v,j)$ and $z=u$, that is, $y=x$, a contradiction.

*Biconnected.* The bouquet is the union of connected copies of $Y$ that share the points of $P\setminus\{p\}$, so it is connected. Let $y\in Y$. The fibre $\pi^{-1}(y)$ is $X$ if $y=p$, and it is a single point if $y\in P\setminus\{p\}$. If $y\notin P$, it has one point in each copy, and each of its points is isolated in it. So all fibres are totally disconnected if $X$ is. Let $X$ be totally disconnected, and let $C$ and $C'$ be connected subsets of the bouquet with more than one point. They are not contained in single fibres, so $\pi(C)$ and $\pi(C')$ are connected sets with more than one point. By the fact, $i$ can be chosen with $a_i\in\pi(C)\cap\pi(C')$ and $a_i\ne p$. Since $a_i$ is the only point of the bouquet with image $a_i$, it lies in $C\cap C'$. So the bouquet is not the union of two disjoint connected sets with more than one point.

*Countable dispersion sets.* A countable dispersion set of the bouquet would meet a copy of $Y$ in a countable dispersion set of this copy, and $Y$ [has none](../spaces/seq-uniform-bridge-tree/has-countable-dispersion-set.md).

*Category.* The map $\pi$ is open: the image of an open set $W$ is the union of the sets $c_x^{-1}(W)$, where $c_x$ maps $Y$ onto the copy with index $x$. Inverse images of nowhere dense sets under a continuous open map are nowhere dense. Since $Y$ is [meagre](../spaces/seq-uniform-bridge-tree/second-category.md), so is the bouquet. $\blacksquare$
