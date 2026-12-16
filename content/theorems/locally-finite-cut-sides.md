---
name: Locally finite sides in countable cut-point spaces
kind: general
concerns: {properties: [cut-point-space, countable, t1]}
status: lean
lean: TopologyByExample.CutPointSpace.locally_finite_sides
---
## Statement

Let $X$ be a [countable](../properties/countable.md)
[$T_1$](../properties/t1.md) [cut-point space](../properties/cut-point-space.md).
There are nonempty open sets $U_n$ and points $q_n\notin U_n$ for
$n\in\mathbb N$ such that the sets $U_n\cup\{q_n\}$ are closed,
pairwise disjoint and locally finite.

## Proof

Fix a root $b$ and at each point $x$ choose a separation of
$X\setminus\{x\}$ with one side $F_x$ missing $b$. Write
$K_x=F_x\cup\{x\}$. Both sides of each separation are open in $X$
because $X$ is $T_1$. Thus $K_x$ is closed. As in the
[noncompactness proof](cut-point-space-implies-not-compact.md),
$K_x$ is connected and $y\in F_x$ implies $K_y\subseteq F_x$.

Write $x<y$ when $y\in F_x$. This is a strict partial order.
Incomparable distinct points $x,y$ have disjoint $K_x,K_y$.
Indeed $K_x$ avoids $y$, so lies on the same side of the cut at
$y$ as $x$, which is the side opposite $F_y$.

We claim that every $F_p$ contains two incomparable points. Otherwise
$F_p$ is linearly ordered. Whenever $x<y$ in $F_p$, there is a point
strictly between them. In fact $K_y\subseteq F_x$ cannot be equality
since $F_x$ is a nonempty proper open set and $X$ is connected.
Any point of $F_x\setminus K_y$ lies strictly between $x$ and $y$.

Enumerate $X$ as $(z_n)_{n\in\mathbb N}$. Start with $x_0<y_0$ in
$F_p$, possible since no $F_x$ is empty. Given $x_n<y_n$, choose
$x_n<c<d<y_n$. If $z_n\in F_c$, take $(x_{n+1},y_{n+1})=(x_n,c)$.
Otherwise take $(x_{n+1},y_{n+1})=(d,y_n)$. In either case $z_n$
belongs to
$$
(X\setminus K_{x_{n+1}})\cup F_{y_{n+1}}.
$$
The two open sets in this union are disjoint and nonempty, and each
increases with $n$. Taking their respective unions separates $X$,
a contradiction.

Now start at $p_0=b$. Given $p_n$, choose incomparable
$p_{n+1},q_n\in F_{p_n}$ with $z_n\notin K_{p_{n+1}}$, interchanging
the two points if necessary. The sets $K_{q_n}$ are pairwise disjoint,
since $K_{q_n}$ misses $K_{p_{n+1}}$ and the latter contains every
later $K_{q_m}$. Moreover $X\setminus K_{p_{n+1}}$ is a neighbourhood
of $z_n$ missing all these later sets. Thus the family is locally
finite. Take $U_n=F_{q_n}$. $\blacksquare$
