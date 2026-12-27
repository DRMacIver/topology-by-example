---
name: The factors of a nonempty feebly compact product are feebly compact
kind: transfer
operator: product
clauses:
  - [~result.feebly-compact, arg1.feebly-compact]
  - [~result.feebly-compact, arg2.feebly-compact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.factors
---
## Statement

If $X$ and $Y$ are nonempty and $X\times Y$ is [feebly compact](../properties/feebly-compact.md),
then both factors are feebly compact.

## Proof

Each projection is continuous and, by nonemptiness of the other factor, surjective.
The result follows by [preservation under continuous surjections](feebly-compact-dense-images.md). $\blacksquare$
