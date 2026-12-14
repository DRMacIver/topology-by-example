---
name: Homogeneous totally separated spaces with a compact-open topological homeomorphism group are locally compact
kind: implication
hypotheses: [totally-separated, homogeneous, compact-open-homeo-group]
conclusion: locally-compact
status: lean
lean: TopologyByExample.HomeoGroups.locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [totally separated](../properties/totally-separated.md)
space with a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
is [locally compact](../properties/locally-compact.md).

## Proof

The empty space is locally compact, so let the space $X$ be nonempty and suppose it is not locally compact. Then no compact set contains a nonempty open set: otherwise some point, and by homogeneity every point, would have a compact neighbourhood, and a Hausdorff space with this property is locally compact. Hence for every compact $K$ and nonempty open $V$ there is a point of $V$ outside $K$, and by homogeneity it is the image of any given point under some homeomorphism.

*Avoiding compact sets.* If $K$ is compact and $a \notin K$, some clopen set contains $a$ and misses $K$: each point of $K$ lies in a clopen set missing $a$, finitely many of these cover $K$, and the complement of their union will do.

*Controlled swaps.* Let $K$ be compact, $V$ open, $a \ne b$ points of $V$ with $b \notin K$, and $e$ a homeomorphism with $e(a) = b$. Then there is a homeomorphism $f$ with $f(a) = b$ and $a \notin f(K)$, such that each $z \in K$ is either fixed by $f$ or satisfies $z, f(z) \in V$. Indeed, take a clopen $P$ containing $a$ but not $b$. The set $L = (K \setminus (V \cap e^{-1}(V))) \cup e^{-1}(K)$ is compact and does not contain $a$, so a clopen $Q \ni a$ misses $L$. The clopen set $A = P \cap e^{-1}(X \setminus P) \cap Q$ contains $a$, and $e(A)$ is disjoint from $A$. Let $f$ be $e$ on $A$, $e^{-1}$ on $e(A)$ and the identity elsewhere. A point $z \in K$ lying in $A$ is outside $L$, so $z, e(z) \in V$; a point $z \in K$ outside $A$ is not in $e(A)$, since $e^{-1}(z) \in L$ misses $Q$, so $f(z) = z$. Finally $f(z) = a$ with $z \in K$ is impossible: for $z \in A$ it would put $a = e(z)$ in $e(A)$, and for $z \notin A$ it would give $z = a \in A$.

*Discontinuity of inversion.* Suppose inversion is continuous in the compact-open topology. Fix $x$, a point $z \ne x$ and disjoint open sets $U \ni x$ and $W \ni z$. The homeomorphisms $h$ with $h^{-1}(x) \in U$ form a neighbourhood of the identity, so they include all $h$ with $h(K_i) \subseteq V_i$ for finitely many compact $K_i$ and open $V_i \supseteq K_i$. Put $K = \bigcup_i K_i$ and let $V$ be the intersection of the $V_i$ with $x \in K_i$ and the complements of the $K_i$ with $x \notin K_i$. Then every homeomorphism $h$ such that each $a \in K$ is fixed or has $a, h(a) \in V$ satisfies $h(K_i) \subseteq V_i$ for all $i$, so $h^{-1}(x) \in U$.

Choose $y \in V$ outside $K \cup \{x\}$ and a homeomorphism $\tau$ with $\tau(x) = y$, and let $f$ be the controlled swap for $K$, $V$, $x$, $y$ and $\tau$; it passes the test above, and $x \notin f(K)$. Choose $w \in W$ outside $K \cup \{f^{-1}(x)\}$ and a homeomorphism $\sigma$ with $\sigma(x) = w$. Apply the controlled swap to the compact set $f(K)$, the open set $X \setminus f(K)$, the points $f(w)$ and $x$, and the homeomorphism $\sigma^{-1} \circ f^{-1}$: this gives $g$ with $g(f(w)) = x$ fixing every point of $f(K)$. Then $g \circ f$ agrees with $f$ on $K$, so it passes the test and $(g \circ f)^{-1}(x) \in U$. But $(g \circ f)^{-1}(x) = f^{-1}(f(w)) = w \in W$, a contradiction. $\blacksquare$
