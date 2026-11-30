---
name: An open extension is hereditarily connected iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: hereditarily-connected
status: lean
lean: TopologyByExample.OpenExtension.hereditarilyConnectedSpace_iff
---
## Statement

$X^{\triangledown}$ is [hereditarily connected](../properties/hereditarily-connected.md) if and only if $X$ is hereditarily connected.

## Proof

*If $X$ is hereditarily connected.* Let $A \subseteq X^{\triangledown}$. If $p \in A$, let $U, V$ be open sets covering $A$ and each meeting $A$. One of them contains $p$ and so is $X^{\triangledown}$, and then $A \cap U \cap V$ is $A \cap V$ or $A \cap U$, which is nonempty. So $A$ is connected. If $p \notin A$, then $A$ is a subset of $X$, connected in $X$, and so in $X^{\triangledown}$.

*If $X^{\triangledown}$ is hereditarily connected.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is a subspace of $X^{\triangledown}$, and every subset of $X$ is connected in $X^{\triangledown}$, hence in $X$. $\blacksquare$
