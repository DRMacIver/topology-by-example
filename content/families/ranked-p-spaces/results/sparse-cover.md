---
name: 'The cover bound for sparse supports'
order: 7
status: lean
lean: TopologyByExample.RankedP.sparse_degree_le
---
## Statement

Every open cover of $X_s$ has a subcover of size at most
$\mathfrak c$.

## Proof

Take the [common set of labels](reflection.md) for the cover.
There are at most $\mathfrak c$ available rank bounds, and at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ choices of the two countable
sets of labels for the positive and negative tests. For each triple
giving a refinement choose one cover member containing the supports
of all admitted labels passing its test. Every point is the support
of some admitted label, which passes at least one such test. $\blacksquare$
