---
name: The open extension of a nonempty hyperconnected space is not semiregular
kind: transfer
operator: open-extension
clauses:
  - [~arg1.hyperconnected, ~result.semiregular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_semiregularSpace
lean_proof: "fun _ ↦ TopologyByExample.OpenExtension.not_semiregularSpace"
---
## Statement

If $X$ is nonempty and [hyperconnected](../properties/hyperconnected.md), then $X^{\triangledown}$ is not [semiregular](../properties/semiregular.md).

## Proof

By the theorem that [an open extension is hyperconnected iff the space is](open-extension-hyperconnected.md), $X^{\triangledown}$ is hyperconnected, so every nonempty open set of $X^{\triangledown}$ is dense and its closure is $X^{\triangledown}$. So the only regular open sets of $X^{\triangledown}$ are $\emptyset$ and $X^{\triangledown}$. Choose $x \in X$. The set $X$ is an open neighbourhood of $x$ that is not the whole space, so it contains no regular open neighbourhood of $x$, and the regular open sets do not form a base.

The condition is needed: the open extension of the empty space is a single point, which is semiregular. $\blacksquare$
