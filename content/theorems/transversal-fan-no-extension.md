---
name: 'Small λ-sets obstruct separable extensions'
kind: general
concerns:
  properties: [regular, first-countable, separable]
status: lean
lean: TopologyByExample.CompactTraceTests.CompactTests.no_embedding
---
## Statement

Suppose every [$\lambda$-set](psi-branches-pseudonormal.md)
in the Cantor space has cardinality at most $\aleph_1$ and
the dominating number $\mathfrak d$ exceeds $\aleph_1$.
A space satisfying the
[compact test condition](transversal-fan-obstruction.md)
cannot embed in a [separable](../properties/separable.md)
[regular](../properties/regular.md)
[first countable](../properties/first-countable.md) space.

## Proof

Such an embedding would give a
[$\lambda$-set of size $\mathfrak c$](transversal-fan-obstruction.md).
But $\aleph_1<\mathfrak d\le\mathfrak c$, since all sequences
of natural numbers form a dominating family. The joint
hypothesis is [consistent relative to ZFC](psi-consistency-cases.md). $\blacksquare$
