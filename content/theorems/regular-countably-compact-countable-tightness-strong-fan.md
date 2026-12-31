---
name: 'Strong fan tightness in regular countably compact spaces'
kind: implication
hypotheses: [regular, countably-compact, countable-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.Alpha.CompactProducts.fan_regular
---
## Statement

Every [regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md) space of
[countable tightness](../properties/countable-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Given $x$ in an open set $U$, choose a closed neighbourhood $V$ of
$x$ inside $U$. Every sequence in $V$ has a cluster point in $V$,
since closed subspaces inherit countable compactness. Apply the
[selection criterion](clustering-selections-strong-fan.md) with
$V_n=V$ for all $n$. $\blacksquare$
