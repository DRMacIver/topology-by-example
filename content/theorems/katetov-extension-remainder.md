---
name: A closed discrete remainder in the Katětov extension
kind: general
concerns: {operators: [katetov-extension]}
status: lean
lean: TopologyByExample.KatetovExtension.closed_discrete_remainder
---
## Statement

The added points of the [Katětov extension](../operators/katetov-extension.md)
form a closed discrete subspace.

## Proof

The [original copy](katetov-extension-embedding.md) is open,
so its complement is closed. For each added point $p$ the set
$X\cup\{p\}$ is open, since $X$ belongs to $p$. Its trace on
the remainder is $\{p\}$. $\blacksquare$
