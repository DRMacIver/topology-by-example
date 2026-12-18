---
name: Normality in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.PrivateExtension.normal_iff
---
## Statement

The [private extension](../operators/private-extension.md) is normal
if and only if $X$ is normal.

## Proof

Every closed set is contained in the expansion of its trace, since
a closed set containing a leaf contains the original point. Given disjoint
closed sets, separate their traces in $X$ by disjoint open sets and expand
these. Conversely, normality passes to the closed subspace $X$. $\blacksquare$
