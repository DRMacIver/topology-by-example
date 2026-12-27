---
name: A cardinality bound from first countability and weight
kind: general
status: lean
lean: TopologyByExample.Nyikos.mk_le_continuum
concerns:
  properties: [first-countable, t0, weight-at-most-c, cardinality-at-most-c]
---
## Statement

A [first countable](../properties/first-countable.md)
[Kolmogorov space](../properties/t0.md) of
[weight at most the continuum](../properties/weight-at-most-c.md)
has cardinality at most $\mathfrak c$.

## Proof

Take a base $\mathcal B$ of cardinality at most $\mathfrak c$.
At each point $x$ choose a countable neighbourhood base and refine
each of its members to a set in $\mathcal B$ containing $x$.
List these sets in a sequence, with repetitions if necessary. They
determine the neighbourhood filter of $x$. Distinct points have
distinct neighbourhood filters, so this assigns different sequences
to different points. There are at most
$\mathfrak c^{\aleph_0}=(2^{\aleph_0})^{\aleph_0}=\mathfrak c$
such sequences. $\blacksquare$
