---
value: true
status: lean
lean: instance
---
Let $D_n$ be the set of all pairs whose members agree in the first $n$ coordinates. It is open, being the union of the sets $\Box Z$ for the cylinders $Z$ of length $n$. The intersection of the sets $D_n$ is empty.

*Points are closed.* For $s\ne t$ choose $z\in t\setminus s$. Then $\Box(C\setminus\{z\})$ is a neighbourhood of $s$ that does not contain $t$.

*The set $F_n=X\setminus D_n$ has no connected subset with more than one point.* Let $s,t\in F_n$ be different and choose $z\in t\setminus s$. Let $Q$ be an open and closed neighbourhood of $z$ that does not meet $s$. We show that $\{r\in F_n:r\cap Q=\emptyset\}$ and $\{r\in F_n:r\cap Q\ne\emptyset\}$ are open in $F_n$. They are disjoint and cover $F_n$, the first contains $s$ and the second contains $t$. The first is $F_n\cap\Box(C\setminus Q)$. For the second let $r=\{w,w'\}\in F_n$ with $w\in Q$, and let $Q'$ be the cylinder of length $n$ of $w'$. Then $r\in\Box(Q\cup Q')$. Let $r'\in F_n\cap\Box(Q\cup Q')$. If $r'$ did not meet $Q$, then $r'\subseteq Q'$ and $r'\in D_n$, which is false. So $F_n\cap\Box(Q\cup Q')$ is contained in the second set.

*Paths are constant.* Let $\gamma:[0,1]\to X$ be a path, and let $G$ be the open set of all parameters that have a neighbourhood on which $\gamma$ is constant. Suppose that $P=[0,1]\setminus G$ is not empty. It is closed, and it is the union of its closed subsets $P\cap\gamma^{-1}(F_n)$. By the Baire category theorem there are an $n$ and an interval $J$, open in $[0,1]$, with $\emptyset\ne P\cap J\subseteq\gamma^{-1}(F_n)$. Fix $p\in P\cap J$.

We show that $\gamma(t)\in F_n$ for all $t\in J$. This holds if $t\in P$. Otherwise let $I$ be the component of $G\cap J$ that contains $t$, and let $q$ be the endpoint of $I$ on the side of $p$. It lies between $t$ and $p$, so $q\in P\cap J$. The path is locally constant on the interval $I$, hence constant there. Points of $X$ are closed, so $\gamma(q)=\gamma(t)$ by continuity. Hence $\gamma(t)\in F_n$.

So $\gamma(J)$ is a connected subset of $F_n$, and $\gamma$ is constant on $J$. This contradicts $p\notin G$. Hence $G=[0,1]$, and $\gamma$ is constant. $\blacksquare$
