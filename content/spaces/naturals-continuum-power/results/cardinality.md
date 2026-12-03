---
name: Cardinality of the continuum power of the naturals
status: lean
lean: TopologyByExample.NaturalsContinuumPower.cardinality
---
## Statement

The cardinality of $\mathbb{N}^I$ is $2^{\mathfrak{c}}$.

## Proof

Since $2 \le \aleph_0 \le \mathfrak{c}$ and $\aleph_0 \cdot \mathfrak{c} = \mathfrak{c}$,
$$
2^{\mathfrak{c}} \le \aleph_0^{\mathfrak{c}} \le \mathfrak{c}^{\mathfrak{c}} = (2^{\aleph_0})^{\mathfrak{c}} = 2^{\aleph_0 \cdot \mathfrak{c}} = 2^{\mathfrak{c}}.
$$
$\blacksquare$
