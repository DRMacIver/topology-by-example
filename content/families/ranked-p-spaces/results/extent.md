---
name: 'The extent in all four spaces'
order: 3
status: lean
lean: TopologyByExample.RankedSigma.extent_eq
---
## Statement

Each space has extent $\mathfrak c$.

## Proof

For the lower bound take the
[closed discrete set of all patterns](../values/closed-discrete-continuum.md)
on a fixed countably infinite set of coordinates.

Let $D$ be closed discrete. Apply the [closure lemma](hull.md)
to get a set $M$ of labels of size at most $\mathfrak c$ as
follows. For every countable $K\subseteq M$ and each trace
$S\cap K$ realised by $S\in D$, choose two such points, distinct
whenever possible. Put all their coordinates in $M$. The rule
adds at most $\mathfrak c$ labels per $K$ since there are at most
$\mathfrak c$ traces and each support has size at most $\mathfrak c$.

Fix $S\in D$. The intersection $S\cap M$ is a point by
[truncation](admission.md) or the [rule for pieces](pieces.md).
Choose a countable test $H$ about it meeting $D$ only possibly at
that point. At $K=H\cap M$ consider the two representatives of
$S\cap K$. Both agree with $S\cap M$ on $H$, since both are subsets
of $M$. They must coincide, so the trace is unique in $D$ and
$S=S\cap M$.

Thus all points of $D$ are subsets of $M$. Each can be isolated
in $D$ by a countable test within $M$. The test and its trace
determine the point, giving $|D|\le\mathfrak c$. $\blacksquare$
