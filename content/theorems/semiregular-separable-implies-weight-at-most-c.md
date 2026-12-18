---
name: Separable semiregular spaces have weight at most the continuum
kind: implication
hypotheses: [semiregular, separable]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.weight_of_semiregular_separable
---
## Statement

A [separable](../properties/separable.md) [semiregular](../properties/semiregular.md)
space has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Fix a countable dense set $D$. For every open $U$, the trace $U\cap D$
is dense in $U$. Hence a regular open set can be recovered from its trace
by taking the interior of the closure. There are at most $2^{\aleph_0}$
traces, and by semiregularity the regular open sets form a basis.

This is the argument of TBE-OP-10868. $\blacksquare$
