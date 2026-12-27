---
name: 'Small sets with incident edges cut off'
order: 21
status: lean
lean: TopologyByExample.MooreGraphs.Data.IsolatesUpTo.expands
---
## Statement

If cutoffs isolate each subset of $V$ of size at most $\kappa$,
then each closed discrete set of size at most $\kappa$ has a
disjoint expansion.

## Proof

The cutoff isolating a set also separates it. Apply the
[small-set criterion](small-expansions.md). $\blacksquare$
