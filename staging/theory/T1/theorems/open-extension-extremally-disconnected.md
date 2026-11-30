---
name: An open extension is extremally disconnected iff the space is hyperconnected
kind: transfer
operator: open-extension
clauses:
  - [~result.extremally-disconnected, arg1.hyperconnected]
  - [~arg1.hyperconnected, result.extremally-disconnected]
status: lean
lean: TopologyByExample.OpenExtension.extremallyDisconnected_iff
lean_proof: "⟨TopologyByExample.OpenExtension.extremallyDisconnected_iff.1, TopologyByExample.OpenExtension.extremallyDisconnected_iff.2⟩"
---
## Statement

$X^{\triangledown}$ is [extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ is [hyperconnected](../properties/hyperconnected.md).

## Proof

*If $X$ is hyperconnected.* Then $X^{\triangledown}$ is hyperconnected, by the theorem that [an open extension is hyperconnected iff the space is](open-extension-hyperconnected.md). In a hyperconnected space every nonempty open set is dense, so the closure of every open set is empty or the whole space, and is open.

*If $X^{\triangledown}$ is extremally disconnected.* Let $U$ be a nonempty open set of $X^{\triangledown}$. Its closure contains $p$, since the only open set containing $p$ is $X^{\triangledown}$, and the closure is open; so it is $X^{\triangledown}$. Thus every nonempty open set of $X^{\triangledown}$ is dense, and any two nonempty open sets meet: $X^{\triangledown}$ is hyperconnected. So $X$ is hyperconnected, by the same theorem. $\blacksquare$
