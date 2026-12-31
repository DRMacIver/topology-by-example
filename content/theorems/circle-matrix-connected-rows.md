---
name: A connected set of paired rows realizing countable prescriptions
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.Alpha.Torus.matrix
---
## Statement

Let $I=\omega_1\times\mathbb R$, $\mathbb T=\mathbb R/\mathbb Z$
and $K=\mathbb T^I$. Call a subset of $K\times K$ *full* if any
prescription of values in both factors on a countable subset of $I$
is realized by one of its members.

There are rows $r_i=(u_i,v_i)\in K\times K$ for $i\in I$ with
[connected](../properties/connected.md) full range and
$v_i(j)=v_j(i)$ for all $i,j$.

## Proof

There are $\mathfrak c$ countable partial functions $I\to\mathbb R$,
since $|I|=\mathfrak c$ and $\mathfrak c^{\aleph_0}=\mathfrak c$.
Index them by $t\in\mathbb R$, extending each by zero to obtain $d_t$.
For $i=(\xi,t)$ and $j=(\eta,s)$ put
$$
a_{ij}=
\begin{cases}
d_t(j)&\xi>\eta,\\
d_s(i)&\eta>\xi,\\
0&\xi=\eta.
\end{cases}
$$
This matrix is symmetric. Every countable prescription is realized
by a row. Take the corresponding $t$ and choose $\xi$ above the
countably many first coordinates in its domain.

Use a bijection $\mathbb R\to\mathbb R^2$ to split each entry into
two real values. The resulting rows form a set $S$ in
$P=\mathbb R^{I\sqcup I}$ realizing every countable prescription on
the doubled index set. Indeed, fill any missing partner with zero and
apply the inverse bijection. In particular $S$ is dense.

To see that $S$ is connected, first note that $P$ is separable.
Label the coordinates by distinct binary sequences. For each $n$,
assign rational values to the finitely many binary strings of length
$n$ and use those values on the corresponding coordinates. Together
these countably many points meet every nonempty basic open set, since
some $n$ distinguishes any given finite list of coordinates.

The closure of an open $U\subseteq P$ is determined by countably
many coordinates. Intersect a countable dense set with $U$ and choose
a basic open cylinder inside $U$ about each point of this intersection.
Let $J$ collect the coordinates used. If $x\in\overline U$ and $y$
agrees with $x$ on $J$, translation by $y-x$ keeps the chosen points
in their cylinders. Since $x$ is in their closure, $y\in\overline U$.

A separation of $S$ would come from two nonempty open sets $U,V$ in
$P$ covering $S$ and disjoint by density. Their closures cover the
connected space $P$, so choose a point in both closures. Some member
of $S$ agrees with this point on the countable sets of coordinates
determining both closures. It belongs to both closures, hence to
neither open set, a contradiction.

Finally reduce both coordinates of each pair modulo one. This is a
continuous map preserving connectedness, and countable prescriptions
lift to the real coordinates. Symmetry gives the required identity. $\blacksquare$
