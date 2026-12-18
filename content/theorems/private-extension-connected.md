---
name: Connectedness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.PrivateExtension.connected_iff
---
## Statement

The [private extension](../operators/private-extension.md) is connected
if and only if $X$ is connected.

## Proof

For every connected $A\subseteq X$ the expansion $E(A)$ is connected.
In a separation of $E(A)$ the original points of $A$ must all belong
to the same part, which then contains all their leaves. Take $A=X$.
Conversely, projection is a continuous surjection. $\blacksquare$
