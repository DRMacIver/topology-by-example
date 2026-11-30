---
name: A space is an open subspace of its open extension
kind: general
status: lean
lean: TopologyByExample.OpenExtension.isOpenEmbedding_some
concerns:
  operators: [open-extension]
---
## Statement

Let $X^{\triangledown} = X \cup \{p\}$ be the [open extension](../operators/open-extension.md) of a space
$X$. Then the inclusion of $X$ in $X^{\triangledown}$ is a homeomorphism onto an open subspace.

## Proof

The open sets of $X^{\triangledown}$ other than $X^{\triangledown}$ are exactly the open sets of $X$. So $X$ is open in
$X^{\triangledown}$, its open sets are open in $X^{\triangledown}$, and the trace on $X$ of an open set of $X^{\triangledown}$ is
open in $X$ (it is $X$ itself for $X^{\triangledown}$). $\blacksquare$
