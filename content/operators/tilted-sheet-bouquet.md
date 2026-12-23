---
name: Tilted sheet bouquet
arity: 1
lean: TopologyByExample.SheetBouquet.Final {arg1}
notation: 'S({arg1})'
phrase: the tilted sheet bouquet over {arg1}
---
## Definition

Let $Y$ be the [union of the rationally tilted sheets](../spaces/rationally-tilted-sheets/index.md) of the Knaster–Kuratowski fan. It has a [dispersion point](../spaces/rationally-tilted-sheets/has-dispersion-point.md) $a$. Fix a point $p\ne a$ and put $P=\{a,p\}$. The **tilted sheet bouquet** over a space $X$ has the underlying set of the [sharp tilted sheet bouquet](sharp-tilted-sheet-bouquet.md),
$$
X\sqcup\{a\}\sqcup\bigl(X\times(Y\setminus P)\bigr).
$$
For $x\in X$ let $c_x$ be the map of $Y$ into this set with $c_x(p)=x$, $c_x(a)=a$ and $c_x(y)=(x,y)$ for $y\notin P$. A subset $S$ is open if and only if $S\cap X$ is open in $X$ and $c_x^{-1}(S)$ is open in $Y$ for every $x\in X$.
