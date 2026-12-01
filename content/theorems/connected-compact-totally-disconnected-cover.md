---
name: Connected spaces with compact totally disconnected covers
kind: general
status: lean
lean: TopologyByExample.CompactAvoidance.subsingleton_of_preconnected_compact_cover
---
## Statement

Let $X$ be a connected normal Hausdorff space. If $X$ is the union of a sequence
of compact totally disconnected subsets, then $X$ has at most one point.

## Proof

Let $K_n$ be such a cover. Consider the complete metric space of bounded
continuous real functions on $X$, with the uniform metric. For each $n$, let
$G_n$ consist of the functions having no zero on $K_n$. Compactness makes
$G_n$ open: a nonvanishing continuous function has absolute value bounded
away from zero on a nonempty compact set. For an empty $K_n$, every function
belongs to $G_n$.

To prove density, fix a bounded continuous function $f$ and $\varepsilon>0$,
and put $d=\varepsilon/2$. The closed sets
$F=\{x:f(x)\le-d/2\}$ and $H=\{x:f(x)\ge d/2\}$ are disjoint.
The compact Hausdorff totally disconnected space $K_n$ has a clopen set
$C$ containing $F\cap K_n$ and disjoint from $H\cap K_n$.
The sets $F\cup C$ and $H\cup(K_n\setminus C)$ are disjoint and closed in $X$.
Urysohn's lemma gives a continuous function $u:X\to[0,1]$ taking the values
$0$ and $1$ on these two sets respectively. Thus $u$ is binary on $K_n$.

Set $g=f+d(2u-1)$. Its uniform distance from $f$ is at most $d<\varepsilon$.
At a point of $K_n$ where $u=0$, the equality $u|_H=1$ implies
$f<d/2$, so $g<0$. Where $u=1$, the equality $u|_F=0$ implies
$f>-d/2$, so $g>0$. Hence $g\in G_n$, proving density.

By the Baire category theorem, $\bigcap_nG_n$ is dense. If $a,b$ were
distinct points of $X$, Urysohn's lemma would give a bounded continuous
function with values $-1/2$ at $a$ and $1/2$ at $b$. Approximate it within
$1/4$ by a member of $\bigcap_nG_n$. The approximating function has opposite
signs at $a,b$, so connectedness gives a zero. But the cover by the $K_n$
excludes every zero, a contradiction. $\blacksquare$
