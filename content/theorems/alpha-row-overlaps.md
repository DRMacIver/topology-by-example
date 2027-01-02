---
name: 'A disjoint array can preserve all three row ideals of an overlapping array'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.disjoint_model
---
## Statement

Let $(s_n)$ be a [converging array](alpha-triple-tails.md) at any
point of any space, allowing overlaps and repetitions. There is a
countable Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space whose
nonisolated point [displays](alpha-triple-tests.md) the same three
row ideals on a disjoint array.

## Proof

*Making each point occur in finitely many rows.* Give the points
of $\bigcup_n s_n$ distinct natural number codes. Delete from $s_n$
the points with code less than $n$. Each row loses finitely many
points and each remaining point belongs to just finitely many rows.

Enumerate the shortened rows without repetitions as $(e_n(k))_k$.
As in the [choice criterion](alpha-row-choices.md), forbid all
partial functions selecting points outside a common neighbourhood
of the limit. The sections $e_n^{-1}[A]$ of any converging set $A$
avoid these functions. Indeed, for a fixed neighbourhood $U$,
each of the finitely many points of $A\setminus U$ can account
for only finitely many exceptional rows. Conversely, the union of
the chosen points converges for any avoiding sequence of sections.
Otherwise a neighbourhood misses points in infinitely many rows,
since it misses only finitely many per row. Choosing one missed
point in each such row contradicts avoidance.

*Restoring single hits.* Passing from a witness to its sections
preserves cofinite capture and infinite intersection, since the
deletions in each row were finite. In the other direction the union
of the sections' images witnesses the corresponding requirement
on the original rows, including any hits. Thus if the original
ideals were $(B,H,T)$, the functions present $(B,H,T')$ for some
$T'\subseteq T$. The family $T$ is an ideal. The same witness
works for any subset of labels, finite unions of witnesses converge
and finite unions of rows witness finite sets of labels.
[Enlarge the hit ideal](alpha-row-enlargement.md)
to $T$ and apply the choice criterion to obtain the disjoint array.
$\blacksquare$
