---
value: false
status: lean
lean: TopologyByExample.TamePieces.not_compactOpenHomeoGroup
---
We show that inversion is not continuous at the identity in the
[compact-open topology](../../glossary/compact-open-topology.md).

Let $e,e'\in W$ be different points, and choose a cylinder $K$ about $e'$ that contains neither $e$ nor $0$. It is compact in the topology
of $C$, and therefore compact in $W$. The homeomorphisms $h$ with $h^{-1}(K)\subseteq W\setminus\{e\}$ are those with $h(e)\notin K$.
We show that every neighbourhood of the identity contains a homeomorphism $h$ with $h(e)\in K$.

*Construction of $h$.* Let $F$ be a tame set and $n\in\mathbb N$, and let $M=[e]_n\setminus\{0\}$. Nonempty open sets of $C$ are uncountable and $F$ is
countable. So there are $z\in M\setminus F$ and $k\in K\setminus F$. In the proof that $W$ is
[strongly locally homogeneous](strongly-locally-homogeneous.md) we saw that two points of a set that is open in the
subspace topology are exchanged by a homeomorphism that fixes all points outside the set. Let $\sigma$ be
such a homeomorphism for the points $e,z$ and the set $M$, and let $\tau$ be one for the points $z,k$ and the set $W\setminus F$.
Put $h=\tau\circ\sigma$. Then $h(e)=k\in K$.

*The homeomorphism $h$ is close to the identity.* Let $L$ be compact and $U$ open with $L\subseteq U$. We
show that $h(L)\subseteq U$ if $F$ is large enough and $n$ is large enough. Finitely many such
conditions can then be satisfied at once, since finite unions of tame sets are tame. If $U$ is empty, then so is $L$. Otherwise
$F'=W\setminus U$ is tame, and we require $F'\subseteq F$. If $e\in U$, we require that $[e]_n$ is disjoint from $F'$.
If $e\notin U$, then $e\notin L$, and since [$L$ is closed in $C$](results/compact-sets.md) we can require that
$[e]_n$ is disjoint from $L$.

Let $x\in L$. Then $x\notin F'$. We claim that $\sigma(x)\notin F'$. If $x\notin M$, then $\sigma(x)=x$. If $x\in M$, then
$[e]_n$ meets $L$, so that $[e]_n$ is disjoint from $F'$, and $\sigma(x)\in M$. This proves the claim. The
homeomorphism $\tau$ fixes the points of $F$ and maps $W\setminus F$ onto itself. Since $F'\subseteq F$, it maps no point
outside $F'$ into $F'$. So $h(x)\notin F'$, which means $h(x)\in U$. $\blacksquare$
