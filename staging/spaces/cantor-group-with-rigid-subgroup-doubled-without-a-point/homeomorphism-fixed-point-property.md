---
value: false
status: lean
lean: TopologyByExample.RigidSplit.Punctured.not_fixedPoint
---
It suffices to find a homeomorphism of $S$ for which $b$ is the only fixed point.

Choose $g\in G\setminus\{0\}$ and let $T_g$ be the [translation](../cantor-group-with-rigid-subgroup-doubled/results/exchanges.md). It has no fixed point. Put $c=T_g(b)$. Let $t$ be an exchange of $b$ and $c$ as in the same theorem, with $U=V=S$ and $N=\{g\}$. Then every $y\in S\setminus\{b,c\}$ with $t(y)\ne y$ satisfies $\pi(t(y))=\pi(y)+a$ for some $a\ne g$.

*The homeomorphism $f=t\circ T_g$ has exactly the fixed points $b$ and $c$.* We have $f(b)=t(c)=b$ and $f(c)=t(b)=c$, because $T_g(c)=b$. Let $x\notin\{b,c\}$ and suppose that $f(x)=x$. Put $y=T_g(x)$. Then $y\notin\{b,c\}$ and $t(y)=x\neq y$. So $\pi(x)=\pi(y)+a=\pi(x)+g+a$ for some $a\neq g$, a contradiction.

*Removal of the fixed point $c$.* Choose $d\in S\setminus\{b,c\}$. Then $f(d)\ne d$ and $f(d)\neq c$. So there are disjoint neighbourhoods $U$ of $c$ and $V$ of $d$ that do not contain $b$ and satisfy
$$
f(U)\cap V=\varnothing,\qquad f(V)\cap U=\varnothing .
$$
Let $r$ be an exchange of $c$ and $d$ for $U$ and $V$, and put $h=r\circ f$. Then $h(b)=r(b)=b$. Let $h(x)=x$. If $r$ moves $f(x)$, then one of the points $f(x)$ and $r(f(x))=x$ belongs to $U$ and the other one to $V$. This is excluded by the choice of $U$ and $V$. So $r$ fixes $f(x)$, and $f(x)=x$. Hence $x\in\{b,c\}$. But
$h(c)=r(c)=d\neq c$. So $x=b$. $\blacksquare$
