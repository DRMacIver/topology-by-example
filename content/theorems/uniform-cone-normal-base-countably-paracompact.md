---
name: Normal uniform-height cones have countably paracompact bases
kind: transfer
operator: uniform-cone
clauses:
  - [~result.normal, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.UniformCone.countablyParacompactSpace_of_normalSpace
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.UniformCone.countablyParacompactSpace_of_normalSpace"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over $X$ is [normal](../properties/normal.md), then
$X$ is [countably paracompact](../properties/countably-paracompact.md).

## Proof

The points of height at least $\tfrac12$ form a closed subspace of the cone homeomorphic to
$X\times[\tfrac12,1]$, and hence to $X\times[0,1]$. A closed subspace of a normal space is normal, so
$X\times[0,1]$ is normal.

Let $F_0\supseteq F_1\supseteq\dots$ be closed subsets of $X$ with empty intersection. Put
$t_n=1/(n+1)$ and
$$A=\bigcup_n F_n\times\{t_n\},\qquad B=X\times\{0\}.$$
The set $A$ is closed. Indeed, near a point of positive second coordinate only finitely many of the sets
$F_n\times\{t_n\}$ matter. If $(x,0)$ is given, then $x\notin F_n$ for some $n$, and
$(X\setminus F_n)\times[0,t_n)$ is a neighbourhood of $(x,0)$ missing $A$. The sets $A$ and $B$ are
disjoint, so there is an open set $U\supseteq A$ whose closure misses $B$. Let
$G_n=\{x:(x,t_n)\in U\}$. Then $G_n$ is open and contains $F_n$. If $x$ were in $\overline{G_n}$ for every
$n$, then $(x,t_n)\in\overline U$ for every $n$, so $(x,0)\in\overline U$, which is impossible. Thus
$\bigcap_n\overline{G_n}=\varnothing$.

Now let $\{U_n:n\in\mathbb N\}$ be a countable open cover of $X$. Apply the above to
$F_n=X\setminus(U_0\cup\dots\cup U_n)$. Replacing $G_n$ by $G_0\cap\dots\cap G_n$, we may assume that the
sets $G_n$ decrease. The sets $V_0=U_0$ and $V_n=U_n\cap G_{n-1}$ for $n\geq1$ are open. They cover $X$: if
$n$ is least with $x\in U_n$ and $n\geq1$, then $x\in F_{n-1}\subseteq G_{n-1}$. A point outside
$\overline{G_n}$ has the neighbourhood $X\setminus\overline{G_n}$, which misses $V_m$ for all $m>n$. So
$\{V_n\}$ is a locally finite open refinement. $\blacksquare$
