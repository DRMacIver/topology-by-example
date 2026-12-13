---
name: Open extensions and weight at most $\mathfrak{c}$
kind: transfer
operator: open-extension
rule: iff-all
property: weight-at-most-c
status: lean
lean: TopologyByExample.GapTransfers.weightAtMostContinuum_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) if and only if $X$ does.

## Proof

$X$ embeds into its open extension, so weight at most $\mathfrak{c}$ is reflected. Conversely, adjoining the whole space to the image of a basis of $X$ gives a basis of the open extension of cardinality at most $\mathfrak{c} + 1 = \mathfrak{c}$. $\blacksquare$
