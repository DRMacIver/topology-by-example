---
name: Contractible spaces are path connected
kind: implication
hypotheses:
- contractible
conclusion: path-connected
status: lean
lean: TopologyByExample.PolishSpaces.contractible_pathPreconnected
---
## Statement

Every [contractible](../properties/contractible.md) space is [path connected](../properties/path-connected.md).

## Proof

A homotopy between the identity map and a constant map at $x_0$ joins every point $x$ to $x_0$ by a continuous path; concatenating paths through $x_0$ joins any two points. $\blacksquare$
