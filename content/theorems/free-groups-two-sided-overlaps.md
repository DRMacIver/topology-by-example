---
name: Free fundamental groups from a well-ordered cover with two sides at each step
kind: general
concerns: {properties: [contractible, path-connected, torsion-free-fundamental-group, finitely-generated-fundamental-group]}
status: lean
lean: TopologyByExample.ChartLoops.Cover.free
---
## Statement

Let $B$ and $(U_i)_{i\in I}$ be an open cover of $X$, where $I$ is
well ordered. Suppose that $B$ and all the $U_i$ are
[contractible](../properties/contractible.md) and that
$$
U_i\cap\left(B\cup\bigcup_{j<i}U_j\right)=L_i\cup R_i,
$$
where $L_i$ and $R_i$ are disjoint contractible open sets, both
meeting $B$. We call this a well-ordered open cover with *two sides at
each step*. Its *charts* are $B$, the *initial chart*, and the sets
$U_i$. The *sides* of $U_i$ are $L_i$ and $R_i$.

At every basepoint the fundamental group of $X$ is free on $I$.

## Proof

Fix $x\in B$ and write products in $\pi_1(X,x)$ with the last loop
traversed on the left. Inversion identifies this group with the one
using the opposite order, so the convention does not affect the
conclusion. Choose anchors $l_i\in L_i\cap B$ and $r_i\in R_i\cap B$.
Let $F$ be the free group on symbols $s_i$. Give the points of each
chart labels in $F$. A path in one chart with initial point $a$ and
final point $b$ has increment $k(b)^{-1}k(a)$ using the labels $k$
of that chart.

Start with label $1$ on $B$. Suppose the earlier charts have labels
with matching increments along paths in overlaps. In either side of
the new chart, a path can be subdivided into finitely many pieces in
earlier charts. Multiply their increments, with the last piece on the
left. A common refinement shows independence of subdivision. Subdivision
of a homotopy square into small rectangles in individual charts gives
homotopy invariance by comparing the two routes around each rectangle.
Since the side is simply connected, increments there depend only on
endpoints. They can therefore be realised by a single labelling on
the side, using paths to its anchor. Left multiplication by a constant
sets the anchor label to any prescribed value.

Set $k_i(l_i)=1$ and $k_i(r_i)=s_i$, and use arbitrary labels off the
two sides. A path in the overlap with a single earlier chart stays in
one side, so all increments still match. This completes the recursion.
The same subdivision argument on all of $X$ gives a homomorphism
$\rho:\pi_1(X,x)\to F$. The loop running from $x$ to $r_i$ in $B$,
from $r_i$ to $l_i$ in $U_i$, and back to $x$ in $B$ has value $s_i$.
Thus $\rho$ is onto.

For injectivity choose paths from $x$ to every point, taking the
constant path to $x$. Close every path to a loop using these choices.
Its class gives a transport $v$ in $G=\pi_1(X,x)$ which multiplies on
concatenation. Within each chart this transport depends only on
endpoints and hence comes from labels $g$ in $G$, normalised by
$g_B(x)=1$ and $g_i(l_i)=g_B(l_i)$. Define a homomorphism
$\phi:F\to G$ by $\phi(s_i)=g_i(r_i)g_B(r_i)^{-1}$.

The expression $\phi(k_i(z))^{-1}g_i(z)$ is independent of chart.
Indeed, in each new chart it agrees with the earlier value at both
anchors. Along a path in an overlap, the value at its start
determines the value at its end by the two transports. Subdividing
paths from the anchors into pieces lying in earlier charts propagates
agreement throughout both sides.

Write $a(z)$ for this common expression. Then $g_i(z)=\phi(k_i(z))a(z)$.
The factors involving $a$ at intermediate endpoints cancel on
concatenation, and $a(x)=1$. Hence $\phi\rho$ gives the original class
of every loop at $x$. Finally $X$ is path connected since every chart
meets $B$, so the conclusion holds at every basepoint. $\blacksquare$
