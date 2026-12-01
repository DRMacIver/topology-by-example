---
name: Real-convergent ultrafilters converge
status: lean
lean: TopologyByExample.RudinRealcompactification.le_nhds_ultrafilterLimit
references:
- source: simon-1971-rudin
  locator: Theorems 2–3, pp. 829–833
  note: Coordinate-cut argument; the starting ordinal bounds in this paper are larger.
---
## Statement

Let $\mathcal U$ be an ultrafilter on $Y$. If every continuous function $f:Y\to\mathbb R$ has a finite limit along $\mathcal U$, then $\mathcal U$ converges in $Y$.

## Proof

First, countable intersections of clopen members of $\mathcal U$ belong to $\mathcal U$. Otherwise, for clopen $A_j\in\mathcal U$, the complement of $\bigcap_j A_j$ also belongs to $\mathcal U$. On that complement, send a point to its first failing index. Extend the function by $0$ on $\bigcap_j A_j$. The P-space property makes this function locally constant. Along $\mathcal U$ its values exceed every fixed integer, contradicting its finite real limit.

For each coordinate $n$, let $t(n)$ be the least ordinal $a\leq\omega_n$ such that the clopen cut $\{x:x(n)\leq a\}$ belongs to $\mathcal U$. Such a cut exists at $\omega_n$. Minimality shows that $t(n)$ is a nonzero limit ordinal: any smaller bound is exceeded on a member of $\mathcal U$, and all coordinates of actual points have uncountable cofinality.

If $t(n)$ had countable cofinality, choose a cofinal sequence $a_j<t(n)$. Every cut $\{x:x(n)>a_j\}$ belongs to $\mathcal U$. Intersect these countably many clopen sets with $\{x:x(n)\leq t(n)\}$. Their intersection belongs to $\mathcal U$, so contains a point with $x(n)=t(n)$. This contradicts the uncountable cofinality of coordinates of points in $Y$. Hence $t\in Y$.

Every basic neighbourhood $(a,t]$ is the countable intersection of the clopen members $\{x:a(n)<x(n)\leq t(n)\}$ of $\mathcal U$. Therefore every neighbourhood of $t$ belongs to $\mathcal U$, proving convergence. $\blacksquare$
