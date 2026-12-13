---
name: Closed extensions and weight at most $\mathfrak{c}$
kind: transfer
operator: closed-extension
rule: iff-all
property: weight-at-most-c
status: lean
lean: TopologyByExample.GapTransfers.weightAtMostContinuum_closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) if and only if $X$ does.

## Proof

$X$ embeds into its closed extension, reflecting weight at most $\mathfrak{c}$. Conversely, given a basis $\mathcal{B}$ of $X$, the singleton of the adjoined point together with $\{U \cup \{p\} : U \in \mathcal{B}\}$ forms a basis of cardinality at most $\mathfrak{c} + 1 = \mathfrak{c}$. $\blacksquare$
