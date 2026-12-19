---
name: Choosing the rows
order: 1
status: lean
lean: TopologyByExample.WideLindelof.exists_matrix
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) there are
rows with the two properties in the [definition](../index.md).

## Proof

Start with a realizable condition $p$ and countably many families of
conditions. Visit the families in sequence, enlarging $p$ as follows.
If some member of the current family is compatible with the current
condition, add all its requirements. Otherwise keep the condition
unchanged. Every finite stage is realizable. No two requirements
ever made can prescribe different bits on the same column, since
the two occur together at some finite stage. Thus a row can realize
all the requirements made, taking the value zero on columns left
unspecified. This row realizes $p$ and decides every family visited.

There are at most $\mathfrak c$ cones since each has countable height.
Hence there are at most $\mathfrak c$ conditions and at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ countable families of conditions.
By the continuum hypothesis list the realizable conditions and also
the countable families in sequences indexed by $\omega_1$. For
$u_\beta$ take a row realizing the condition at position $\beta$
and deciding every family listed strictly earlier. $\blacksquare$
