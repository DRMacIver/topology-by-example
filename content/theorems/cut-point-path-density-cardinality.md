---
name: A cardinality bound for path connected cut-point spaces
kind: implication
hypotheses: [cut-point-space, path-connected, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CutPointSpace.cardinality_of_path
---
## Statement

A [path connected](../properties/path-connected.md)
[cut-point space](../properties/cut-point-space.md) of
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Take a dense set $D$ of size at most $\mathfrak c$.
The [path cover](cut-point-path-cover.md) gives a surjection from
$D\times[0,1]$, a set of size at most $\mathfrak c$. $\blacksquare$
