---
name: 'Countable images in $\Delta$-spaces'
kind: general
concerns: {properties: [second-countable, completely-baire, delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.countable_range
---
## Statement

Every continuous map from a [second countable](../properties/second-countable.md)
[completely Baire](../properties/completely-baire.md) space to a
[$\Delta$-space](../properties/delta-set-space.md) has countable image.

## Proof

*An open set with finite image.* First let $f:X\to Y$ be continuous, with $X$
nonempty, second countable and Baire and $Y$ a $\Delta$-space. Suppose every
nonempty open subset of $X$ has infinite image. For each member $B$ of a
countable base of nonempty open sets and each $n\in\mathbb N$, choose
$y_{B,n}\in f(B)$, all distinct. This is possible by enumerating the pairs
and avoiding the finitely many previous choices.

Set $g(y_{B,n})=n$ and put $g=0$ elsewhere. By the
[majorant criterion](delta-set-space-majorants.md), there is a map
$b:Y\to\mathbb N$ with $g\le b$ and each $\{y:b(y)\le n\}$ closed.
The closed sets $\{x:b(f(x))\le n\}$ cover $X$, so by the Baire property
one of them contains some $B$. But $b(y_{B,n+1})\ge n+1$, a contradiction.

*Countability of the whole image.* Now let $X$ be completely Baire.
The union $G$ of all basic open sets with countable image has countable
image. If $F=X\setminus G$ is nonempty, apply the first part to $f|_F$,
since $F$ is Baire and second countable. Some basic open set $B$ meets $F$
and has $f(B\cap F)$ finite. Then $f(B)\subseteq f(G)\cup f(B\cap F)$
is countable, forcing $B\subseteq G$. This contradiction gives $X=G$.
$\blacksquare$
