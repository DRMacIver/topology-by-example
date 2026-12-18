---
name: A cardinal bound from small density and countable $\pi$-character
kind: implication
hypotheses: [t2, countable-pi-character, density-at-most-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.DenseClosureCodes.pi
---
## Statement

A [Hausdorff](../properties/t2.md) space with
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. For each point record
the sequences in $D$ whose ranges have the point in their closure. There
are at most $\mathfrak c$ sequences and hence at most $2^{\mathfrak c}$
possible records.

For distinct $x,y$, take disjoint open neighbourhoods $U$ of $x$ and $V$
of $y$. In each member of a countable local $\pi$-base at $x$ contained
in $U$, choose a point of $D$. Every neighbourhood of $x$ contains one
of the chosen points, since its intersection with $U$ is a neighbourhood
of $x$. Enumerate these points, repeating if necessary. The resulting
sequence occurs in the record of $x$ but misses $V$, so it does not occur
in the record of $y$. $\blacksquare$
