---
name: An open extension is separable iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.OpenExtension.separableSpace_iff
---
## Statement

$X^{\triangledown}$ is [separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

*If $X$ is separable.* Let $D$ be a countable dense subset of $X$. A nonempty open set of $X^{\triangledown}$ either contains $p$ or is a nonempty open set of $X$, which meets $D$. So $D \cup \{p\}$ is a countable dense subset of $X^{\triangledown}$.

*If $X^{\triangledown}$ is separable.* Let $D$ be a countable dense subset of $X^{\triangledown}$. A nonempty open set of $X$ is open in $X^{\triangledown}$ and does not contain $p$, so it meets $D \cap X$. So $D \cap X$ is a countable dense subset of $X$. $\blacksquare$
