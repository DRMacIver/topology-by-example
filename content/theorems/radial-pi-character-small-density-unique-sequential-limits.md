---
name: Cardinality of radial spaces with small density and unique sequential limits
kind: implication
hypotheses: [radial, countable-pi-character, unique-sequential-limits, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialDense.unique
---
## Statement

Suppose a [radial](../properties/radial.md) space has
[countable $\pi$-character](../properties/countable-pi-character.md)
and [density at most the continuum](../properties/density-at-most-c.md).
If it has [unique sequential limits](../properties/unique-sequential-limits.md),
it has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. At any point $x$,
choose a point of $D$ in each member of a countable local $\pi$-base.
The resulting countable set has $x$ in its closure. By radiality a
nonempty subset of it admits a well-order along which it converges
to $x$. This subset is still countable. Enumerate it, repeating if
necessary, and take the running maxima in the well-order. The resulting
sequence is eventually at least any given element, so it converges
to $x$.

Each sequence has at most one limit.

There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences from
$D$, each with only finitely many limits. Every point occurs as a limit,
giving the bound. $\blacksquare$
