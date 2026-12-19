---
name: Density of R₁ spaces of countable spread
kind: implication
hypotheses: [r1, countable-spread]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.r1
---
## Statement

Every [R₁](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) has
[density at most the continuum](../properties/density-at-most-c.md).

## Proof

We use a covering observation twice. Given a subset $S$ of $X$ and an
open neighbourhood $V_y$ of each $y\in S$, there is a countable
$C\subseteq S$ with
$$S\subseteq\overline C\cup\bigcup_{y\in C}V_y.$$
Otherwise we could choose points for $\omega_1$ steps, each outside the
closure of its predecessors and outside their assigned neighbourhoods.
The resulting uncountable set would be discrete. Each point is isolated
in it by its assigned neighbourhood minus the closure of its predecessors.

Fix $x$. For each $y$ distinguishable from $x$ take disjoint open
neighbourhoods $V_y$ of $y$ and $W_y$ of $x$. Apply the observation
to these $y$ and $V_y$, obtaining a countable set $C_x$. Adjoin $x$
to $C_x$, put $W_x=X$ and enumerate the $W_y$ for $y\in C_x$ as
$U_0(x),U_1(x),\ldots$, repeating sets as needed. Their intersection lies in $\overline{C_x}$,
since points indistinguishable from $x$ are already in $\overline{\{x\}}$.

Assume $X$ is nonempty. Starting with one point, build a set $H$ in
$\omega_1$ stages. For each point $x$ already chosen, add $C_x$. For
every sequence $(x_n)$ of points already chosen and every sequence
$(i_n)$ of natural numbers, add one point outside
$$\overline{\{x_n:n\in\mathbb N\}}\cup\bigcup_n U_{i_n}(x_n)$$
if such a point exists. Take unions at limits. Since
$\mathfrak c^{\aleph_0}=\mathfrak c$, each stage and the whole union
have size at most $\mathfrak c$. Every sequence from $H$ occurs within
one stage, so both closure requirements hold in $H$.

If $p\notin\overline H$, each $x\in H$ has a listed neighbourhood
$U_{i(x)}(x)$ missing $p$. Apply the covering observation to $H$ with
these neighbourhoods. Enumerate the resulting countable set by $(x_n)$,
adding the starting point if necessary. The displayed union for
$i_n=i(x_n)$ covers $H$ and misses $p$. The construction places a point
of $H$ outside that union, a contradiction. Thus $H$ is dense. $\blacksquare$
