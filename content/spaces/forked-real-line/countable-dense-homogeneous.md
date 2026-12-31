---
value: false
status: lean
lean: TopologyByExample.ForkedRealLine.not_countableDenseHomogeneousSpace
---
Call two distinct points $x, y \in X$ *inseparable by open sets* if every pair of open neighbourhoods of $x$ and $y$ intersects. This property is preserved by self-homeomorphisms, holds for the pair $(s_0(0), s_1(0))$, and forces $c(x) = c(y) = 0$ (distinct coordinates are separated by preimages of disjoint open sets in $\mathbb{R}$; negative equal coordinates represent the same point; positive equal coordinates on distinct sheets are separated by $s_0(\mathbb{R}) \cap c^{-1}((0, \infty))$ and $s_1(\mathbb{R}) \cap c^{-1}((0, \infty))$).

Let $D_1 = s_0(\mathbb{Q}) \cup s_1(\mathbb{Q})$ and $D_2 = \{x \in D_1 : c(x) \neq 0\}$. Both sets are countable and dense in $X$: any nonempty open $U \subseteq X$ contains a point $s_b(t)$, so $s_b^{-1}(U)$ is a nonempty open subset of $\mathbb{R}$ and therefore contains a nonzero rational $q$, giving $s_b(q) \in U \cap D_2$ (and $D_2 \subseteq D_1$). Any self-homeomorphism $f$ of $X$ must carry $s_0(0) \in D_1$ to a point with coordinate $0$, so $f(s_0(0)) \notin D_2$. Hence no self-homeomorphism maps $D_1$ onto $D_2$. $\blacksquare$
