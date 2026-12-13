---
name: A countable cover by constant and translation graphs
status: lean
lean: TopologyByExample.VanMill.countable_cover
order: 75
---
## Statement

For countable $A\subseteq H$ and continuous $f:H\setminus A\to H$, there
is a countable $S\subseteq H$ such that for each $x\in H\setminus A$ either
$f(x)\in S$ or $f(x)+x\in S$.

## Proof

Write $B$ for the graph in $G\times G$. Consider the three continuous
functions
$$
p(x,y)=x,\qquad q(x,y)=y,\qquad r(x,y)=y+x.
$$
It suffices to cover $B$ by countably many fibres of these functions.
Indeed, a fibre of $p$ meets the graph in at most one point, so it can be
replaced by a fibre of $q$. Discard unused fibres and collect the values
defining the remaining fibres of $q$ and $r$.

Suppose there is no such cover. Remove from $G\times G$ the union of
all open sets whose intersection with $B$ admits such a cover. Second
countability gives a countable subunion with the same union. The remaining
part of $B$ is nonempty, and every open set meeting it contains two points
of it separated by all three functions. Otherwise the three fibres through
one point would cover the remaining part there.

In a compatible complete metric choose open neighbourhoods of these two
points with disjoint closures and with disjoint images of their closures
under each of the three functions. Repeat inside each neighbourhood, keeping
the child closures inside their parent and their diameters at level $n$ below
$2^{-n}$. The branch limits form a compact Cantor set $C\subseteq\overline B$
on which $p,q,r$ are each injective.

Now $p[C]$ is uncountable and closed, so it meets $H\setminus A$ in
$\mathfrak c$ points. Above each such point the closure of $B$ contains
only the graph point, by continuity. Thus $C\cap B$ has size $\mathfrak c$.
But the [construction](construction.md) covers $B$ by fewer than $\mathfrak c$
fibres of $q$ and $r$, each meeting $C$ at most once. This is impossible.
$\blacksquare$
