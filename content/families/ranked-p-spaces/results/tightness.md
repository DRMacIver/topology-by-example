---
name: 'Tightness and the size of a support'
order: 23
status: lean
lean: TopologyByExample.RankedSigma.tightness
---
## Statement

The tightness of $X_c$ is $\aleph_1$. In each of $X_s,X_f$
and $X_\sigma$ it is $\mathfrak c$.

## Proof

*Countable supports.* The [sequence construction](sequences.md)
gives the upper bound $\aleph_1$. Every countable subset of
a Hausdorff P-space is closed. Countable tightness would therefore
make every subset closed, contradicting [crowdedness](../values/crowded.md).

*The common upper bound.* Suppose $x\in\overline D$. Use the
[closure lemma](hull.md) to obtain a set $M$ of at most $\mathfrak c$
labels containing $x$ and closed under the following choices.
For each countable $K\subseteq M$ choose a point $y_K\in D$
agreeing with $x$ on $K$, and include all its labels. Every
support has size at most $\mathfrak c$.

There are at most $\mathfrak c$ selected points. For any
countable test $H$ the point $y_{H\cap M}$ agrees with $x$ on
$H$, since both are subsets of $M$. Hence $x$ belongs to the
closure of the selected points.

*Supports of size $\mathfrak c$.* In each of the remaining
spaces take such a support $S$, for example $T_f$ from the
[cardinality calculation](cardinals.md). Every subset of $S$
is a point. The empty support belongs to the closure of
$$
D=\{y:S\setminus y\text{ is countable}\},
$$
since a countable test $H$ can be avoided by $S\setminus H$.
For any $B\subseteq D$ of size less than $\mathfrak c$,
the union of $S\setminus y$ over $y\in B$ has size at most
$\max(\aleph_0,|B|)<\mathfrak c$. Some coordinate in $S$
is positive throughout $B$. Thus $\varnothing\notin\overline B$. $\blacksquare$
