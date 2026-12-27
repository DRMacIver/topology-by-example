---
name: "Countable metacompactness from open expansions"
kind: general
concerns: {properties: [countably-metacompact]}
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_open_supersets
---
## Statement

Suppose every decreasing sequence of closed sets $F_n$ with empty
intersection admits open supersets $V_n$ with empty intersection.
Then $X$ is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Given a countable open cover $(U_n)$, set
$F_n=X\setminus\bigcup_{i<n}U_i$ and choose such $V_n$.
Replacing $V_n$ by $\bigcap_{i\le n}V_i$ makes the sequence
decreasing and preserves both requirements.
The sets $U_n\cap V_n$ cover $X$, since each point belongs
to $F_n$ at its first occurrence in the original cover. They
are point finite because each point eventually leaves $V_n$.
For the empty space the empty refinement suffices. $\blacksquare$
