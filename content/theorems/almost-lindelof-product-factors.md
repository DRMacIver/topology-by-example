---
name: The factors of a nonempty almost Lindelöf product are almost Lindelöf
kind: transfer
operator: product
clauses:
  - [~result.almost-lindelof, arg1.almost-lindelof]
  - [~result.almost-lindelof, arg2.almost-lindelof]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.AlmostLindelofSpace.factors
---
## Statement

If $X$ and $Y$ are nonempty and $X\times Y$ is [almost Lindelöf](../properties/almost-lindelof.md),
then both factors are almost Lindelöf.

## Proof

Each projection is continuous and, by nonemptiness of the other factor, surjective.
The result follows by [preservation under continuous surjections](almost-lindelof-continuous-images.md). $\blacksquare$
