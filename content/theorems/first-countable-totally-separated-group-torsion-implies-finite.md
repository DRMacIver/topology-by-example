---
name: First-countable totally separated topological groups with a torsion homeomorphism group are finite
kind: implication
hypotheses: [first-countable, totally-separated, admits-topological-group-structure, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_admitsTopologicalGroupStructure_firstCountable_totallySeparated_torsion
---
## Statement

Every [first-countable](../properties/first-countable.md)
[totally separated](../properties/totally-separated.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
and has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is
[finite](../properties/finite.md).

## Proof

Fix a compatible group structure on the space $G$. A discrete space with a torsion homeomorphism group is [finite](discrete-torsion-homeo-implies-finite.md), so it suffices to show that $G$ is discrete. Suppose not; by homogeneity no point is isolated. The *displacement* of a map $f \colon G \to G$ at $x$ is $f(x)x^{-1}$.

*Claim 1. If $p$ lies in a clopen set $U$ and $V$ is a neighbourhood of the identity, there is a homeomorphism $k$ with $k(p) \ne p$, fixing every point outside $U$, with all displacements in $V$.* Since $p$ is not isolated, there is $q \in U$, $q \ne p$, with $qp^{-1} \in V$ and $pq^{-1} \in V$. Let $\tau$ be left multiplication by $qp^{-1}$, so $\tau(p) = q$, and take a clopen $A$ containing $p$ but not $q$. The clopen set $B = U \cap A \cap \tau^{-1}(U \setminus A)$ contains $p$, and $\tau(B) \subseteq U \setminus A$ is disjoint from $B$. Let $k$ be $\tau$ on $B$, $\tau^{-1}$ on $\tau(B)$ and the identity elsewhere; it is a homeomorphism, since $B$ and $\tau(B)$ are disjoint clopen sets. Its displacements are $qp^{-1}$ on $B$, $pq^{-1}$ on $\tau(B)$ and the identity elsewhere.

*Claim 2. Under the same hypotheses, for each $n$ there is a homeomorphism $f$ fixing every point outside $U$, with all displacements in $V$, such that $f^i(p) \ne p$ for $1 \le i \le n$.* By induction on $n$, the case $n = 0$ being the identity. Choose a neighbourhood $W$ of the identity with $WW \subseteq V$, and let $f$ be given for $n$ and $W$. If $f^{n+1}(p) \ne p$ we are done. Otherwise the points $f^i(p)$, $1 \le i \le n$, differ from $p$, so a clopen $B \subseteq U$ contains $p$ and none of them. Claim 1 gives $k$ for $B$ and $W$, and $k \circ f$ has displacements $k(f(x))f(x)^{-1} \cdot f(x)x^{-1} \in WW \subseteq V$. It agrees with $f$ along $f(p), \dots, f^n(p)$, which lie outside $B$, so $(k \circ f)^i(p) = f^i(p) \ne p$ for $1 \le i \le n$, and $(k \circ f)^{n+1}(p) = k(p) \ne p$.

*The homeomorphism.* Since $G$ is totally separated and not discrete, there are clopen neighbourhoods $G = W_0 \supseteq W_1 \supseteq \cdots$ of the identity with each $U_n = W_n \setminus W_{n+1}$ nonempty: given $W_n$, take a point $q \ne 1$ of $W_n$ and a clopen set containing $1$ but not $q$. The sets $U_n$ are pairwise disjoint and clopen. Let $(B_n)$ be a decreasing neighbourhood base at the identity, choose $p_n \in U_n$, and let $f_n$ be given by Claim 2 for $p_n$, $U_n$, $n$ and $B_n$. Let $g$ be $f_n$ on each $U_n$ and the identity elsewhere; it is a bijection whose inverse is $f_n^{-1}$ on each $U_n$ and the identity elsewhere, and the displacements of $f_n^{-1}$ lie in $B_n^{-1}$. Both maps are continuous on each clopen $U_n$. At a point $x$ outside every $U_n$, let $V$ be a neighbourhood of the identity; the displacements of $f_n$ and of $f_n^{-1}$ lie in $V$ for all large $n$, and $x$ has a neighbourhood missing the finitely many remaining sets $U_n$, on which the displacements of $g$ and $g^{-1}$ lie in $V$. So $g(y)y^{-1} \to 1$ as $y \to x$, and $g(y) \to x = g(x)$; the same holds for $g^{-1}$. So $g$ is a homeomorphism. If $g^m$ were the identity with $m \ge 1$, then $p_m = g^m(p_m) = f_m^m(p_m)$, contradicting Claim 2. $\blacksquare$
