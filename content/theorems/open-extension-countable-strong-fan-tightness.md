---
name: Countable strong fan tightness in an open extension
kind: transfer
operator: open-extension
rule: iff-all
property: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.OpenExtension.fanTightness_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if $X$ does.

## Proof

*Suppose $X$ has countable strong fan tightness.* Let $x$ belong to the
closure of each set $A_n$ in a sequence of subsets of $X^{\triangledown}$.
If $x\in X$, then every neighbourhood of $x$ in $X$ meets each
$A_n\cap X$, since $X$ is [open in the extension](open-extension-open-subspace.md).
Choose $a_n\in A_n\cap X$ so that $x$ lies in the closure of
$\{a_n:n\in\mathbb N\}$ in $X$. The same points work in the extension.

If $x$ is the added point, choose any $a_n\in A_n$ for each $n$.
Each $A_n$ is nonempty, and the whole extension is the only
neighbourhood of $x$.

*Suppose $X^{\triangledown}$ has countable strong fan tightness.* Since the
property [passes to subspaces](fan-tightness-hereditary.md), it holds in
$X$. $\blacksquare$
