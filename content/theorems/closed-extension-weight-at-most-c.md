---
name: Weight at most the continuum and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: weight-at-most-c
status: lean
lean: TopologyByExample.ClosedExtension.weight_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ has [weight at most the continuum](../properties/weight-at-most-c.md) if and only if $X$ has weight at most the continuum.

## Proof

Restricting a basis to $X$ gives a basis there of no larger size. Conversely, given a basis $\mathcal B$ of $X$ of size at most $\mathfrak c$, use the sets $B\cup\{p\}$ for $B\in\mathcal B$ together with $\{p\}$. Every nonempty open set contains $p$, so this gives a basis at all points. The resulting basis still has size at most $\mathfrak c$. $\blacksquare$
