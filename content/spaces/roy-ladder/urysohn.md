---
value: true
status: lean
lean: instance
---
For an index $e$ let $r_e\colon Y\to X$ be the map with $r_e(s,x)=x$ if $s$ extends $e$, and $r_e(s,x)=b$ otherwise. Here every index extends itself.

*The maps $r_e$ are continuous for the auxiliary topology.* Let $O\subseteq X$ be open and $(s,x)\in r_e^{-1}(O)$. If $s$ extends $e$, then so do all indices $s^\frown(o,n)$, and the condition holds with $V=O$. If $s$ does not extend $e$, then $b\in O$, and for each $o$ there is at most one $n$ for which $s^\frown(o,n)$ extends $e$. So the condition holds with $V=X$.

*The maps $r_e$ are continuous on $Y$.* The space $X$ is [semiregular](../roy-lattice-upper/semiregular.md). So it suffices to show that $r_e^{-1}(V)$ is regular open in the auxiliary topology for each regular open set $V\subseteq X$. Let $G$ be the interior of the closure of $r_e^{-1}(V)$ in the auxiliary topology. Then $r_e(G)\subseteq\overline V$. Let $(s,x)\in G$.

* Suppose that $s$ extends $e$. Since $G$ is open, there are a neighbourhood $W$ of $x$ in $X$ and some $n$ such that $(s^\frown(*,n),y)\in G$ for all $y\in W$. So $W\subseteq\overline V$. Hence $x\in\operatorname{int}\overline V=V$, and $(s,x)\in r_e^{-1}(V)$. This case includes the point $p=(e,b)$.
* Suppose that $s$ does not extend $e$ and that $x\ne b$. The set of all $(t,y)$ such that $t$ does not extend $e$ and $y\ne b$ is open in the auxiliary topology. It contains $(s,x)$, so it meets $r_e^{-1}(V)$. The map $r_e$ has the constant value $b$ on this set. So $b\in V$, and $(s,x)\in r_e^{-1}(V)$.

*The maps $r_e$ separate the points of $Y$.* Let $(s,x)$ and $(t,y)$ be distinct points. If $x\ne y$, they are separated by $r_\varnothing$, where $\varnothing$ is the empty index. If $x=y$, then $x\ne b$ and $s\ne t$. One of the two indices does not extend the other, say $t$ does not extend $s$. Then $r_s(s,x)=x$ and $r_s(t,y)=b$.

The space $X$ is [Urysohn](../roy-lattice-upper/urysohn.md). Let $y$ and $z$ be distinct points of $Y$, and choose $e$ with $r_e(y)\ne r_e(z)$. Then $r_e(y)$ and $r_e(z)$ have open neighbourhoods with disjoint closures, and the preimages of these neighbourhoods under $r_e$ are open neighbourhoods of $y$ and $z$ with disjoint closures. $\blacksquare$
