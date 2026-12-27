---
property: cardinality-c
value: true
when: [nonempty, countable, ch]
status: lean
lean: TopologyByExample.PowerRows.size_power
lean_proof: "TopologyByExample.PowerRows.size_power m A h_ch"
---
There are at most $\aleph_1$ rows. Under CH there must be uncountably
many, since the [weight](not-weight-at-most-c.md) of the row space
exceeds $\mathfrak c$ and [regular separable spaces have weight at
most $\mathfrak c$](../../../theorems/separable-regular-implies-weight-at-most-c.md).
Thus $|X_M|=\mathfrak c$. A nonempty countable power has this same
size, by the constant tuples and $\mathfrak c^{\aleph_0}=\mathfrak c$. $\blacksquare$
