---
name: 'Nonempty discrete tail extensions are disconnected'
kind: transfer
operator: discrete-tail-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.connected]
status: lean
lean: TopologyByExample.DiscreteTailExtension.not_connected
---
## Statement

For nonempty $X$, the [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [disconnected](../properties/connected.md).

## Proof

For $x\in X$, the singleton $\{d(x,0)\}$ is clopen and misses $x$.
Together with its complement it gives a separation. $\blacksquare$
