---
name: Amalgam bouquet
arity: 1
lean: TopologyByExample.LiphamAmalgam.FinalOver {arg1}
notation: 'A({arg1})'
phrase: the amalgam bouquet over {arg1}
---
## Definition

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md) with its countable closed discrete core $K$. Fix $p\in Y\setminus K$ and call the points of $P=K\cup\{p\}$ the *ports*. The **amalgam bouquet** over $X$ has the underlying set
$$
X\sqcup K\sqcup\bigl(X\times(Y\setminus P)\bigr).
$$
For $x\in X$, the map $c_x$ from $Y$ to this set sends $p$ to $x$, fixes $K$, and sends every other $y$ to $(x,y)$. The topology is the final topology for the inclusion of $X$ and all the maps $c_x$: a set $S$ is open if $S\cap X$ is open in $X$ and $c_x^{-1}(S)$ is open in $Y$ for every $x\in X$.
