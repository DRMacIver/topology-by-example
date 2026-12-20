---
name: Compact subsets of the tower
order: 3
status: lean
lean: TopologyByExample.ScottTower.countable_compact
---
## Statement

Every compact subset of the Scott tower of Cantor codes is countable.

## Proof

The union of the first $n+1$ levels is open by the
[cut test](cuts.md). Hence any compact set $K$ meets only finitely
many levels. If $K$ is uncountable, choose the highest index $n$
for which $K\cap X_n$ is uncountable. Let $T$ consist of the codes
in level $n$ above some member of $K$ from a higher level. The set
$T$ is countable, since each move to a centre, term or cut has
only countably many choices.

Partition level $n$ according to the first nonblank row after the
centre, putting fully cut codes in a separate part. Each point
of $X_n$ lies below at most one point of any given part, since
the position of the first surviving nonblank row determines the
cut. Take an uncountable set $B$ of codes from one part with
$(n,b)\in K$ for all $b\in B$ and $B\cap T=\emptyset$. Some
$x\in B$ is nonisolated in the ordinary Cantor topology on $B$
by second countability.

Let $D_i$ be the cylinder of codes agreeing with $x$ on the first
$i$ bits. Remove from the tower all points below some $(n,y)$ with
$y\in D_i$, and call the remaining upper set $V_i$. Its trace on
each level is open in the Cantor topology by the
[closed order graph](order.md) and compactness of $D_i$. Hence
$V_i$ is Scott open by the [cut test](cuts.md), since the cuts
converge to the fully cut code. Every point outside the principal
lower set of $(n,x)$ belongs to some $V_i$. Indeed, the codes in
level $n$ above such a point form a closed set missing $x$.

Let $W$ consist of the points in the first $n+1$ levels lying
below no $(n,b)$ with $b\in B\setminus\{x\}$. This upper set
contains the principal lower set of $(n,x)$ within those levels,
by uniqueness of a cut in the chosen part. It is open. To check
the cut test in level $n$, suppose every successive cut of a code
lies below a point of $B\setminus\{x\}$. These upper bounds must
all agree, since they lie above the original code. The common
bound also dominates the fully cut code by closedness of the
order graph. The test on the other levels is immediate.

The increasing open sets $W\cup V_i$ cover $K$, since no member
of $K$ from a higher level lies below $(n,x)$. But each misses
$(n,b)$ for $b\in (B\cap D_i)\setminus\{x\}$, a nonempty set
by the choice of $x$. This contradicts compactness. $\blacksquare$
