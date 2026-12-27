---
name: Relative approximate lifting through a walk
kind: general
concerns: {properties: [compact, t2, connected]}
status: lean
lean: TopologyByExample.OpenProblems.Resolved.Walks.exists_lift
---
## Statement

Let $X$ be compact Hausdorff, with any two intersecting subcontinua
nested. Suppose $w:[0,M]\to[0,N]$ is a
[walk](walks-between-interval-charts.md), $f:X\to[0,N]$ is continuous,
and $C\subseteq X$ is a subcontinuum. Suppose $\pi:C\to[0,M]$
is continuous with $w\pi=f|_C$ and $0\in\pi(C)$. For every
$\varepsilon>0$ there is a continuous $h:X\to[0,M]$ extending
$\pi$ with $|wh-f|\le\varepsilon$.

## Proof

*Three closed sets.* In any closed subspace $Y$ of $X$, let
$D,E$ be closed with disjoint open neighbourhoods $U,V$. We claim
there is a closed cover $Y_0,Y_1,Y_2$ with
$$
D\subseteq Y_0,\quad E\subseteq Y_2,\quad
Y_0\cap Y_1\subseteq V,\quad Y_1\cap Y_2\subseteq U,\quad
Y_0\cap Y_2=\varnothing.
$$
In a compact Hausdorff space, two closed sets with no component
meeting both are separated by a clopen set, by compactness and the
description of components as intersections of clopen neighbourhoods.
In particular the union $L$ of components of $Y\setminus U$ meeting
$E$ is closed. No component of $Y\setminus V$ meeting $D$ meets
$L$. Otherwise the two intersecting components would be nested,
although one meets $U$ and the other meets $V$.

Choose a clopen subset of $Y\setminus V$ containing $D$ and
missing $L$, then a clopen subset of $Y\setminus U$ containing $E$
and missing the first subset. By normality thicken them to open
sets in $Y$ with disjoint closures, each closure still avoiding
the complement of the original clopen set in its respective closed
subspace. The two closures and the complement of the two open sets
give the desired cover, with this complement in the middle.

*One fold.* Suppose $w$ runs from $0$ up to $p$, down to $a$,
then up to $N$, with $0<a<p<N$. Choose $0<c<a<p<d<N$.
On $\{f\le c\}\cup\{f\ge d\}$ there is a unique exact lift,
agreeing with $\pi$ wherever both are defined. Extend these
prescriptions and $\pi$ to a continuous interval-valued map $g$
on $X$ by Tietze's theorem.

In the closed band $c\le f\le d$, every component meeting $C$
is contained in $C$, since $C$ reaches the level zero. Choose
a relatively clopen part of the band containing its intersection
with $C$ and missing $\{|wg-f|\ge\varepsilon\}$. Use $g$ there
and outside the band.

On the remaining closed part of the band apply the cover above
with $D=\{f\le a\}$, $E=\{f\ge p\}$, $U=\{f<a+\eta\}$ and
$V=\{f>p-\eta\}$ for $0<\eta\le\varepsilon$ and $4\eta<p-a$.
On $Y_0,Y_1,Y_2$ use the first, second and third inverse branches
of $w$, respectively. Each is defined on the corresponding range
of $f$ by the cover conditions. Before applying the branches,
flatten $f$ to $p$ within $\eta$ of $p$ on the first two pieces
and to $a$ within $\eta$ of $a$ on the last two. Interpolate
linearly back to the identity at distance $2\eta$. This changes
values by at most $\eta$. The branches agree on overlaps and the
outer branches still match $g$ at levels $c,d$. Closed pasting
gives the lift.

*Successive folds.* Unless $w$ is the identity, take consecutive
turns at minimum separation $s$. The straight pieces immediately
before and after them have length at least $s$. At an outer end
this follows from strict avoidance of the endpoint values in the
interior. Thus the walk traverses a segment of length $s$ three
times, reversing twice. Replacing these by one traversal gives a
shorter walk $w'$ and $w=w'\circ F$, where $F$ has one fold and
runs from $0$ to $M-2s$. Its two turning heights are strictly
interior, again by endpoint avoidance. Inductively lift $f$
through $w'$ with error $\varepsilon/2$, prescribing $F\pi$
on $C$. Lift the result through $F$ with error $\varepsilon/2$,
prescribing $\pi$. Since $w'$ is $1$-Lipschitz, the errors add.
$\blacksquare$
