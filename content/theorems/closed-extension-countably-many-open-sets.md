---
name: Countable topologies and the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: countably-many-open-sets
status: lean
lean: TopologyByExample.ClosedExtension.countableOpens_iff
---
## Statement

The [closed extension](../operators/closed-extension.md)
of $X$ has [countably many open sets](../properties/countably-many-open-sets.md)
if and only if $X$ does.

## Proof

Each nonempty open set in the extension is uniquely of the form
$U\cup\{p\}$ with $U$ open in $X$ and $p$ the added point. This
gives a bijection between the open sets of $X$ and the nonempty
open sets of the extension. $\blacksquare$
