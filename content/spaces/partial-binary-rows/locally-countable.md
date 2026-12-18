---
value: false
status: lean
lean: TopologyByExample.SeparableLevels.not_locallyCountableSpace
---
## Proof

Let $z$ be an ordinary point at level $(1,0)$. Every neighbourhood of $z$ contains a basic open
set $B$ prescribing bits $p(i)$ on a finite set $F$ of coordinates. Choose $n$ such that no
coordinate of $F$ lies at level $k=(0,n+1)$. The bit of $z$ at every coordinate below its level
is $0$, so $p(i)=0$ for the coordinates $i\in F$ below $k$. Change the row $r_{0,n}$ at the
coordinates of $F$ above $k$ where it differs from $p$, and in addition at one coordinate $j$ of
level $(1,0)$ outside $F$. This gives a boundary point at level $k$ lying in $B$, and different
choices of $j$ among the $\mathfrak c$ reserved coordinates of that level give different points.
So $B$ is uncountable, and $z$ has no countable neighbourhood. $\blacksquare$
