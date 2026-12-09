---
name: CW-complexes are locally path connected
kind: implication
hypotheses:
- cw-complex
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_locallyPathConnected
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is [locally path connected](../properties/locally-path-connected.md).

## Proof

For any open set $U$ and point $x$, the preimage of the path component of $x$ in $U$ under every characteristic map $D^n \to X$ is open in $D^n$ because $D^n$ is locally path-connected. By the weak topology of the CW-complex, every path component of $U$ is open. $\blacksquare$
