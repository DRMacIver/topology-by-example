---
name: Sequential spaces are compactly generated
kind: implication
hypotheses: [sequential]
conclusion: k2-space
status: lean
lean: TopologyByExample.compactlyGenerated_of_sequential
---
## Statement

Every [sequential](../properties/sequential.md) space is [compactly generated](../properties/k2-space.md).

## Proof

Suppose $A$ passes the compact Hausdorff test for closedness. For any
sequence in $A$ converging to $x$, define a map from the one-point
compactification of the discrete natural numbers by sending $n$ to the
$n$th term and infinity to $x$. Convergence makes the map continuous.
The preimage of $A$ is closed and contains the dense set of natural
numbers, so it contains infinity. Thus $A$ is sequentially closed and
therefore closed. $\blacksquare$
