---
value: false
status: lean
lean: TopologyByExample.NovakLevels.not_baireSpace
---
For $n\in\mathbb N$ let $D_n=\{x\in E:\ell(x)\ge n\}$. If $x\in D_n$, then $N(x,\beta\mathbb N)\subseteq D_n$, so $D_n$ is open.

*The set $D_n$ is dense.* Let $U\subseteq E$ be open and let $x\in U$. There is a set $A\in x$ with $N(x,\widehat A)\subseteq U$, where $\widehat A$ is the set of ultrafilters that contain $A$. The set $A$ is infinite, since $x$ is not principal. Put $m=\max(n,\ell(x))$. Let $B$ consist of the principal ultrafilters of $m$ elements of $A$ and of countably infinitely many nonprincipal ultrafilters that contain $A$. These exist, because $A$ contains infinitely many pairwise disjoint infinite sets. Then $B=B_\alpha$ for some $\alpha<\kappa$, and $\ell(p_\alpha)=m$. The set $\widehat A$ is closed and contains $B$, so $p_\alpha\in\widehat A$. Hence $p_\alpha\in N(x,\widehat A)\cap D_n\subseteq U\cap D_n$.

No point has infinite level, so $\bigcap_nD_n=\emptyset$. As $E$ is not empty, it is not a Baire space. $\blacksquare$
