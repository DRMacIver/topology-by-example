---
value: false
status: lean
lean: TopologyByExample.IteratedBing.not_extremallyDisconnected
---
Define sets $P_n\subseteq X_n$ for $n\geq 1$ as follows. Let $P_1$ be the set of points of $X_1$ with an even number of elements, and let $P_{n+1}=\{y\in X_{n+1}:(0,P_n)\in y\}$. Put $U=\bigcup_{n\geq 1}P_n$ and $V=\bigcup_{n\geq 1}(X_n\setminus P_n)$. If $x\in X_n$ with $n\geq 1$, then every point of $X_{n+1}$ agreeing with $x$ on the single coordinate $(0,P_n)$ lies in $P_{n+1}$ exactly when $x\in P_n$. So $U$ and $V$ are disjoint open sets.

Let $x\in X_0$ and let $D\subseteq Q_0$ be finite. The set $y=\{(k,A)\in D:x\in A\}$ is a point of $X_1$ agreeing with $x$ on $D$. If $q\in Q_0\setminus D$, then $y\cup\{q\}$ agrees with $x$ on $D$ as well, and it has one element more. So one of the two points lies in $U$ and the other in $V$. Therefore $x\in\overline U\cap\overline V$. In an [extremally disconnected](../../properties/extremally-disconnected.md) space disjoint open sets have disjoint closures, so $X$ is not extremally disconnected. $\blacksquare$
