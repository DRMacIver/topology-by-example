---
name: Lindelöfness of a private sequence extension
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.FiniteLeafExtension.lindelofSpace_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is.

## Proof

The projection $\pi:L(X)\to X$ is continuous and onto, so Lindelöfness passes to $X$. Conversely, let $\mathcal U$ be an open
cover of $L(X)$. Each $x\in X$ has an open neighbourhood $W$ such that a member of $\mathcal U$ contains all but finitely many
points of $\pi^{-1}(W)$. If $X$ is Lindelöf, countably many of these sets $W$ cover $X$. The corresponding members of
$\mathcal U$ cover all but countably many points of $L(X)$, and countably many further members cover the rest.
$\blacksquare$
