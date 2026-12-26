---
name: "Pulling the D-space property back along a closed map"
kind: general
concerns:
  properties: [van-douwen-d-space]
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_perfect
references:
  - source: gruenhage-2011-d-spaces
    locator: '§7, Theorem 7.1'
    note: 'Closed images and perfect preimages, attributed to Borges and Wehrly.'
---
## Statement

Suppose $f:X\to Y$ is continuous and closed and each fibre is compact
and $T_1$ in its subspace topology. If $Y$ is a
[D-space](../properties/van-douwen-d-space.md), so is $X$.

## Proof

Let $N$ assign an open neighbourhood to each point of $X$. For each
$y$ choose a finite subset $K_y$ of its fibre whose assigned sets cover
the fibre. Write $U_y=\bigcup_{x\in K_y}N(x)$ and put
$$
V_y=Y\setminus f(X\setminus U_y).
$$
Then $V_y$ is an open neighbourhood of $y$ and $f^{-1}(V_y)\subseteq U_y$.
Take a closed discrete kernel $D$ for the assignment $y\mapsto V_y$.
The assigned sets at the points of $S=\bigcup_{y\in D}K_y$ cover $X$.

To see that $S$ is closed discrete, take any $T\subseteq S$. Points off
$f^{-1}(D)$ have an open neighbourhood missing $T$. For
$x\in f^{-1}(D)\setminus T$, choose an open neighbourhood of $f(x)$
meeting $D$ only at $f(x)$. Within its inverse image, $T$ lies on the
single fibre through $x$. Its trace there is finite, hence relatively
closed. Intersect the inverse image with an open set about $x$ missing
this trace. Thus $T$ is closed. $\blacksquare$
