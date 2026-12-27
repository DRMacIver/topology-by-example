---
name: Countable fan tightness in an open extension
kind: transfer
operator: open-extension
rule: iff-all
property: countable-fan-tightness
status: lean
lean: TopologyByExample.OpenExtension.fanTightness_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
has [countable fan tightness](../properties/countable-fan-tightness.md)
if and only if $X$ does.

## Proof

*Suppose $X$ has countable fan tightness.* Let $x$ belong to the closure
of each set $A_n$ in a sequence of subsets of $X^{\triangledown}$. If
$x\in X$, then $x$ lies in the closure of each $A_n\cap X$ in $X$,
since $X$ is [open in the extension](open-extension-open-subspace.md).
Choose finite sets $B_n\subseteq A_n\cap X$ whose union has $x$ in its
closure in $X$. Their union still has $x$ in its closure in the extension.

If $x$ is the added point, each $A_n$ is nonempty. Choose a singleton
from each. Their union meets the only neighbourhood of $x$, the whole
extension.

*Suppose $X^{\triangledown}$ has countable fan tightness.* The property
[passes to subspaces](fan-tightness-hereditary.md), in particular to
$X$. $\blacksquare$
