---
name: Loose amalgam bouquet
arity: 1
lean: TopologyByExample.LiphamAmalgam.LooseOver {arg1}
notation: 'A^{\flat}({arg1})'
phrase: the loose amalgam bouquet over {arg1}
---
## Definition

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md) with its countable closed discrete core $K$. Fix $p\in Y\setminus K$ and $k_1\in K$, and call the points of $P=K\cup\{p\}$ the *ports*. The **loose amalgam bouquet** over $X$ has the underlying set of the [sharp amalgam bouquet](sharp-amalgam-bouquet.md),
$$
X\sqcup K\sqcup\bigl(X\times(Y\setminus P)\bigr),
$$
and the same neighbourhoods at every point except $k_1$. The basic neighbourhoods of $k_1$ are the stars
$$
\{k_1\}\cup\bigcup_{x\in X}\{x\}\times(U_x\setminus P),
$$
where the sets $U_x\ni k_1$ are open in $Y$ with $U_x\cap P=\{k_1\}$ and are chosen independently for the points $x\in X$.
