---
property: normal
value: false
status: lean
lean: TopologyByExample.PengWuPowers.not_normal_power
when: [upper]
---
Write $X=G_n^{n+1}$ and $Y=(\mathbb R^{n+1})^{\omega_1}$.
Consider the [closed discrete family](../results/discrete.md)
$(d_\xi)_{\xi<\omega_1}$ in $X$. For each countable initial segment
of coordinates take a countable base of the corresponding product.
A test is the set of indices $\xi$ whose projected $d_\xi$ lies in
a specified member of one of these bases.

Choose an unbounded $P\subseteq\omega_1$ whose complement meets
every unbounded test. Indeed, at each countable stage reserve a fresh
index outside $P$ from the next unbounded test, then choose a fresh
member of $P$ above the stage. There are at most $\aleph_1$ tests.

If $X$ were normal, we could separate the two closed sets indexed
by $P$ and its complement by disjoint open sets in $X$. Extend these
to open sets $U,V$ of $Y$. They are disjoint since $X$ is
[dense](../results/dense.md) in $Y$.

Their projections are disjoint on some countable initial segment.
Indeed $Y$ is separable by the product theorem for at most continuum
many separable spaces. Inside each open set take countably many
basic cylinders whose union is dense there. A countable initial
segment captures all the coordinates of these cylinders. Their two
projected unions are still disjoint and open, each dense in the
corresponding open projection, so the projections cannot intersect.

On this segment the projection of $U$ contains the projected points
indexed by $P$. Some basic set inside it catches unboundedly many
of them, hence also one indexed outside $P$. This contradicts the
disjointness of the projections. For $k>n$ the power $G_n^k$ contains
a closed copy of $X$ obtained by filling the remaining places with zero. $\blacksquare$
