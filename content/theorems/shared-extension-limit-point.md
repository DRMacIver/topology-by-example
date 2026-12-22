---
name: Limit point compactness of shared extensions
kind: transfer
operator: shared-extension
rule: iff-all
property: limit-point-compact
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.SharedExtension.limitPointCompact_iff
---
## Statement

For nonempty $X$, the [shared extension](../operators/shared-extension.md)
is limit point compact if and only if $X$ is limit point compact.

## Proof

An infinite subset of $X$ has exactly the same accumulation points in
the extension as in $X$, since all added points are isolated. A set
containing a private leaf $l_x$ has $x$ as an accumulation point, since
every neighbourhood of $x$ contains $l_x$. A shared point similarly
makes every point of $X$ an accumulation point. $\blacksquare$
