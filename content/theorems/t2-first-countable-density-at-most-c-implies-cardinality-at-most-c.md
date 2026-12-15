---
name: First-countable Hausdorff spaces of density at most continuum
kind: implication
hypotheses: [t2, first-countable, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.Cardinals.mk_le_continuum_of_smallDensity
---
## Statement

If a [first-countable](../properties/first-countable.md) [Hausdorff](../properties/t2.md) space has density at most $\mathfrak c$, then it has at most $\mathfrak c$ points.

## Proof

Take a dense set $D$ of size at most $\mathfrak c$. At each point choose a
decreasing countable neighbourhood base and pick a point of $D$ in each of its members.
The resulting sequence converges to that point. Since limits are unique,
distinct points give distinct sequences, and there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ sequences in $D$. $\blacksquare$
