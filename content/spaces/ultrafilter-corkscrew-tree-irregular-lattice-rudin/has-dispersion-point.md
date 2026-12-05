---
value: false
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_hasDispersionPoint
---
Let $p \in X$, and let $A(p) \subseteq X$ be the finite ancestor chain of $p$, consisting of $p$ together with its parent, grandparent, and so on down to stage $0$. Then $Y = X \setminus A(p)$ is a subset of $X \setminus \{p\}$, and $D = \{n \in \mathbb{N} : a_n \in Y\}$ is cofinite, hence belongs to $\mathcal{U}$ and is infinite.

Because $A(p)$ is upward-closed, for every $w \in Y$ the restriction of $c_w$ to $H_{\mathcal{U}} \setminus \{r_n : n \notin D\}$ lands inside $Y$. For any continuous function $f : Y \to \mathbb{R}$, the same level-by-level ultrafilter-limit argument shows that $f(w) = \lim_{n \to \mathcal{U}} f(a_n)$ for all $w \in Y$, where the limit is taken over $n \in D$. Thus $Y$ is strongly connected, hence connected, and contains infinitely many apexes. Therefore $X \setminus \{p\}$ is not totally disconnected, so $p$ is not a dispersion point. $\blacksquare$
