---
name: Compact subsets are finite
status: lean
lean: TopologyByExample.NovakSpace.finite_of_isCompact
---
## Statement

Every compact subset of $X$ is finite.

## Proof

Let $K\subseteq X$ be compact. It is closed in $\beta\mathbb N$.
If $K$ were infinite, choose a countably infinite subset $B$ of $f(K)$.
The construction gives $p\in P\cap\overline B$, and closedness of $f(K)$
gives $p=f(q)$ for some $q\in K$. Since $p$ is nonprincipal, so is $q$;
thus $q\in P$. This contradicts $P\cap f(P)=\emptyset$. $\blacksquare$
