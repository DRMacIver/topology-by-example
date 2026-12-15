---
name: 'Basically disconnected spaces are strongly zero-dimensional'
kind: implication
hypotheses: [basically-disconnected]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.stronglyZeroDimensional_of_basicallyDisconnected
---
## Statement

Basically disconnected spaces are strongly zero-dimensional.

## Proof

Let $A,B$ be disjoint zero sets defined by continuous real-valued functions $f,g$, respectively.
The set $U=\{x:|f(x)|<|g(x)|\}$ is the cozero set of $\max(|g|-|f|,0)$. Hence its closure is
clopen. It contains $A$ and lies in the closed set where $|f|\le |g|$, which misses $B$. $\blacksquare$
