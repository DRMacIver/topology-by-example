---
name: Injective paths inside open sets
order: 12
when: [large-columns, large-rows]
status: lean
lean: TopologyByExample.CofiniteCross.open_injectivelyPathConnected
---
## Statement

If $|A|,|B|\geq\mathfrak c$, every open subset of $G(A,B)$ is
injectively path connected.

## Proof

Let $U$ be open. Each nonempty trace on a coordinate line is cofinite
and hence [injectively path connected](../../cofinite-topology/values/locally-injectively-path-connected.md).
Thus any two distinct points of $U$ on the same row can be joined by
an injective path within that row.

For points on different rows, choose a column distinct from both
of their columns, meeting $U$ in both rows. Only finitely many
columns are excluded. Travel inside $U$ by an injective path on
the first row to this column, then by an injective path on the
column to the second row and finally by an injective path along
that row to the destination.

Successive pieces meet only at their common endpoint, and the first
and last pieces are disjoint. Their concatenation is therefore
injective. $\blacksquare$
