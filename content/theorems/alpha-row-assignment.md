---
name: 'A test for cofinite row ideals by assigning one bound to each member'
kind: general
status: lean
lean: TopologyByExample.Alpha.RowGraphs.assigned_iff
---
## Statement

For $B\subseteq\mathcal P(\mathbb N)$ consider an assignment of a
function $g_E:\mathbb N\to\mathbb N$ to each $E\in B$. For
$f:\mathbb N\to\mathbb N$ put
$$
 \mathcal V_f=\bigl\{\{n\in E\mid g_E(n)<f(n)\}\mid E\in B\bigr\}.
$$
There is an assignment with
$\mathcal V_f^{\perp\perp}\subseteq B$ for every $f$ if and only
if $B=\mathcal B(F)$ for some $F\subseteq\mathbb N^{\mathbb N}$.
Here $\perp$ denotes [orthogonality](transversal-single-ideal.md)
and $\mathcal B(F)$ is the [family of bounded restrictions](alpha-row-restrictions.md).

## Proof

*From the assignment to a family of functions.* Take
$$
 F=\{h\in\mathbb N^{\mathbb N}\mid
 \forall E\in B,\ \{n\in E\mid g_E(n)<h(n)\}\text{ is finite}\}.
$$
Each $g_E$ bounds $F$ eventually on $E$. If $X\notin B$, let
$f$ be any proposed bound on $X$. Since
$X\notin\mathcal V_{f+1}^{\perp\perp}$, there is an infinite
$Z\subseteq X$ in $\mathcal V_{f+1}^\perp$. The function $h$
equal to $f+1$ on $Z$ and zero elsewhere lies in $F$, since for
each $E$ its violations are the intersection of $Z$ with the
corresponding member of $\mathcal V_{f+1}$. It exceeds $f$ on
all of $Z$, proving $X\notin\mathcal B(F)$.

*From bounded restrictions to the assignment.* For each
$E\in\mathcal B(F)$ choose an eventual bound $g_E$ on $E$.
Fix $f$ and let $X\in\mathcal V_f^{\perp\perp}$. For every
$h\in F$ put $A=\{n\mid f(n)<h(n)\}$. For each $E\in B$,
$$
 A\cap\{n\in E\mid g_E(n)<f(n)\}
 \subseteq \{n\in E\mid g_E(n)<h(n)\}.
$$
The right side is finite. Hence $A\in\mathcal V_f^\perp$ and
$A$ meets $X$ finitely. The function $f$ itself bounds $F$
eventually on $X$, as required. $\blacksquare$
