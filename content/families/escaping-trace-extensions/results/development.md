---
name: 'Developability and avoidance'
order: 29
status: lean
lean: TopologyByExample.EscapingTraces.Data.developable_iff
---
## Statement

The extension $Y$ is [developable](../../../properties/developable.md)
if and only if $X$ is developable and [avoidance](avoidance.md) holds.

## Proof

*Sufficiency.* Write $V_n(x)$ for a choice of an open neighbourhood
of each $x$ at level $n$ of a development and let $W_n(x)$ witness
avoidance. Let $\mathcal D_n$ consist of the $B\in\mathcal B$ such
that for each $m\le n$ some $x$ satisfies $B\subseteq V_m(x)\cap W_m(x)$.
Finite intersections of such neighbourhoods show that these families
cover $X$. Their stars at each point eventually lie inside any prescribed
neighbourhood there. Also, for each escaping $i$, no member of
$\mathcal D_n$ belongs to $p_i$ for all sufficiently large $n$.

Use the [first-parent construction](../../moore-trace-extensions/results/development.md)
for these decreasing families. Thus, after well ordering $\mathcal B$,
choose the cutoff for each $B\in\mathcal D_n$ at least $n$ and
large enough that its patch lies in $P(C,0)$ for the first
$C\in\mathcal D_m$ containing $B$ at each $m<n$.
The same cutoffs work here, since $B\subseteq C$ implies that
every ultrafilter containing $B$ contains $C$.
Add all tails $T(i,n)$ and all integer singletons to the level $n$ cover.

At $x\in X$ the first-parent argument gives stars inside every
prescribed patch, since tails and integer singletons miss $X$.
An integer $a$ has singleton star once $n>a$.
For each $z_i$ the star eventually consists just of $T(i,n)$, by
the avoidance property of the $\mathcal D_n$.

*Necessity.* Restrict a development of $Y$ to $X$.
At each level choose a patch around each $x\in X$ inside a
cover member through $x$. For any escaping $i$ there is a level
where the star of $z_i$ lies in $T(i,0)$. At this level no
chosen patch can contain $z_i$, since it would bring a point
of $X$ into that star. Their intersections with $X$ therefore
give the required avoiding neighbourhoods. $\blacksquare$
