---
name: 'A compact set of marked points'
order: 17
status: lean
lean: TopologyByExample.SplitSequences.Data.test_compact
---
## Statement

For a direction $d$, choose one point of $P(d,n)$ at
each level $n$ and mark its copy in each cell of $d$ at this level.
Together with $z_d$ these points form a countable compact set.

## Proof

There are only finitely many marked points below each
level. Thus the marked points form a countable set. A member
of an open cover containing $z_d$ includes a tail $L(d,k)$
and so misses only finitely many marked points. Finitely many
more cover members suffice. $\blacksquare$
