---
value: true
status: lean
lean: TopologyByExample.IteratedBing.metacompactSpace
---
Let $\mathcal U$ be an open cover, and for each $x\in X$ choose $U_x\in\mathcal U$ containing $x$. For $x\in X_m$ define $C_x^n\subseteq X_n$ for $n\geq m$ by $C_x^m=\{x\}$ and
$$
C_x^{n+1}=\{y\in X_{n+1}\cap U_x:(0,C_x^n)\in y\}.
$$
Let $V_x=\bigcup_{n\geq m}C_x^n$. Then $x\in V_x\subseteq U_x$. The set $V_x$ is open: if $w\in C_x^n$, then $w\in U_x$, so there is a finite $D\subseteq Q_n$ such that $U_x$ contains the points of $X_{n+1}$ agreeing with $w$ on $D$, and those agreeing with $w$ on $D\cup\{(0,C_x^n)\}$ lie in $C_x^{n+1}$.

*If $x\neq x'$ are points of $X_m$ and $n\geq m$, then $C_x^n\neq C_{x'}^n$.* We show by induction on $n$ that some $w\in C_x^n$ is not in $C_{x'}^n$. For $n=m$ take $w=x$. Given such a $w$ for $n$, let $D$ be as above and let $y$ be the set of all $(k,A)\in D\cup\{(0,C_x^n)\}$ with $w\in A$. Then $y\in C_x^{n+1}$. Since $w\notin C_{x'}^n$, the coordinate $(0,C_{x'}^n)$ is not in $y$, so $y\notin C_{x'}^{n+1}$.

*The cover $\{V_x:x\in X\}$ is point-finite.* A point of $X_0$ lies in $V_x$ only when it equals $x$. Let $z\in X_{n+1}$ and $z\in V_x$ with $x\neq z$. Then $x\in X_m$ for some $m\leq n$, and $(0,C_x^n)\in z$. As $z$ is a finite set, there are finitely many possibilities for the pair $(m,C_x^n)$, and by the previous paragraph the pair determines $x$. So $z$ lies in $V_x$ for only finitely many $x$. $\blacksquare$
