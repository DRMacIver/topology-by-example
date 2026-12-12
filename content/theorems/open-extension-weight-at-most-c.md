---
name: Weight at most the continuum and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: weight-at-most-c
status: lean
lean: TopologyByExample.OpenExtension.weight_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ has [weight at most the continuum](../properties/weight-at-most-c.md) if and only if $X$ has weight at most the continuum.

## Proof

Restricting a basis to $X$ gives a basis there of no larger size. Conversely, given a basis $\mathcal B$ of $X$ of size at most $\mathfrak c$, retain its members and add the whole space, the only neighbourhood of the new point. The resulting basis still has size at most $\mathfrak c$. $\blacksquare$
