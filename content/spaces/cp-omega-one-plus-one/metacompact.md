---
value: true
status: lean
lean: TopologyByExample.CpOrdinal.metacompactSpace_pointwiseFunctionSpace
---
*Tests.* Let $g \in C_p([0, \omega_1])$ and $\varepsilon > 0$. The pairs $s \le t$ with $|g(s) - g(t)| \ge \varepsilon$ can all be separated by finitely many cuts: there is a finite set $F$ of points such that each such pair has some $i \in F$ with $s \le i < t$. Let $T(g, \varepsilon)$ be the open set of functions $f$ that are within $\varepsilon$ of $g$ at $0$ and at the points $i$ and $i + 1$ for $i \in F$. Every $f \in T(g, \varepsilon)$ controls the oscillation of $g$: for all $s \le t$ there are $u, v \in [s, t]$ with $|g(s) - g(t)| \le |f(u) - f(v)| + 4\varepsilon$.

*Refinement.* Let $\mathcal{A}$ be an open cover. [Every subspace is $\sigma$-metacompact](results/hereditarily-sigma-metacompact.md), so $\mathcal{A}$ has an open refinement $\bigcup_j \mathcal{V}_j$ with each $\mathcal{V}_j$ point-finite. The sets $U_n = \bigcup_{j \le n} \bigcup \mathcal{V}_j$ form an increasing open cover; let $r(g)$ be the least $n$ with $g \in U_n$. Put
$$W_n = U_n \cap \bigcup \{T(g, 1/(n+1)) : r(g) = n\},$$
an open subset of $U_n$ containing every $g$ with $r(g) = n$.

Each $f$ lies in only finitely many $W_n$. Otherwise there are $g_k$ with $r(g_k) \to \infty$ and $f \in T(g_k, \varepsilon_k)$, where $\varepsilon_k = 1/(r(g_k) + 1) \to 0$. The tests bound all the $g_k$ by a constant depending only on $f$, so along a nonprincipal ultrafilter the $g_k$ converge pointwise to a function $h$, and passing to the limit in the oscillation estimate gives $|h(s) - h(t)| \le \sup_{u, v \in [s, t]} |f(u) - f(v)|$, so $h$ is continuous. Then $h \in U_n$ for some $n$, and since $U_n$ is open, $g_k \in U_n$ for ultrafilter-many $k$, although $r(g_k) > n$ for all large $k$: a contradiction.

The sets $W_n \cap V$ with $j \le n$ and $V \in \mathcal{V}_j$ are open and refine $\mathcal{A}$. They cover the space, since each $g$ lies in $W_{r(g)} \subseteq U_{r(g)}$. A point lies in finitely many $W_n$, and for each such $n$ in finitely many members of $\mathcal{V}_0, \dots, \mathcal{V}_n$, so this refinement is point-finite. $\blacksquare$
