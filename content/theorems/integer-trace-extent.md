---
name: 'Countable extent and integer traces'
kind: general
concerns:
  properties: [countable-extent]
status: lean
lean: TopologyByExample.MooreTraces.Data.extent_iff
---
## Statement

An [integer trace extension](../families/moore-trace-extensions/index.md)
of $X$ has [countable extent](../properties/countable-extent.md)
if and only if $X$ does.

## Proof

*From $X$ to the extension.* Each uncountable subset meets $X$
in an uncountable set. Its accumulation points in $X$ remain
accumulation points in the extension.

*From the extension to $X$.* An uncountable subset of $X$ has an
accumulation point in the extension. Since $X$ is
[closed](../families/moore-trace-extensions/results/embedding.md),
that point lies in $X$ and is an accumulation point there. $\blacksquare$
