---
value: true
status: lean
lean: instance
---
For each coordinate $i$ choose a countable dense set $D_i\subseteq\mathbb R$
missing $0$ and all values $a_j(i)$. This is possible by taking a point
outside the countable forbidden set in each nonempty interval with rational
endpoints.

Fix $i$ and $d\in D_i$. The level set $x(i)=d$ meets each of the two
segments of every branch in at most one point. Indeed, the coordinate
is an affine function of the segment parameter and its initial value
differs from $d$. Since the branches, coordinates and chosen levels are
all countable in number,
$$
C=\{x\in X:x(i)\in D_i\text{ for some }i\}
$$
is countable. On a connected subset of $X\setminus C$ the image of
coordinate $i$ is an interval avoiding the dense set $D_i$, so it has
at most one point. This holds in every coordinate, hence the connected
subset has at most one point. $\blacksquare$
