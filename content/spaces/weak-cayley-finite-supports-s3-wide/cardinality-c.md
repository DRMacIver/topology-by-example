---
value: true
status: lean
lean: TopologyByExample.Cayley.cardinality
lean_proof: >-
  TopologyByExample.Cayley.cardinality
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 0 ℝ true
---
The sets $G$, $V$ and $J$ have at most $\mathfrak c$ elements,
so there are at most $\mathfrak c$ edges. The rigid square $K$ is
[compact](../rigid-square/compact.md) and [metrizable](../rigid-square/metrizable.md),
hence second countable, and
[second countable T₀ spaces have at most $\mathfrak c$ points](../../theorems/second-countable-t0-implies-cardinality-at-most-c.md).
The edges cover the network, so it has at most
$\mathfrak c\cdot\mathfrak c=\mathfrak c$ points. Conversely, each edge contains the
$\mathfrak c$ points corresponding to $(0,t)\in K$ with $t\in[0,1]$. $\blacksquare$
