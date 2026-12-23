---
value: false
status: lean
lean: TopologyByExample.StrongUltrafilter.not_semiregularSpace_pathless
---
Let $X$ be the [strong ultrafilter topology](../strong-ultrafilter/index.md). It is [separable](../strong-ultrafilter/separable.md), so the ends of the edges of $P_G(X)$ form a countable set $S\subseteq X$. For an open set $U\subseteq X$ and $r>0$ let $T(U,r)$ be the [tube](../../theorems/pathless-graph-height.md) over $U$ with bound $r$.

Fix a free ultrafilter $F$ on $\mathbb N$. The set $U=\mathbb N\cup\{F\}$ is open in $X$. Suppose that $P_G(X)$ is semiregular. Then there is an open set $W\ni F$ in $P_G(X)$ such that the interior of $\overline W$ is contained in $T(U,1)$. Choose an open set $V\ni F$ in $X$ and $r>0$ with $T(V,r)\subseteq W$, and let $B=V\cap\mathbb N$. Since $B\in F$, the set $B$ is infinite.

*A free ultrafilter at which no edge ends.* Let $g\colon\mathbb N\to B$ be injective. For each free ultrafilter $K$ the sets $C\subseteq\mathbb N$ with $g^{-1}(C)\in K$ form a free ultrafilter that contains $B$. Different $K$ give different ultrafilters, since $g^{-1}(g(D))=D$ for all $D\subseteq\mathbb N$. There are [at least $\mathfrak c$ free ultrafilters on $\mathbb N$](../strong-ultrafilter/closed-discrete-continuum.md). So uncountably many free ultrafilters contain $B$, and there is one, $H$, with $B\in H$, $H\ne F$ and $H\notin S$.

*A contradiction.* The set $V'=V\cup\{H\}$ is open in $X$, because $B\in H$. Each neighbourhood of $H$ in $X$ contains a set $A\in H$, and $A\cap B\in H$ is not empty. So $H$ lies in the closure of $V$ in $X$, and hence in $\overline W$. No edge ends at $H$, so $T(V',r)=T(V,r)\cup\{H\}\subseteq\overline W$. Since $T(V',r)$ is open, it is contained in the interior of $\overline W$ and hence in $T(U,1)$. So $H\in U$, which is false. $\blacksquare$
