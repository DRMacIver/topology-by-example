---
name: 'Products of fewer than $\mathfrak h$ spaces with $\alpha_{1.5}$ have $\alpha_2$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.two_pi_of_half_of_lt_distributivity
---
## Statement

A product of fewer than $\mathfrak h$ spaces with
[$\alpha_{1.5}$](../properties/alpha-1-5.md) has
[$\alpha_2$](../properties/alpha-2.md). No separation is assumed.

Here $\mathfrak h$ is the distributivity number. A family of infinite
subsets of $\mathbb N$ is *dense open* if it contains a subset of
every infinite set and is closed under taking infinite almost subsets.
Then $\mathfrak h$ is the least size of a collection of dense open
families whose intersection is not dense.

## Proof

*The cardinal bound.* We use $\mathfrak h\le\mathfrak b$.
Indeed for each increasing
$f:\mathbb N\to\mathbb N$ require that the enumeration $a$ of the
chosen set eventually satisfy $a(n)>f(2n)$, and more generally
$a(n)>f(2n+c)$ for every fixed $c\in\mathbb N$. This is dense by
successively taking sufficiently large terms. It is open because
adding finitely many terms shifts the enumeration by at most a fixed
amount. An [unbounded family](bounding-dominating-splitting-numbers.md)
of $\mathfrak b$ increasing functions gives incompatible requirements.

Let $S_i$ be countably infinite sets converging to $x$ in the product.
Apply [simultaneous avoidance of repetitions](alpha-simultaneous-projections.md)
to the projections, repeating $S_i$ once for each pair $(n,k)$.
Write $B_{in}$ for the infinite set of choices made from $S_i$ as
$k$ varies. The sets $B_{in}$ are pairwise disjoint. Set
$$
 T_n=\bigcup_{i\le n} B_{in}.
$$
These rows are disjoint and converge to $x$, since each is contained
in a finite union of the original rows. Almost containing infinitely
many $T_n$ implies meeting every $S_i$ infinitely.

Fix a coordinate $j$. Call an infinite $J$ good if there is a set
$C$ almost containing $T_n$ for every $n\in J$ such that
$C\subseteq^*\pi_j^{-1}(U)$ for every neighbourhood $U$ of $x_j$.
Good sets are closed under taking infinite almost subsets. Just add
the finitely many extra rows to $C$.

They are dense as well. Given an infinite list of rows, set aside
the finitely many exceptional points for $\pi_j$ and all points
projecting into every neighbourhood of $x_j$. The projection is
injective on the remainder. If infinitely many remaining rows are
finite, use those. Otherwise apply $\alpha_{1.5}$ to the disjoint
infinite projected rows. Pull back the selection on the part where
$\pi_j$ is injective, then restore the points set aside. Every
neighbourhood still has only finitely many exceptions.

By distributivity some infinite $J$ is good for every coordinate.
The witnesses $C_j$ almost contain the same rows. The
[common bound argument](alpha-row-ideal-intersections.md) gives a
single set almost containing those rows and almost contained in each
$C_j$. It converges in the product and meets every $S_i$ infinitely.
$\blacksquare$

The conclusion concerns $\alpha_2$ because the construction
partitions and regroups the original rows. Taking almost all points
of infinitely many new rows guarantees infinite pieces of the old ones.
