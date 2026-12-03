---
name: Compact subsets are finite
status: lean
lean: TopologyByExample.NovakSpace.finite_of_isCompact
---
## Statement

Every compact subset of $X$ is finite.

## Proof

Let $K \subseteq X$ be compact. Since $\beta\mathbb{N}$ is Hausdorff, $K$ is closed in $\beta\mathbb{N}$, and because $f$ is a homeomorphism of $\beta\mathbb{N}$, its image $f(K)$ is also closed in $\beta\mathbb{N}$.

Suppose for contradiction that $K$ is infinite. Then $f(K)$ is infinite, so we may choose a countably infinite subset $B \subseteq f(K)$. By construction of $P$, there is a point $p \in P \cap \overline{B}$ (closure in $\beta\mathbb{N}$). Since $f(K)$ is closed in $\beta\mathbb{N}$, we have $p \in f(K)$, so $p = f(q)$ for some $q \in K$. Because $p \in P$ is nonprincipal and $f$ maps $D$ onto $D$, the point $q = f(p)$ is also nonprincipal; since $q \in K \subseteq D \cup P$, it follows that $q \in P$. Thus $p = f(q) \in P \cap f(P)$, contradicting $P \cap f(P) = \emptyset$. $\blacksquare$
