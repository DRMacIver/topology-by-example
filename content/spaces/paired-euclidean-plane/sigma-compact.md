---
value: false
status: lean
lean: TopologyByExample.PairedEuclideanPlane.not_sigmaCompactSpace
---
*Claim: if $K\subseteq X$ is compact, then the union $E$ of the points in $K$ is closed in $Z$.* Let $w\in Z\setminus E$. For each point $q=\{z,\sigma(z)\}$ of $K$ we have $w\ne z$ and $w\ne\sigma(z)$. So there is an open set $O_q\subseteq Z$ that contains $z$ and $\sigma(z)$ and whose closure does not contain $w$. Finitely many of the sets $O_q^*$ cover $K$, and then the corresponding sets $O_q$ cover $E$. Hence $w$ is not in the closure of $E$.

Suppose that $X$ is the union of compact sets $K_0,K_1,\dots$, and let $E_n$ be the union of the points in $K_n$. The plane is the union of the closed sets $E_n$. By the Baire category theorem some $E_n$ contains a nonempty open set $U$. If $V\subseteq Z$ is open and nonempty, there is a $z\in U$ with $\sigma(z)\in V$. Then $z\in E_n$, and therefore $\sigma(z)\in E_n$. So $E_n$ is dense. Since it is closed, $E_n=Z$ and $K_n=X$. Hence $X$ is compact. But $X$ is [Hausdorff](t2.md) and [not Urysohn](urysohn.md), and compact Hausdorff spaces are Urysohn, a contradiction. $\blacksquare$
