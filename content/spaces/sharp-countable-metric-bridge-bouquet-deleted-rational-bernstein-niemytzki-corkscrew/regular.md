---
value: true
status: lean
lean: TopologyByExample.LiphamSharp.CountableRatCorkscrew.regularSpace
---
## Proof

Let $W$ be an open set containing $x$. We find a closed neighbourhood of $x$ inside $W$. The space $Y$ is metrizable, and the fibre $B$ is [regular](../deleted-rational-bernstein-niemytzki-corkscrew/regular.md).

*Case $x=(b,y)$ with $y\notin P$.* Take a closed neighbourhood $K$ of $y$ in $Y$ inside $c_b^{-1}(W)\setminus P$. Then $c_b(K)$ is a neighbourhood of $x$ inside $W$. It is closed: $c_d^{-1}(c_b(K))$ is $K$ or empty, and the second and third conditions for $X\setminus c_b(K)$ hold with $U=Y\setminus K$, which contains $P$, and $V=B$.

*Case $x=q$, an apex other than $p_0$.* Choose $U$ as in the third condition for $W$, and a closed neighbourhood $K\subseteq U$ of $q$ that meets $P$ only in $q$. The set $N=\bigcup_{d\in B}c_d(K)$ is a neighbourhood of $q$ inside $W$. It is closed: $c_d^{-1}(N)=K$ for every $d$, and the second and third conditions for $X\setminus N$ hold with $Y\setminus K$ in place of $U$.

*Case $x=b\in B$.* Choose $U$ and $V$ as in the second condition for $W$, a closed neighbourhood $C\subseteq V$ of $b$ in $B$, and a closed neighbourhood $K\subseteq U$ of $p_0$ that meets $P$ only in $p_0$. The set $N=\bigcup_{d\in C}c_d(K)$ is a neighbourhood of $b$ inside $W$, and $N\cap B=C$. It is closed: $c_d^{-1}(N)$ is $K$ or empty; at a point of $B\setminus C$ the second condition for $X\setminus N$ holds with $U=Y$ and $V=B\setminus C$; at an apex the third holds with $U=Y\setminus K$. $\blacksquare$
