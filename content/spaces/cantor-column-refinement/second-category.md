---
value: false
status: lean
lean: TopologyByExample.ColumnRefinementExamples.not_secondCategory_cantorColumn
---
## Proof

We show that $C$ is a countable union of sets that are nowhere dense in the refined topology.

*Small sets are nowhere dense.* Let $E$ be small. Then $E$ is closed, since [small sets are closed and discrete](results/small-sets-closed-discrete.md). Suppose that its interior $V$ contains a point $x$, and let $U$ be given by the [spreading of open sets](results/open-sets-spread.md) for $V$ and $x$. Taking $W = U$ shows that $V$ meets $U \setminus E$, which contradicts $V \subseteq E$.

*The range of $d$ is nowhere dense.* It is compact in the Cantor set, hence closed there and in the finer topology. Suppose that its interior $V$ contains a point $x$. Since $x$ lies in no column, $V$ contains $U \setminus E$ for some open subset $U \ni x$ of the Cantor set and some small set $E$. The set $U \setminus E$ [meets every column](results/columns-meet-open-sets.md), but the range of $d$ meets none, a contradiction.

The set of points that lie neither in the range of $d$ nor in any level is small, since it contains no $d(t)$ and no $e(j, b, t)$. So $C$ is the union of the range of $d$, the levels $L_n$ for $n \in \mathbb{N}$ and this set, all of which are nowhere dense. $\blacksquare$
