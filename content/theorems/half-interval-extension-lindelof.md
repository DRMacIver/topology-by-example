---
name: A half-interval extension is Lindelöf iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.HalfIntervalExtension.lindelofSpace_iff
---
## Statement

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is.

## Proof

Since $X$ is a closed subspace of $X \cup (0, 1]$, it inherits the Lindelöf property whenever $X \cup (0, 1]$ is Lindelöf. Conversely, $X \cup (0, 1]$ is the union of the continuous image of $X$ and the continuous image of the second countable space $(0, 1]$, hence is Lindelöf whenever $X$ is. $\blacksquare$
